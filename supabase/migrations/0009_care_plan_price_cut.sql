-- Website Care price cut.
--
-- INR:  Care  14,000 -> 10,000 / month
--       Grow  50,000 -> 20,000 / month
--
-- Every other currency is scaled by the same ratio (Care x 10/14, Grow x
-- 20/50) from whatever is live, then rounded to the nearest 50, so the cut is
-- the same percentage everywhere. Prices are read from this table at request
-- time, so no code change is needed for the page itself.

UPDATE pricing_amounts a
   SET amount = 10000
  FROM pricing_plans p
 WHERE a.plan_id = p.id AND p.family = 'care' AND p.slug = 'care'
   AND a.currency_code = 'INR';

UPDATE pricing_amounts a
   SET amount = 20000
  FROM pricing_plans p
 WHERE a.plan_id = p.id AND p.family = 'care' AND p.slug = 'grow'
   AND a.currency_code = 'INR';

UPDATE pricing_amounts a
   SET amount = round(a.amount * 10.0 / 14.0 / 50) * 50
  FROM pricing_plans p
 WHERE a.plan_id = p.id AND p.family = 'care' AND p.slug = 'care'
   AND a.currency_code <> 'INR';

UPDATE pricing_amounts a
   SET amount = round(a.amount * 20.0 / 50.0 / 50) * 50
  FROM pricing_plans p
 WHERE a.plan_id = p.id AND p.family = 'care' AND p.slug = 'grow'
   AND a.currency_code <> 'INR';
