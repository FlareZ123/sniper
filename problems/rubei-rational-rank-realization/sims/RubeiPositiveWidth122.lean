import Lean

/-!
An 8x8 rational interval box with every width positive, a real rank-two
witness, and no rational rank-at-most-two completion.

The rational nonexistence and all-widths-positive statements below are
literal universal kernel theorems. Real existence is represented by a
generic commutative-ring factorization at a golden-ratio root, with the
ordered-real embedding and field-rank correspondence recorded in the manuscript.
The full literal interval membership is also checked in any ordered ring
containing a root x*x=x+1 with 1 <= x <= 2.
-/
namespace RubeiPositiveWidth122

abbrev Mat3 := Fin 3 → Fin 3 → Rat

def determinant (M : Mat3) : Rat :=
  M 0 0*(M 1 1*M 2 2-M 1 2*M 2 1)-
  M 0 1*(M 1 0*M 2 2-M 1 2*M 2 0)+
  M 0 2*(M 1 0*M 2 1-M 1 1*M 2 0)

def normalizedCore (i j : Fin 3) : Rat :=
  if i = 0 then (if j = 0 then 1 else if j = 1 then 0 else -1)
  else if i = 1 then (if j = 0 then 0 else if j = 1 then 1 else -1)
  else (if j = 0 then -1 else if j = 1 then -1 else 2)

def NearCore (M : Mat3) : Prop :=
  ∀ i j, normalizedCore i j-1/10 ≤ M i j ∧ M i j ≤ normalizedCore i j+1/10

theorem bounded_product (a b A B : Rat)
    (ha : -A ≤ a ∧ a ≤ A) (hb : -B ≤ b ∧ b ≤ B) :
    -(A*B) ≤ a*b ∧ a*b ≤ A*B := by
  have h1 := Rat.mul_nonneg (a := A+a) (b := B+b) (by grind) (by grind)
  have h2 := Rat.mul_nonneg (a := A-a) (b := B-b) (by grind) (by grind)
  have h3 := Rat.mul_nonneg (a := A+a) (b := B-b) (by grind) (by grind)
  have h4 := Rat.mul_nonneg (a := A-a) (b := B+b) (by grind) (by grind)
  constructor <;> grind

theorem coefficient_bounds (a b c d e f : Rat)
    (ha : 9/10 ≤ a ∧ a ≤ 11/10) (hb : -1/10 ≤ b ∧ b ≤ 1/10)
    (hc : -11/10 ≤ c ∧ c ≤ -9/10) (hd : -1/10 ≤ d ∧ d ≤ 1/10)
    (he : 9/10 ≤ e ∧ e ≤ 11/10) (hf : -11/10 ≤ f ∧ f ≤ -9/10) :
    1/2 ≤ -c-2*b ∧ 1/2 ≤ 2*a+c ∧ 1/2 ≤ a-b ∧
    1/2 ≤ b*f-c*e ∧ 1/2 ≤ c*d-a*f ∧ 1/2 ≤ a*e-b*d := by
  have hbf := bounded_product b f (1/10) (11/10) (by grind) (by grind)
  have hcd := bounded_product c d (11/10) (1/10) (by grind) (by grind)
  have hbd := bounded_product b d (1/10) (1/10) (by grind) (by grind)
  have hce := Rat.mul_nonneg (a := -c-9/10) (b := e-9/10) (by grind) (by grind)
  have haf := Rat.mul_nonneg (a := a-9/10) (b := -f-9/10) (by grind) (by grind)
  have hae := Rat.mul_nonneg (a := a-9/10) (b := e-9/10) (by grind) (by grind)
  grind

theorem nonnegative_sum_zero
    (d0 d1 d2 d3 d4 d5 d6 d7 d8 c3 c4 c5 c6 c7 c8 : Rat)
    (hd0 : 0 ≤ d0) (hd1 : 0 ≤ d1) (hd2 : 0 ≤ d2)
    (hd3 : 0 ≤ d3) (hd4 : 0 ≤ d4) (hd5 : 0 ≤ d5)
    (hd6 : 0 ≤ d6) (hd7 : 0 ≤ d7) (hd8 : 0 ≤ d8)
    (hc3 : 1/2 ≤ c3) (hc4 : 1/2 ≤ c4) (hc5 : 1/2 ≤ c5)
    (hc6 : 1/2 ≤ c6) (hc7 : 1/2 ≤ c7) (hc8 : 1/2 ≤ c8)
    (hz : d0+d1+d2+d3*c3+d4*c4+d5*c5+d6*c6+d7*c7+d8*c8 = 0) :
    d0 = 0 ∧ d1 = 0 ∧ d2 = 0 ∧ d3 = 0 ∧ d4 = 0 ∧
    d5 = 0 ∧ d6 = 0 ∧ d7 = 0 ∧ d8 = 0 := by
  have h3 := Rat.mul_nonneg (a := d3) (b := c3-1/2) hd3 (by grind)
  have h4 := Rat.mul_nonneg (a := d4) (b := c4-1/2) hd4 (by grind)
  have h5 := Rat.mul_nonneg (a := d5) (b := c5-1/2) hd5 (by grind)
  have h6 := Rat.mul_nonneg (a := d6) (b := c6-1/2) hd6 (by grind)
  have h7 := Rat.mul_nonneg (a := d7) (b := c7-1/2) hd7 (by grind)
  have h8 := Rat.mul_nonneg (a := d8) (b := c8-1/2) hd8 (by grind)
  grind

theorem normalized_core_rigid (M : Mat3) (hn : NearCore M)
    (ho : (∀ i j, normalizedCore i j ≤ M i j) ∨ (∀ i j, M i j ≤ normalizedCore i j))
    (hz : determinant M = 0) : M = normalizedCore := by
  have h00 := hn 0 0; have h01 := hn 0 1; have h02 := hn 0 2
  have h10 := hn 1 0; have h11 := hn 1 1; have h12 := hn 1 2
  have h20 := hn 2 0; have h21 := hn 2 1; have h22 := hn 2 2
  simp [normalizedCore] at h00 h01 h02 h10 h11 h12 h20 h21 h22
  have hc := coefficient_bounds (M 0 0) (M 0 1) (M 0 2) (M 1 0) (M 1 1) (M 1 2)
    (by grind) (by grind) (by grind) (by grind) (by grind) (by grind)
  have ht : (M 0 0-1)+(M 0 1)+(M 0 2+1)+
    (M 1 0)*(-M 0 2-2*M 0 1)+(M 1 1-1)*(2*M 0 0+M 0 2)+
    (M 1 2+1)*(M 0 0-M 0 1)+(M 2 0+1)*(M 0 1*M 1 2-M 0 2*M 1 1)+
    (M 2 1+1)*(M 0 2*M 1 0-M 0 0*M 1 2)+(M 2 2-2)*(M 0 0*M 1 1-M 0 1*M 1 0) = 0 := by
    simp only [determinant] at hz
    grind
  have hall : M 0 0 = 1 ∧ M 0 1 = 0 ∧ M 0 2 = -1 ∧ M 1 0 = 0 ∧ M 1 1 = 1 ∧
      M 1 2 = -1 ∧ M 2 0 = -1 ∧ M 2 1 = -1 ∧ M 2 2 = 2 := by
    rcases ho with hu | hl
    · have h0 := hu 0 0; have h1 := hu 0 1; have h2 := hu 0 2
      have h3 := hu 1 0; have h4 := hu 1 1; have h5 := hu 1 2
      have h6 := hu 2 0; have h7 := hu 2 1; have h8 := hu 2 2
      simp [normalizedCore] at h0 h1 h2 h3 h4 h5 h6 h7 h8
      have hh := nonnegative_sum_zero
        (M 0 0-1) (M 0 1) (M 0 2+1) (M 1 0) (M 1 1-1) (M 1 2+1)
        (M 2 0+1) (M 2 1+1) (M 2 2-2)
        (-M 0 2-2*M 0 1) (2*M 0 0+M 0 2) (M 0 0-M 0 1)
        (M 0 1*M 1 2-M 0 2*M 1 1) (M 0 2*M 1 0-M 0 0*M 1 2)
        (M 0 0*M 1 1-M 0 1*M 1 0)
        (by grind) (by grind) (by grind) (by grind) (by grind) (by grind)
        (by grind) (by grind) (by grind)
        hc.1 hc.2.1 hc.2.2.1 hc.2.2.2.1 hc.2.2.2.2.1 hc.2.2.2.2.2 ht
      grind
    · have h0 := hl 0 0; have h1 := hl 0 1; have h2 := hl 0 2
      have h3 := hl 1 0; have h4 := hl 1 1; have h5 := hl 1 2
      have h6 := hl 2 0; have h7 := hl 2 1; have h8 := hl 2 2
      simp [normalizedCore] at h0 h1 h2 h3 h4 h5 h6 h7 h8
      have hh := nonnegative_sum_zero
        (1-M 0 0) (-M 0 1) (-1-M 0 2) (-M 1 0) (1-M 1 1) (-1-M 1 2)
        (-1-M 2 0) (-1-M 2 1) (2-M 2 2)
        (-M 0 2-2*M 0 1) (2*M 0 0+M 0 2) (M 0 0-M 0 1)
        (M 0 1*M 1 2-M 0 2*M 1 1) (M 0 2*M 1 0-M 0 0*M 1 2)
        (M 0 0*M 1 1-M 0 1*M 1 0)
        (by grind) (by grind) (by grind) (by grind) (by grind) (by grind)
        (by grind) (by grind) (by grind)
        hc.1 hc.2.1 hc.2.2.1 hc.2.2.2.1 hc.2.2.2.2.1 hc.2.2.2.2.2 (by grind)
      grind
  funext i j
  have hi : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases hi with h0 | h1 | h2 <;> subst i
  all_goals rcases hj with h0 | h1 | h2 <;> subst j
  all_goals simp [normalizedCore] <;> grind

def core (i j : Fin 3) : Rat :=
  if i = 0 then (if j = 0 then 1 else if j = 1 then 0 else 1)
  else if i = 1 then (if j = 0 then 0 else if j = 1 then 1 else 1)
  else (if j = 0 then 1 else if j = 1 then 1 else 2)

def sign (i : Fin 3) : Rat := if i = 2 then -1 else 1
def normalize (M : Mat3) : Mat3 := fun i j => sign i*sign j*M i j

theorem sign_square : ∀ i : Fin 3, sign i*sign i = 1 := by
  intro i
  by_cases h : i = 2 <;> simp [sign, h] <;> grind

theorem normalize_core (i j : Fin 3) : sign i*sign j*core i j = normalizedCore i j := by
  have hi : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases hi with h0 | h1 | h2 <;> subst i
  all_goals rcases hj with h0 | h1 | h2 <;> subst j
  all_goals simp [sign, core, normalizedCore] <;> grind

theorem normalize_det (M : Mat3) : determinant (normalize M) = determinant M := by
  simp [determinant, normalize, sign]
  grind

def CoreBox (up : Bool) (M : Mat3) : Prop :=
  ∀ i j, if up then
    normalizedCore i j ≤ normalize M i j ∧ normalize M i j ≤ normalizedCore i j+1/10
  else
    normalizedCore i j-1/10 ≤ normalize M i j ∧ normalize M i j ≤ normalizedCore i j

theorem core_box_rigid (up : Bool) (M : Mat3) (hb : CoreBox up M)
    (hz : determinant M = 0) : M = core := by
  have hn : NearCore (normalize M) := by
    intro i j
    have h := hb i j
    cases up <;> simp only [Bool.false_eq_true, reduceIte] at h <;> grind
  have ho : (∀ i j, normalizedCore i j ≤ normalize M i j) ∨
      (∀ i j, normalize M i j ≤ normalizedCore i j) := by
    cases up
    · right
      intro i j
      exact (hb i j).2
    · left
      intro i j
      exact (hb i j).1
  have hd : determinant (normalize M) = 0 := by rw [normalize_det, hz]
  have he := normalized_core_rigid (normalize M) hn ho hd
  funext i j
  have hi := sign_square i
  have hj := sign_square j
  have hbase := normalize_core i j
  have hval := congrArg (fun N : Mat3 => N i j) he
  simp only [normalize] at hval
  grind

abbrev Matrix (K : Type) (I J : Type) := I → J → K

def det3 {K I J : Type} [Lean.Grind.CommRing K] (M : Matrix K I J)
    (i j k : I) (a b c : J) : K :=
  M i a*(M j b*M k c-M j c*M k b)-
  M i b*(M j a*M k c-M j c*M k a)+
  M i c*(M j a*M k b-M j b*M k a)

def RankLE2 {K I J : Type} [Lean.Grind.CommRing K] (M : Matrix K I J) : Prop :=
  ∀ (i j k : I) (a b c : J), det3 M i j k a b c = 0

abbrev Mat8 (K : Type) := Matrix K (Fin 8) (Fin 8)

def box10 (i j : Fin 8) : Int × Int :=
  if i = 0 ∧ j = 0 then (10,11) else
  if i = 0 ∧ j = 1 then (0,1) else
  if i = 0 ∧ j = 3 then (9,10) else
  if i = 0 ∧ j = 4 then (9,10) else
  if i = 0 ∧ j = 6 then (-1,0) else
  if i = 1 ∧ j = 0 then (0,1) else
  if i = 1 ∧ j = 1 then (10,11) else
  if i = 1 ∧ j = 2 then (9,10) else
  if i = 1 ∧ j = 4 then (9,10) else
  if i = 1 ∧ j = 5 then (-1,0) else
  if i = 2 ∧ j = 1 then (10,11) else
  if i = 2 ∧ j = 2 then (-1,0) else
  if i = 2 ∧ j = 3 then (9,10) else
  if i = 2 ∧ j = 5 then (9,10) else
  if i = 2 ∧ j = 7 then (10,11) else
  if i = 3 ∧ j = 0 then (10,11) else
  if i = 3 ∧ j = 2 then (9,10) else
  if i = 3 ∧ j = 3 then (-1,0) else
  if i = 3 ∧ j = 6 then (9,10) else
  if i = 3 ∧ j = 7 then (10,11) else
  if i = 4 ∧ j = 0 then (9,10) else
  if i = 4 ∧ j = 1 then (9,10) else
  if i = 4 ∧ j = 4 then (20,21) else
  if i = 5 ∧ j = 1 then (19,20) else
  if i = 5 ∧ j = 2 then (10,11) else
  if i = 5 ∧ j = 5 then (10,11) else
  if i = 6 ∧ j = 0 then (19,20) else
  if i = 6 ∧ j = 3 then (10,11) else
  if i = 6 ∧ j = 6 then (10,11) else
  if i = 7 ∧ j = 2 then (10,11) else
  if i = 7 ∧ j = 3 then (10,11) else
  if i = 7 ∧ j = 7 then (19,20) else
  (-80,80)

def InBox (M : Mat8 Rat) : Prop :=
  ∀ i j, ((box10 i j).1 : Rat) ≤ 10*M i j ∧ 10*M i j ≤ ((box10 i j).2 : Rat)

theorem every_interval_has_positive_width : ∀ i j : Fin 8, (box10 i j).1 < (box10 i j).2 := by
  decide

def rows (k : Fin 4) (i : Fin 3) : Fin 8 :=
  if k = 0 then (if i = 0 then 0 else if i = 1 then 1 else 4)
  else if k = 1 then (if i = 0 then 1 else if i = 1 then 2 else 5)
  else if k = 2 then (if i = 0 then 0 else if i = 1 then 3 else 6)
  else (if i = 0 then 2 else if i = 1 then 3 else 7)

def cols (k : Fin 4) (j : Fin 3) : Fin 8 :=
  if k = 0 then (if j = 0 then 0 else if j = 1 then 1 else 4)
  else if k = 1 then (if j = 0 then 2 else if j = 1 then 5 else 1)
  else if k = 2 then (if j = 0 then 3 else if j = 1 then 6 else 0)
  else (if j = 0 then 3 else if j = 1 then 2 else 7)

def restrict (M : Mat8 Rat) (k : Fin 4) : Mat3 := fun i j => M (rows k i) (cols k j)
def coreUp (k : Fin 4) : Bool := k == 0

theorem box_implies_core_box (M : Mat8 Rat) (hM : InBox M) (k : Fin 4) :
    CoreBox (coreUp k) (restrict M k) := by
  intro i j
  have h := hM (rows k i) (cols k j)
  have hk : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by omega
  have hi : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases hk with h0 | h1 | h2 | h3 <;> subst k
  all_goals rcases hi with h0 | h1 | h2 <;> subst i
  all_goals rcases hj with h0 | h1 | h2 <;> subst j
  all_goals simp [rows, cols, box10] at h
  all_goals simp [coreUp, restrict, rows, cols, normalizedCore, normalize, sign] <;> grind

theorem rank_forces_all_cores (M : Mat8 Rat) (hM : InBox M) (hR : RankLE2 M) :
    ∀ k : Fin 4, restrict M k = core := by
  intro k
  apply core_box_rigid (coreUp k) (restrict M k) (box_implies_core_box M hM k)
  have h := hR (rows k 0) (rows k 1) (rows k 2) (cols k 0) (cols k 1) (cols k 2)
  simpa [determinant, restrict, det3] using h

theorem no_rat_sqrt_five (a : Rat) : a^2 ≠ 5 := by
  intro h
  have hn := congrArg Rat.num h
  simp at hn
  have hn2 : a.num*a.num = 5 := by simpa [Int.pow_succ] using hn
  have hm := congrArg (fun z : Int => z % 3) hn2
  rw [Int.mul_emod] at hm
  have hc : a.num % 3 = 0 ∨ a.num % 3 = 1 ∨ a.num % 3 = 2 := by omega
  rcases hc with h0 | h1 | h2 <;> simp_all

theorem no_rational_rank_two_completion (M : Mat8 Rat) (hM : InBox M) : ¬ RankLE2 M := by
  intro hR
  have hcores := rank_forces_all_cores M hM hR
  have h00 := congrArg (fun N : Mat3 => N 0 0) (hcores 0)
  have h01 := congrArg (fun N : Mat3 => N 0 1) (hcores 0)
  have h10 := congrArg (fun N : Mat3 => N 1 0) (hcores 0)
  have h11 := congrArg (fun N : Mat3 => N 1 1) (hcores 0)
  have h03 := congrArg (fun N : Mat3 => N 0 0) (hcores 2)
  have h12 := congrArg (fun N : Mat3 => N 0 0) (hcores 1)
  have h21 := congrArg (fun N : Mat3 => N 1 2) (hcores 1)
  have h22 := congrArg (fun N : Mat3 => N 1 0) (hcores 1)
  have h23 := congrArg (fun N : Mat3 => N 0 0) (hcores 3)
  have h30 := congrArg (fun N : Mat3 => N 1 2) (hcores 2)
  have h32 := congrArg (fun N : Mat3 => N 1 1) (hcores 3)
  have h33 := congrArg (fun N : Mat3 => N 1 0) (hcores 2)
  simp [restrict, rows, cols, core] at h00 h01 h10 h11 h03 h12 h21 h22 h23 h30 h32 h33
  have h1 := hR 0 1 2 0 1 2
  have h2 := hR 0 1 2 0 1 3
  have h3 := hR 0 1 3 0 1 2
  have h4 := hR 0 1 3 0 1 3
  simp [det3,h00,h01,h03,h10,h11,h12,h21,h22,h23,h30,h32,h33] at h1 h2 h3 h4
  have hs : (M 2 0)+(M 0 2) = 1 := by grind
  have hsq : (2*(M 2 0)-1)^2 = 5 := by grind
  exact no_rat_sqrt_five (2*(M 2 0)-1) hsq


section Witness
variable {K : Type} [Lean.Grind.CommRing K]
attribute [local instance] Lean.Grind.Ring.intCast

def factor2 {I J : Type} (U : I → K × K) (V : J → K × K) : Matrix K I J :=
  fun i j => (U i).1*(V j).1 + (U i).2*(V j).2

theorem every_two_factor_has_rankLE2 {I J : Type}
    (U : I → K × K) (V : J → K × K) : RankLE2 (factor2 U V) := by
  intro i j k a b c
  simp only [det3, factor2]
  grind

theorem no_rational_two_factor_completion
    (U V : Fin 8 → Rat × Rat) : ¬ InBox (factor2 U V) := by
  intro h
  exact no_rational_rank_two_completion (factor2 U V) h
    (every_two_factor_has_rankLE2 U V)

def witnessU (x : K) (i : Fin 8) : K × K :=
  if i = 0 then (1,0) else if i = 1 then (0,1)
  else if i = 2 then (x,1) else if i = 3 then (1,x)
  else if i = 4 then (1,1) else if i = 5 then (x,2)
  else if i = 6 then (2,x) else (x+1,x+1)

def witnessV (x : K) (j : Fin 8) : K × K :=
  if j = 0 then (1,0) else if j = 1 then (0,1)
  else if j = 2 then (1-x,1) else if j = 3 then (1,1-x)
  else if j = 4 then (1,1) else if j = 5 then (x-1,0)
  else if j = 6 then (0,x-1) else (2-x,2-x)

def witness (x : K) : Mat8 K := factor2 (witnessU x) (witnessV x)

theorem witness_has_rankLE2 (x : K) : RankLE2 (witness x) :=
  every_two_factor_has_rankLE2 (witnessU x) (witnessV x)

theorem witness_identity_anchor (x : K) :
    witness x 0 0 = 1 ∧ witness x 0 1 = 0 ∧
    witness x 1 0 = 0 ∧ witness x 1 1 = 1 := by
  simp [witness, factor2, witnessU, witnessV]
  grind

def InBoxK [LE K] (M : Mat8 K) : Prop :=
  ∀ i j, ((box10 i j).1 : K) ≤ 10*M i j ∧ 10*M i j ≤ ((box10 i j).2 : K)

theorem root_witness_in_box [LE K] [LT K] [Std.LawfulOrderLT K]
    [Std.IsLinearOrder K] [Lean.Grind.OrderedRing K]
    (x : K) (hroot : x*x = x+1) (hlo : 1 ≤ x) (hhi : x ≤ 2) :
    InBoxK (witness x) := by
  intro i j
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 := by omega
  have hj : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 ∨ j = 6 ∨ j = 7 := by omega
  rcases hi with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 <;> subst i
  all_goals rcases hj with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 <;> subst j
  all_goals simp [witness, factor2, witnessU, witnessV, box10] <;> grind

theorem root_witness_properties [LE K] [LT K] [Std.LawfulOrderLT K]
    [Std.IsLinearOrder K] [Lean.Grind.OrderedRing K]
    (x : K) (hroot : x*x = x+1) (hlo : 1 ≤ x) (hhi : x ≤ 2) :
    InBoxK (witness x) ∧ RankLE2 (witness x) ∧
    witness x 0 0*witness x 1 1-witness x 0 1*witness x 1 0 = 1 := by
  have ha := witness_identity_anchor x
  exact ⟨root_witness_in_box x hroot hlo hhi, witness_has_rankLE2 x, by grind⟩

end Witness

#print axioms bounded_product
#print axioms coefficient_bounds
#print axioms nonnegative_sum_zero
#print axioms normalized_core_rigid
#print axioms core_box_rigid
#print axioms every_interval_has_positive_width
#print axioms box_implies_core_box
#print axioms rank_forces_all_cores
#print axioms no_rational_rank_two_completion
#print axioms every_two_factor_has_rankLE2
#print axioms no_rational_two_factor_completion
#print axioms witness_has_rankLE2
#print axioms witness_identity_anchor
#print axioms root_witness_in_box
#print axioms root_witness_properties

end RubeiPositiveWidth122
