-- ----------------------------
-- Table structure for xyz_content
-- ----------------------------
DROP TABLE IF EXISTS xyz_content;
CREATE TABLE xyz_content (
                             id BIGSERIAL PRIMARY KEY,
                             category_id BIGINT NOT NULL,
                             title VARCHAR(200) DEFAULT NULL,
                             sub_title VARCHAR(100) DEFAULT NULL,
                             title_desc VARCHAR(500) DEFAULT NULL,
                             url VARCHAR(500) DEFAULT NULL,
                             pic VARCHAR(300) DEFAULT NULL,
                             pic2 VARCHAR(300) DEFAULT NULL,
                             content TEXT DEFAULT NULL,
                             created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                             updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                             sort INT DEFAULT 0
);

COMMENT ON TABLE xyz_content IS '主页中所显示的广告内容';
COMMENT ON COLUMN xyz_content.id IS '主键 广告位具体内容';
COMMENT ON COLUMN xyz_content.category_id IS '内容类目ID';
COMMENT ON COLUMN xyz_content.title IS '内容标题';
COMMENT ON COLUMN xyz_content.sub_title IS '子标题';
COMMENT ON COLUMN xyz_content.title_desc IS '标题描述';
COMMENT ON COLUMN xyz_content.url IS '链接,点击跳转的连接';
COMMENT ON COLUMN xyz_content.pic IS '图片绝对路径';
COMMENT ON COLUMN xyz_content.pic2 IS '图片，可以做图片备份或者手机端显示的图片';
COMMENT ON COLUMN xyz_content.content IS '内容';
COMMENT ON COLUMN xyz_content.created IS '添加时间';
COMMENT ON COLUMN xyz_content.updated IS '更新时间';
COMMENT ON COLUMN xyz_content.sort IS '0为默认 随便排序  随后按照数字的大小排序';

CREATE INDEX idx_category_id ON xyz_content (category_id);
CREATE INDEX idx_updated ON xyz_content (updated);


-- ----------------------------
-- Table structure for xyz_content_cat
-- ----------------------------
DROP TABLE IF EXISTS xyz_content_cat;
CREATE TABLE xyz_content_cat (
                                 id BIGSERIAL PRIMARY KEY,
                                 parent_id BIGINT NOT NULL DEFAULT 0,
                                 name VARCHAR(50) NOT NULL,
                                 state INT DEFAULT 1,
                                 sort_order INT DEFAULT 0,
                                 is_parent INT DEFAULT 0,
                                 created TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                 updated TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE xyz_content_cat IS '内容分类 主页所显示内容的管理';
COMMENT ON COLUMN xyz_content_cat.id IS '主键 类目ID';
COMMENT ON COLUMN xyz_content_cat.parent_id IS '父类目ID=0时，代表的是一级的类目';
COMMENT ON COLUMN xyz_content_cat.name IS '广告位的名称 比如首页打广告位轮播图';
COMMENT ON COLUMN xyz_content_cat.state IS '状态。可选值:1(正常),2(删除)';
COMMENT ON COLUMN xyz_content_cat.sort_order IS '排列序号，表示同级类目的展现次序，如数值相等则按名称次序排列。取值范围:大于零的整数';
COMMENT ON COLUMN xyz_content_cat.is_parent IS '该类目是否为父类目，1为true，0为false';
COMMENT ON COLUMN xyz_content_cat.created IS '创建时间';
COMMENT ON COLUMN xyz_content_cat.updated IS '更新时间';

CREATE INDEX idx_parent_id_state ON xyz_content_cat (parent_id, state);
CREATE INDEX idx_sort_order ON xyz_content_cat (sort_order);


-- ----------------------------
-- Table structure for xyz_exchange
-- ----------------------------
DROP TABLE IF EXISTS xyz_exchange;
CREATE TABLE xyz_exchange (
                              id BIGSERIAL PRIMARY KEY,
                              item_Id BIGINT NOT NULL,
                              user_Id BIGINT NOT NULL,
                              name VARCHAR(255) NOT NULL,
                              contact_way INT NOT NULL,
                              contact_info VARCHAR(255) NOT NULL,
                              "create" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE xyz_exchange IS 'Exchange information';
COMMENT ON COLUMN xyz_exchange.id IS 'Primary key';
COMMENT ON COLUMN xyz_exchange.item_Id IS 'Item ID';
COMMENT ON COLUMN xyz_exchange.user_Id IS 'User ID';
COMMENT ON COLUMN xyz_exchange.name IS 'Name';
COMMENT ON COLUMN xyz_exchange.contact_way IS '1手机 2QQ 3微信';
COMMENT ON COLUMN xyz_exchange.contact_info IS 'Contact information';
COMMENT ON COLUMN xyz_exchange.create IS 'Creation time';


-- ----------------------------
-- Table structure for xyz_favorite
-- ----------------------------
DROP TABLE IF EXISTS xyz_favorite;
CREATE TABLE xyz_favorite (
                              id BIGSERIAL PRIMARY KEY,
                              user_id BIGINT NOT NULL,
                              item_id BIGINT NOT NULL,
                              favorite BIGINT DEFAULT 0,
                              created TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE xyz_favorite IS 'Favorite items';
COMMENT ON COLUMN xyz_favorite.id IS 'Primary key';
COMMENT ON COLUMN xyz_favorite.user_id IS 'User ID';
COMMENT ON COLUMN xyz_favorite.item_id IS 'Item ID';
COMMENT ON COLUMN xyz_favorite.favorite IS '0喜欢 1不喜欢';
COMMENT ON COLUMN xyz_favorite.created IS 'Creation time';


-- ----------------------------
-- Table structure for xyz_item
-- ----------------------------
DROP TABLE IF EXISTS xyz_item;
CREATE TABLE xyz_item (
                          id BIGSERIAL PRIMARY KEY,
                          title VARCHAR(200) NOT NULL,
                          oldprice BIGINT DEFAULT NULL,
                          price BIGINT NOT NULL,
                          sell_point VARCHAR(500) DEFAULT NULL,
                          photo VARCHAR(250) DEFAULT NULL,
                          num INT DEFAULT 1,
                          image VARCHAR(500) DEFAULT NULL,
                          cid BIGINT DEFAULT 1,
                          state INT NOT NULL DEFAULT 1,
                          created TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                          updated TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                          is_bargain INT DEFAULT 0,
                          assay INT DEFAULT 0,
                          location VARCHAR(100) DEFAULT NULL,
                          contact_way INT DEFAULT NULL,
                          contact_info VARCHAR(200) NOT NULL,
                          dealway INT DEFAULT 0,
                          uid BIGINT DEFAULT 1,
                          nick VARCHAR(255) DEFAULT NULL
);

COMMENT ON TABLE xyz_item IS '暂定二手市场的商品表';
COMMENT ON COLUMN xyz_item.id IS '主键 不自增 设置';
COMMENT ON COLUMN xyz_item.title IS '标题，题目';
COMMENT ON COLUMN xyz_item.oldprice IS '原价';
COMMENT ON COLUMN xyz_item.price IS '商品价格，单位为：分';
COMMENT ON COLUMN xyz_item.sell_point IS '商品买点';
COMMENT ON COLUMN xyz_item.photo IS '封面';
COMMENT ON COLUMN xyz_item.num IS '商品数量，默认为1';
COMMENT ON COLUMN xyz_item.image IS '图片地址用，分割';
COMMENT ON COLUMN xyz_item.cid IS '所属类目，叶子类目';
COMMENT ON COLUMN xyz_item.state IS '商品状态，1-正常，2-下架，3-删除';
COMMENT ON COLUMN xyz_item.created IS '添加时间';
COMMENT ON COLUMN xyz_item.updated IS '更新时间';
COMMENT ON COLUMN xyz_item.is_bargain IS '是否可以讲价 0不可以  1可以';
COMMENT ON COLUMN xyz_item.assay IS '商品成色，物品成色分为1~10个等级代表二手物品的新旧程度。其中1~3代表商品已经无法正常使用，4~6代表商品部分功能无法使用，7~9代表商品功能正常，10代表该商品为全新';
COMMENT ON COLUMN xyz_item.location IS '所在地信息 安阳工学院十里铺公寓';
COMMENT ON COLUMN xyz_item.contact_way IS '联系方式 1 手机 2QQ 3 微信';
COMMENT ON COLUMN xyz_item.contact_info IS '联系方式 默认为改用户的联系方式';
COMMENT ON COLUMN xyz_item.dealway IS '交易方式 0私自联系交易';
COMMENT ON COLUMN xyz_item.uid IS '发布用户的id 1默认位官方用户';
COMMENT ON COLUMN xyz_item.nick IS '昵称';

CREATE INDEX idx_cid ON xyz_item (cid);
CREATE INDEX idx_state ON xyz_item (state);
CREATE INDEX idx_updated ON xyz_item (updated);


-- ----------------------------
-- Table structure for xyz_item_cat
-- ----------------------------
DROP TABLE IF EXISTS xyz_item_cat;
CREATE TABLE xyz_item_cat (
                              id BIGSERIAL PRIMARY KEY,
                              parent_id BIGINT NOT NULL DEFAULT 0,
                              name VARCHAR(50) DEFAULT NULL,
                              state INT DEFAULT 1,
                              sort_order INT DEFAULT 0,
                              is_parent INT DEFAULT 0,
                              created TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                              updated TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE xyz_item_cat IS '二手市场的商品分类表';
COMMENT ON COLUMN xyz_item_cat.id IS '主键，类目ID';
COMMENT ON COLUMN xyz_item_cat.parent_id IS '父类目ID=0时，代表的是一级的类目，默认0';
COMMENT ON COLUMN xyz_item_cat.name IS '类目名称';
COMMENT ON COLUMN xyz_item_cat.state IS '状态。可选值:1(正常),0(删除)';
COMMENT ON COLUMN xyz_item_cat.sort_order IS '排列序号，表示同级类目的展现次序，如数值相等则按名称次序排列。取值范围:大于零的整数，默认为0';
COMMENT ON COLUMN xyz_item_cat.is_parent IS '该类目是否为父类目，1为true，0为false';
COMMENT ON COLUMN xyz_item_cat.created IS '创建时间';
COMMENT ON COLUMN xyz_item_cat.updated IS '更新时间';

CREATE INDEX idx_parent_id_state ON xyz_item_cat (parent_id, state);
CREATE INDEX idx_sort_order ON xyz_item_cat (sort_order);


-- ----------------------------
-- Table structure for xyz_manager_content
-- ----------------------------
DROP TABLE IF EXISTS xyz_manager_content;
CREATE TABLE xyz_manager_content (
                                     id SERIAL PRIMARY KEY,
                                     uid INT NOT NULL,
                                     title VARCHAR(50) NOT NULL,
                                     content TEXT DEFAULT NULL,
                                     is_top INT DEFAULT 0,
                                     created TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                     updated TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE xyz_manager_content IS '后台文章内容';
COMMENT ON COLUMN xyz_manager_content.id IS '主键';
COMMENT ON COLUMN xyz_manager_content.uid IS '用户';
COMMENT ON COLUMN xyz_manager_content.title IS '标题';
COMMENT ON COLUMN xyz_manager_content.content IS '文章内容';
COMMENT ON COLUMN xyz_manager_content.is_top IS '默认0为不置顶 置顶的根据数值大小排序 同一数字的根据时间后的在上面';
COMMENT ON COLUMN xyz_manager_content.created IS '创建时间';
COMMENT ON COLUMN xyz_manager_content.updated IS '更新时间';


-- ----------------------------
-- Table structure for xyz_manager_message
-- ----------------------------
DROP TABLE IF EXISTS xyz_manager_message;
CREATE TABLE xyz_manager_message (
                                     id SERIAL PRIMARY KEY,
                                     uid INT NOT NULL,
                                     nick VARCHAR(50) NOT NULL DEFAULT '一位神秘人',
                                     message VARCHAR(200) NOT NULL DEFAULT '空',
                                     created TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE xyz_manager_message IS '后台管理的留言板';
COMMENT ON COLUMN xyz_manager_message.id IS '主键';
COMMENT ON COLUMN xyz_manager_message.uid IS '用户id';
COMMENT ON COLUMN xyz_manager_message.nick IS '昵称';
COMMENT ON COLUMN xyz_manager_message.message IS '留言内容 200以内 应该更少才对';
COMMENT ON COLUMN xyz_manager_message.created IS '创建时间';


-- ----------------------------
-- Table structure for xyz_manager_tag
-- ----------------------------
DROP TABLE IF EXISTS xyz_manager_tag;
CREATE TABLE xyz_manager_tag (
                                 id SERIAL PRIMARY KEY,
                                 content VARCHAR(50) NOT NULL DEFAULT '空',
                                 created TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE xyz_manager_tag IS '标签表';
COMMENT ON COLUMN xyz_manager_tag.id IS '主键';
COMMENT ON COLUMN xyz_manager_tag.content IS '标签内容';
COMMENT ON COLUMN xyz_manager_tag.created IS '创建时间';


-- ----------------------------
-- Table structure for xyz_manager_total
-- ----------------------------
DROP TABLE IF EXISTS xyz_manager_total;
CREATE TABLE xyz_manager_total (
                                   recordDateId VARCHAR(20) PRIMARY KEY,
                                   user_login INT DEFAULT 0,
                                   user_register INT DEFAULT 0,
                                   user_visit INT DEFAULT 0,
                                   manager_push_content INT DEFAULT 0,
                                   created TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE xyz_manager_total IS '用于统计站内信息';
COMMENT ON COLUMN xyz_manager_total.recordDateId IS '用 xxxx-xx-xx 日期作为主键 来统计访客等各种信息';
COMMENT ON COLUMN xyz_manager_total.user_login IS '会员登录的次数 当日统计';
COMMENT ON COLUMN xyz_manager_total.user_register IS '用户注册数量 当日统计';
COMMENT ON COLUMN xyz_manager_total.user_visit IS '用户浏览统计';
COMMENT ON COLUMN xyz_manager_total.manager_push_content IS '后台发帖统计';
COMMENT ON COLUMN xyz_manager_total.created IS '创建时间';


-- ----------------------------
-- Table structure for xyz_message
-- ----------------------------
DROP TABLE IF EXISTS xyz_message;
CREATE TABLE xyz_message (
                             id BIGSERIAL PRIMARY KEY,
                             user_id BIGINT NOT NULL,
                             item_id BIGINT NOT NULL,
                             msg VARCHAR(500) NOT NULL,
                             created TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                             name VARCHAR(255) NOT NULL
);

COMMENT ON TABLE xyz_message IS '消息表';
COMMENT ON COLUMN xyz_message.id IS '主键';
COMMENT ON COLUMN xyz_message.user_id IS '用户ID';
COMMENT ON COLUMN xyz_message.item_id IS '商品ID';
COMMENT ON COLUMN xyz_message.msg IS '消息内容';
COMMENT ON COLUMN xyz_message.created IS '创建时间';
COMMENT ON COLUMN xyz_message.name IS '名称';


-- ----------------------------
-- Table structure for xyz_need
-- ----------------------------
DROP TABLE IF EXISTS xyz_need;
CREATE TABLE xyz_need (
                          id BIGSERIAL PRIMARY KEY,
                          title VARCHAR(255) DEFAULT NULL,
                          xyz_desc VARCHAR(1000) DEFAULT NULL,
                          phone VARCHAR(20) NOT NULL,
                          nick VARCHAR(50) NOT NULL,
                          price VARCHAR(50) DEFAULT NULL,
                          xyz_type INT NOT NULL,
                          jz_type INT DEFAULT NULL,
                          jz_num INT DEFAULT NULL,
                          jz_zhusu INT DEFAULT 0,
                          jz_price_type INT DEFAULT NULL,
                          status INT NOT NULL DEFAULT 0,
                          user_id BIGINT DEFAULT NULL
);

COMMENT ON TABLE xyz_need IS '需求表';
COMMENT ON COLUMN xyz_need.id IS '主键';
COMMENT ON COLUMN xyz_need.title IS '标题';
COMMENT ON COLUMN xyz_need.xyz_desc IS '需求介绍 描述';
COMMENT ON COLUMN xyz_need.phone IS '联系电话';
COMMENT ON COLUMN xyz_need.nick IS '昵称';
COMMENT ON COLUMN xyz_need.price IS '价格';
COMMENT ON COLUMN xyz_need.xyz_type IS '1担任需求 2学生兼职 3众包需求';
COMMENT ON COLUMN xyz_need.jz_type IS '1 临时工 2短期临时工作 3 寒假作业';
COMMENT ON COLUMN xyz_need.jz_num IS '兼职人数';
COMMENT ON COLUMN xyz_need.jz_zhusu IS '0 不提供 1提供餐饮 2提供住宿 3提供食宿';
COMMENT ON COLUMN xyz_need.jz_price_type IS '0 按日结算 1周 2月 3工作时长 4工作完成后';
COMMENT ON COLUMN xyz_need.status IS '0 刚发布 未完成 1取消发布 2完成';
COMMENT ON COLUMN xyz_need.user_id IS '用户id';


-- ----------------------------
-- Table structure for xyz_need_fav
-- ----------------------------
DROP TABLE IF EXISTS xyz_need_fav;
CREATE TABLE xyz_need_fav (
                              id BIGSERIAL PRIMARY KEY,
                              user_id BIGINT NOT NULL,
                              need_id BIGINT NOT NULL,
                              need_type INT NOT NULL DEFAULT 0
);

COMMENT ON TABLE xyz_need_fav IS '需求收藏表';
COMMENT ON COLUMN xyz_need_fav.id IS '主键';
COMMENT ON COLUMN xyz_need_fav.user_id IS '用户ID';
COMMENT ON COLUMN xyz_need_fav.need_id IS '需求ID';
COMMENT ON COLUMN xyz_need_fav.need_type IS '0 收藏 1 接受需求';


-- ----------------------------
-- Table structure for xyz_user
-- ----------------------------
DROP TABLE IF EXISTS xyz_user;
CREATE TABLE xyz_user (
                          id BIGSERIAL PRIMARY KEY,
                          username VARCHAR(50) NOT NULL,
                          password VARCHAR(32) NOT NULL,
                          phone VARCHAR(20) DEFAULT NULL,
                          email VARCHAR(50) DEFAULT NULL,
                          created TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                          updated TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                          birthday TIMESTAMP DEFAULT NULL,
                          nickname VARCHAR(100) DEFAULT NULL,
                          icon VARCHAR(200) DEFAULT NULL,
                          sex INT DEFAULT 3,
                          re_name VARCHAR(50) DEFAULT NULL,
                          re_school VARCHAR(100) DEFAULT NULL,
                          re_idcard VARCHAR(50) DEFAULT NULL,
                          state INT DEFAULT 0,
                          last_login_date TIMESTAMP DEFAULT NULL,
                          last_login_ip TIMESTAMP DEFAULT NULL,
                          is_del INT DEFAULT 0,
                          is_email_confirmed INT DEFAULT 0,
                          is_phone_confirmed INT DEFAULT 0,
                          mac CHAR(64) DEFAULT NULL,
                          source INT DEFAULT 0
);

COMMENT ON TABLE xyz_user IS '用户信息表';
COMMENT ON COLUMN xyz_user.id IS '主键';
COMMENT ON COLUMN xyz_user.username IS '用户名';
COMMENT ON COLUMN xyz_user.password IS '密码，加密存储';
COMMENT ON COLUMN xyz_user.phone IS '注册手机号';
COMMENT ON COLUMN xyz_user.email IS '邮箱地址';
COMMENT ON COLUMN xyz_user.created IS '创建时间';
COMMENT ON COLUMN xyz_user.updated IS '更新时间';
COMMENT ON COLUMN xyz_user.birthday IS '生日';
COMMENT ON COLUMN xyz_user.nickname IS '姓名，昵称（例如QQ名称）';
COMMENT ON COLUMN xyz_user.icon IS '头像图片地址';
COMMENT ON COLUMN xyz_user.sex IS '性别, 1:男，2:女，3：保密';
COMMENT ON COLUMN xyz_user.re_name IS '真实名称';
COMMENT ON COLUMN xyz_user.re_school IS '所属校园';
COMMENT ON COLUMN xyz_user.re_idcard IS '身份证';
COMMENT ON COLUMN xyz_user.state IS '用户状态，0:正常，1:冻结';
COMMENT ON COLUMN xyz_user.last_login_date IS '最后登录时间';
COMMENT ON COLUMN xyz_user.last_login_ip IS '最后登录ip';
COMMENT ON COLUMN xyz_user.is_del IS '是否删除0正常1删除';
COMMENT ON COLUMN xyz_user.is_email_confirmed IS '是否绑定邮箱1绑定0未绑定';
COMMENT ON COLUMN xyz_user.is_phone_confirmed IS '是否绑定手机1绑定0未绑定';
COMMENT ON COLUMN xyz_user.mac IS 'mac地址';
COMMENT ON COLUMN xyz_user.source IS '1:WEB,2:IOS,3:ANDROID,4:WIFI,5:管理系统, 0:未知';

CREATE UNIQUE INDEX idx_username ON xyz_user (username);
CREATE UNIQUE INDEX idx_phone ON xyz_user (phone);
CREATE UNIQUE INDEX idx_email ON xyz_user (email);


-- ----------------------------
-- Table structure for xyz_manager_user
-- ----------------------------
DROP TABLE IF EXISTS xyz_manager_user;
CREATE TABLE xyz_manager_user (
                                  id SERIAL PRIMARY KEY,
                                  name VARCHAR(20) NOT NULL DEFAULT ''::VARCHAR,
                                  nick VARCHAR(50) NOT NULL DEFAULT '一位小可爱',
                                  phone VARCHAR(20) DEFAULT NULL,
                                  email VARCHAR(50) DEFAULT NULL,
                                  created TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                  updated TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                  password VARCHAR(32) DEFAULT NULL
);

COMMENT ON TABLE xyz_manager_user IS '后台管理的用户';
COMMENT ON COLUMN xyz_manager_user.id IS '主键';
COMMENT ON COLUMN xyz_manager_user.name IS '用户的真实名称';
COMMENT ON COLUMN xyz_manager_user.nick IS '昵称';
COMMENT ON COLUMN xyz_manager_user.phone IS '电话';
COMMENT ON COLUMN xyz_manager_user.email IS '邮箱';
COMMENT ON COLUMN xyz_manager_user.created IS '创建时间';
COMMENT ON COLUMN xyz_manager_user.updated IS '更新时间';
COMMENT ON COLUMN xyz_manager_user.password IS '密码';