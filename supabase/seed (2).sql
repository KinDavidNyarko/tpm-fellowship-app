-- ============================================================
-- TPM FELLOWSHIPS — SEED DATA
-- ============================================================
-- Run this AFTER schema.sql, in the same SQL Editor, same way
-- (paste, click Run). It fills in your 8 real fellowships and
-- their branches. Member data comes in a later step.
-- ============================================================

insert into fellowships (id, name, initiator_name, initiator_phone, admin_pin, stripe_color_1, stripe_color_2, pin_prefix) values
  ('shepherds', 'Shepherds Fellowship', 'Shepherd Kin-David Nyarko', '0596608786', '7421', '#1B2340', '#D9A441', 'S'),
  ('elders', 'Elders Fellowship', 'Elder Melody Baiden', '055 107 1721', '3958', '#6B2737', '#D9A441', 'E'),
  ('transformed-men', 'Transformed Men Fellowship', 'Pastor Sampson Abakah', '055 764 9754', '6284', '#2B4C6F', '#2B2B2B', 'M'),
  ('transformed-ladies', 'Transformed Ladies Fellowship', 'Elder Naomi Teye', '0599143660', '5170', '#5B3256', '#C98A9E', 'L'),
  ('beloved', 'Beloved Fellowship', 'Pastor Sefa Hubert', '050 154 1534', '8093', '#2F6B4F', '#F4EAD5', 'B'),
  ('workers', 'Business Men Fellowship', 'Shepherd Listowel Okyere', '050 138 7415', '2647', '#8A4B32', '#C98A2E', 'W'),
  ('couples', 'Couples Fellowship', 'Shepherd Frederica Naki', '055 039 3128', '4816', '#1F6F6B', '#C9634A', 'C'),
  ('workers-fellowship', 'Workers Fellowship', 'Elder Stephen Boadi', '0539399818', '9137', '#3A4750', '#C9A15A', 'K');

insert into branches (fellowship_id, name) values
  ('shepherds', 'LifeSpring'),
  ('shepherds', 'GraceSpring'),
  ('shepherds', 'UnitySpring'),
  ('shepherds', 'FaithSpring'),
  ('shepherds', 'GoodNews Spring'),
  ('shepherds', 'Loyalty Spring'),
  ('shepherds', 'GlorySpring'),
  ('shepherds', 'Salvation Spring'),
  ('transformed-men', 'Lifespring'),
  ('transformed-men', 'Salvationspring'),
  ('transformed-men', 'Unityspring'),
  ('transformed-men', 'Dayspring'),
  ('transformed-men', 'Gloryspring'),
  ('transformed-men', 'Gracespring'),
  ('transformed-men', 'Goodnewsspring'),
  ('transformed-men', 'Faithspring'),
  ('transformed-men', 'Loyaltyspring'),
  ('transformed-men', 'Favourspring');
