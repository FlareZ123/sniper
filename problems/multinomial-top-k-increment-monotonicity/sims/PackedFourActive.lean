import Lean

/-! Independent all-coefficient certificate for MO515934, the four-active,
rank-two, threshold-one, sample 7 to 8, no-silent-label comparison.
The state-sum and last-draw construction does not use the author's marked-count formula.
Packed nonnegative polynomial arithmetic uses a base larger than both total masses. -/
namespace PackedFourActive
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

abbrev Quad := Nat × Nat × Nat × Nat

def comps (n : Nat) : List Quad :=
  (List.range (n+1)).flatMap fun a =>
    (List.range (n-a+1)).flatMap fun b =>
      (List.range (n-a-b+1)).map fun c => (a,b,c,n-a-b-c)

def mass : Quad → Nat := fun (a,b,c,d) =>
  let fact := fun n => (List.range n).foldl (fun m i => m*(i+1)) 1
  fact (a+b+c+d) / (fact a * fact b * fact c * fact d)

def top2 (r : Nat) : Quad → Nat := fun (a,b,c,d) =>
  max (r + max (max a b) (max c d))
    (max (max (a+b) (a+c)) (max (max (a+d) (b+c)) (max (b+d) (c+d))))

def successors : Quad → List Quad := fun (a,b,c,d) =>
  [(a+1,b,c,d),(a,b+1,c,d),(a,b,c+1,d),(a,b,c,d+1)]

def marked (s : Nat) (sign : Int) (code : Quad → Nat) : Nat :=
  (comps s).foldl (fun acc x =>
    let pre := top2 2 x
    let m := mass x
    acc + ((successors x).foldl (fun subtotal z =>
      if (top2 1 z : Int) - (pre : Int) == sign then subtotal + m * code z else subtotal) 0)) 0

def orbit : Quad → List Quad := fun (a,b,c,d) =>
  ([(a,b,c,d),(a,b,d,c),(a,c,b,d),(a,c,d,b),(a,d,b,c),(a,d,c,b),
    (b,a,c,d),(b,a,d,c),(b,c,a,d),(b,c,d,a),(b,d,a,c),(b,d,c,a),
    (c,a,b,d),(c,a,d,b),(c,b,a,d),(c,b,d,a),(c,d,a,b),(c,d,b,a),
    (d,a,b,c),(d,a,c,b),(d,b,a,c),(d,b,c,a),(d,c,a,b),(d,c,b,a)] : List Quad).eraseDups

def table : List (Quad × Int) := [
  ((5,4,4,4),0),((5,5,4,3),246960),((5,5,5,2),211680),
  ((6,4,4,3),380240),((6,5,3,3),262640),((6,5,4,2),290080),((6,5,5,1),101920),((6,6,3,2),205408),((6,6,4,1),112504),((6,6,5,0),3528),
  ((7,4,3,3),314440),((7,4,4,2),372120),((7,5,3,2),217896),((7,5,4,1),129654),((7,5,5,0),6972),((7,6,2,2),131460),((7,6,3,1),75012),((7,6,4,0),6762),((7,7,2,1),46760),((7,7,3,0),4256),
  ((8,3,3,3),401940),((8,4,3,2),399245),((8,4,4,1),-13440),((8,5,2,2),224700),((8,5,3,1),125370),((8,5,4,0),10682),((8,6,2,1),58394),((8,6,3,0),5131),((8,7,1,1),15680),((8,7,2,0),2527),((8,8,1,0),784),
  ((9,3,3,2),221340),((9,4,2,2),204890),((9,4,3,1),98035),((9,4,4,0),-5250),((9,5,2,1),67487),((9,5,3,0),11410),((9,6,1,1),17668),((9,6,2,0),5075),((9,7,1,0),1036),((9,8,0,0),28),
  ((10,3,2,2),84140),((10,3,3,1),50120),((10,4,2,1),45248),((10,4,3,0),7350),((10,5,1,1),15050),((10,5,2,0),5033),((10,6,1,0),1274),((10,7,0,0),63),
  ((11,2,2,2),18270),((11,3,2,1),16170),((11,3,3,0),3640),((11,4,1,1),8274),((11,4,2,0),3227),((11,5,1,0),1029),((11,6,0,0),70),
  ((12,2,2,1),2394),((12,3,1,1),2450),((12,3,2,0),1085),((12,4,1,0),539),((12,5,0,0),56),
  ((13,2,1,1),182),((13,2,2,0),126),((13,3,1,0),147),((13,4,0,0),28),
  ((14,1,1,1),0),((14,2,1,0),7),((14,3,0,0),7),((15,1,1,0),0),((15,2,0,0),0),((16,1,0,0),0),((17,0,0,0),0)]

def expected (positive : Bool) (code : Quad → Nat) : Nat :=
  table.foldl (fun acc (q,c) =>
    let k := if positive then c.toNat else (-c).toNat
    if k == 0 then acc else acc + k * ((orbit q).foldl (fun s z => s+code z) 0)) 0

def pack : Quad → Nat := fun (a,b,c,_) => (1 : Nat) <<< (36*(a+18*b+324*c))
def unitCode (_ : Quad) : Nat := 1

-- All homogeneous degree-17 sorted representatives, not only nonzero ones.
theorem table_complete : table.map Prod.fst =
    (comps 17).filter (fun (a,b,c,d) => a ≥ b && b ≥ c && c ≥ d) := by decide

theorem counts : (table.length, table.countP (fun p => p.2 > 0),
    table.countP (fun p => p.2 < 0), table.countP (fun p => p.2 == 0),
    (table.filter (fun p => p.2 != 0)).foldl (fun n p => n+(orbit p.1).length) 0) =
    (72,64,2,6,1092) := by decide

theorem negatives : table.filter (fun p => p.2 < 0) =
    [((8,4,4,1),-13440),((9,4,4,0),-5250)] := by decide

theorem majorizers : table.filter (fun p => p.1 == (8,5,4,0) || p.1 == (9,5,3,0)) =
    [((8,5,4,0),10682),((9,5,3,0),11410)] := by decide

theorem orbit_sizes : ((orbit (8,5,4,0)).length,(orbit (8,4,4,1)).length,
    (orbit (9,5,3,0)).length,(orbit (9,4,4,0)).length) = (24,12,24,12) := by decide

-- The coefficient of any monomial is bounded by the total mass on its side.
theorem left_bound : marked 8 1 unitCode * marked 7 (-1) unitCode + expected false unitCode < 2^36 := by decide

theorem right_bound : marked 7 1 unitCode * marked 8 (-1) unitCode + expected true unitCode < 2^36 := by decide

-- Exact equality of all packed coefficients, with no native_decide.
theorem packed_identity : marked 8 1 pack * marked 7 (-1) pack + expected false pack =
    marked 7 1 pack * marked 8 (-1) pack + expected true pack := by decide

-- One-digit uniqueness; induction on base-B expansions gives full uniqueness.
theorem digit_step {B a b x y : Nat} (hB : 0 < B) (ha : a < B) (hb : b < B)
    (h : a+B*x = b+B*y) : a = b ∧ x = y := by
  have hm := congrArg (fun z => z % B) h
  have hd := congrArg (fun z => z / B) h
  simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb] at hm
  simp only [Nat.add_mul_div_left _ _ hB, Nat.div_eq_of_lt ha, Nat.div_eq_of_lt hb, Nat.zero_add] at hd
  exact ⟨hm,hd⟩

-- For equal-length bounded digit lists, packed evaluation is injective.
def digitValue (B : Nat) : List Nat → Nat
  | [] => 0
  | a :: as => a + B * digitValue B as

theorem digit_lists_unique {B : Nat} (hB : 0 < B) (as bs : List Nat)
    (hlen : as.length = bs.length)
    (ha : ∀ a ∈ as, a < B) (hb : ∀ b ∈ bs, b < B)
    (h : digitValue B as = digitValue B bs) : as = bs := by
  induction as generalizing bs with
  | nil => cases bs <;> simp_all
  | cons a as ih =>
    cases bs with
    | nil => simp at hlen
    | cons b bs =>
      have hstep := digit_step hB (ha a (by simp)) (hb b (by simp))
        (show a + B * digitValue B as = b + B * digitValue B bs from h)
      have htail := ih bs (by simpa using hlen)
        (fun z hz => ha z (by simp [hz])) (fun z hz => hb z (by simp [hz])) hstep.2
      simp [hstep.1, htail]

-- The two orbit dominations admit elementary sum-of-squares proofs.
theorem difference1 (x y : Int) :
  x^5+y^5-(x^4*y+x*y^4) = (x-y)^2*(x^3+x^2*y+x*y^2+y^3) := by grind

theorem difference2 (x y : Int) :
  x^5*y^3+x^3*y^5-2*x^4*y^4 = x^3*y^3*(x-y)^2 := by grind

theorem difference1_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
  0 ≤ x^5+y^5-(x^4*y+x*y^4) := by
  rw [difference1]
  exact Int.mul_nonneg (Int.sq_nonneg _) (Int.add_nonneg
    (Int.add_nonneg (Int.add_nonneg (Int.pow_nonneg hx)
      (Int.mul_nonneg (Int.pow_nonneg hx) hy))
      (Int.mul_nonneg hx (Int.pow_nonneg hy))) (Int.pow_nonneg hy))

theorem difference2_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
  0 ≤ x^5*y^3+x^3*y^5-2*x^4*y^4 := by
  rw [difference2]
  exact Int.mul_nonneg (Int.mul_nonneg (Int.pow_nonneg hx) (Int.pow_nonneg hy)) (Int.sq_nonneg _)

end PackedFourActive
