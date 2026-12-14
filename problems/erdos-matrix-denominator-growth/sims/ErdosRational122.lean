import Std

/-!
Exact integer encoding of rational Erdős matrices. For d>0 the represented
matrix has entries Z(i,j)/d. The row/column margin identities give a doubly
stochastic matrix. The squared-norm identity, all-permutation diagonal bound,
and attaining permutation give the original Erdős equality after division by
d^2. The denominator predicate says exactly that q*Z(i,j)/d is integral.

This file certifies LOWER WITNESSES, not maximality among arbitrary matrices.
-/
namespace ErdosWitness122

def total {n : Nat} (f : Fin n → Nat) : Nat := ((List.finRange n).map f).sum

def Permutation {n : Nat} (p : Fin n → Fin n) : Prop :=
  ((List.finRange n).map p).Perm (List.finRange n)

instance {n : Nat} (p : Fin n → Fin n) : Decidable (Permutation p) :=
  inferInstanceAs (Decidable (List.Perm _ _))

theorem perm_of_bijective {n : Nat} (p : Fin n → Fin n)
    (hi : Function.Injective p) (hs : Function.Surjective p) : Permutation p := by
  apply (List.perm_ext_iff_of_nodup ?_ (List.nodup_finRange n)).2
  · intro j
    constructor
    · intro _
      exact List.mem_finRange j
    · intro _
      obtain ⟨i, h⟩ := hs j
      exact List.mem_map.2 ⟨i, List.mem_finRange i, h⟩
  · apply List.pairwise_map.2
    exact (List.nodup_finRange n).imp (fun h => fun hh => h (hi hh))

theorem bijective_of_perm {n : Nat} (p : Fin n → Fin n)
    (h : Permutation p) : Function.Injective p ∧ Function.Surjective p := by
  constructor
  · intro a b hab
    have hn := (h.nodup_iff).2 (List.nodup_finRange n)
    have he := List.nodup_iff_eq_of_getElem_eq.mp hn
    have hval : a.val = b.val := he a.val b.val (by simp) (by simp) (by simpa using hab)
    exact Fin.ext hval
  · intro j
    have hm := h.mem_iff.mpr (List.mem_finRange j)
    obtain ⟨i, _, hi⟩ := List.mem_map.mp hm
    exact ⟨i,hi⟩

theorem permutation_iff_bijective {n : Nat} (p : Fin n → Fin n) :
    Permutation p ↔ Function.Injective p ∧ Function.Surjective p :=
  ⟨bijective_of_perm p, fun h => perm_of_bijective p h.1 h.2⟩

def diag {n : Nat} (Z : Fin n → Fin n → Nat) (p : Fin n → Fin n) : Nat :=
  total (fun i => Z i (p i))

def normSq {n : Nat} (Z : Fin n → Fin n → Nat) : Nat :=
  total (fun i => total (fun j => Z i j * Z i j))

def IntegralScale {n : Nat} (d : Nat) (Z : Fin n → Fin n → Nat) (q : Nat) : Prop :=
  ∀ i j, d ∣ q * Z i j

def ExactDenominator {n : Nat} (d : Nat) (Z : Fin n → Fin n → Nat) : Prop :=
  IntegralScale d Z d ∧ ∀ q, IntegralScale d Z q → d ∣ q

def IsErdos {n : Nat} (d : Nat) (Z : Fin n → Fin n → Nat) : Prop :=
  0 < d ∧
  (∀ i, total (Z i) = d) ∧
  (∀ j, total (fun i => Z i j) = d) ∧
  (∀ p, Permutation p → d * diag Z p ≤ normSq Z) ∧
  (∃ p, Permutation p ∧ d * diag Z p = normSq Z)

private theorem sum_map_le {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ a ∈ xs, f a ≤ g a) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (h a (by simp)) (ih (fun b hb => h b (by simp [hb])))

private theorem sum_map_add {α : Type} (xs : List α) (f g : α → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem total_le {n : Nat} (f g : Fin n → Nat) (h : ∀ i, f i ≤ g i) :
    total f ≤ total g := sum_map_le _ _ _ (fun i _ => h i)

theorem total_add {n : Nat} (f g : Fin n → Nat) :
    total (fun i => f i + g i) = total f + total g := sum_map_add _ _ _

theorem total_perm {n : Nat} (p : Fin n → Fin n) (hp : Permutation p)
    (f : Fin n → Nat) : total (fun i => f (p i)) = total f := by
  have h := (hp.map f).sum_nat
  simpa only [total, List.map_map, Function.comp_def] using h

/-- Universal upper bound for every permutation, not a sampled list. -/
theorem potential_bound {n : Nat} (Z : Fin n → Fin n → Nat)
    (u v : Fin n → Nat) (h : ∀ i j, Z i j ≤ u i + v j)
    (p : Fin n → Fin n) (hp : Permutation p) :
    diag Z p ≤ total u + total v := by
  apply Nat.le_trans (total_le _ _ (fun i => h i (p i)))
  rw [total_add, total_perm p hp v]
  exact Nat.le_refl _

/-- One reduced entry already forces the exact common denominator. -/
theorem denominator_from_entry {n : Nat} (d : Nat) (Z : Fin n → Fin n → Nat)
    (i j : Fin n) (h : Nat.Coprime d (Z i j)) : ExactDenominator d Z := by
  constructor
  · intro a b
    exact Nat.dvd_mul_right _ _
  · intro q hq
    exact h.dvd_of_dvd_mul_right (hq i j)

/-- Checkable finite data imply the literal rational matrix conditions. -/
theorem certify {n : Nat} (d : Nat) (Z : Fin n → Fin n → Nat)
    (u v : Fin n → Nat) (p : Fin n → Fin n)
    (hd : 0 < d)
    (hr : ∀ i, total (Z i) = d)
    (hc : ∀ j, total (fun i => Z i j) = d)
    (hb : ∀ i j, Z i j ≤ u i + v j)
    (hn : normSq Z = d * (total u + total v))
    (hp : Permutation p)
    (he : diag Z p = total u + total v) : IsErdos d Z := by
  refine ⟨hd, hr, hc, ?_, ⟨p, hp, ?_⟩⟩
  · intro q hq
    rw [hn]
    exact Nat.mul_le_mul_left d (potential_bound Z u v hb q hq)
  · rw [he, hn]

#print axioms permutation_iff_bijective
#print axioms potential_bound
#print axioms denominator_from_entry
#print axioms certify

def Z1 (i j : Fin 1) : Nat :=
  (([[1]] : List (List Nat)).getD i.val []).getD j.val 0

def u1 (i : Fin 1) : Nat := ([0] : List Nat).getD i.val 0
def v1 (j : Fin 1) : Nat := ([1] : List Nat).getD j.val 0
def p1 (i : Fin 1) : Fin 1 := ([0] : List (Fin 1)).getD i.val 0

theorem matrix1_erdos : IsErdos 1 Z1 := by
  apply certify 1 Z1 u1 v1 p1 <;> decide

theorem matrix1_exact_denominator : ExactDenominator 1 Z1 :=
  denominator_from_entry 1 Z1 0 0 (by decide)

#print axioms matrix1_erdos
#print axioms matrix1_exact_denominator

def Z2 (i j : Fin 2) : Nat :=
  (([[1, 1],
     [1, 1]] : List (List Nat)).getD i.val []).getD j.val 0

def u2 (i : Fin 2) : Nat := ([0, 0] : List Nat).getD i.val 0
def v2 (j : Fin 2) : Nat := ([1, 1] : List Nat).getD j.val 0
def p2 (i : Fin 2) : Fin 2 := ([0, 1] : List (Fin 2)).getD i.val 0

theorem matrix2_erdos : IsErdos 2 Z2 := by
  apply certify 2 Z2 u2 v2 p2 <;> decide

theorem matrix2_exact_denominator : ExactDenominator 2 Z2 :=
  denominator_from_entry 2 Z2 0 0 (by decide)

#print axioms matrix2_erdos
#print axioms matrix2_exact_denominator

def Z3 (i j : Fin 3) : Nat :=
  (([[2, 3, 0],
     [2, 0, 3],
     [1, 2, 2]] : List (List Nat)).getD i.val []).getD j.val 0

def u3 (i : Fin 3) : Nat := ([1, 1, 0] : List Nat).getD i.val 0
def v3 (j : Fin 3) : Nat := ([1, 2, 2] : List Nat).getD j.val 0
def p3 (i : Fin 3) : Fin 3 := ([0, 2, 1] : List (Fin 3)).getD i.val 0

theorem matrix3_erdos : IsErdos 5 Z3 := by
  apply certify 5 Z3 u3 v3 p3 <;> decide

theorem matrix3_exact_denominator : ExactDenominator 5 Z3 :=
  denominator_from_entry 5 Z3 0 0 (by decide)

#print axioms matrix3_erdos
#print axioms matrix3_exact_denominator

def Z4 (i j : Fin 4) : Nat :=
  (([[19, 24, 0, 0],
     [15, 0, 28, 0],
     [7, 12, 0, 24],
     [2, 7, 15, 19]] : List (List Nat)).getD i.val []).getD j.val 0

def u4 (i : Fin 4) : Nat := ([17, 13, 5, 0] : List Nat).getD i.val 0
def v4 (j : Fin 4) : Nat := ([2, 7, 15, 19] : List Nat).getD j.val 0
def p4 (i : Fin 4) : Fin 4 := ([0, 2, 1, 3] : List (Fin 4)).getD i.val 0

theorem matrix4_erdos : IsErdos 43 Z4 := by
  apply certify 43 Z4 u4 v4 p4 <;> decide

theorem matrix4_exact_denominator : ExactDenominator 43 Z4 :=
  denominator_from_entry 43 Z4 0 0 (by decide)

#print axioms matrix4_erdos
#print axioms matrix4_exact_denominator

def Z5 (i j : Fin 5) : Nat :=
  (([[2501, 0, 4305, 3420, 0],
     [4961, 0, 0, 0, 5265],
     [1736, 3795, 0, 2655, 2040],
     [0, 3344, 3089, 2204, 1589],
     [1028, 3087, 2832, 1947, 1332]] : List (List Nat)).getD i.val []).getD j.val 0

def u5 (i : Fin 5) : Nat := ([1473, 3933, 708, 257, 0] : List Nat).getD i.val 0
def v5 (j : Fin 5) : Nat := ([1028, 3087, 2832, 1947, 1332] : List Nat).getD j.val 0
def p5 (i : Fin 5) : Fin 5 := ([0, 4, 1, 2, 3] : List (Fin 5)).getD i.val 0

theorem matrix5_erdos : IsErdos 10226 Z5 := by
  apply certify 10226 Z5 u5 v5 p5 <;> decide

theorem matrix5_exact_denominator : ExactDenominator 10226 Z5 :=
  denominator_from_entry 10226 Z5 0 0 (by decide)

#print axioms matrix5_erdos
#print axioms matrix5_exact_denominator

def Z6 (i j : Fin 6) : Nat :=
  (([[296329, 440064, 417384, 345696, 0, 0],
     [328105, 0, 449160, 377472, 0, 344736],
     [460009, 0, 0, 0, 562824, 476640],
     [237385, 381120, 0, 286752, 340200, 254016],
     [0, 356909, 334229, 262541, 315989, 229805],
     [177645, 321380, 298700, 227012, 280460, 194276]] : List (List Nat)).getD i.val []).getD j.val 0

def u6 (i : Fin 6) : Nat := ([118684, 150460, 282364, 59740, 35529, 0] : List Nat).getD i.val 0
def v6 (j : Fin 6) : Nat := ([177645, 321380, 298700, 227012, 280460, 194276] : List Nat).getD j.val 0
def p6 (i : Fin 6) : Fin 6 := ([0, 2, 4, 1, 3, 5] : List (Fin 6)).getD i.val 0

theorem matrix6_erdos : IsErdos 1499473 Z6 := by
  apply certify 1499473 Z6 u6 v6 p6 <;> decide

theorem matrix6_exact_denominator : ExactDenominator 1499473 Z6 :=
  denominator_from_entry 1499473 Z6 0 0 (by decide)

#print axioms matrix6_erdos
#print axioms matrix6_exact_denominator

def Z7 (i j : Fin 7) : Nat :=
  (([[55326629, 74064515, 73564925, 71554385, 0, 57452850, 0],
     [56179439, 74917325, 0, 72407195, 70295820, 0, 58163525],
     [58677389, 0, 76915685, 74905145, 0, 60803610, 60661475],
     [78434154, 0, 0, 0, 92550535, 80560375, 80418240],
     [46126739, 64864625, 64365035, 0, 60243120, 48252960, 48110825],
     [0, 62159999, 61660409, 59649869, 57538494, 45548334, 45406199],
     [37218954, 55956840, 55457250, 53446710, 51335335, 39345175, 39203040]] : List (List Nat)).getD i.val []).getD j.val 0

def u7 (i : Fin 7) : Nat := ([18107675, 18960485, 21458435, 41215200, 8907785, 6203159, 0] : List Nat).getD i.val 0
def v7 (j : Fin 7) : Nat := ([37218954, 55956840, 55457250, 53446710, 51335335, 39345175, 39203040] : List Nat).getD j.val 0
def p7 (i : Fin 7) : Fin 7 := ([0, 1, 2, 4, 5, 3, 6] : List (Fin 7)).getD i.val 0

theorem matrix7_erdos : IsErdos 331963304 Z7 := by
  apply certify 331963304 Z7 u7 v7 p7 <;> decide

theorem matrix7_exact_denominator : ExactDenominator 331963304 Z7 :=
  denominator_from_entry 331963304 Z7 0 0 (by decide)

#print axioms matrix7_erdos
#print axioms matrix7_exact_denominator


theorem cast_pos (d : Nat) (hd : 0 < d) : (0 : Rat) < d := Rat.natCast_pos.mpr hd

theorem cast_nz (d : Nat) (hd : 0 < d) : (d : Rat) ≠ 0 := by
  intro he
  have he0 : d = 0 := Rat.natCast_inj.mp he
  omega

theorem scaled_bound (d a b : Nat) (hd : 0 < d) (h : d * a ≤ b) :
    (a : Rat) / d ≤ (b : Rat) / ((d : Rat) * d) := by
  have hn := cast_nz d hd
  have hp := cast_pos d hd
  have hp2 := Rat.mul_pos hp hp
  have hn2 : (d : Rat) * d ≠ 0 := by grind
  apply Rat.le_of_mul_le_mul_right (c := (d : Rat) * d) ?_ hp2
  rw [Rat.div_mul_cancel hn2]
  calc
    (a : Rat) / d * ((d : Rat) * d) = (a : Rat) * d := by
      rw [← Rat.mul_assoc, Rat.div_mul_cancel hn]
    _ ≤ (b : Rat) := by
      have hh := Rat.natCast_le_natCast.mpr h
      simpa only [Rat.natCast_mul, Rat.mul_comm] using hh

theorem scaled_eq (d a b : Nat) (hd : 0 < d) (h : d * a = b) :
    (a : Rat) / d = (b : Rat) / ((d : Rat) * d) := by
  have hn := cast_nz d hd
  have hi := Rat.mul_inv_cancel (d : Rat) hn
  rw [← h, Rat.natCast_mul]
  simp only [Rat.div_def, Rat.inv_mul_rev]
  grind

theorem scaled_nonneg (d a : Nat) (hd : 0 < d) : 0 ≤ (a : Rat) / d := by
  have hi := Rat.inv_pos.mpr (cast_pos d hd)
  exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt hi)

theorem scale_integral_iff (d q z : Nat) (hd : 0 < d) :
    (∃ k : Int, (q : Rat) * ((z : Rat) / d) = (k : Rat)) ↔ d ∣ q * z := by
  have hn := cast_nz d hd
  constructor
  · rintro ⟨k, hk⟩
    have he := congrArg (fun r : Rat => r * d) hk
    rw [Rat.mul_assoc, Rat.div_mul_cancel hn] at he
    have hei : ((q * z : Nat) : Int) = k * (d : Int) := by
      apply Rat.intCast_inj.mp
      simpa only [Rat.intCast_mul, Rat.intCast_natCast, Rat.natCast_mul] using he
    apply Int.natCast_dvd_natCast.mp
    exact ⟨k, by simpa [Int.mul_comm] using hei⟩
  · rintro ⟨k, hk⟩
    refine ⟨(k : Int), ?_⟩
    have he : (q : Rat) * z = (d : Rat) * k := by
      have hh := congrArg (fun t : Nat => (t : Rat)) hk
      simpa only [Rat.natCast_mul] using hh
    calc
      (q : Rat) * ((z : Rat) / d) = ((q : Rat) * z) / d := by
        simp only [Rat.div_def, Rat.mul_assoc]
      _ = ((d : Rat) * k) / d := by rw [he]
      _ = (k : Rat) := by rw [Rat.mul_comm, Rat.mul_div_cancel hn]
      _ = ((k : Int) : Rat) := rfl


/-! ## Literal rational-matrix interpretation -/

def totalQ {n : Nat} (f : Fin n → Rat) : Rat := ((List.finRange n).map f).sum

def decode {n : Nat} (d : Nat) (Z : Fin n → Fin n → Nat) : Fin n → Fin n → Rat :=
  fun i j => (Z i j : Rat) / d

def diagQ {n : Nat} (E : Fin n → Fin n → Rat) (p : Fin n → Fin n) : Rat :=
  totalQ (fun i => E i (p i))

def normSqQ {n : Nat} (E : Fin n → Fin n → Rat) : Rat :=
  totalQ (fun i => totalQ (fun j => E i j * E i j))

/-- The literal original predicate: nonnegative rational entries, unit row and
column sums, Frobenius square dominating every permutation diagonal, and an
attaining permutation. A permutation is stated as an arbitrary bijective map. -/
def RationalErdos {n : Nat} (E : Fin n → Fin n → Rat) : Prop :=
  (∀ i j, 0 ≤ E i j) ∧
  (∀ i, totalQ (E i) = 1) ∧
  (∀ j, totalQ (fun i => E i j) = 1) ∧
  (∀ p, Function.Injective p → Function.Surjective p → diagQ E p ≤ normSqQ E) ∧
  (∃ p, Function.Injective p ∧ Function.Surjective p ∧ diagQ E p = normSqQ E)

def RationalIntegralScale {n : Nat} (E : Fin n → Fin n → Rat) (q : Nat) : Prop :=
  ∀ i j, ∃ k : Int, (q : Rat) * E i j = (k : Rat)

/-- d is a common denominator and divides every other common denominator. -/
def RationalExactDenominator {n : Nat} (d : Nat) (E : Fin n → Fin n → Rat) : Prop :=
  0 < d ∧ RationalIntegralScale E d ∧
  ∀ q, RationalIntegralScale E q → d ∣ q

private theorem sum_cast_div {α : Type} (xs : List α) (f : α → Nat) (c : Rat) :
    (xs.map (fun x => (f x : Rat) / c)).sum = ((xs.map f).sum : Rat) / c := by
  induction xs with
  | nil => simp [Rat.div_def]
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih]
    simp only [Rat.natCast_add, Rat.div_def, Rat.add_mul]

theorem totalQ_cast_div {n : Nat} (f : Fin n → Nat) (c : Rat) :
    totalQ (fun i => (f i : Rat) / c) = (total f : Rat) / c :=
  sum_cast_div _ _ _

private theorem square_div_cast (a d : Nat) :
    ((a : Rat) / d) * ((a : Rat) / d) = ((a*a : Nat) : Rat) / ((d : Rat) * d) := by
  simp only [Rat.div_def, Rat.natCast_mul, Rat.inv_mul_rev]
  grind

theorem decoded_diagonal {n : Nat} (d : Nat) (Z : Fin n → Fin n → Nat)
    (p : Fin n → Fin n) : diagQ (decode d Z) p = (diag Z p : Rat) / d :=
  totalQ_cast_div _ _

theorem decoded_norm {n : Nat} (d : Nat) (Z : Fin n → Fin n → Nat) :
    normSqQ (decode d Z) = (normSq Z : Rat) / ((d : Rat) * d) := by
  unfold normSqQ
  calc
    totalQ (fun i => totalQ (fun j => decode d Z i j * decode d Z i j)) =
        totalQ (fun i => (total (fun j => Z i j * Z i j) : Rat) / ((d : Rat) * d)) := by
      apply congrArg totalQ
      funext i
      simp only [decode, square_div_cast, totalQ_cast_div]
    _ = (normSq Z : Rat) / ((d : Rat) * d) := totalQ_cast_div _ _

/-- Generic implication from the exact integer certificate to the full literal
rational Erdős-matrix statement, covering every bijection. -/
theorem rational_bridge {n : Nat} (d : Nat) (Z : Fin n → Fin n → Nat)
    (h : IsErdos d Z) : RationalErdos (decode d Z) := by
  obtain ⟨hd, hr, hc, hb, p, hp, he⟩ := h
  refine ⟨?_, ?_, ?_, ?_, p, (bijective_of_perm p hp).1, (bijective_of_perm p hp).2, ?_⟩
  · intro i j
    exact scaled_nonneg d (Z i j) hd
  · intro i
    change totalQ (fun j => (Z i j : Rat) / d) = 1
    rw [totalQ_cast_div, hr i]
    exact Rat.mul_inv_cancel _ (cast_nz d hd)
  · intro j
    change totalQ (fun i => (Z i j : Rat) / d) = 1
    rw [totalQ_cast_div, hc j]
    exact Rat.mul_inv_cancel _ (cast_nz d hd)
  · intro q hi hs
    rw [decoded_diagonal, decoded_norm]
    exact scaled_bound d (diag Z q) (normSq Z) hd (hb q (perm_of_bijective q hi hs))
  · rw [decoded_diagonal, decoded_norm]
    exact scaled_eq d (diag Z p) (normSq Z) hd he

/-- The exact denominator is interpreted using actual integer values of qE. -/
theorem rational_denominator_bridge {n : Nat} (d : Nat) (Z : Fin n → Fin n → Nat)
    (hd : 0 < d) (h : ExactDenominator d Z) :
    RationalExactDenominator d (decode d Z) := by
  refine ⟨hd, ?_, ?_⟩
  · intro i j
    exact (scale_integral_iff d d (Z i j) hd).2 (h.1 i j)
  · intro q hq
    apply h.2 q
    intro i j
    exact (scale_integral_iff d q (Z i j) hd).1 (hq i j)

theorem rational_denominator_least {n : Nat} (d : Nat) (E : Fin n → Fin n → Rat)
    (h : RationalExactDenominator d E) (q : Nat)
    (hq : 0 < q) (hi : RationalIntegralScale E q) : d ≤ q :=
  Nat.le_of_dvd hq (h.2.2 q hi)

#print axioms rational_bridge
#print axioms rational_denominator_bridge
#print axioms rational_denominator_least

theorem literal_matrix1 : RationalErdos (decode 1 Z1) :=
  rational_bridge 1 Z1 matrix1_erdos

theorem literal_denominator1 : RationalExactDenominator 1 (decode 1 Z1) :=
  rational_denominator_bridge 1 Z1 (by decide) matrix1_exact_denominator

#print axioms literal_matrix1
#print axioms literal_denominator1

theorem literal_matrix2 : RationalErdos (decode 2 Z2) :=
  rational_bridge 2 Z2 matrix2_erdos

theorem literal_denominator2 : RationalExactDenominator 2 (decode 2 Z2) :=
  rational_denominator_bridge 2 Z2 (by decide) matrix2_exact_denominator

#print axioms literal_matrix2
#print axioms literal_denominator2

theorem literal_matrix3 : RationalErdos (decode 5 Z3) :=
  rational_bridge 5 Z3 matrix3_erdos

theorem literal_denominator3 : RationalExactDenominator 5 (decode 5 Z3) :=
  rational_denominator_bridge 5 Z3 (by decide) matrix3_exact_denominator

#print axioms literal_matrix3
#print axioms literal_denominator3

theorem literal_matrix4 : RationalErdos (decode 43 Z4) :=
  rational_bridge 43 Z4 matrix4_erdos

theorem literal_denominator4 : RationalExactDenominator 43 (decode 43 Z4) :=
  rational_denominator_bridge 43 Z4 (by decide) matrix4_exact_denominator

#print axioms literal_matrix4
#print axioms literal_denominator4

theorem literal_matrix5 : RationalErdos (decode 10226 Z5) :=
  rational_bridge 10226 Z5 matrix5_erdos

theorem literal_denominator5 : RationalExactDenominator 10226 (decode 10226 Z5) :=
  rational_denominator_bridge 10226 Z5 (by decide) matrix5_exact_denominator

#print axioms literal_matrix5
#print axioms literal_denominator5

theorem literal_matrix6 : RationalErdos (decode 1499473 Z6) :=
  rational_bridge 1499473 Z6 matrix6_erdos

theorem literal_denominator6 : RationalExactDenominator 1499473 (decode 1499473 Z6) :=
  rational_denominator_bridge 1499473 Z6 (by decide) matrix6_exact_denominator

#print axioms literal_matrix6
#print axioms literal_denominator6

theorem literal_matrix7 : RationalErdos (decode 331963304 Z7) :=
  rational_bridge 331963304 Z7 matrix7_erdos

theorem literal_denominator7 : RationalExactDenominator 331963304 (decode 331963304 Z7) :=
  rational_denominator_bridge 331963304 Z7 (by decide) matrix7_exact_denominator

#print axioms literal_matrix7
#print axioms literal_denominator7

end ErdosWitness122
