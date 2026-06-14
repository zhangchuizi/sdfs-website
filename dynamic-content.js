/**
 * 动态内容加载脚本
 * 1. 首次访问时，将静态HTML内容同步到数据库（如果数据库中是占位内容）
 * 2. 后续访问时，从数据库加载已编辑的内容替换静态内容
 */
(function() {
  function getSlug() {
    const path = window.location.pathname;
    let slug = path.replace(/^\//, '').replace(/\.html$/, '');
    if (slug === '' || slug === '/' || slug === 'index') slug = 'index';
    slug = slug.replace(/\/$/, '');
    if (slug.endsWith('/index')) slug = slug.slice(0, -6);
    return slug;
  }

  function findContentContainer() {
    let el = document.querySelector('.content-body');
    if (el) return el;
    el = document.querySelector('.intro-text');
    if (el) return el;
    el = document.querySelector('.content-card');
    if (el) return el;
    el = document.querySelector('main');
    return el;
  }

  // 获取页面标题
  function getPageTitle() {
    // 从内容卡片标题获取
    const titleEl = document.querySelector('.content-title');
    if (titleEl) return titleEl.textContent.trim();
    // 从面包屑获取
    const breadcrumbCurrent = document.querySelector('.breadcrumb .current');
    if (breadcrumbCurrent) return breadcrumbCurrent.textContent.trim();
    // 从h2/h3获取
    const h2 = document.querySelector('main h2');
    if (h2) return h2.textContent.trim();
    return document.title;
  }

  // 获取页面所属栏目
  function getPageSection() {
    const activeNav = document.querySelector('.main-nav a.active');
    if (activeNav) return activeNav.textContent.trim();
    return '';
  }

  function isPlaceholderContent(content) {
    if (!content || !content.trim()) return true;
    if (content.includes('请编辑此页面内容')) return true;
    return false;
  }

  function getApiBase() {
    // Cloudflare Pages 部署时使用相对路径，本地开发时使用 localhost:3001
    if (window.location.hostname === 'localhost' || window.location.hostname === '127.0.0.1') {
      return 'http://localhost:3001';
    }
    return '';
  }

  async function loadContent() {
    const slug = getSlug();
    const apiBase = getApiBase();
    const container = findContentContainer();
    if (!container) return;

    // 保存当前静态内容
    const staticContent = container.innerHTML;

    try {
      const res = await fetch(apiBase + '/api/pages/' + encodeURIComponent(slug));
      if (!res.ok) return;

      const result = await res.json();
      if (!result.success || !result.data) return;

      const dbContent = result.data.content;

      if (isPlaceholderContent(dbContent)) {
        // 数据库中是占位内容，将静态内容同步到数据库
        await syncStaticContent(slug, apiBase, result.data, staticContent);
      } else {
        // 数据库中有真实内容，替换静态内容
        container.innerHTML = dbContent;
        console.log('[动态加载] 已从API加载页面内容:', slug);
        document.dispatchEvent(new CustomEvent('contentLoaded', { detail: { slug, content: dbContent } }));
      }
    } catch (err) {
      console.log('[动态加载] 无法连接API，使用静态内容');
    }
  }

  // 将静态内容同步到数据库
  async function syncStaticContent(slug, apiBase, pageData, staticContent) {
    if (!staticContent || staticContent.trim().length < 20) return;

    const title = pageData.title || getPageTitle();
    const section = pageData.section || getPageSection();
    const apiSlug = slug.replace(/\//g, '__');

    try {
      const res = await fetch(apiBase + '/api/pages/' + apiSlug, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ title, section, content: staticContent })
      });
      const result = await res.json();
      if (result.success) {
        console.log('[动态加载] 已将静态内容同步到数据库:', slug);
      }
    } catch (err) {
      console.log('[动态加载] 同步内容到数据库失败');
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', loadContent);
  } else {
    loadContent();
  }
})();
