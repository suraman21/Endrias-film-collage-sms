-- =====================================================================
-- Endrias Film College — DEMO DATA v2 (students + staff + academics)
-- 65 students + 20 employees + 5 classes + 12 subjects + 6 teacher
-- accounts + timetable + attendance + assessments/grades + calendar.
-- Generated 2026-11-24. RUN ONCE. One transaction: a re-run fails on a
-- UNIQUE key and rolls back completely (no partial data). Includes a
-- guarded self-heal for the known latin1 academic_years legacy (the
-- conversion runs before the transaction starts, only if needed).
-- Amharic names/labels are byte-exact copies from repo sources (public
-- site data.php, MemberCategory.php, test roster).
-- Demo teacher login:  <username> / Endrias2026!  (e.g. henok.ayele)
-- =====================================================================
SET NAMES utf8mb4;

-- ── self-heal: known latin1 legacy of academic_years (see sql/066) ────
-- If academic_years still carries the latin1 charset restored from the
-- old server, the Amharic year name below fails with #1366. Convert it
-- first — only if not already utf8mb4, and before the transaction starts
-- (ALTER commits implicitly), so the import below stays fully atomic.
SET @demo_ay_cs := (SELECT IFNULL(MAX(CHARACTER_SET_NAME), 'utf8mb4')
                     FROM information_schema.TABLES t
                     JOIN information_schema.COLLATIONS c ON c.COLLATION_NAME = t.TABLE_COLLATION
                    WHERE t.TABLE_SCHEMA = DATABASE() AND t.TABLE_NAME = 'academic_years');
SET @demo_ay_fix := IF(@demo_ay_cs <> 'utf8mb4',
                       'ALTER TABLE `academic_years` CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci',
                       'DO 0');
PREPARE demo_ay_stmt FROM @demo_ay_fix;
EXECUTE demo_ay_stmt;
DEALLOCATE PREPARE demo_ay_stmt;

START TRANSACTION;

-- ── 65 demo students (members) ──────────────────────────────────────
INSERT INTO `members` (`member_code`,`full_name_am`,`student_name`,`father_name`,`grandfather_name`,`gender`,`date_of_birth`,`age`,`age_group`,`current_section`,`education_level`,`member_type`,`registration_type`,`membership_tier`,`status`,`phone_number`,`phone_primary`,`alt_phone_number`,`guardian_name`,`guardian_phone1`,`guardian_city`,`guardian_sub_city`,`guardian_woreda`,`guardian_house`,`city`,`sub_city`,`woreda`,`mender`,`house_number`,`work_profession`,`emergency_name`,`emergency_phone`,`registered_at`,`id_card_status`)
VALUES
('C-YBZPEYJGAK','ናሆም እያሱ','ናሆም','እያሱ',NULL,'male','2007-06-02',19,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','active','0948832207','0948832207',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Gullele','8','1','68',NULL,'ኬብሮን ይርጋ','0936780058','2026-07-27','none'),
('C-UC32R6EGG2','ነፃነት ድሪባ','ነፃነት','ድሪባ',NULL,'female','2008-02-09',18,'18_plus','ወጣቶች','tvet_level2','regular','direct','permanent','warning','0733886896','0733886896','0977145185',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Lideta','5','7','187',NULL,'ዮሴፍ ክንዴ','0771651185','2025-11-29','none'),
('C-X4LLLSFRAW','መቅደስ ተሻገር','መቅደስ','ተሻገር',NULL,'female','2006-04-17',20,'18_plus','ወጣቶች','diploma','regular','direct','permanent','active','0760966910','0760966910',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Bole','1','3','30',NULL,'ክብረአብ መስፍን','0710064196','2026-08-13','none'),
('C-SWN4M7ZN7J','በፀሎት ሰለሞን','በፀሎት','ሰለሞን',NULL,'male','2007-12-19',18,'18_plus','ወጣቶች','tvet_level2','regular','direct','permanent','active','0770444396','0770444396',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Kolfe Keranio','10','5','181',NULL,'ሪታ ኤርሚስ','0957741881','2026-10-26','none'),
('C-EXYKWXPWKL','ሄልዳና ተክለሚካኤል','ሄልዳና','ተክለሚካኤል',NULL,'female','2008-07-23',18,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','active','0930157514','0930157514',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Gullele','6','7','104',NULL,'አብርሃም ታሪኩ','0916847477','2026-06-26','none'),
('C-RE7RTUY65Z','ዮርዳኖስ ጌታ','ዮርዳኖስ','ጌታ',NULL,'female','2007-03-02',19,'18_plus','ወጣቶች','tvet_level3','special_regular','transfer','permanent','active','0951876319','0951876319','0770330267',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Arada','5','6','128',NULL,'ጳውሎስ አየለ','0923471629','2026-04-27','none'),
('C-6E5LRUB2G6','እየሩስ መከቴ','እየሩስ','መከቴ',NULL,'female','2008-11-03',18,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','active','0781181205','0781181205',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Bole','5','1','31',NULL,'አሜን ታሪኩ','0782965674','2026-09-19','none'),
('C-5VER6QD7F5','ቅድስት መሠለ','ቅድስት','መሠለ',NULL,'female','2008-05-20',18,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','active','0724377080','0724377080','0718897138',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Arada','1','2','9',NULL,'ዮሐንስ አብርሃም','0715165634','2026-10-28','none'),
('C-KDHELT4WPS','ሀና ቦቸ','ሀና','ቦቸ',NULL,'female','2008-07-28',18,'18_plus','ወጣቶች','tvet_level2','regular','direct','permanent','active','0798713520','0798713520',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Gullele','1','7','57',NULL,'ሊድያ ወንድሙ','0931543411','2026-02-21','none'),
('C-SGEESYZXDB','አብርሃም ገ/መድህን','አብርሃም','ገ/መድህን',NULL,'male','2008-02-14',18,'18_plus','ወጣቶች','tvet_level2','regular','transfer','permanent','active','0726671620','0726671620',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Yeka','1','8','130',NULL,'ሮቤል ደራራ','0970614428','2026-06-01','none'),
('C-46T76GJP2F','ፍሬህይወት ክንዴ','ፍሬህይወት','ክንዴ',NULL,'female','2008-05-27',18,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','inactive','0717085257','0717085257','0726031637',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Nifas Silk-Lafto','4','7','155',NULL,'ልዑል ታጠቅ','0795192569','2026-07-20','none'),
('C-4JJ4PFSTJM','ሪታ እደሻው','ሪታ','እደሻው',NULL,'female','2008-04-18',18,'18_plus','ወጣቶች','tvet_level2','regular','direct','permanent','active','0707592113','0707592113','0988944684',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Kirkos','7','6','73',NULL,'አብርሃም አየለ','0784321327','2026-11-14','none'),
('C-UUSY2ZUVSV','ቃልአብ ካሳሁን','ቃልአብ','ካሳሁን',NULL,'male','2008-07-01',18,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','active','0714357940','0714357940','0951519973',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Yeka','9','8','67',NULL,'ናምራድ ደስታ','0745844875','2025-11-04','none'),
('C-SKZVWRW76H','ሊድያ ብርሀኑ','ሊድያ','ብርሀኑ',NULL,'female','2008-08-01',18,'18_plus','ወጣቶች','tvet_level2','regular','direct','permanent','active','0710684010','0710684010','0738446150',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Gullele','8','7','186',NULL,'ቶዮብስታ መከቴ','0945689947','2026-09-28','none'),
('C-4EUYLPYU5H','አርያማዊት ዳዊት','አርያማዊት','ዳዊት',NULL,'female','2008-10-09',18,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','active','0931729787','0931729787',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Addis Ketema','6','5','139',NULL,'ቶዮብስታ ደረጀ','0741559450','2026-01-18','none'),
('C-3VGMQD65RC','ናትናኤል ብርሀኑ','ናትናኤል','ብርሀኑ',NULL,'male','2008-09-16',18,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','active','0789395580','0789395580','0758011858',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Kirkos','9','1','196',NULL,'ፍቅርተስላሴ አባይነህ','0980339475','2026-02-08','none'),
('C-2STNA733US','ፀሀይነሽ ምስጌ','ፀሀይነሽ','ምስጌ',NULL,'female','2008-06-22',18,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','active','0703165931','0703165931','0785679384',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Akaki Kality','7','2','41',NULL,'አሜን ማሞ','0982516424','2025-12-28','none'),
('C-5GG5VSN5NR','ክርስቲያን መብራቱ','ክርስቲያን','መብራቱ',NULL,'male','2008-09-28',18,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','active','0744473753','0744473753','0904216629',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Nifas Silk-Lafto','2','2','96',NULL,'ፅዮን ኤርሚያስ','0786797789','2025-10-19','none'),
('C-7L37NC44ER','ፋሲካ አባተ','ፋሲካ','አባተ',NULL,'female','2008-11-11',18,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','active','0785017200','0785017200',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Bole','2','5','186',NULL,'ናምራድ አክሊሉ','0739836961','2026-06-29','none'),
('C-4WYP2P2Y4N','አዶናይ ገ/መድህን','አዶናይ','ገ/መድህን',NULL,'male','2008-04-14',18,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','active','0986292924','0986292924','0705284048',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Gullele','6','3','131',NULL,'የምስራች ማሞ','0773542222','2026-11-01','none'),
('C-KCNNLF5Y62','ቅድስት አብርሃም','ቅድስት','አብርሃም',NULL,'female','2008-11-19',18,'18_plus','ወጣቶች','tvet_level3','regular','transfer','permanent','active','0977799917','0977799917',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Bole','1','8','21',NULL,'አላዛር ሰለሞን','0917049212','2025-12-21','none'),
('C-AFVKH6KLGH','እየሩስ ለማ','እየሩስ','ለማ',NULL,'female','2007-02-28',19,'18_plus','ወጣቶች','tvet_level2','regular','direct','permanent','active','0723970227','0723970227',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Gullele','7','3','72',NULL,'አብርሃም አበበ','0741643243','2026-09-12','none'),
('C-XAWXSNMRLD','መሠረት ተስፋዬ','መሠረት','ተስፋዬ',NULL,'female','2005-11-04',21,'18_plus','ወጣቶች','tvet_level3','regular','transfer','permanent','warning','0793037387','0793037387',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Gullele','7','4','133',NULL,'ዳግማዊ ሀይሉ','0913279795','2026-11-08','none'),
('B-XQ4DVRKC74','ናሆም ታሪኩ','ናሆም','ታሪኩ',NULL,'male','2009-06-08',17,'14_17','ማዕከላዊያን','tvet_level1','regular','direct','permanent','active','0793755784','0793755784','0908386249','ታሪኩ አሜን','0780181571','addis_ababa','Addis Ketema','8','57','addis_ababa','Addis Ketema','2','5','38',NULL,'ታሪኩ አሜን','0780181571','2025-12-04','none'),
('B-EC5Q5Q2YKE','በመፈቃቀድ ታምሩ','በመፈቃቀድ','ታምሩ',NULL,'male','2011-05-18',15,'14_17','ማዕከላዊያን','tvet_level1','regular','direct','permanent','active','0799019517','0799019517',NULL,'ታምሩ ረድኤት','0995326656','addis_ababa','Yeka','6','167','addis_ababa','Yeka','9','8','63',NULL,'ታምሩ ረድኤት','0995326656','2026-04-07','none'),
('B-6KREMM23J2','ዮሐንስ ማንችል','ዮሐንስ','ማንችል',NULL,'male','2009-03-18',17,'14_17','ማዕከላዊያን','tvet_level1','regular','direct','permanent','active','0706305075','0706305075','0998097656','ማንችል ዮርዳኖስ','0769573119','addis_ababa','Bole','6','17','addis_ababa','Bole','8','4','5',NULL,'ማንችል ዮርዳኖስ','0769573119','2026-05-24','none'),
('B-AAHJ7FBGA6','ኤልሳ ፍቃዱ','ኤልሳ','ፍቃዱ',NULL,'female','2009-10-12',17,'14_17','ማዕከላዊያን','tvet_level1','regular','direct','permanent','active','0740636041','0740636041',NULL,'ፍቃዱ አፎሚያ','0722084995','addis_ababa','Addis Ketema','4','182','addis_ababa','Addis Ketema','10','4','168',NULL,'ፍቃዱ አፎሚያ','0722084995','2025-11-16','none'),
('B-TA5HRN2WWQ','ቤተልሔም ሙለታ','ቤተልሔም','ሙለታ',NULL,'female','2010-09-23',16,'14_17','ማዕከላዊያን','tvet_level2','regular','transfer','permanent','active','0785256376','0785256376',NULL,'ሙለታ አሜን','0715550030','addis_ababa','Lideta','9','89','addis_ababa','Lideta','10','7','118',NULL,'ሙለታ አሜን','0715550030','2026-09-28','none'),
('B-ABXFYKBA35','ዮርዳኖስ ደረጀ','ዮርዳኖስ','ደረጀ',NULL,'female','2010-11-21',16,'14_17','ማዕከላዊያን','tvet_level1','regular','direct','permanent','active','0783020118','0783020118','0948669139','ደረጀ አርሴማ','0969052001','addis_ababa','Akaki Kality','1','35','addis_ababa','Akaki Kality','3','1','160',NULL,'ደረጀ አርሴማ','0969052001','2026-04-27','none'),
('B-JJ4EU3LDEF','ፍቅርተስላሴ ማዘናጊያ','ፍቅርተስላሴ','ማዘናጊያ',NULL,'female','2010-10-18',16,'14_17','ማዕከላዊያን','tvet_level1','special_regular','direct','permanent','active','0745693328','0745693328',NULL,'ማዘናጊያ ማትዮስ','0986023840','addis_ababa','Kolfe Keranio','8','89','addis_ababa','Kolfe Keranio','10','1','50',NULL,'ማዘናጊያ ማትዮስ','0986023840','2025-09-02','none'),
('B-F425LBLXUV','ያፌት መላኩ','ያፌት','መላኩ',NULL,'male','2009-10-23',17,'14_17','ማዕከላዊያን','tvet_level2','regular','transfer','permanent','active','0784176394','0784176394','0932705486','መላኩ ዳግም','0715416490','addis_ababa','Kirkos','5','185','addis_ababa','Kirkos','5','4','3',NULL,'መላኩ ዳግም','0715416490','2026-05-26','none'),
('B-JASQMCRHWP','ማህደር አስፋ','ማህደር','አስፋ',NULL,'female','2011-04-26',15,'14_17','ማዕከላዊያን','tvet_level1','regular','direct','permanent','active','0973063736','0973063736',NULL,'አስፋ ሠላም','0758890518','addis_ababa','Kirkos','8','41','addis_ababa','Kirkos','7','3','8',NULL,'አስፋ ሠላም','0758890518','2026-10-18','none'),
('B-N7RUDA43C4','ብንያም ታሪኩ','ብንያም','ታሪኩ',NULL,'male','2011-03-26',15,'14_17','ማዕከላዊያን','tvet_level2','regular','direct','permanent','warning','0717387437','0717387437',NULL,'ታሪኩ ማያ','0737565939','addis_ababa','Akaki Kality','2','109','addis_ababa','Akaki Kality','3','1','24',NULL,'ታሪኩ ማያ','0737565939','2026-11-22','none'),
('B-C7QCHXVNHN','አሜን ምንይችል','አሜን','ምንይችል',NULL,'female','2009-11-22',17,'14_17','ማዕከላዊያን','tvet_level1','regular','direct','permanent','active','0989778634','0989778634',NULL,'ምንይችል የአብስራ','0912658394','addis_ababa','Kolfe Keranio','10','57','addis_ababa','Kolfe Keranio','8','6','125',NULL,'ምንይችል የአብስራ','0912658394','2025-09-04','none'),
('B-FNCMTT6CSL','መክሊት አክሊሉ','መክሊት','አክሊሉ',NULL,'female','2011-08-01',15,'14_17','ማዕከላዊያን','tvet_level2','regular','transfer','permanent','active','0759508944','0759508944',NULL,'አክሊሉ ማርሄር','0967816135','addis_ababa','Bole','1','82','addis_ababa','Bole','4','3','93',NULL,'አክሊሉ ማርሄር','0967816135','2026-10-26','none'),
('C-NMHQFMJPDJ','ቅዱስ ዕንቁስላሴ','ቅዱስ','ዕንቁስላሴ',NULL,'male','2002-01-19',24,'18_plus','ወጣቶች','advanced_diploma','regular','direct','permanent','active','0959140912','0959140912',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Addis Ketema','1','6','193',NULL,'አብርሃም በፍቃዱ','0770892573','2025-09-28','none'),
('C-UWNVG53WRG','ማርናን ቢንያም','ማርናን','ቢንያም',NULL,'female','2002-04-13',24,'18_plus','ወጣቶች','advanced_diploma','regular','direct','permanent','active','0914325356','0914325356','0767838299',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Nifas Silk-Lafto','6','1','85',NULL,'ኤልሳ ወልደ','0992279944','2025-09-07','none'),
('C-DCXDK7UTM4','ማርሄር አበበ','ማርሄር','አበበ',NULL,'male','2007-02-24',19,'18_plus','ወጣቶች','tvet_level2','regular','direct','permanent','active','0703765674','0703765674',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Kolfe Keranio','8','5','119',NULL,'ፅዮን ሀይሌ','0722415225','2026-09-29','none'),
('C-WYJTKMVFUR','ሶልያና ወንደሰን','ሶልያና','ወንደሰን',NULL,'female','2007-08-16',19,'18_plus','ወጣቶች','tvet_level3','special_regular','transfer','permanent','active','0709325157','0709325157',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Arada','6','6','65',NULL,'ናታኤል ዮሴፍ','0783238649','2025-12-16','none'),
('C-WJWDH6U6LT','ዮናታን ስማቸው','ዮናታን','ስማቸው',NULL,'male','2002-01-12',24,'18_plus','ወጣቶች','diploma','regular','direct','permanent','active','0700965862','0700965862','0781785531',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Lideta','7','6','105',NULL,'እየሩሳሌም ደረጀ','0731448452','2026-03-01','none'),
('C-EPBNQU6ZEG','ኤባን አዲስ','ኤባን','አዲስ',NULL,'male','2005-09-03',21,'18_plus','ወጣቶች','diploma','regular','direct','permanent','active','0745500109','0745500109','0729573628',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Addis Ketema','4','6','56',NULL,'ጳውሎስ ብዙአየሁ','0914028844','2026-11-24','none'),
('C-2A4M5P44VB','ዮሴፍ አባይነህ','ዮሴፍ','አባይነህ',NULL,'male','2002-08-20',24,'18_plus','ወጣቶች','advanced_diploma','regular','direct','permanent','active','0764355023','0764355023',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Nifas Silk-Lafto','5','7','91',NULL,'እዮሲያስ ሚኪያስ','0979678477','2026-04-05','none'),
('C-7JA4A7K7FT','አዶንያስ ጌታቸው','አዶንያስ','ጌታቸው',NULL,'male','2002-11-10',24,'18_plus','ወጣቶች','diploma','regular','direct','permanent','active','0782018598','0782018598','0751660967',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Kirkos','6','7','132',NULL,'ትንሣኤ ሀብታሙ','0937749764','2026-06-07','none'),
('C-F5764YDFK7','ዮርዳኖስ ተስፋዬ','ዮርዳኖስ','ተስፋዬ',NULL,'female','2003-01-28',23,'18_plus','ወጣቶች','advanced_diploma','regular','direct','permanent','active','0740781290','0740781290',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Gullele','1','6','64',NULL,'የማርያም ደረጀ','0959438018','2026-01-12','none'),
('C-3LZLSJWQJH','ኤልቤተል ብዙአየሁ','ኤልቤተል','ብዙአየሁ',NULL,'female','2001-12-26',24,'18_plus','ወጣቶች','advanced_diploma','regular','direct','permanent','active','0975605709','0975605709',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Bole','5','3','74',NULL,'ያሜል እያሱ','0779093680','2026-11-02','none'),
('C-5JRSJPA7AC','አላዛር አየለ','አላዛር','አየለ',NULL,'male','2006-12-01',19,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','active','0711745951','0711745951','0922684771',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Yeka','7','1','114',NULL,'ሄኖክ አባተ','0734517878','2026-11-08','none'),
('C-4WPECNCPM5','ናርዶስ ወልደ ፃድቅ','ናርዶስ','ወልደ','ፃድቅ','female','2003-08-24',23,'18_plus','ወጣቶች','diploma','special_regular','direct','permanent','inactive','0978230720','0978230720',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Lideta','5','7','139',NULL,'ናሁ ኤርሚስ','0930796800','2026-10-14','none'),
('C-CRG74ENEPD','ይድዲያ','ይድዲያ','',NULL,'female','2006-01-14',20,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','warning','0920257698','0920257698','0936725485',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Gullele','2','1','70',NULL,'ማርሄር አበባው','0986224278','2025-10-09','none'),
('C-GVSDS4RPJA','አናንያ ብስራት','አናንያ','ብስራት',NULL,'male','2005-12-26',20,'18_plus','ወጣቶች','tvet_level3','regular','transfer','permanent','warning','0942986283','0942986283',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Akaki Kality','1','7','70',NULL,'አናንያ ሄኖክ','0958029319','2026-03-09','none'),
('C-RXKXY67ZR5','አቤኔዘር ዘበነ','አቤኔዘር','ዘበነ',NULL,'male','2005-12-22',20,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','active','0955515584','0955515584','0985733669',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Gullele','10','5','188',NULL,'እየሩስ አዲስ','0746777790','2025-12-15','none'),
('C-53DRHHRTJ7','የአፌት አስመላሽ','የአፌት','አስመላሽ',NULL,'male','2004-02-13',22,'18_plus','ወጣቶች','diploma','regular','direct','permanent','active','0947097831','0947097831',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Yeka','10','2','198',NULL,'የአብስራ አማረ','0917618430','2026-11-01','none'),
('C-TJBSLRX3BZ','የአብስራ መስፍን','የአብስራ','መስፍን',NULL,'female','2002-03-15',24,'18_plus','ወጣቶች','advanced_diploma','regular','direct','permanent','active','0747218839','0747218839','0791842295',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Yeka','9','1','10',NULL,'ሜራ ደረሰ','0787331963','2025-11-17','none'),
('C-3Q23VS6PZ7','ቃልኪዳን ከበደ','ቃልኪዳን','ከበደ',NULL,'female','2002-02-27',24,'18_plus','ወጣቶች','diploma','regular','direct','permanent','active','0955333971','0955333971',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Kirkos','1','6','125',NULL,'ሥርጉት እያየው','0760128057','2026-06-18','none'),
('C-2JEV6M3Y6L','አምናን ሰለሞን','አምናን','ሰለሞን',NULL,'male','2001-12-19',24,'18_plus','ወጣቶች','diploma','regular','direct','permanent','active','0989096087','0989096087','0913158468',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Nifas Silk-Lafto','9','4','165',NULL,'መሠረት ደስታው','0772009736','2026-09-13','none'),
('C-RVPRJXUNRG','ሀኒክ እንየው','ሀኒክ','እንየው',NULL,'male','2003-12-10',22,'18_plus','ወጣቶች','diploma','regular','direct','permanent','active','0942030699','0942030699',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Lideta','10','5','31',NULL,'ናርዶስ ደስታው','0716699086','2026-02-15','none'),
('C-TFCVKSL6JR','ናታን ስንታየሁ','ናታን','ስንታየሁ',NULL,'male','2003-01-11',23,'18_plus','ወጣቶች','advanced_diploma','regular','direct','permanent','active','0722153876','0722153876','0759840635',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Arada','7','5','170',NULL,'ብንያም አንተነህ','0715599265','2025-12-27','none'),
('C-BNWZJXBK5Y','ቶዮብስታ ዮሴፍ','ቶዮብስታ','ዮሴፍ',NULL,'male','2007-06-21',19,'18_plus','ወጣቶች','tvet_level2','regular','direct','permanent','active','0708046584','0708046584',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Lideta','8','4','55',NULL,'ቃልኪዳን ታብራ','0995097542','2026-04-27','none'),
('C-SBVEBRVJML','ኤዶም ኤፍሬም','ኤዶም','ኤፍሬም',NULL,'female','2006-03-14',20,'18_plus','ወጣቶች','tvet_level3','special_regular','direct','permanent','active','0791684133','0791684133',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Addis Ketema','6','6','89',NULL,'አዶንያስ ሀፍቶም','0790795212','2025-11-01','none'),
('C-JTEXJ7HC5T','አብጊኤል ሰለሞን','አብጊኤል','ሰለሞን',NULL,'female','2007-10-26',19,'18_plus','ወጣቶች','tvet_level2','regular','direct','permanent','active','0779900929','0779900929','0778844888',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Arada','4','6','118',NULL,'ዳግማዊ እያየው','0911290911','2026-09-07','none'),
('C-TUP7YJAVZ4','መአዶት ተክለሃይማኖት','መአዶት','ተክለሃይማኖት',NULL,'female','2004-04-01',22,'18_plus','ወጣቶች','diploma','regular','direct','permanent','active','0793850087','0793850087',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Kirkos','8','8','104',NULL,'ከአርያም ምትኩ','0795239973','2026-10-07','none'),
('C-LM4VWRSUJN','አቤጊኤል ሄኖክ','አቤጊኤል','ሄኖክ',NULL,'female','2004-09-28',22,'18_plus','ወጣቶች','advanced_diploma','regular','direct','permanent','active','0927283608','0927283608','0745346802',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Kolfe Keranio','1','2','27',NULL,'ፍቅርተስላሴ እዮብ','0793525079','2026-08-25','none'),
('C-NENN2UV4VA','ናታን ጌታቸው','ናታን','ጌታቸው',NULL,'male','2008-11-12',18,'18_plus','ወጣቶች','tvet_level2','regular','transfer','permanent','active','0707876960','0707876960','0761720985',NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Bole','5','5','9',NULL,'ሚካኤል እያሱ','0761933392','2026-03-19','none'),
('C-LNXPEMBLPS','ትንሣኤ ቢንያም','ትንሣኤ','ቢንያም',NULL,'male','2001-12-25',24,'18_plus','ወጣቶች','diploma','regular','direct','permanent','active','0905874079','0905874079',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Arada','10','8','81',NULL,'ናሆም አንተነህ','0905838103','2025-09-11','none'),
('C-3BJD2RYK62','መና ወንደሰን','መና','ወንደሰን',NULL,'male','2004-12-11',21,'18_plus','ወጣቶች','tvet_level3','regular','direct','permanent','active','0991239079','0991239079',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Addis Ketema','9','8','47',NULL,'አርሴማ ሰለሞን','0738696780','2026-11-12','none'),
('C-GYT5TQVCZ2','ሥርጉት አብርሃም','ሥርጉት','አብርሃም',NULL,'female','2003-09-01',23,'18_plus','ወጣቶች','diploma','regular','direct','permanent','active','0913036021','0913036021',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'addis_ababa','Yeka','4','5','96',NULL,'ሚኪያስ መልኬ','0976302176','2026-07-31','none');

-- ── 20 demo employees (staff / HR module) ───────────────────────────
INSERT INTO `staff` (`staff_code`,`full_name_am`,`full_name_en`,`gender`,`phone_number`,`email`,`position`,`department`,`hire_date`,`salary_amount`,`salary_notes`,`photo`,`emergency_name`,`emergency_phone`,`address`,`status`,`notes`)
VALUES
('STF-73912','ኤልሳቤጥ ማርጌ','Elsabett Margue','female','0979396342','elsabett.margue@endrias.edu.et','Director','Administration','2026-05-30','18000.00','',NULL,'ናታኔ ካሳሁን','0923923251','Nifas Silk-Lafto, Addis Ababa','active','Demo data for presentation'),
('STF-98937','ክርስቲያና ኤርሚሰ','Kristiyana Ermias','female','0952923313','kristiyana.ermias@endrias.edu.et','Deputy Director','Administration','2026-01-02','15000.00','',NULL,'እየሩስ ሙሉዓለም','0732801266','Akaki Kality, Addis Ababa','active','Demo data for presentation'),
('STF-58890','አብሳላት ዮሃንስ','Absalat Yohannes','female','0738122333','absalat.yohannes@endrias.edu.et','Academic Coordinator','Academic Affairs','2025-03-17','12500.00','',NULL,'አሜን አየለ','0751657508','Arada, Addis Ababa','active','Demo data for presentation'),
('STF-69927','ኤዶም ሰለሞን','Edom Solomon','female','0788642963','edom.solomon@endrias.edu.et','Registrar','Administration','2025-06-29','10500.00','',NULL,'አሜን ጌታቸው','0707190877','Arada, Addis Ababa','active','Demo data for presentation'),
('STF-86184','ባርኮት ካሳሁን','Barkot Kasahun','female','0737116582','barkot.kasahun@endrias.edu.et','Business Manager','Business Administration','2025-04-22','11500.00','',NULL,'ወንጌል ዘላለም','0907344712','Lideta, Addis Ababa','active','Demo data for presentation'),
('STF-90234','ጆሊና ቦሻይረድ','Jolina Boshayredest','female','0927820973','jolina.boshayredest@endrias.edu.et','Finance Officer','Business Administration','2024-04-17','9500.00','',NULL,'ፅዮን ባምሌ','0765452837','Lideta, Addis Ababa','active','Demo data for presentation'),
('STF-87424','ይዲዲያ ፈለቀ','Yididiya Felleke','female','0972625332','yididiya.felleke@endrias.edu.et','Human Resources Officer','Administration','2024-12-04','8500.00','',NULL,'አብርሃም አክሊሉ','0907576511','Yeka, Addis Ababa','active','Demo data for presentation'),
('STF-36916','እጹብድንቅ እያሱ','Itsubdenq Yiasu','female','0773445229','itsubdenq.yiasu@endrias.edu.et','Head of Cinema Department','Cinema','2025-11-27','13000.00','',NULL,'ገነት ሞገስ','0902853703','Gullele, Addis Ababa','active','Demo data for presentation'),
('STF-99240','ልዑል አድስ','Lul Adis','male','0983158099','lul.adis@endrias.edu.et','Cinema Instructor','Cinema','2024-02-09','10000.00','',NULL,'አፎሚያ ታገል','0938292240','Bole, Addis Ababa','active','Demo data for presentation'),
('STF-83718','ሮቤል ዳንኤል','Robel Daniel','male','0980906331','robel.daniel@endrias.edu.et','Cinema Instructor','Cinema','2026-05-24','9500.00','',NULL,'ነፃነት ተፈሪ','0924514728','Gullele, Addis Ababa','active','Demo data for presentation'),
('STF-85488','ዮሴፍ ደጀኔ','Yosef Dejene','male','0726091101','yosef.dejene@endrias.edu.et','Head of Television Department','Television','2024-04-25','13000.00','',NULL,'ፅዮን ይታያል','0966929085','Yeka, Addis Ababa','active','Demo data for presentation'),
('STF-15522','ዮሐንስ አለሙ','Yohannes Alemu','male','0988655553','yohannes.alemu@endrias.edu.et','Television Instructor','Television','2024-08-20','10000.00','',NULL,'ናታን አባይነህ','0969791771','Nifas Silk-Lafto, Addis Ababa','active','Demo data for presentation'),
('STF-20272','ተክለሃይማኖት ወልደ ኪዳን','Teklehaimanot Wold Kidan','male','0749715224','teklehaimanot.wold@endrias.edu.et','Head of Animation Department','Animation','2024-09-02','13000.00','',NULL,'አፎሚያ አባይነህ','0716906349','Akaki Kality, Addis Ababa','active','Demo data for presentation'),
('STF-61904','እዮሲያስ በቀለ','Yoseias Bekele','male','0753002900','yoseias.bekele@endrias.edu.et','Animation Instructor','Animation','2024-06-30','10000.00','',NULL,'እየሩሳሌም አድስ','0779384310','Lideta, Addis Ababa','active','Demo data for presentation'),
('STF-20335','አብይ ሲራክ','Abiy Sirak','male','0720225494','abiy.sirak@endrias.edu.et','Head of Post-Production Department','Post-Production','2024-04-28','13000.00','',NULL,'ናታን አራጋው','0956807534','Kirkos, Addis Ababa','active','Demo data for presentation'),
('STF-43929','ናምራድ ካሳሁን','Namrad Kasahun','male','0900345009','namrad.kasahun@endrias.edu.et','Film Editing Instructor','Post-Production','2024-06-09','10000.00','',NULL,'እጹብድንቅ ማርያም','0716754273','Arada, Addis Ababa','active','Demo data for presentation'),
('STF-95566','ሀይማኖት ካሳሁን','Haimanot Kasahun','male','0752553268','haimanot.kasahun@endrias.edu.et','Sound Design Instructor','Post-Production','2026-02-27','10000.00','',NULL,'ማክቤል ደስታው','0936450358','Addis Ketema, Addis Ababa','active','Demo data for presentation'),
('STF-37568','አሜን ተረፈ','Amen Tarefe','male','0706152641','amen.tarefe@endrias.edu.et','Acting & Screen Craft Instructor','Cinema','2025-10-31','9500.00','',NULL,'ሄርሞን መስፍን','0730964143','Yeka, Addis Ababa','active','Demo data for presentation'),
('STF-32304','ያብስራ ዘላለም','Yabsira Zelalem','male','0982603339','yabsira.zelalem@endrias.edu.et','ICT Officer','ICT','2026-04-21','9000.00','',NULL,'ሄርሞን ይርጋ','0994083046','Kirkos, Addis Ababa','active','Demo data for presentation'),
('STF-85897','ሄርሞን ብሩክ','Hermon Bruk','male','0939519339','hermon.bruk@endrias.edu.et','Production Manager','Production','2023-08-06','11000.00','',NULL,'አፎሚያ አክሊሉ','0727699099','Kolfe Keranio, Addis Ababa','inactive','Demo data for presentation');

-- ── academic year + terms (adopt existing active year if present) ────
-- KNOWN LEGACY: the self-heal at the top of this file converts
-- academic_years to utf8mb4 if it is still latin1. If the import still
-- stops here with #1366, the conversion did not apply (e.g. insufficient
-- privileges) — run sql/066_academic_year_charset_repair.sql manually,
-- then re-import (a failed run rolls back completely).
SET @demo_year := (SELECT id FROM academic_years WHERE status = 'active' LIMIT 1);
INSERT INTO `academic_years` (`year_name`,`year_gc`,`start_date`,`end_date`,`is_current`,`status`)
SELECT '2019 ዓ.ም.', '2026/2027', '2026-09-11', '2027-09-10', 1, 'active'
WHERE @demo_year IS NULL;
SET @demo_year := IFNULL(@demo_year, (SELECT id FROM academic_years WHERE year_name = '2019 ዓ.ም.' LIMIT 1));
INSERT INTO `academic_terms` (`academic_year_id`,`term_name`,`term_number`,`start_date`,`end_date`,`is_current`)
SELECT @demo_year, '1ኛ ሴሚስተር', 1, '2026-09-11', '2027-03-31', (SELECT COUNT(*) FROM academic_terms WHERE academic_year_id = @demo_year) = 0
WHERE NOT EXISTS (SELECT 1 FROM academic_terms WHERE academic_year_id = @demo_year AND term_number = 1);
INSERT INTO `academic_terms` (`academic_year_id`,`term_name`,`term_number`,`start_date`,`end_date`,`is_current`)
SELECT @demo_year, '2ኛ ሴሚስተር', 2, '2027-04-01', '2027-09-10', 0
WHERE NOT EXISTS (SELECT 1 FROM academic_terms WHERE academic_year_id = @demo_year AND term_number = 2);
SET @demo_term1 := (SELECT id FROM academic_terms WHERE academic_year_id = @demo_year AND term_number = 1);
SET @demo_term2 := (SELECT id FROM academic_terms WHERE academic_year_id = @demo_year AND term_number = 2);

-- ── 5 demo classes (official program tiers) ──────────────────────────
INSERT INTO `classes` (`class_name`,`class_name_en`,`class_code`,`level_order`,`section`,`age_group`,`description`,`is_active`)
SELECT 'የ2 ወር ዲጂታል ሚዲያ እና የክረምት ህፃናት/ታዳጊዎች ፕሮግራም', '2-Month Digital Media & Kiremt Youth Tracks', 'd_youth', 13, 'ማዕከላዊያን', '14_17', '2 ወራት · ዓመቱን ሙሉ እና በየዓመቱ ልዩ የክረምት መርሃግብር', 1
WHERE NOT EXISTS (SELECT 1 FROM classes WHERE class_code = 'd_youth');
INSERT INTO `classes` (`class_name`,`class_name_en`,`class_code`,`level_order`,`section`,`age_group`,`description`,`is_active`)
SELECT 'የአንድ ዓመት አጠቃላይ የፊልም አሰራር ፕሮግራም', '1-Year General Filmmaking Certificate', 'd_cert1', 14, 'ወጣቶች', '18_plus', '1 ዓመት (12 ወራት) · ከሰኞ–አርብ ወይም ቅዳሜና እሑድ · 4 ፈረቃዎች', 1
WHERE NOT EXISTS (SELECT 1 FROM classes WHERE class_code = 'd_cert1');
INSERT INTO `classes` (`class_name`,`class_name_en`,`class_code`,`level_order`,`section`,`age_group`,`description`,`is_active`)
SELECT 'የደረጃ 4 (ዲፕሎማ) መደበኛ የፊልም ጥበብ ፕሮግራም', 'Level IV Regular Filmmaking Diploma', 'd_dipl4', 15, 'ወጣቶች', '18_plus', 'እስከ 2 ዓመት (ለ1 ዓመት ምሩቃን +10 ወር ማሳደጊያ) · ከሰኞ–አርብ ወይም ቅዳሜና እሑድ · በቀን 2 ሰዓት', 1
WHERE NOT EXISTS (SELECT 1 FROM classes WHERE class_code = 'd_dipl4');
INSERT INTO `classes` (`class_name`,`class_name_en`,`class_code`,`level_order`,`section`,`age_group`,`description`,`is_active`)
SELECT 'የ9 ወር የኦዲዮ-ቪዥዋል ሰርተፍኬት ፕሮግራም', '9-Month Audio-Visual Production Certificate', 'd_av9', 16, 'ወጣቶች', '18_plus', '9 ወራት · ከሰኞ–አርብ ወይም ቅዳሜና እሑድ · በቀን 2 ሰዓት', 1
WHERE NOT EXISTS (SELECT 1 FROM classes WHERE class_code = 'd_av9');
INSERT INTO `classes` (`class_name`,`class_name_en`,`class_code`,`level_order`,`section`,`age_group`,`description`,`is_active`)
SELECT 'Advanced Filmmaking Diploma', 'Advanced Filmmaking Diploma', 'd_adv', 17, 'ወጣቶች', '18_plus', '10-month fast-track upgrade for 1-Year Filmmaking Certificate holders.', 1
WHERE NOT EXISTS (SELECT 1 FROM classes WHERE class_code = 'd_adv');

-- ── 12 demo subjects (official course modules) ───────────────────────
INSERT INTO `subjects` (`subject_name`,`subject_name_en`,`subject_code`,`description`,`is_active`)
SELECT 'የፊልም ዝግጅት እና ተግባራዊ ልምምድ', 'Film Directing & Practicum', 'd_directing', 'ስክሪፕትን ወደ ምስል ቋንቋ መቀየር፣ ተዋንያንን መምራትና ሙሉ የቀረፃ ሴት በመገንባት በተግባር ፊልም ማዘጋጀት።', 1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE subject_code = 'd_directing');
INSERT INTO `subjects` (`subject_name`,`subject_name_en`,`subject_code`,`description`,`is_active`)
SELECT 'የፊልም ጽሑፍ (Script Writing)', 'Screenwriting (Script Writing)', 'd_scriptwriting', 'የታሪክ አወቃቀር፣ የገፀ-ባህሪ ስዕል፣ ዲያሎግ እና ደረጃውን የጠበቀ የፊልም ስክሪፕት አፃፃፍ ጥበብ።', 1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE subject_code = 'd_scriptwriting');
INSERT INTO `subjects` (`subject_name`,`subject_name_en`,`subject_code`,`description`,`is_active`)
SELECT 'ሲኒማቶግራፊ እና አድቫንስ ካሜራ', 'Cinematography & Advanced Camera', 'd_cinematography', 'በBlackmagic 6K Pro እና 5D Mark IV ካሜራዎች የምስል ቅንብር፣ የሌንስ አጠቃቀምና የእይታ ትረካ።', 1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE subject_code = 'd_cinematography');
INSERT INTO `subjects` (`subject_name`,`subject_name_en`,`subject_code`,`description`,`is_active`)
SELECT 'የሲኒማ መብራት ስርጭት (Lighting)', 'Cinema & Studio Lighting', 'd_lighting', 'በአፐርቸር እና አምራን የሲኒማ መብራቶች የብርሃን ስርጭት፣ ስሜት መፍጠርና የስቱዲዮ ብርሃን ዲዛይን።', 1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE subject_code = 'd_lighting');
INSERT INTO `subjects` (`subject_name`,`subject_name_en`,`subject_code`,`description`,`is_active`)
SELECT 'የፊልም ትወና እና የድምፅ አጠቃቀም', 'Screen Acting & Voice Projection', 'd_acting', 'ለካሜራ የሚመጥን ተፈጥሯዊ ትወና፣ የገፀ-ባህሪ ውህደት፣ ሞኖሎግ እና የቮይስ-ኦቨር ትወና።', 1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE subject_code = 'd_acting');
INSERT INTO `subjects` (`subject_name`,`subject_name_en`,`subject_code`,`description`,`is_active`)
SELECT 'ቪዲዮ ኤዲቲንግ እና ከለር ግሬዲንግ', 'Video Editing & Color Grading', 'd_editing', 'በPremiere Pro እና DaVinci Resolve የፊልም ቅንብር፣ ሪትም መጠበቅ፣ ትሬለር ስራና የቀለም እርማት።', 1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE subject_code = 'd_editing');
INSERT INTO `subjects` (`subject_name`,`subject_name_en`,`subject_code`,`description`,`is_active`)
SELECT 'ድምፅ ቀረፃ እና ሳውንድ ዲዛይን', 'Production Sound & Sound Design', 'd_sound', 'በቀረፃ ወቅት ጥራት ያለው ድምፅ መቅዳት፣ ፎሊ፣ ADR እና የድህረ-ምርት የድምፅ ዲዛይን።', 1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE subject_code = 'd_sound');
INSERT INTO `subjects` (`subject_name`,`subject_name_en`,`subject_code`,`description`,`is_active`)
SELECT 'ፕሮፌሽናል ፎቶግራፊ', 'Professional Photography', 'd_photography', 'የካሜራ ቅንብር፣ የብርሃን ልኬት፣ የዶክመንተሪና የስቱዲዮ ውጪ የፎቶግራፍ ጥበብ።', 1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE subject_code = 'd_photography');
INSERT INTO `subjects` (`subject_name`,`subject_name_en`,`subject_code`,`description`,`is_active`)
SELECT 'ፕሮዲውሲንግ እና ፕሮዳክሽን ማኔጅመንት', 'Film Producing & Production Management', 'd_producing', 'የፊልም በጀት ዝግጅት፣ የቀረፃ መርሃግብር፣ የቡድን አመራር እና የገበያና ፌስቲቫል ስርጭት።', 1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE subject_code = 'd_producing');
INSERT INTO `subjects` (`subject_name`,`subject_name_en`,`subject_code`,`description`,`is_active`)
SELECT 'ቪዥዋል ኢፌክት እና ሞሽን ግራፊክስ', 'Visual Effects (VFX) & Motion Graphics', 'd_vfx', 'በAfter Effects የቪዥዋል ኢፌክት ቅንብር፣ ክሮማ ኪይ እና የሞሽን ግራፊክስ ዲዛይን።', 1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE subject_code = 'd_vfx');
INSERT INTO `subjects` (`subject_name`,`subject_name_en`,`subject_code`,`description`,`is_active`)
SELECT 'ዶክሜንተሪ፣ የፊልም ሪሰርች እና ሂስና ትንታኔ', 'Documentary, Film Research & Criticism', 'd_documentary', 'የዶክመንተሪ ፊልም አሰራር፣ የፊልም ጥናትና ምርምር እንዲሁም ቅርጻዊ ሂስና ትንታኔ።', 1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE subject_code = 'd_documentary');
INSERT INTO `subjects` (`subject_name`,`subject_name_en`,`subject_code`,`description`,`is_active`)
SELECT 'ዲጂታል ሚዲያ፣ ግራፊክስ እና ፖርትፎሊዮ ብራንዲንግ', 'Digital Media, Graphics & Portfolio Branding', 'd_digital', 'የፊልም ፖስተርና ግራፊክስ ዲዛይን፣ የዲጂታል ይዘት ፈጠራ እና የባለሙያ ፖርትፎሊዮ ግንባታ።', 1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE subject_code = 'd_digital');

-- ── 6 teacher accounts (official faculty) — demo password: Endrias2026!
INSERT INTO `users` (`username`,`email`,`full_name`,`role`,`password_hash`,`is_active`)
SELECT 'alazar.tilahun', 'alazar.tilahun@endrias.edu.et', 'አልዓዛር ጥላሁን', 'teacher', '$2y$12$z2MkvR.upASt6b.4ePBeSOu5ZE/1p4To3pvNxx59ob2Ort2A/pcju', 1
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'alazar.tilahun');
INSERT INTO `users` (`username`,`email`,`full_name`,`role`,`password_hash`,`is_active`)
SELECT 'henok.ayele', 'henok.ayele@endrias.edu.et', 'ሔኖክ አየለ', 'teacher', '$2y$12$z2MkvR.upASt6b.4ePBeSOu5ZE/1p4To3pvNxx59ob2Ort2A/pcju', 1
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'henok.ayele');
INSERT INTO `users` (`username`,`email`,`full_name`,`role`,`password_hash`,`is_active`)
SELECT 'habtamu.sefiw', 'habtamu.sefiw@endrias.edu.et', 'ሐብታሙ ሰፊው መኮንን', 'teacher', '$2y$12$z2MkvR.upASt6b.4ePBeSOu5ZE/1p4To3pvNxx59ob2Ort2A/pcju', 1
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'habtamu.sefiw');
INSERT INTO `users` (`username`,`email`,`full_name`,`role`,`password_hash`,`is_active`)
SELECT 'zewdu.lingereh', 'zewdu.lingereh@endrias.edu.et', 'ዘውዱ ልንገርህ', 'teacher', '$2y$12$z2MkvR.upASt6b.4ePBeSOu5ZE/1p4To3pvNxx59ob2Ort2A/pcju', 1
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'zewdu.lingereh');
INSERT INTO `users` (`username`,`email`,`full_name`,`role`,`password_hash`,`is_active`)
SELECT 'elias.mada', 'elias.mada@endrias.edu.et', 'ኤልያስ ማዳ', 'teacher', '$2y$12$z2MkvR.upASt6b.4ePBeSOu5ZE/1p4To3pvNxx59ob2Ort2A/pcju', 1
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'elias.mada');
INSERT INTO `users` (`username`,`email`,`full_name`,`role`,`password_hash`,`is_active`)
SELECT 'dagmawi.abebe', 'dagmawi.abebe@endrias.edu.et', 'ዳግማዊ አበበ', 'teacher', '$2y$12$z2MkvR.upASt6b.4ePBeSOu5ZE/1p4To3pvNxx59ob2Ort2A/pcju', 1
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'dagmawi.abebe');

-- ── class-subject offerings (duration per term policy 056) ───────────
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_digital'), 'SEMESTER_ONLY', @demo_term1
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_digital'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_acting'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_photography'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_photography'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_directing'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting'), 'SEMESTER_ONLY', @demo_term1
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_acting'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_directing'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_sound'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), 'SEMESTER_ONLY', @demo_term1
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_sound'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_producing'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_producing'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), 'FULL_YEAR', NULL
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), 'SEMESTER_ONLY', @demo_term1
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx'));
INSERT INTO `class_subjects` (`class_id`,`subject_id`,`duration_type`,`term_id`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), 'SEMESTER_ONLY', @demo_term1
WHERE NOT EXISTS (SELECT 1 FROM class_subjects cs WHERE cs.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND cs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting'));

-- ── teacher assignments (homeroom + subject teachers) ────────────────
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_class_teacher`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'elias.mada'), (SELECT id FROM classes WHERE class_code = 'd_youth'), NULL, @demo_year, 1, 'active', 1, 'homeroom'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'elias.mada') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND ta.subject_key = 0 AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'zewdu.lingereh'), (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_digital'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'zewdu.lingereh') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_digital') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'elias.mada'), (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_acting'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'elias.mada') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'habtamu.sefiw'), (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'habtamu.sefiw') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'zewdu.lingereh'), (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_photography'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'zewdu.lingereh') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_photography') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_class_teacher`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'zewdu.lingereh'), (SELECT id FROM classes WHERE class_code = 'd_cert1'), NULL, @demo_year, 1, 'active', 1, 'homeroom'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'zewdu.lingereh') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND ta.subject_key = 0 AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'henok.ayele'), (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_directing'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'henok.ayele') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'henok.ayele'), (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'henok.ayele') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'dagmawi.abebe'), (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'dagmawi.abebe') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'habtamu.sefiw'), (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'habtamu.sefiw') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'elias.mada'), (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_acting'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'elias.mada') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_class_teacher`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'alazar.tilahun'), (SELECT id FROM classes WHERE class_code = 'd_dipl4'), NULL, @demo_year, 1, 'active', 1, 'homeroom'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'alazar.tilahun') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND ta.subject_key = 0 AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'henok.ayele'), (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_directing'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'henok.ayele') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'dagmawi.abebe'), (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'dagmawi.abebe') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'habtamu.sefiw'), (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'habtamu.sefiw') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'habtamu.sefiw'), (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_sound'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'habtamu.sefiw') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'zewdu.lingereh'), (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'zewdu.lingereh') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'zewdu.lingereh'), (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'zewdu.lingereh') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_class_teacher`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'dagmawi.abebe'), (SELECT id FROM classes WHERE class_code = 'd_av9'), NULL, @demo_year, 1, 'active', 1, 'homeroom'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'dagmawi.abebe') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND ta.subject_key = 0 AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'dagmawi.abebe'), (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'dagmawi.abebe') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'habtamu.sefiw'), (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'habtamu.sefiw') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'dagmawi.abebe'), (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'dagmawi.abebe') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'habtamu.sefiw'), (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_sound'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'habtamu.sefiw') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_class_teacher`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'habtamu.sefiw'), (SELECT id FROM classes WHERE class_code = 'd_adv'), NULL, @demo_year, 1, 'active', 1, 'homeroom'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'habtamu.sefiw') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND ta.subject_key = 0 AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'alazar.tilahun'), (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_producing'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'alazar.tilahun') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_producing') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'zewdu.lingereh'), (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'zewdu.lingereh') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'zewdu.lingereh'), (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'zewdu.lingereh') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND ta.academic_year_id = @demo_year);
INSERT INTO `teacher_assignments` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`is_primary`,`status`,`is_active`,`assignment_role`)
SELECT (SELECT id FROM users WHERE username = 'dagmawi.abebe'), (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), @demo_year, 1, 'active', 1, 'primary'
WHERE NOT EXISTS (SELECT 1 FROM teacher_assignments ta WHERE ta.teacher_id = (SELECT id FROM users WHERE username = 'dagmawi.abebe') AND ta.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND ta.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND ta.academic_year_id = @demo_year);

-- ── class enrollments (65 demo students) ─────────────────────────────
INSERT INTO `class_enrollments` (`member_id`,`class_id`,`academic_year_id`,`enrolled_at`,`status`)
SELECT m.id, (SELECT id FROM classes WHERE class_code = 'd_dipl4'), @demo_year, m.registered_at, 'active'
FROM members m WHERE m.member_code IN ('C-YBZPEYJGAK', 'C-EXYKWXPWKL', 'C-RE7RTUY65Z', 'C-6E5LRUB2G6', 'C-5VER6QD7F5', 'C-46T76GJP2F', 'C-UUSY2ZUVSV', 'C-4EUYLPYU5H', 'C-3VGMQD65RC', 'C-2STNA733US', 'C-5GG5VSN5NR', 'C-7L37NC44ER', 'C-4WYP2P2Y4N', 'C-KCNNLF5Y62', 'C-XAWXSNMRLD', 'C-WYJTKMVFUR', 'C-5JRSJPA7AC', 'C-CRG74ENEPD', 'C-GVSDS4RPJA', 'C-RXKXY67ZR5', 'C-SBVEBRVJML', 'C-3BJD2RYK62')
  AND NOT EXISTS (SELECT 1 FROM class_enrollments ce WHERE ce.member_id = m.id AND ce.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND ce.academic_year_id = @demo_year);
INSERT INTO `class_enrollments` (`member_id`,`class_id`,`academic_year_id`,`enrolled_at`,`status`)
SELECT m.id, (SELECT id FROM classes WHERE class_code = 'd_cert1'), @demo_year, m.registered_at, 'active'
FROM members m WHERE m.member_code IN ('C-UC32R6EGG2', 'C-X4LLLSFRAW', 'C-SWN4M7ZN7J', 'C-KDHELT4WPS', 'C-SGEESYZXDB', 'C-4JJ4PFSTJM', 'C-SKZVWRW76H', 'C-AFVKH6KLGH', 'C-DCXDK7UTM4', 'C-WJWDH6U6LT', 'C-EPBNQU6ZEG', 'C-BNWZJXBK5Y', 'C-JTEXJ7HC5T', 'C-NENN2UV4VA')
  AND NOT EXISTS (SELECT 1 FROM class_enrollments ce WHERE ce.member_id = m.id AND ce.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND ce.academic_year_id = @demo_year);
INSERT INTO `class_enrollments` (`member_id`,`class_id`,`academic_year_id`,`enrolled_at`,`status`)
SELECT m.id, (SELECT id FROM classes WHERE class_code = 'd_av9'), @demo_year, m.registered_at, 'active'
FROM members m WHERE m.member_code IN ('C-7JA4A7K7FT', 'C-4WPECNCPM5', 'C-53DRHHRTJ7', 'C-3Q23VS6PZ7', 'C-2JEV6M3Y6L', 'C-RVPRJXUNRG', 'C-TUP7YJAVZ4', 'C-LNXPEMBLPS', 'C-GYT5TQVCZ2')
  AND NOT EXISTS (SELECT 1 FROM class_enrollments ce WHERE ce.member_id = m.id AND ce.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND ce.academic_year_id = @demo_year);
INSERT INTO `class_enrollments` (`member_id`,`class_id`,`academic_year_id`,`enrolled_at`,`status`)
SELECT m.id, (SELECT id FROM classes WHERE class_code = 'd_adv'), @demo_year, m.registered_at, 'active'
FROM members m WHERE m.member_code IN ('C-NMHQFMJPDJ', 'C-UWNVG53WRG', 'C-2A4M5P44VB', 'C-F5764YDFK7', 'C-3LZLSJWQJH', 'C-TJBSLRX3BZ', 'C-TFCVKSL6JR', 'C-LM4VWRSUJN')
  AND NOT EXISTS (SELECT 1 FROM class_enrollments ce WHERE ce.member_id = m.id AND ce.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND ce.academic_year_id = @demo_year);
INSERT INTO `class_enrollments` (`member_id`,`class_id`,`academic_year_id`,`enrolled_at`,`status`)
SELECT m.id, (SELECT id FROM classes WHERE class_code = 'd_youth'), @demo_year, m.registered_at, 'active'
FROM members m WHERE m.member_code IN ('B-XQ4DVRKC74', 'B-EC5Q5Q2YKE', 'B-6KREMM23J2', 'B-AAHJ7FBGA6', 'B-TA5HRN2WWQ', 'B-ABXFYKBA35', 'B-JJ4EU3LDEF', 'B-F425LBLXUV', 'B-JASQMCRHWP', 'B-N7RUDA43C4', 'B-C7QCHXVNHN', 'B-FNCMTT6CSL')
  AND NOT EXISTS (SELECT 1 FROM class_enrollments ce WHERE ce.member_id = m.id AND ce.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND ce.academic_year_id = @demo_year);

-- ── weekly timetable ──────────────────────────────────────────────────
-- working days: Mon-Fri (official site schedule: "Mon–Fri or Weekend")
INSERT INTO `timetable_class_days` (`class_id`,`academic_year_id`,`working_days`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), @demo_year, '1,2,3,4,5'
WHERE NOT EXISTS (SELECT 1 FROM timetable_class_days WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND academic_year_id = @demo_year);
INSERT INTO `timetable_class_days` (`class_id`,`academic_year_id`,`working_days`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), @demo_year, '1,2,3,4,5'
WHERE NOT EXISTS (SELECT 1 FROM timetable_class_days WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND academic_year_id = @demo_year);
INSERT INTO `timetable_class_days` (`class_id`,`academic_year_id`,`working_days`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), @demo_year, '1,2,3,4,5'
WHERE NOT EXISTS (SELECT 1 FROM timetable_class_days WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND academic_year_id = @demo_year);
INSERT INTO `timetable_class_days` (`class_id`,`academic_year_id`,`working_days`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), @demo_year, '1,2,3,4,5'
WHERE NOT EXISTS (SELECT 1 FROM timetable_class_days WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND academic_year_id = @demo_year);
INSERT INTO `timetable_class_days` (`class_id`,`academic_year_id`,`working_days`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), @demo_year, '1,2,3,4,5'
WHERE NOT EXISTS (SELECT 1 FROM timetable_class_days WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND academic_year_id = @demo_year);
-- school periods (seeded only when the table is empty)
INSERT INTO `timetable_periods` (`label`,`start_time`,`end_time`,`is_break`,`sort_order`)
SELECT 'Period 1', '08:00:00', '09:00:00', 0, 1 WHERE NOT EXISTS (SELECT 1 FROM timetable_periods);
INSERT INTO `timetable_periods` (`label`,`start_time`,`end_time`,`is_break`,`sort_order`)
SELECT 'Period 2', '09:00:00', '10:00:00', 0, 2 WHERE NOT EXISTS (SELECT 1 FROM timetable_periods);
INSERT INTO `timetable_periods` (`label`,`start_time`,`end_time`,`is_break`,`sort_order`)
SELECT 'Period 3', '10:00:00', '11:00:00', 0, 3 WHERE NOT EXISTS (SELECT 1 FROM timetable_periods);
INSERT INTO `timetable_periods` (`label`,`start_time`,`end_time`,`is_break`,`sort_order`)
SELECT 'Period 4', '11:00:00', '12:00:00', 0, 4 WHERE NOT EXISTS (SELECT 1 FROM timetable_periods);
INSERT INTO `timetable_periods` (`label`,`start_time`,`end_time`,`is_break`,`sort_order`)
SELECT 'Period 5', '13:00:00', '14:00:00', 0, 5 WHERE NOT EXISTS (SELECT 1 FROM timetable_periods);
INSERT INTO `timetable_periods` (`label`,`start_time`,`end_time`,`is_break`,`sort_order`)
SELECT 'Period 6', '14:00:00', '15:00:00', 0, 6 WHERE NOT EXISTS (SELECT 1 FROM timetable_periods);
INSERT INTO `timetable_periods` (`label`,`start_time`,`end_time`,`is_break`,`sort_order`)
SELECT 'Period 7', '15:00:00', '16:00:00', 0, 7 WHERE NOT EXISTS (SELECT 1 FROM timetable_periods);
INSERT INTO `timetable_periods` (`label`,`start_time`,`end_time`,`is_break`,`sort_order`)
SELECT 'Period 8', '16:00:00', '17:00:00', 0, 8 WHERE NOT EXISTS (SELECT 1 FROM timetable_periods);
-- weekly lesson entries: 2 lessons per class-day (Period 1 + Period 2)
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 1, (SELECT id FROM subjects WHERE subject_code = 'd_acting'), (SELECT id FROM users WHERE username = 'elias.mada'), 'Editing Lab'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 1);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 1, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'Classroom A'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 1);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 2, (SELECT id FROM subjects WHERE subject_code = 'd_photography'), (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'Classroom A'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 2);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 2, (SELECT id FROM subjects WHERE subject_code = 'd_digital'), (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'Classroom B'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 2);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 3, (SELECT id FROM subjects WHERE subject_code = 'd_acting'), (SELECT id FROM users WHERE username = 'elias.mada'), 'Classroom B'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 3);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 3, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'Studio 1'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 3);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 4, (SELECT id FROM subjects WHERE subject_code = 'd_photography'), (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'Studio 1'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 4);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 4, (SELECT id FROM subjects WHERE subject_code = 'd_digital'), (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'Studio 2'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 4);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 5, (SELECT id FROM subjects WHERE subject_code = 'd_acting'), (SELECT id FROM users WHERE username = 'elias.mada'), 'Studio 2'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 5);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 5, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'Editing Lab'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 5);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 1, (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting'), (SELECT id FROM users WHERE username = 'henok.ayele'), 'Editing Lab'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 1);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 1, (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'Classroom A'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 1);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 2, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'Classroom A'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 2);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 2, (SELECT id FROM subjects WHERE subject_code = 'd_acting'), (SELECT id FROM users WHERE username = 'elias.mada'), 'Classroom B'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 2);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 3, (SELECT id FROM subjects WHERE subject_code = 'd_directing'), (SELECT id FROM users WHERE username = 'henok.ayele'), 'Classroom B'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 3);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 3, (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting'), (SELECT id FROM users WHERE username = 'henok.ayele'), 'Studio 1'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 3);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 4, (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'Studio 1'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 4);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 4, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'Studio 2'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 4);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 5, (SELECT id FROM subjects WHERE subject_code = 'd_acting'), (SELECT id FROM users WHERE username = 'elias.mada'), 'Studio 2'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 5);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 5, (SELECT id FROM subjects WHERE subject_code = 'd_directing'), (SELECT id FROM users WHERE username = 'henok.ayele'), 'Editing Lab'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 5);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 1, (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'Editing Lab'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 1);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 1, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'Classroom A'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 1);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 2, (SELECT id FROM subjects WHERE subject_code = 'd_sound'), (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'Classroom A'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 2);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 2, (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'Classroom B'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 2);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 3, (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'Classroom B'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 3);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 3, (SELECT id FROM subjects WHERE subject_code = 'd_directing'), (SELECT id FROM users WHERE username = 'henok.ayele'), 'Studio 1'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 3);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 4, (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'Studio 1'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 4);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 4, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'Studio 2'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 4);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 5, (SELECT id FROM subjects WHERE subject_code = 'd_sound'), (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'Studio 2'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 5);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 5, (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'Editing Lab'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 5);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 1, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'Editing Lab'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 1);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 1, (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'Classroom A'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 1);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 2, (SELECT id FROM subjects WHERE subject_code = 'd_sound'), (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'Classroom A'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 2);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 2, (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'Classroom B'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 2);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 3, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'Classroom B'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 3);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 3, (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'Studio 1'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 3);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 4, (SELECT id FROM subjects WHERE subject_code = 'd_sound'), (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'Studio 1'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 4);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 4, (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'Studio 2'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 4);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 5, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'Studio 2'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 5);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 5, (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'Editing Lab'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 5);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 1, (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'Editing Lab'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 1);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 1, (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'Classroom A'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 1);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 2, (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'Classroom A'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 2);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 2, (SELECT id FROM subjects WHERE subject_code = 'd_producing'), (SELECT id FROM users WHERE username = 'alazar.tilahun'), 'Classroom B'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 2);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 3, (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'Classroom B'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 3);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 3, (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'Studio 1'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 3);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 4, (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'Studio 1'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 4);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 4, (SELECT id FROM subjects WHERE subject_code = 'd_producing'), (SELECT id FROM users WHERE username = 'alazar.tilahun'), 'Studio 2'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 4);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1), 5, (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'Studio 2'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 0,1) AND te.day_of_week = 5);
INSERT INTO `timetable_entries` (`class_id`,`period_id`,`day_of_week`,`subject_id`,`teacher_id`,`room`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1), 5, (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'Editing Lab'
WHERE NOT EXISTS (SELECT 1 FROM timetable_entries te WHERE te.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND te.period_id = (SELECT id FROM timetable_periods ORDER BY sort_order LIMIT 1,1) AND te.day_of_week = 5);

-- ── assessments + records + submissions (term 1) ─────────────────────
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_digital'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_digital') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_digital'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_digital') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_digital'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_digital') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_acting'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_acting'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_acting'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_photography'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_photography') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_photography'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_photography') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_photography'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_photography') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_directing'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_directing'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_directing'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_acting'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_acting'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_acting'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_directing'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_directing'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_directing'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_sound'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_sound'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_sound'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_sound'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_sound'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_sound'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_producing'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_producing') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_producing'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_producing') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_producing'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_producing') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), @demo_year, @demo_term1, 'Quiz 1', 'quiz', 10.00, 10.00, '2026-10-12', 1, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND a.term_id = @demo_term1 AND a.assessment_type = 'quiz');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), @demo_year, @demo_term1, 'Assignment 1', 'assignment', 10.00, 10.00, '2026-11-02', 2, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND a.term_id = @demo_term1 AND a.assessment_type = 'assignment');
INSERT INTO `assessments` (`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_name`,`assessment_type`,`weight_percentage`,`max_score`,`due_date`,`assessment_order`,`is_published`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), @demo_year, @demo_term1, 'Midterm 1', 'midterm', 40.00, 40.00, '2026-11-20', 3, 1
WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND a.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND a.term_id = @demo_term1 AND a.assessment_type = 'midterm');

-- score formula: deterministic 50%–99% per (member, assessment, subject)
INSERT INTO `academic_records` (`member_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`score`,`max_score`)
SELECT m.id, a.class_id, a.subject_id, @demo_year, @demo_term1, a.id,
       ROUND(a.max_score * (0.50 + MOD(m.id * 13 + a.id * 29 + s.id * 7, 50) / 100.0), 2), a.max_score
FROM assessments a
JOIN subjects s ON s.id = a.subject_id
JOIN classes c ON c.id = a.class_id
JOIN class_enrollments ce ON ce.class_id = a.class_id AND ce.academic_year_id = @demo_year AND ce.status = 'active'
JOIN members m ON m.id = ce.member_id
WHERE c.class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv') AND a.term_id = @demo_term1
  AND NOT EXISTS (SELECT 1 FROM academic_records ar WHERE ar.assessment_id = a.id AND ar.member_id = m.id);

INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'zewdu.lingereh'), (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_digital'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_digital') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_digital') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'zewdu.lingereh') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_digital') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'elias.mada'), (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_acting'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'elias.mada') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'habtamu.sefiw'), (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'habtamu.sefiw') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'zewdu.lingereh'), (SELECT id FROM classes WHERE class_code = 'd_youth'), (SELECT id FROM subjects WHERE subject_code = 'd_photography'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_photography') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_photography') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'zewdu.lingereh') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_photography') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'henok.ayele'), (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_directing'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'henok.ayele') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'henok.ayele'), (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'henok.ayele') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'dagmawi.abebe'), (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'dagmawi.abebe') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'habtamu.sefiw'), (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'habtamu.sefiw') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'elias.mada'), (SELECT id FROM classes WHERE class_code = 'd_cert1'), (SELECT id FROM subjects WHERE subject_code = 'd_acting'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'elias.mada') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'henok.ayele'), (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_directing'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'henok.ayele') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'dagmawi.abebe'), (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'dagmawi.abebe') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'habtamu.sefiw'), (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'habtamu.sefiw') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'habtamu.sefiw'), (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_sound'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'habtamu.sefiw') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'zewdu.lingereh'), (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'zewdu.lingereh') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'zewdu.lingereh'), (SELECT id FROM classes WHERE class_code = 'd_dipl4'), (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'zewdu.lingereh') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'dagmawi.abebe'), (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'dagmawi.abebe') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'habtamu.sefiw'), (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_editing'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'habtamu.sefiw') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'dagmawi.abebe'), (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'dagmawi.abebe') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'habtamu.sefiw'), (SELECT id FROM classes WHERE class_code = 'd_av9'), (SELECT id FROM subjects WHERE subject_code = 'd_sound'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'habtamu.sefiw') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'alazar.tilahun'), (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_producing'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_producing') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_producing') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'alazar.tilahun') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_producing') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'zewdu.lingereh'), (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'zewdu.lingereh') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'zewdu.lingereh'), (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'zewdu.lingereh') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND gs.submission_type = 'marklist');
INSERT INTO `grade_submissions` (`teacher_id`,`class_id`,`subject_id`,`academic_year_id`,`term_id`,`assessment_id`,`submission_type`,`status`,`student_count`,`average_score`,`present_count`,`absent_count`,`late_count`,`excused_count`,`submitted_at`)
SELECT (SELECT id FROM users WHERE username = 'dagmawi.abebe'), (SELECT id FROM classes WHERE class_code = 'd_adv'), (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), @demo_year, @demo_term1,
       (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND term_id = @demo_term1 AND assessment_type = 'midterm'),
       'marklist', 'submitted',
       (SELECT COUNT(*) FROM class_enrollments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND academic_year_id = @demo_year AND status = 'active'),
       ROUND((SELECT AVG(ar.score / ar.max_score * 100) FROM academic_records ar WHERE ar.term_id = @demo_term1 AND ar.assessment_id IN (SELECT id FROM assessments WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND term_id = @demo_term1)), 2),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'present'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'absent'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'late'),
       (SELECT COUNT(*) FROM attendance WHERE class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND attendance_date = '2026-11-20' AND status = 'excused'),
       '2026-11-21 09:30:00'
WHERE NOT EXISTS (SELECT 1 FROM grade_submissions gs WHERE gs.teacher_id = (SELECT id FROM users WHERE username = 'dagmawi.abebe') AND gs.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND gs.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND gs.submission_type = 'marklist');

-- ── class-day attendance (14 school days, Nov 2–20 2026) ─────────────
INSERT INTO `attendance` (`member_id`,`class_id`,`academic_year_id`,`attendance_date`,`status`,`check_in_time`,`recorded_by`)
SELECT m.id, ce.class_id, @demo_year, d.dt,
       CASE WHEN MOD(m.id * 7 + d.ord * 13, 100) < 82 THEN 'present'
            WHEN MOD(m.id * 7 + d.ord * 13, 100) < 90 THEN 'late'
            WHEN MOD(m.id * 7 + d.ord * 13, 100) < 95 THEN 'absent'
            ELSE 'excused' END,
       CASE WHEN MOD(m.id * 7 + d.ord * 13, 100) < 82 THEN SEC_TO_TIME(7 * 3600 + MOD(m.id * 37 + d.ord * 11, 1200))
            WHEN MOD(m.id * 7 + d.ord * 13, 100) < 90 THEN SEC_TO_TIME(8 * 3600 + MOD(m.id * 37 + d.ord * 11, 1800))
            ELSE NULL END,
       (SELECT u.id FROM teacher_assignments ta JOIN users u ON u.id = ta.teacher_id
         WHERE ta.class_id = ce.class_id AND ta.is_class_teacher = 1 AND ta.is_active = 1
           AND (ta.academic_year_id IS NULL OR ta.academic_year_id = @demo_year) LIMIT 1)
FROM members m
JOIN class_enrollments ce ON ce.member_id = m.id AND ce.academic_year_id = @demo_year AND ce.status = 'active'
JOIN classes c ON c.id = ce.class_id
CROSS JOIN (SELECT '2026-11-02' dt, 1 ord UNION ALL SELECT '2026-11-03', 2 UNION ALL SELECT '2026-11-04', 3 UNION ALL SELECT '2026-11-05', 4 UNION ALL SELECT '2026-11-09', 5 UNION ALL SELECT '2026-11-10', 6 UNION ALL SELECT '2026-11-11', 7 UNION ALL SELECT '2026-11-12', 8 UNION ALL SELECT '2026-11-13', 9 UNION ALL SELECT '2026-11-16', 10 UNION ALL SELECT '2026-11-17', 11 UNION ALL SELECT '2026-11-18', 12 UNION ALL SELECT '2026-11-19', 13 UNION ALL SELECT '2026-11-20', 14) d
WHERE c.class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv')
  AND NOT EXISTS (SELECT 1 FROM attendance a2 WHERE a2.member_id = m.id AND a2.attendance_date = d.dt);

-- ── per-lesson attendance sessions (last 3 school days) ──────────────
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_acting'), '2026-11-18', 1, (SELECT id FROM users WHERE username = 'elias.mada'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND s2.session_date = '2026-11-18' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), '2026-11-18', 2, (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND s2.session_date = '2026-11-18' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND s2.lesson_no = 2);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_photography'), '2026-11-19', 1, (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND s2.session_date = '2026-11-19' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_photography') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_digital'), '2026-11-19', 2, (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND s2.session_date = '2026-11-19' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_digital') AND s2.lesson_no = 2);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_acting'), '2026-11-20', 1, (SELECT id FROM users WHERE username = 'elias.mada'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND s2.session_date = '2026-11-20' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_youth'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), '2026-11-20', 2, (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_youth') AND s2.session_date = '2026-11-20' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND s2.lesson_no = 2);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_directing'), '2026-11-18', 1, (SELECT id FROM users WHERE username = 'henok.ayele'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND s2.session_date = '2026-11-18' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting'), '2026-11-18', 2, (SELECT id FROM users WHERE username = 'henok.ayele'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND s2.session_date = '2026-11-18' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_scriptwriting') AND s2.lesson_no = 2);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), '2026-11-19', 1, (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND s2.session_date = '2026-11-19' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), '2026-11-19', 2, (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND s2.session_date = '2026-11-19' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND s2.lesson_no = 2);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_acting'), '2026-11-20', 1, (SELECT id FROM users WHERE username = 'elias.mada'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND s2.session_date = '2026-11-20' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_acting') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_cert1'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_directing'), '2026-11-20', 2, (SELECT id FROM users WHERE username = 'henok.ayele'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_cert1') AND s2.session_date = '2026-11-20' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND s2.lesson_no = 2);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), '2026-11-18', 1, (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND s2.session_date = '2026-11-18' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_directing'), '2026-11-18', 2, (SELECT id FROM users WHERE username = 'henok.ayele'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND s2.session_date = '2026-11-18' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_directing') AND s2.lesson_no = 2);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), '2026-11-19', 1, (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND s2.session_date = '2026-11-19' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), '2026-11-19', 2, (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND s2.session_date = '2026-11-19' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND s2.lesson_no = 2);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_sound'), '2026-11-20', 1, (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND s2.session_date = '2026-11-20' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_dipl4'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), '2026-11-20', 2, (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_dipl4') AND s2.session_date = '2026-11-20' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND s2.lesson_no = 2);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), '2026-11-18', 1, (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND s2.session_date = '2026-11-18' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), '2026-11-18', 2, (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND s2.session_date = '2026-11-18' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND s2.lesson_no = 2);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_sound'), '2026-11-19', 1, (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND s2.session_date = '2026-11-19' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_sound') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_cinematography'), '2026-11-19', 2, (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND s2.session_date = '2026-11-19' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_cinematography') AND s2.lesson_no = 2);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_editing'), '2026-11-20', 1, (SELECT id FROM users WHERE username = 'habtamu.sefiw'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND s2.session_date = '2026-11-20' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_editing') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_av9'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), '2026-11-20', 2, (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_av9') AND s2.session_date = '2026-11-20' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND s2.lesson_no = 2);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), '2026-11-18', 1, (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND s2.session_date = '2026-11-18' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), '2026-11-18', 2, (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND s2.session_date = '2026-11-18' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND s2.lesson_no = 2);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_lighting'), '2026-11-19', 1, (SELECT id FROM users WHERE username = 'dagmawi.abebe'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND s2.session_date = '2026-11-19' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_lighting') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_producing'), '2026-11-19', 2, (SELECT id FROM users WHERE username = 'alazar.tilahun'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND s2.session_date = '2026-11-19' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_producing') AND s2.lesson_no = 2);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_documentary'), '2026-11-20', 1, (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND s2.session_date = '2026-11-20' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_documentary') AND s2.lesson_no = 1);
INSERT INTO `attendance_sessions` (`class_id`,`academic_year_id`,`subject_id`,`session_date`,`lesson_no`,`teacher_id`,`status`)
SELECT (SELECT id FROM classes WHERE class_code = 'd_adv'), @demo_year, (SELECT id FROM subjects WHERE subject_code = 'd_vfx'), '2026-11-20', 2, (SELECT id FROM users WHERE username = 'zewdu.lingereh'), 'submitted'
WHERE NOT EXISTS (SELECT 1 FROM attendance_sessions s2 WHERE s2.class_id = (SELECT id FROM classes WHERE class_code = 'd_adv') AND s2.session_date = '2026-11-20' AND s2.subject_id = (SELECT id FROM subjects WHERE subject_code = 'd_vfx') AND s2.lesson_no = 2);
INSERT INTO `attendance_session_records` (`session_id`,`member_id`,`status`,`recorded_by`)
SELECT s.id, m.id,
       CASE WHEN MOD(m.id * 7 + DAYOFYEAR(s.session_date) * 13 + s.lesson_no * 17, 100) < 84 THEN 'present'
            WHEN MOD(m.id * 7 + DAYOFYEAR(s.session_date) * 13 + s.lesson_no * 17, 100) < 92 THEN 'late'
            WHEN MOD(m.id * 7 + DAYOFYEAR(s.session_date) * 13 + s.lesson_no * 17, 100) < 97 THEN 'absent'
            ELSE 'excused' END,
       s.teacher_id
FROM attendance_sessions s
JOIN class_enrollments ce ON ce.class_id = s.class_id AND ce.academic_year_id = @demo_year AND ce.status = 'active'
JOIN members m ON m.id = ce.member_id
WHERE s.class_id IN (SELECT id FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv'))
  AND s.session_date IN ('2026-11-18', '2026-11-19', '2026-11-20')
  AND NOT EXISTS (SELECT 1 FROM attendance_session_records r2 WHERE r2.session_id = s.id AND r2.member_id = m.id);
UPDATE `attendance_sessions` s SET
  s.present_count = (SELECT COUNT(*) FROM attendance_session_records r WHERE r.session_id = s.id AND r.status = 'present'),
  s.absent_count  = (SELECT COUNT(*) FROM attendance_session_records r WHERE r.session_id = s.id AND r.status = 'absent'),
  s.late_count    = (SELECT COUNT(*) FROM attendance_session_records r WHERE r.session_id = s.id AND r.status = 'late'),
  s.excused_count = (SELECT COUNT(*) FROM attendance_session_records r WHERE r.session_id = s.id AND r.status = 'excused')
WHERE s.id IN (SELECT id FROM (SELECT id FROM attendance_sessions WHERE class_id IN (SELECT id FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv')) AND session_date IN ('2026-11-18', '2026-11-19', '2026-11-20')) t);

-- ── school calendar (holidays of 2019 E.C.) ───────────────────────────
INSERT INTO `school_holidays` (`title`,`title_am`,`date_from`,`date_to`,`type`,`created_by`)
SELECT 'Genna (Ethiopian Christmas)', NULL, '2026-01-19', '2026-01-19', 'holiday', (SELECT id FROM users WHERE username = 'alazar.tilahun')
WHERE NOT EXISTS (SELECT 1 FROM school_holidays WHERE title = 'Genna (Ethiopian Christmas)' AND date_from = '2026-01-19');
INSERT INTO `school_holidays` (`title`,`title_am`,`date_from`,`date_to`,`type`,`created_by`)
SELECT 'Timket (Epiphany)', NULL, '2026-01-20', '2026-01-20', 'holiday', (SELECT id FROM users WHERE username = 'alazar.tilahun')
WHERE NOT EXISTS (SELECT 1 FROM school_holidays WHERE title = 'Timket (Epiphany)' AND date_from = '2026-01-20');
INSERT INTO `school_holidays` (`title`,`title_am`,`date_from`,`date_to`,`type`,`created_by`)
SELECT 'Fasika (Easter)', NULL, '2026-04-12', '2026-04-12', 'holiday', (SELECT id FROM users WHERE username = 'alazar.tilahun')
WHERE NOT EXISTS (SELECT 1 FROM school_holidays WHERE title = 'Fasika (Easter)' AND date_from = '2026-04-12');
INSERT INTO `school_holidays` (`title`,`title_am`,`date_from`,`date_to`,`type`,`created_by`)
SELECT 'St. George Day', NULL, '2026-05-03', '2026-05-03', 'holiday', (SELECT id FROM users WHERE username = 'alazar.tilahun')
WHERE NOT EXISTS (SELECT 1 FROM school_holidays WHERE title = 'St. George Day' AND date_from = '2026-05-03');
INSERT INTO `school_holidays` (`title`,`title_am`,`date_from`,`date_to`,`type`,`created_by`)
SELECT 'Ethiopian New Year (Enkutatash)', NULL, '2026-09-11', '2026-09-11', 'holiday', (SELECT id FROM users WHERE username = 'alazar.tilahun')
WHERE NOT EXISTS (SELECT 1 FROM school_holidays WHERE title = 'Ethiopian New Year (Enkutatash)' AND date_from = '2026-09-11');
INSERT INTO `school_holidays` (`title`,`title_am`,`date_from`,`date_to`,`type`,`created_by`)
SELECT 'Meskel (Lady Mary Day)', NULL, '2026-09-27', '2026-09-27', 'holiday', (SELECT id FROM users WHERE username = 'alazar.tilahun')
WHERE NOT EXISTS (SELECT 1 FROM school_holidays WHERE title = 'Meskel (Lady Mary Day)' AND date_from = '2026-09-27');

-- ── announcements ─────────────────────────────────────────────────────
INSERT INTO `announcements` (`title`,`body`,`priority`,`audience_type`,`target_roles`,`created_by`,`source_dept`,`is_pinned`)
SELECT 'Welcome to the 2019 E.C. academic year', 'All five demo classes are active for the 2019 E.C. academic year. ከምናብ እስከ ገቢር — በፊልም ጥበብ ዓለምን እንስራ ! Midterm results are published in the grades module.', 'normal', 'roles', 'teacher,info_dept,edu_dept,school_admin,super_admin', (SELECT id FROM users WHERE username = 'alazar.tilahun'), 'edu_dept', 1
WHERE NOT EXISTS (SELECT 1 FROM announcements WHERE title = 'Welcome to the 2019 E.C. academic year');
INSERT INTO `announcements` (`title`,`body`,`priority`,`audience_type`,`target_roles`,`created_by`,`source_dept`,`is_pinned`)
SELECT 'Midterm examinations completed for week 6', 'Quiz, assignment and midterm marks for all demo classes have been recorded and published. Teachers can review class averages under Grades; report cards combine the semester weights.', 'high', 'roles', 'teacher,info_dept,edu_dept,school_admin,super_admin', (SELECT id FROM users WHERE username = 'alazar.tilahun'), 'edu_dept', 0
WHERE NOT EXISTS (SELECT 1 FROM announcements WHERE title = 'Midterm examinations completed for week 6');
INSERT INTO `announcements` (`title`,`body`,`priority`,`audience_type`,`target_roles`,`created_by`,`source_dept`,`is_pinned`)
SELECT 'Graduation short-film submissions open for Diploma classes', 'Level IV Diploma and Advanced Diploma classes may now submit graduation short-film packages (short film, trailer and poster) for the Endi Award.', 'normal', 'roles', 'teacher,info_dept,edu_dept,school_admin,super_admin', (SELECT id FROM users WHERE username = 'alazar.tilahun'), 'edu_dept', 0
WHERE NOT EXISTS (SELECT 1 FROM announcements WHERE title = 'Graduation short-film submissions open for Diploma classes');

-- ── verify ───────────────────────────────────────────────────────────
SELECT 'students' AS what, COUNT(*) AS n, SUM(status='active') AS active FROM members;
SELECT 'employees' AS what, COUNT(*) AS n, SUM(status='active') AS active FROM staff;
SELECT c.class_name, COUNT(ce.member_id) AS enrolled FROM classes c JOIN class_enrollments ce ON ce.class_id = c.id AND ce.status = 'active' WHERE c.class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv') GROUP BY c.id ORDER BY c.level_order;
SELECT s.subject_name_en, COUNT(cs.class_id) AS classes_offered FROM subjects s LEFT JOIN class_subjects cs ON cs.subject_id = s.id WHERE s.subject_code IN ('d_directing', 'd_scriptwriting', 'd_cinematography', 'd_lighting', 'd_acting', 'd_editing', 'd_sound', 'd_photography', 'd_producing', 'd_vfx', 'd_documentary', 'd_digital') GROUP BY s.id ORDER BY s.id;
SELECT 'attendance_rows' AS what, COUNT(*) AS n FROM attendance WHERE class_id IN (SELECT id FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv')) AND attendance_date >= '2026-11-02';
SELECT 'grade_records' AS what, COUNT(*) AS n, ROUND(AVG(score / max_score * 100), 1) AS avg_pct FROM academic_records WHERE class_id IN (SELECT id FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv'));
SELECT member_code, full_name_am, age_group, current_section, education_level, status, sub_city FROM members ORDER BY id DESC LIMIT 10;
SELECT staff_code, full_name_en, position, department, salary_amount, status FROM staff ORDER BY id DESC LIMIT 10;

COMMIT;

-- ── CLEANUP (run only if you want to remove the demo data) ────────────
-- DELETE FROM attendance_session_records WHERE session_id IN (SELECT id FROM attendance_sessions WHERE class_id IN (SELECT id FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv')));
-- DELETE FROM attendance_sessions WHERE class_id IN (SELECT id FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv'));
-- DELETE FROM attendance WHERE member_id IN (SELECT id FROM members WHERE member_code IN ('C-YBZPEYJGAK', 'C-UC32R6EGG2', 'C-X4LLLSFRAW', 'C-SWN4M7ZN7J', 'C-EXYKWXPWKL', 'C-RE7RTUY65Z', 'C-6E5LRUB2G6', 'C-5VER6QD7F5', 'C-KDHELT4WPS', 'C-SGEESYZXDB', 'C-46T76GJP2F', 'C-4JJ4PFSTJM', 'C-UUSY2ZUVSV', 'C-SKZVWRW76H', 'C-4EUYLPYU5H', 'C-3VGMQD65RC', 'C-2STNA733US', 'C-5GG5VSN5NR', 'C-7L37NC44ER', 'C-4WYP2P2Y4N', 'C-KCNNLF5Y62', 'C-AFVKH6KLGH', 'C-XAWXSNMRLD', 'B-XQ4DVRKC74', 'B-EC5Q5Q2YKE', 'B-6KREMM23J2', 'B-AAHJ7FBGA6', 'B-TA5HRN2WWQ', 'B-ABXFYKBA35', 'B-JJ4EU3LDEF', 'B-F425LBLXUV', 'B-JASQMCRHWP', 'B-N7RUDA43C4', 'B-C7QCHXVNHN', 'B-FNCMTT6CSL', 'C-NMHQFMJPDJ', 'C-UWNVG53WRG', 'C-DCXDK7UTM4', 'C-WYJTKMVFUR', 'C-WJWDH6U6LT', 'C-EPBNQU6ZEG', 'C-2A4M5P44VB', 'C-7JA4A7K7FT', 'C-F5764YDFK7', 'C-3LZLSJWQJH', 'C-5JRSJPA7AC', 'C-4WPECNCPM5', 'C-CRG74ENEPD', 'C-GVSDS4RPJA', 'C-RXKXY67ZR5', 'C-53DRHHRTJ7', 'C-TJBSLRX3BZ', 'C-3Q23VS6PZ7', 'C-2JEV6M3Y6L', 'C-RVPRJXUNRG', 'C-TFCVKSL6JR', 'C-BNWZJXBK5Y', 'C-SBVEBRVJML', 'C-JTEXJ7HC5T', 'C-TUP7YJAVZ4', 'C-LM4VWRSUJN', 'C-NENN2UV4VA', 'C-LNXPEMBLPS', 'C-3BJD2RYK62', 'C-GYT5TQVCZ2'));
-- DELETE FROM academic_records WHERE class_id IN (SELECT id FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv'));
-- DELETE FROM grade_submissions WHERE class_id IN (SELECT id FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv'));
-- DELETE FROM assessments WHERE class_id IN (SELECT id FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv'));
-- DELETE FROM timetable_entries WHERE class_id IN (SELECT id FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv'));
-- DELETE FROM timetable_class_days WHERE class_id IN (SELECT id FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv'));
-- DELETE FROM teacher_assignments WHERE class_id IN (SELECT id FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv'));
-- DELETE FROM class_enrollments WHERE class_id IN (SELECT id FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv'));
-- DELETE FROM class_subjects WHERE class_id IN (SELECT id FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv'));
-- DELETE FROM announcements WHERE title IN ('Welcome to the 2019 E.C. academic year', 'Midterm examinations completed for week 6', 'Graduation short-film submissions open for Diploma classes');
-- DELETE FROM users WHERE username IN ('alazar.tilahun', 'henok.ayele', 'habtamu.sefiw', 'zewdu.lingereh', 'elias.mada', 'dagmawi.abebe');  -- pre-existing accounts are left untouched
-- DELETE FROM classes WHERE class_code IN ('d_youth', 'd_cert1', 'd_dipl4', 'd_av9', 'd_adv');
-- DELETE FROM subjects WHERE subject_code IN ('d_directing', 'd_scriptwriting', 'd_cinematography', 'd_lighting', 'd_acting', 'd_editing', 'd_sound', 'd_photography', 'd_producing', 'd_vfx', 'd_documentary', 'd_digital');
-- DELETE FROM academic_terms WHERE academic_year_id = (SELECT id FROM academic_years WHERE year_name = '2019 ዓ.ም.' AND start_date = '2026-09-11' AND end_date = '2027-09-10');  -- only if this file created the year
-- DELETE FROM academic_years WHERE year_name = '2019 ዓ.ም.' AND start_date = '2026-09-11' AND end_date = '2027-09-10');  -- only if this file created the year
-- DELETE FROM members WHERE member_code IN ('C-YBZPEYJGAK', 'C-UC32R6EGG2', 'C-X4LLLSFRAW', 'C-SWN4M7ZN7J', 'C-EXYKWXPWKL', 'C-RE7RTUY65Z', 'C-6E5LRUB2G6', 'C-5VER6QD7F5', 'C-KDHELT4WPS', 'C-SGEESYZXDB', 'C-46T76GJP2F', 'C-4JJ4PFSTJM', 'C-UUSY2ZUVSV', 'C-SKZVWRW76H', 'C-4EUYLPYU5H', 'C-3VGMQD65RC', 'C-2STNA733US', 'C-5GG5VSN5NR', 'C-7L37NC44ER', 'C-4WYP2P2Y4N', 'C-KCNNLF5Y62', 'C-AFVKH6KLGH', 'C-XAWXSNMRLD', 'B-XQ4DVRKC74', 'B-EC5Q5Q2YKE', 'B-6KREMM23J2', 'B-AAHJ7FBGA6', 'B-TA5HRN2WWQ', 'B-ABXFYKBA35', 'B-JJ4EU3LDEF', 'B-F425LBLXUV', 'B-JASQMCRHWP', 'B-N7RUDA43C4', 'B-C7QCHXVNHN', 'B-FNCMTT6CSL', 'C-NMHQFMJPDJ', 'C-UWNVG53WRG', 'C-DCXDK7UTM4', 'C-WYJTKMVFUR', 'C-WJWDH6U6LT', 'C-EPBNQU6ZEG', 'C-2A4M5P44VB', 'C-7JA4A7K7FT', 'C-F5764YDFK7', 'C-3LZLSJWQJH', 'C-5JRSJPA7AC', 'C-4WPECNCPM5', 'C-CRG74ENEPD', 'C-GVSDS4RPJA', 'C-RXKXY67ZR5', 'C-53DRHHRTJ7', 'C-TJBSLRX3BZ', 'C-3Q23VS6PZ7', 'C-2JEV6M3Y6L', 'C-RVPRJXUNRG', 'C-TFCVKSL6JR', 'C-BNWZJXBK5Y', 'C-SBVEBRVJML', 'C-JTEXJ7HC5T', 'C-TUP7YJAVZ4', 'C-LM4VWRSUJN', 'C-NENN2UV4VA', 'C-LNXPEMBLPS', 'C-3BJD2RYK62', 'C-GYT5TQVCZ2');
-- DELETE FROM staff   WHERE staff_code IN ('STF-85897', 'STF-87424', 'STF-99240', 'STF-43929', 'STF-86184', 'STF-98937', 'STF-20335', 'STF-37568', 'STF-73912', 'STF-36916', 'STF-95566', 'STF-85488', 'STF-20272', 'STF-83718', 'STF-61904', 'STF-15522', 'STF-69927', 'STF-58890', 'STF-32304', 'STF-90234');

