-- Cloudflare D1 数据库初始化脚本

-- 页面表
CREATE TABLE IF NOT EXISTS pages (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  slug TEXT UNIQUE NOT NULL,
  title TEXT NOT NULL,
  section TEXT,
  content TEXT,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 媒体文件表
CREATE TABLE IF NOT EXISTS media (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  filename TEXT NOT NULL,
  original_name TEXT NOT NULL,
  mimetype TEXT NOT NULL,
  size INTEGER NOT NULL,
  path TEXT NOT NULL,
  uploaded_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 站点配置表
CREATE TABLE IF NOT EXISTS site_config (
  key TEXT PRIMARY KEY,
  value TEXT
);

-- 种子数据：站点配置
INSERT INTO site_config (key, value) VALUES ('site_title', '中高本"三阶递进、四维融通"课程体系山东范式的创新与实践');
INSERT INTO site_config (key, value) VALUES ('site_subtitle', '构建现代职业教育体系 · 服务国家重大发展战略');
INSERT INTO site_config (key, value) VALUES ('site_keywords', '中高本,三阶递进,四维融通,课程体系,山东范式,职业教育');
INSERT INTO site_config (key, value) VALUES ('site_description', '中高本三阶递进、四维融通课程体系山东范式的创新与实践——服务山东省新旧动能转换，推动现代职业教育体系建设');

-- 种子数据：初始页面
INSERT INTO pages (slug, title, section, content) VALUES ('index', '首页', '首页', '<h2>欢迎访问</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('sbs/cgjj', '成果简介', '申报书', '<h2>成果简介</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('sbs/cxd', '创新点', '申报书', '<h2>创新点</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('sbs/wtyfa', '问题与方案', '申报书', '<h2>问题与方案</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('sbs/yyxg', '应用效果', '申报书', '<h2>应用效果</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('zjbg/cgbjywt', '成果背景与问题', '总结报告', '<h2>成果背景与问题</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('zjbg/cxytd', '创新与特点', '总结报告', '<h2>创新与特点</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('zjbg/yytgxg', '应用推广效果', '总结报告', '<h2>应用推广效果</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('zjbg/zyzfyjy', '主要做法与经验', '总结报告', '<h2>主要做法与经验</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('yyxg/cgtgyyzyzm', '成果推广应用重要证明', '应用效果', '<h2>成果推广应用重要证明</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('yyxg/gwyyyzm', '国务院应用证明', '应用效果', '<h2>国务院应用证明</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('yyxg/jytyyzm', '教育厅应用证明', '应用效果', '<h2>教育厅应用证明</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('yyxg/tgctdzcwj', '推广出台的政策文件', '应用效果', '<h2>推广出台的政策文件</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('yyxg/yydw', '应用单位', '应用效果', '<h2>应用单位</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('yyxg/mtbd', '媒体报道', '应用效果', '<h2>媒体报道</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('hjzm/zyhj', '主要获奖', '获奖证明', '<h2>主要获奖</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('hjzm/qthj', '其他获奖', '获奖证明', '<h2>其他获奖</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('qtcl/cgjds', '成果鉴定书', '其他材料', '<h2>成果鉴定书</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('qtcl/hzxy', '合作协议', '其他材料', '<h2>合作协议</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('qtcl/cgytkt', '成果依托课题', '其他材料', '<h2>成果依托课题</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('qtcl/zyjkcjscg', '专业及课程建设成果', '其他材料', '<h2>专业及课程建设成果</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('qtcl/xgjcjzz', '相关教材及著作', '其他材料', '<h2>相关教材及著作</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('qtcl/jxyjlw', '教学研究论文', '其他材料', '<h2>教学研究论文</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('qtcl/cgyjxgbg', '成果研究相关报告', '其他材料', '<h2>成果研究相关报告</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('qtcl/shjsfw', '社会技术服务', '其他材料', '<h2>社会技术服务</h2><p>请编辑此页面内容</p>');
INSERT INTO pages (slug, title, section, content) VALUES ('qtcl/zyrcpyfa', '专业人才培养方案', '其他材料', '<h2>专业人才培养方案</h2><p>请编辑此页面内容</p>');
