-- ===========================================
-- DATABASE CREATION
-- ===========================================

DROP DATABASE IF EXISTS website_performance_audit;

CREATE DATABASE website_performance_audit;

USE website_performance_audit;

-- ===========================================
-- TABLE : WEBSITE SCORE (LEVEL 1)
-- ===========================================

CREATE TABLE website_score (
    category_id VARCHAR(10) PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    weight DECIMAL(5,2) NOT NULL,
    score DECIMAL(10,2) NOT NULL,
    status VARCHAR(50) NOT NULL
);

-- ===========================================
-- INSERT DATA
-- ===========================================

INSERT INTO website_score
(category_id, category_name, weight, score, status)
VALUES
('C1','Performance',25.00,58.46,'Needs Improvement'),
('C2','Accessibility',25.00,65.39,'Needs Improvement'),
('C3','Best Practices',25.00,70.00,'Good'),
('C4','SEO',25.00,45.00,'Poor'),
('OVR','Overall Score',100.00,59.71,'Needs Improvement');

-- ===========================================
-- VIEW DATA
-- ===========================================

SELECT * FROM website_score;

-- ===========================================
-- TABLE : SUB FACTOR (LEVEL 2)
-- ===========================================
-- ==========================
-- Performance
-- ==========================
CREATE TABLE performance_subfactor (

    subfactor_id VARCHAR(10) PRIMARY KEY,
    category_id VARCHAR(10) NOT NULL,
    subfactor_name VARCHAR(100) NOT NULL,
    weight DECIMAL(5,2),
    score DECIMAL(10,2),

    FOREIGN KEY(category_id)
    REFERENCES website_score(category_id)

);

INSERT INTO performance_subfactor
VALUES
('P1','C1','Largest Contentful Paint',25,90.03),
('P2','C1','Total Blocking Time',30,58.08),
('P3','C1','Cumulative Layout Shift',25,60.00),
('P4','C1','First Contentful Paint',10,35.27),
('P5','C1','Speed Index',10,100.00);


-- ==========================
-- Accessibility
-- ==========================
CREATE TABLE accessibility_subfactor (

    subfactor_id VARCHAR(10) PRIMARY KEY,
    category_id VARCHAR(10) NOT NULL,
    subfactor_name VARCHAR(100) NOT NULL,
    weight DECIMAL(5,2),
    score DECIMAL(10,2),

    FOREIGN KEY(category_id)
    REFERENCES website_score(category_id)

);

INSERT INTO accessibility_subfactor
VALUES
('A1','C2','Color Contrast',20,84.44),
('A2','C2','Image Alt Text',20,70),
('A3','C2','Form Labels',15,80),
('A4','C2','Keyboard Navigation',15,90),
('A5','C2','ARIA Attributes',15,60),
('A6','C2','Heading Structure',15,90);

-- ==========================
-- Best Practices
-- ==========================

CREATE TABLE best_practices_subfactor (

    subfactor_id VARCHAR(10) PRIMARY KEY,
    category_id VARCHAR(10) NOT NULL,
    subfactor_name VARCHAR(100) NOT NULL,
    weight DECIMAL(5,2),
    score DECIMAL(10,2),

    FOREIGN KEY(category_id)
    REFERENCES website_score(category_id)

);

INSERT INTO best_practices_subfactor
VALUES
('B1','C3','HTTPS Security',25,80),
('B2','C3','JavaScript Errors',20,70),
('B3','C3','Console Errors',15,70),
('B4','C3','Deprecated APIs',15,90),
('B5','C3','Third-Party Libraries',15,80),
('B6','C3','Image Optimization',10,50);

-- ==========================
-- SEO
-- ==========================
CREATE TABLE seo_subfactor (

    subfactor_id VARCHAR(10) PRIMARY KEY,
    category_id VARCHAR(10) NOT NULL,
    subfactor_name VARCHAR(100) NOT NULL,
    weight DECIMAL(5,2),
    score DECIMAL(10,2),

    FOREIGN KEY(category_id)
    REFERENCES website_score(category_id)

);

INSERT INTO seo_subfactor
VALUES
('S1','C4','Meta Title',25,100),
('S2','C4','Meta Description',20,100),
('S3','C4','Heading Structure',20,0),
('S4','C4','Robots.txt',15,0),
('S5','C4','Sitemap.xml',10,0),
('S6','C4','Mobile Friendliness',10,0);


-- ===========================================
-- TABLE : Detailed Diagnostic Factors (LEVEL 3)
-- ===========================================

-- =========================================================
-- TABLE 1 : LCP_Details
-- =========================================================

CREATE TABLE lcp_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value DECIMAL(10,2),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY (subfactor_id)
    REFERENCES performance_subfactor(subfactor_id)

);

INSERT INTO lcp_details VALUES
('P1F1','P1','Time to First Byte',274,'ms','Lower',200,72.99,'< 200 ms','OK'),
('P1F2','P1','HTML Download',162,'ms','Lower',300,100,'< 300 ms','OK'),
('P1F3','P1','CSS Blocking Time',206,'ms','Lower',200,97.09,'< 200 ms','OK'),
('P1F4','P1','Largest Image Download',298,'ms','Lower',500,100,'< 500 ms','OK'),
('P1F5','P1','Largest Element Render',141,'ms','Lower',300,100,'< 300 ms','OK'),
('P1F6','P1','Font Loading Time',80,'ms','Lower',100,100,'< 100 ms','OK');


-- =========================================================
-- TABLE 2 : TBT_Details
-- =========================================================

CREATE TABLE tbt_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100),
    value DECIMAL(10,2),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES performance_subfactor(subfactor_id)

);

INSERT INTO tbt_details VALUES
('P2F1','P2','JavaScript Execution',208,'ms','Lower',200,96.15,'< 200 ms','OK'),
('P2F2','P2','Long Tasks',8,'count','Zero',0,20,'0','Fix'),
('P2F3','P2','Main Thread Blocking',226,'ms','Lower',200,88.50,'< 200 ms','OK'),
('P2F4','P2','Third Party Script',211,'ms','Lower',100,47.39,'< 100 ms','Fix'),
('P2F5','P2','DOM Processing',159,'ms','Lower',100,62.89,'< 100 ms','Fix');

-- =========================================================
-- TABLE 3 : cls_details 
-- =========================================================

CREATE TABLE cls_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100),
    value DECIMAL(10,2),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES performance_subfactor(subfactor_id)

);

INSERT INTO cls_details VALUES
('P3F1','P3','Images Without Dimensions',6,'count','Zero',0,40,'0','Fix'),
('P3F2','P3','Ads Causing Shift',2,'count','Zero',0,80,'0','OK'),
('P3F3','P3','Dynamic Content Shifts',3,'count','Zero',0,70,'0','OK'),
('P3F4','P3','Font Swap Events',4,'count','Zero',0,60,'0','Fix'),
('P3F5','P3','Layout Shift Events',5,'count','Zero',0,50,'0','Fix');


-- =========================================================
-- TABLE 4 : fcp_details
-- =========================================================

CREATE TABLE fcp_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value DECIMAL(10,2),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES performance_subfactor(subfactor_id)

);

INSERT INTO fcp_details VALUES
('P4F1','P4','DNS Lookup',223,'ms','Lower',50,22.42,'< 50 ms','Fix'),
('P4F2','P4','TCP Connection',202,'ms','Lower',100,49.50,'< 100 ms','Fix'),
('P4F3','P4','SSL Handshake',295,'ms','Lower',100,33.90,'< 100 ms','Fix'),
('P4F4','P4','Time to First Byte',236,'ms','Lower',200,84.75,'< 200 ms','OK'),
('P4F5','P4','CSS Blocking',130,'ms','Lower',200,100.00,'< 200 ms','OK'),
('P4F6','P4','First Paint Render',267,'ms','Lower',500,100.00,'< 500 ms','OK');

-- =========================================================
-- TABLE 5 : speed_index_details
-- =========================================================

CREATE TABLE speed_index_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value DECIMAL(10,2),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES performance_subfactor(subfactor_id)

);

INSERT INTO speed_index_details VALUES
('P5F1','P5','Above Fold Image',89,'ms','Lower',800,100.00,'< 800 ms','OK'),
('P5F2','P5','CSS Render Time',119,'ms','Lower',200,100.00,'< 200 ms','OK'),
('P5F3','P5','JavaScript Render',126,'ms','Lower',300,100.00,'< 300 ms','OK'),
('P5F4','P5','DOM Render Time',66,'ms','Lower',200,100.00,'< 200 ms','OK'),
('P5F5','P5','Visual Completion',131,'ms','Lower',2000,100.00,'< 2000 ms','OK');

-- =========================================================
-- TABLE 6 : color_contrast_details
-- =========================================================

CREATE TABLE color_contrast_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value DECIMAL(10,2),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES accessibility_subfactor(subfactor_id)

);

INSERT INTO color_contrast_details VALUES
('A1F1','A1','Contrast Ratio',3.8,'ratio','Higher',4.5,84.44,'>= 4.5:1','OK'),
('A1F2','A1','Low Contrast Text',5,'count','Zero',0,50.00,'0','Fix'),
('A1F3','A1','Low Contrast Buttons',2,'count','Zero',0,80.00,'0','OK'),
('A1F4','A1','Low Contrast Links',3,'count','Zero',0,70.00,'0','OK');


-- =========================================================
-- TABLE 7 : image_alt_text_details
-- =========================================================

CREATE TABLE image_alt_text_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value DECIMAL(10,2),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES accessibility_subfactor(subfactor_id)

);

INSERT INTO image_alt_text_details
VALUES
('A2F1','A2','Missing Alt Text',3,'count','Zero',0,70,'0','OK'),
('A2F2','A2','Empty Alt Attributes',2,'count','Zero',0,80,'0','OK'),
('A2F3','A2','Decorative Images',4,'count','Reference',NULL,NULL,'n/a',NULL),
('A2F4','A2','Total Images Scanned',50,'count','Reference',NULL,NULL,'n/a',NULL);

-- =========================================================
-- TABLE 8 : form_labels_details
-- =========================================================

CREATE TABLE form_labels_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value DECIMAL(10,2),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES accessibility_subfactor(subfactor_id)

);

INSERT INTO form_labels_details
VALUES
('A3F1','A3','Missing Labels',2,'count','Zero',0,80,'0','OK'),
('A3F2','A3','Placeholder-Only Fields',4,'count','Zero',0,60,'0','Fix'),
('A3F3','A3','Required Fields',8,'count','Reference',NULL,NULL,'n/a',NULL),
('A3F4','A3','Total Inputs Scanned',18,'count','Reference',NULL,NULL,'n/a',NULL);

-- =========================================================
-- TABLE 9 : keyboard_navigation_details
-- =========================================================

CREATE TABLE keyboard_navigation_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value DECIMAL(10,2),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES accessibility_subfactor(subfactor_id)

);

INSERT INTO keyboard_navigation_details
VALUES
('A4F1','A4','Keyboard Traps',1,'count','Zero',0,90,'0','OK'),
('A4F2','A4','Missing Focus Indicators',3,'count','Zero',0,70,'0','OK'),
('A4F3','A4','Tab Order Errors',2,'count','Zero',0,80,'0','OK'),
('A4F4','A4','Focusable Elements',82,'count','Reference',NULL,NULL,'n/a',NULL);

-- =========================================================
-- TABLE 10 : aria_attributes_details
-- =========================================================

CREATE TABLE aria_attributes_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value VARCHAR(20),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY (subfactor_id)
    REFERENCES accessibility_subfactor(subfactor_id)

);

INSERT INTO aria_attributes_details
VALUES
('A5F1','A5','Missing ARIA Labels','4','count','Zero',0,60,'0','Fix'),
('A5F2','A5','Invalid ARIA Roles','2','count','Zero',0,80,'0','OK'),
('A5F3','A5','Missing Descriptions','3','count','Zero',0,70,'0','OK'),
('A5F4','A5','Landmark Errors','1','count','Zero',0,90,'0','OK');

-- =========================================================
-- TABLE 11 : heading_structure_details
-- =========================================================

CREATE TABLE heading_structure_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value VARCHAR(20),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY (subfactor_id)
    REFERENCES accessibility_subfactor(subfactor_id)

);

INSERT INTO heading_structure_details
VALUES
('A6F1','A6','Missing Headings','1','count','Zero',0,90,'0','OK'),
('A6F2','A6','Incorrect Heading Order','2','count','Zero',0,80,'0','OK'),
('A6F3','A6','H1 Count','1','count','Reference',NULL,NULL,'n/a',NULL),
('A6F4','A6','H2 Count','8','count','Reference',NULL,NULL,'n/a',NULL);

-- =========================================================
-- TABLE 12 : https_security_details
-- =========================================================

CREATE TABLE https_security_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value VARCHAR(20),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(50),
    flag VARCHAR(20),

    FOREIGN KEY (subfactor_id)
    REFERENCES best_practices_subfactor(subfactor_id)

);

INSERT INTO https_security_details
VALUES
('B1F1','B1','Mixed Content Warnings','2','count','Zero',0,80,'0','OK'),
('B1F2','B1','HTTPS Enabled','Yes','bool','Boolean',NULL,100,'Should be Yes','OK'),
('B1F3','B1','SSL Certificate Valid','Yes','bool','Boolean',NULL,100,'Should be Yes','OK'),
('B1F4','B1','Secure Cookies','Yes','bool','Boolean',NULL,100,'Should be Yes','OK');

-- =========================================================
-- TABLE 13 : javascript_errors_details
-- =========================================================

CREATE TABLE javascript_errors_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value VARCHAR(20),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES best_practices_subfactor(subfactor_id)

);

INSERT INTO javascript_errors_details
VALUES
('B2F1','B2','Runtime Errors','3','count','Zero',0,70,'0','OK'),
('B2F2','B2','Syntax Errors','0','count','Zero',0,100,'0','OK'),
('B2F3','B2','Promise Rejections','2','count','Zero',0,80,'0','OK'),
('B2F4','B2','Failed Resource Loads','1','count','Zero',0,90,'0','OK');


-- =========================================================
-- TABLE 14 : console_errors_details
-- =========================================================

CREATE TABLE console_errors_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value VARCHAR(20),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES best_practices_subfactor(subfactor_id)

);

INSERT INTO console_errors_details
VALUES
('B3F1','B3','Console Errors','3','count','Zero',0,70,'0','OK'),
('B3F2','B3','Console Warnings','6','count','Zero',0,40,'0','Fix'),
('B3F3','B3','Failed Network Requests','2','count','Zero',0,80,'0','OK'),
('B3F4','B3','Missing Resources','4','count','Zero',0,60,'0','Fix');


-- =========================================================
-- TABLE 15 : deprecated_apis_details
-- =========================================================
CREATE TABLE deprecated_apis_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value VARCHAR(20),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES best_practices_subfactor(subfactor_id)

);

INSERT INTO deprecated_apis_details
VALUES
('B4F1','B4','Deprecated JS APIs','1','count','Zero',0,90,'0','OK'),
('B4F2','B4','Deprecated HTML Tags','0','count','Zero',0,100,'0','OK'),
('B4F3','B4','Deprecated CSS Properties','2','count','Zero',0,80,'0','OK'),
('B4F4','B4','Vendor-Prefixed CSS','3','count','Zero',0,70,'0','OK');



-- =========================================================
-- TABLE 16 : third_party_libraries_details
-- =========================================================

CREATE TABLE third_party_libraries_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value VARCHAR(20),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES best_practices_subfactor(subfactor_id)

);

INSERT INTO third_party_libraries_details
VALUES
('B5F1','B5','Outdated Libraries','2','count','Zero',0,80,'0','OK'),
('B5F2','B5','Vulnerable Libraries','1','count','Zero',0,90,'0','OK'),
('B5F3','B5','Total Libraries Detected','12','count','Reference',NULL,NULL,'n/a',NULL),
('B5F4','B5','CDN-Hosted Libraries','8','count','Reference',NULL,NULL,'n/a',NULL);


-- =========================================================
-- TABLE 17 : image_optimization_details
-- =========================================================

CREATE TABLE image_optimization_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value VARCHAR(20),
    unit VARCHAR(20),
    type VARCHAR(20),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(30),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES best_practices_subfactor(subfactor_id)

);

INSERT INTO image_optimization_details
VALUES
('B6F1','B6','Oversized Images','5','count','Zero',0,50,'0','Fix'),
('B6F2','B6','WebP/AVIF Images','18','count','Reference',NULL,NULL,'n/a',NULL),
('B6F3','B6','Lazy-Loaded Images','12','count','Reference',NULL,NULL,'n/a',NULL),
('B6F4','B6','Compressed Images','25','count','Reference',NULL,NULL,'n/a',NULL);


-- =========================================================
-- TABLE 18 : meta_title_details
-- =========================================================

CREATE TABLE meta_title_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value VARCHAR(20),
    unit VARCHAR(20),
    type VARCHAR(30),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(50),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES seo_subfactor(subfactor_id)

);

INSERT INTO meta_title_details
VALUES
('S1F1','S1','Title Length','58','chars','Lower',60,100,'< 60 chars','OK'),
('S1F2','S1','Title Exists','Yes','bool','Boolean',NULL,100,'Should be Yes','OK'),
('S1F3','S1','Duplicate Title','No','bool','BooleanInverse',NULL,100,'Should be No','OK'),
('S1F4','S1','Keyword Present','2','count','Reference',NULL,NULL,'n/a',NULL);


-- =========================================================
-- TABLE 19 : meta_description_details
-- =========================================================

CREATE TABLE meta_description_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value VARCHAR(20),
    unit VARCHAR(20),
    type VARCHAR(30),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(50),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES seo_subfactor(subfactor_id)

);

INSERT INTO meta_description_details
VALUES
('S2F1','S2','Description Length','145','chars','Lower',160,100,'< 160 chars','OK'),
('S2F2','S2','Description Exists','Yes','bool','Boolean',NULL,100,'Should be Yes','OK'),
('S2F3','S2','Duplicate Description','No','bool','BooleanInverse',NULL,100,'Should be No','OK'),
('S2F4','S2','Keyword Present','3','count','Reference',NULL,NULL,'n/a',NULL);



-- =========================================================
-- TABLE 20 : seo_heading_structure_details
-- =========================================================

CREATE TABLE seo_heading_structure_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value VARCHAR(20),
    unit VARCHAR(20),
    type VARCHAR(30),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(50),
    flag VARCHAR(20),

    FOREIGN KEY(subfactor_id)
    REFERENCES seo_subfactor(subfactor_id)

);

INSERT INTO seo_heading_structure_details
VALUES
('S3F1','S3','Missing H1','No','bool','BooleanInverse',NULL,100,'Should be No','OK'),
('S3F2','S3','H1 Count','1','count','Reference',NULL,NULL,'n/a',NULL),
('S3F3','S3','H2 Count','8','count','Reference',NULL,NULL,'n/a',NULL),
('S3F4','S3','H3 Count','12','count','Reference',NULL,NULL,'n/a',NULL);


-- =========================================================
-- TABLE 21 : robots_txt_details
-- =========================================================

CREATE TABLE robots_txt_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value VARCHAR(20),
    unit VARCHAR(20),
    type VARCHAR(30),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(50),
    flag VARCHAR(20),

    FOREIGN KEY (subfactor_id)
    REFERENCES seo_subfactor(subfactor_id)

);

INSERT INTO robots_txt_details
VALUES
('S4F1','S4','Robots.txt Exists','Yes','bool','Boolean',NULL,100,'Should be Yes','OK'),
('S4F2','S4','Crawling Allowed','Yes','bool','Boolean',NULL,100,'Should be Yes','OK'),
('S4F3','S4','Sitemap Reference','Yes','bool','Boolean',NULL,100,'Should be Yes','OK'),
('S4F4','S4','Disallow Rules','3','count','Reference',NULL,NULL,'n/a',NULL);


-- =========================================================
-- TABLE 22 : sitemap_xml_details
-- =========================================================

CREATE TABLE sitemap_xml_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value VARCHAR(20),
    unit VARCHAR(20),
    type VARCHAR(30),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(50),
    flag VARCHAR(20),

    FOREIGN KEY (subfactor_id)
    REFERENCES seo_subfactor(subfactor_id)

);

INSERT INTO sitemap_xml_details
VALUES
('S5F1','S5','Sitemap Exists','Yes','bool','Boolean',NULL,100,'Should be Yes','OK'),
('S5F2','S5','Valid XML Format','Yes','bool','Boolean',NULL,100,'Should be Yes','OK'),
('S5F3','S5','Total URLs Listed','120','count','Reference',NULL,NULL,'n/a',NULL),
('S5F4','S5','Recently Updated','Yes','bool','Boolean',NULL,100,'Should be Yes','OK');

-- =========================================================
-- TABLE 23 : mobile_friendliness_details
-- =========================================================

CREATE TABLE mobile_friendliness_details (

    factor_id VARCHAR(10) PRIMARY KEY,
    subfactor_id VARCHAR(10) NOT NULL,
    factor_name VARCHAR(100) NOT NULL,
    value VARCHAR(20),
    unit VARCHAR(20),
    type VARCHAR(30),
    threshold DECIMAL(10,2),
    score DECIMAL(10,2),
    good_range VARCHAR(50),
    flag VARCHAR(20),

    FOREIGN KEY (subfactor_id)
    REFERENCES seo_subfactor(subfactor_id)

);

INSERT INTO mobile_friendliness_details
VALUES
('S6F1','S6','Responsive Viewport','Yes','bool','Boolean',NULL,100,'Should be Yes','OK'),
('S6F2','S6','Text Too Small to Read','2','count','Zero',0,80,'0','OK'),
('S6F3','S6','Touch Targets Too Small','3','count','Zero',0,70,'0','OK'),
('S6F4','S6','Horizontal Scrolling','No','bool','BooleanInverse',NULL,100,'Should be No','OK');