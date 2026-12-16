import Std.Tactic.BVDecide
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option Elab.async false

def dominates (s : BitVec 55) : Bool :=
  ((s &&& 1073217543#55) != 0#55) &&
  ((s &&& 70367670435843#55) != 0#55) &&
  ((s &&& 35958428274786309#55) != 0#55) &&
  ((s &&& 1055547276656664#55) != 0#55) &&
  ((s &&& 16888756426506264#55) != 0#55) &&
  ((s &&& 4123571257440#55) != 0#55) &&
  ((s &&& 18080369744019552#55) != 0#55) &&
  ((s &&& 3602824727888256#55) != 0#55) &&
  ((s &&& 32425698360557952#55) != 0#55) &&
  ((s &&& 18262001152#55) != 0#55) &&
  ((s &&& 36524000768#55) != 0#55) &&
  ((s &&& 73048004608#55) != 0#55) &&
  ((s &&& 146096003072#55) != 0#55) &&
  ((s &&& 23665888276275200#55) != 0#55) &&
  ((s &&& 11302980070432768#55) != 0#55) &&
  ((s &&& 352062867603456#55) != 0#55) &&
  ((s &&& 703742233116672#55) != 0#55) &&
  ((s &&& 1374524145664#55) != 0#55) &&
  ((s &&& 2749047898112#55) != 0#55) &&
  ((s &&& 557193#55) != 0#55) &&
  ((s &&& 1114249#55) != 0#55) &&
  ((s &&& 2130185#55) != 0#55) &&
  ((s &&& 4260105#55) != 0#55) &&
  ((s &&& 8454673#55) != 0#55) &&
  ((s &&& 16843793#55) != 0#55) &&
  ((s &&& 33589265#55) != 0#55) &&
  ((s &&& 67145745#55) != 0#55) &&
  ((s &&& 134349089#55) != 0#55) &&
  ((s &&& 268697889#55) != 0#55) &&
  ((s &&& 536887617#55) != 0#55) &&
  ((s &&& 1073807882#55) != 0#55) &&
  ((s &&& 2147550218#55) != 0#55) &&
  ((s &&& 4295002122#55) != 0#55) &&
  ((s &&& 8589971466#55) != 0#55) &&
  ((s &&& 17179935250#55) != 0#55) &&
  ((s &&& 34359804946#55) != 0#55) &&
  ((s &&& 68719511570#55) != 0#55) &&
  ((s &&& 137438990354#55) != 0#55) &&
  ((s &&& 274878038178#55) != 0#55) &&
  ((s &&& 549756076194#55) != 0#55) &&
  ((s &&& 1099511759138#55) != 0#55) &&
  ((s &&& 2199023517986#55) != 0#55) &&
  ((s &&& 4398046519490#55) != 0#55) &&
  ((s &&& 8796093038786#55) != 0#55) &&
  ((s &&& 17592186052930#55) != 0#55) &&
  ((s &&& 35184372105538#55) != 0#55) &&
  ((s &&& 70368744210572#55) != 0#55) &&
  ((s &&& 140737488421004#55) != 0#55) &&
  ((s &&& 281474976743692#55) != 0#55) &&
  ((s &&& 562949953487116#55) != 0#55) &&
  ((s &&& 1125899906850964#55) != 0#55) &&
  ((s &&& 2251799813701780#55) != 0#55) &&
  ((s &&& 4503599627378964#55) != 0#55) &&
  ((s &&& 9007199254757652#55) != 0#55) &&
  ((s &&& 18014398509490500#55) != 0#55)

def count (s : BitVec 55) : BitVec 6 :=
  (if s.getLsbD 0 then 1#6 else 0#6) +
  (if s.getLsbD 1 then 1#6 else 0#6) +
  (if s.getLsbD 2 then 1#6 else 0#6) +
  (if s.getLsbD 3 then 1#6 else 0#6) +
  (if s.getLsbD 4 then 1#6 else 0#6) +
  (if s.getLsbD 5 then 1#6 else 0#6) +
  (if s.getLsbD 6 then 1#6 else 0#6) +
  (if s.getLsbD 7 then 1#6 else 0#6) +
  (if s.getLsbD 8 then 1#6 else 0#6) +
  (if s.getLsbD 9 then 1#6 else 0#6) +
  (if s.getLsbD 10 then 1#6 else 0#6) +
  (if s.getLsbD 11 then 1#6 else 0#6) +
  (if s.getLsbD 12 then 1#6 else 0#6) +
  (if s.getLsbD 13 then 1#6 else 0#6) +
  (if s.getLsbD 14 then 1#6 else 0#6) +
  (if s.getLsbD 15 then 1#6 else 0#6) +
  (if s.getLsbD 16 then 1#6 else 0#6) +
  (if s.getLsbD 17 then 1#6 else 0#6) +
  (if s.getLsbD 18 then 1#6 else 0#6) +
  (if s.getLsbD 19 then 1#6 else 0#6) +
  (if s.getLsbD 20 then 1#6 else 0#6) +
  (if s.getLsbD 21 then 1#6 else 0#6) +
  (if s.getLsbD 22 then 1#6 else 0#6) +
  (if s.getLsbD 23 then 1#6 else 0#6) +
  (if s.getLsbD 24 then 1#6 else 0#6) +
  (if s.getLsbD 25 then 1#6 else 0#6) +
  (if s.getLsbD 26 then 1#6 else 0#6) +
  (if s.getLsbD 27 then 1#6 else 0#6) +
  (if s.getLsbD 28 then 1#6 else 0#6) +
  (if s.getLsbD 29 then 1#6 else 0#6) +
  (if s.getLsbD 30 then 1#6 else 0#6) +
  (if s.getLsbD 31 then 1#6 else 0#6) +
  (if s.getLsbD 32 then 1#6 else 0#6) +
  (if s.getLsbD 33 then 1#6 else 0#6) +
  (if s.getLsbD 34 then 1#6 else 0#6) +
  (if s.getLsbD 35 then 1#6 else 0#6) +
  (if s.getLsbD 36 then 1#6 else 0#6) +
  (if s.getLsbD 37 then 1#6 else 0#6) +
  (if s.getLsbD 38 then 1#6 else 0#6) +
  (if s.getLsbD 39 then 1#6 else 0#6) +
  (if s.getLsbD 40 then 1#6 else 0#6) +
  (if s.getLsbD 41 then 1#6 else 0#6) +
  (if s.getLsbD 42 then 1#6 else 0#6) +
  (if s.getLsbD 43 then 1#6 else 0#6) +
  (if s.getLsbD 44 then 1#6 else 0#6) +
  (if s.getLsbD 45 then 1#6 else 0#6) +
  (if s.getLsbD 46 then 1#6 else 0#6) +
  (if s.getLsbD 47 then 1#6 else 0#6) +
  (if s.getLsbD 48 then 1#6 else 0#6) +
  (if s.getLsbD 49 then 1#6 else 0#6) +
  (if s.getLsbD 50 then 1#6 else 0#6) +
  (if s.getLsbD 51 then 1#6 else 0#6) +
  (if s.getLsbD 52 then 1#6 else 0#6) +
  (if s.getLsbD 53 then 1#6 else 0#6) +
  (if s.getLsbD 54 then 1#6 else 0#6)

theorem no_small_domination (s : BitVec 55) : dominates s = true → (count s).ult 11#6 = false := by
  unfold dominates count
  bv_decide (config := { timeout := 600 })

#print axioms no_small_domination
