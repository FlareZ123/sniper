import FullDegreeCertBase53

namespace QuarticCert53
open FullDegreeCert53

structure GCert where
  job : Nat
  r : Nat
  x : List Nat
  y : List Nat
  u : Nat
  v : Nat
  w : Nat
  pivot : Nat
  deriving Repr

def relationG (a : GCert) : Nat :=
  det (lin a.u a.x) (lin a.u a.y)
    (add (lin a.v a.x) (mul a.r (lin a.w a.x)))
    (add (lin a.v a.y) (mul a.r (lin a.w a.y)))

def BadG (a : GCert) : Prop :=
  a.r < 6561 ∧ a.x.length = 5 ∧ a.y.length = 5 ∧
  a.x.all (· < 6561) = true ∧ a.y.all (· < 6561) = true ∧
  a.u < 243 ∧ a.v < 243 ∧ a.w < 243 ∧ a.pivot < 5 ∧
  digit a.u a.pivot = 1 ∧ digit a.v a.pivot = 0 ∧ digit a.w a.pivot = 0 ∧
  (a.v ≠ 0 ∨ a.w ≠ 0) ∧ relationG a = 0

instance (a : GCert) : Decidable (BadG a) := by unfold BadG; infer_instance

def checkG (a : GCert) : Bool := decide (BadG a)

theorem checkG_sound (xs : List GCert) (h : xs.all checkG = true) : ∀ a ∈ xs, BadG a := by
  intro a ha
  exact of_decide_eq_true ((List.all_eq_true.mp h) a ha)

theorem badG_not_both_scalar (c : GCert) (hc : BadG c) :
    ¬ ∃ a b : Fin 3, c.v = scaleN 5 c.u a.val ∧ c.w = scaleN 5 c.u b.val := by
  rcases hc with ⟨_,_,_,_,_,hu,_,_,hp,hup,hvp,hwp,hnz,_⟩
  rintro ⟨a,b,ha,hb⟩
  have ea := scale_digit ⟨c.u,hu⟩ a ⟨c.pivot,hp⟩
  have eb := scale_digit ⟨c.u,hu⟩ b ⟨c.pivot,hp⟩
  change digit (scaleN 5 c.u a.val) c.pivot = (digit c.u c.pivot * a.val) % 3 at ea
  change digit (scaleN 5 c.u b.val) c.pivot = (digit c.u c.pivot * b.val) % 3 at eb
  rw [← ha, hvp, hup, Nat.one_mul, Nat.mod_eq_of_lt a.isLt] at ea
  rw [← hb, hwp, hup, Nat.one_mul, Nat.mod_eq_of_lt b.isLt] at eb
  rw [← ea, scale_zero] at ha
  rw [← eb, scale_zero] at hb
  exact hnz.elim (fun h => h ha) (fun h => h hb)

def batch0 : List GCert := [
  ⟨1792, 846, [452, 1971, 2816, 5754, 5845], [331, 245, 2300, 4341, 5860], 90, 218, 1, 2⟩,
  ⟨7616, 2211, [451, 2636, 1792, 5233, 5633], [276, 2218, 174, 3194, 5572], 90, 62, 143, 2⟩,
  ⟨30190, 846, [1028, 3032, 6359, 1693, 5592], [1495, 4485, 1369, 5428, 1767], 189, 168, 103, 3⟩,
  ⟨48479, 2211, [1397, 4386, 6051, 2634, 3158], [1015, 140, 3305, 424, 5428], 81, 67, 33, 4⟩,
  ⟨51987, 450, [1397, 4386, 6051, 2634, 4332], [2656, 6107, 1774, 6466, 1561], 81, 71, 39, 4⟩,
  ⟨59240, 2211, [1395, 6178, 846, 3237, 971], [1446, 5653, 1106, 3085, 2945], 108, 166, 107, 3⟩
]
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem batch0_pass : batch0.all checkG = true := by decide
#print axioms batch0_pass

def batch1 : List GCert := [
  ⟨63021, 450, [1395, 6178, 846, 3237, 3413], [3487, 1831, 5937, 202, 2476], 189, 86, 89, 3⟩,
  ⟨71704, 846, [1973, 6179, 451, 4809, 6145], [2808, 6322, 1268, 5694, 2270], 189, 169, 84, 3⟩,
  ⟨83321, 2211, [1971, 5754, 3976, 5412, 3590], [4187, 3934, 1542, 6124, 3583], 81, 11, 36, 4⟩,
  ⟨85222, 846, [1972, 4387, 5413, 6177, 3045], [222, 3082, 1490, 1536, 1692], 108, 92, 101, 3⟩,
  ⟨87682, 846, [1972, 4387, 5413, 6177, 1552], [1144, 2715, 5836, 5739, 5616], 81, 58, 53, 4⟩,
  ⟨97979, 2211, [2635, 2815, 3877, 3977, 1950], [1951, 252, 4694, 4703, 3708], 81, 40, 28, 4⟩
]
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem batch1_pass : batch1.all checkG = true := by decide
#print axioms batch1_pass

def batch2 : List GCert := [
  ⟨118774, 846, [451, 3032, 6358, 5414, 401], [70, 6416, 705, 3851, 429], 90, 28, 33, 2⟩,
  ⟨150255, 450, [1, 1693, 6177, 2211, 4564], [27, 4720, 5030, 4351, 6310], 108, 26, 87, 3⟩,
  ⟨153364, 846, [1, 1693, 6177, 2211, 5674], [1177, 2035, 5445, 6516, 3526], 81, 7, 33, 4⟩,
  ⟨157031, 2211, [1, 1693, 6177, 2211, 1827], [2975, 780, 5997, 5116, 1625], 144, 221, 3, 2⟩,
  ⟨158360, 2211, [1, 1693, 6177, 2211, 4592], [3919, 2354, 5783, 3363, 4058], 108, 7, 87, 3⟩,
  ⟨171673, 846, [1396, 6179, 450, 4183, 1833], [5243, 743, 3119, 1411, 2006], 171, 190, 142, 2⟩
]
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem batch2_pass : batch2.all checkG = true := by decide
#print axioms batch2_pass

def batch3 : List GCert := [
  ⟨182216, 2211, [2635, 3238, 1792, 4182, 562], [150, 5663, 3473, 6468, 5530], 108, 7, 10, 3⟩,
  ⟨198789, 450, [3239, 3877, 6359, 5016, 2585], [881, 1613, 1808, 3169, 6212], 108, 100, 102, 3⟩,
  ⟨199575, 450, [3239, 3877, 6359, 5016, 2709], [1188, 4394, 6200, 2975, 467], 81, 76, 32, 4⟩,
  ⟨201929, 2211, [3239, 3877, 6359, 5016, 4342], [2272, 591, 6083, 6214, 5479], 81, 53, 30, 4⟩,
  ⟨208205, 2211, [3237, 3239, 1397, 5754, 4024], [884, 1165, 5600, 6005, 3206], 81, 14, 13, 4⟩,
  ⟨214306, 846, [3976, 3878, 5232, 1971, 3147], [1681, 571, 3344, 2561, 6380], 225, 195, 27, 2⟩
]
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem batch3_pass : batch3.all checkG = true := by decide
#print axioms batch3_pass

#print axioms checkG_sound
#print axioms badG_not_both_scalar
end QuarticCert53
