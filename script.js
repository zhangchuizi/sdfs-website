// 页面交互脚本
document.addEventListener('DOMContentLoaded', function() {
  // 平滑滚动到锚点
  document.querySelectorAll('a[href^="#"]').forEach(function(anchor) {
    anchor.addEventListener('click', function(e) {
      e.preventDefault();
      var target = document.querySelector(this.getAttribute('href'));
      if (target) {
        target.scrollIntoView({ behavior: 'smooth' });
      }
    });
  });

  // 导航栏滚动效果
  var mainNav = document.querySelector('.main-nav');
  var lastScroll = 0;

  window.addEventListener('scroll', function() {
    var currentScroll = window.pageYOffset;

    if (currentScroll > 100) {
      mainNav.style.boxShadow = '0 4px 20px rgba(0,0,0,0.1)';
    } else {
      mainNav.style.boxShadow = '0 1px 3px rgba(0,0,0,0.06), 0 1px 2px rgba(0,0,0,0.04)';
    }

    lastScroll = currentScroll;
  });

  // 时间线项目动画 - Intersection Observer
  var observerOptions = {
    threshold: 0.2,
    rootMargin: '0px 0px -50px 0px'
  };

  var observer = new IntersectionObserver(function(entries) {
    entries.forEach(function(entry) {
      if (entry.isIntersecting) {
        entry.target.style.opacity = '1';
        entry.target.style.transform = 'translateY(0)';
        observer.unobserve(entry.target);
      }
    });
  }, observerOptions);

  document.querySelectorAll('.timeline-item, .stat-card, .achievement-item').forEach(function(el) {
    observer.observe(el);
  });
});
