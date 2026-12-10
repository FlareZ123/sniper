import Std
open Lean.Grind

namespace ProjectiveSpectrum71

/-- Binary coordinate vectors. Nonzero vectors are exactly projective points
    (and nonzero dual vectors exactly projective forms) over F_2. -/
inductive V : Nat -> Type
  | nil : V 0
  | cons : Bool -> V n -> V (n+1)
  deriving DecidableEq

def zero : (n : Nat) -> V n
  | 0 => .nil
  | n+1 => .cons false (zero n)

def xor : V n -> V n -> V n
  | .nil, .nil => .nil
  | .cons a u, .cons b v => .cons (a != b) (xor u v)

/-- The character (-1)^(u dot v), computed coordinate by coordinate. -/
def chi : V n -> V n -> Int
  | .nil, .nil => 1
  | .cons a u, .cons b v => (if a && b then -1 else 1) * chi u v

/-- The actual F_2 dot product; XOR is field addition and AND multiplication. -/
def dot : V n -> V n -> Bool
  | .nil, .nil => false
  | .cons a u, .cons b v => (a && b) != dot u v

theorem chi_dot (u v : V n) : chi u v = if dot u v then -1 else 1 := by
  induction u with
  | nil => cases v; rfl
  | cons a u ih =>
    cases v with
    | cons b v =>
      have h := ih v
      cases a <;> cases b <;> cases e : dot u v <;> simp [chi, dot, e] at h ⊢ <;> omega

/-- Sum over every vector of length n, without duplicates. The zero vector
    contributes nothing to the incidence row; it may be included in this sum. -/
def sumV : (n : Nat) -> (V n -> Int) -> Int
  | 0, f => f .nil
  | n+1, f => sumV n (fun v => f (.cons false v)) + sumV n (fun v => f (.cons true v))

theorem sum_const (n : Nat) (c : Int) : sumV n (fun _ => c) = (2:Int)^n * c := by
  induction n with
  | zero => simp [sumV]
  | succ n ih => simp [sumV, ih, Int.pow_succ]; grind

theorem sum_add (n : Nat) (f g : V n -> Int) :
    sumV n (fun v => f v + g v) = sumV n f + sumV n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumV, ih]; grind

theorem sum_mul (n : Nat) (c : Int) (f : V n -> Int) :
    sumV n (fun v => c * f v) = c * sumV n f := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumV, ih]; grind

theorem sum_congr (n : Nat) (f g : V n -> Int) (h : ∀ v, f v = g v) : sumV n f = sumV n g := by
  rw [show f = g from funext h]

theorem sum_swap (n m : Nat) (f : V n -> V m -> Int) :
    sumV n (fun v => sumV m (f v)) = sumV m (fun w => sumV n (fun v => f v w)) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumV, ih, sum_add]

theorem sum_lower (n : Nat) (c : Int) (f : V n -> Int) (h : ∀ v, c ≤ f v) :
    (2:Int)^n*c ≤ sumV n f := by
  induction n with
  | zero => simpa [sumV] using h .nil
  | succ n ih =>
    have h0 := ih (fun v => f (.cons false v)) (fun v => h (.cons false v))
    have h1 := ih (fun v => f (.cons true v)) (fun v => h (.cons true v))
    simp [sumV, Int.pow_succ]
    grind

theorem chi_sign (u v : V n) : chi u v = 1 ∨ chi u v = -1 := by
  induction u with
  | nil => cases v; simp [chi]
  | cons a u ih =>
    cases v with
    | cons b v =>
      have h := ih v
      cases a <;> cases b <;> simp [chi] <;> omega

theorem chi_zero_right (u : V n) : chi u (zero n) = 1 := by
  induction u with
  | nil => rfl
  | cons a u ih => simp [zero, chi, ih]

theorem xor_zero_iff (u w : V n) : xor u w = zero n ↔ u = w := by
  induction u with
  | nil => cases w; simp [xor, zero]
  | cons a u ih =>
    cases w with
    | cons b w => cases a <;> cases b <;> simp [xor, zero, ih]

theorem chi_product (u w v : V n) : chi u v * chi w v = chi (xor u w) v := by
  induction u with
  | nil => cases w; cases v; rfl
  | cons a u ih =>
    cases w with
    | cons b w =>
      cases v with
      | cons c v =>
        have h := ih w v
        cases a <;> cases b <;> cases c <;> simp [chi, xor] <;> grind

theorem sum_chi (u : V n) : sumV n (chi u) = if u = zero n then (2:Int)^n else 0 := by
  induction u with
  | nil => rfl
  | cons a u ih =>
    cases a with
    | false => simp [sumV, chi, zero, ih, Int.pow_succ]; split <;> grind
    | true =>
      simp only [sumV, chi, Bool.and_false, Bool.and_true, Bool.false_eq_true,
        ↓reduceIte, Int.one_mul, sum_mul]
      simp [zero]
      change sumV _ (chi u) + -sumV _ (chi u) = 0
      omega

/-- Literal complement-of-hyperplane incidence entry. -/
def A (u v : V n) : Int := if chi u v = -1 then 1 else 0

def B (v u : V n) : Int := -chi u v

theorem A_zero_right (u : V n) : A u (zero n) = 0 := by simp [A, chi_zero_right]

theorem A_dot (u v : V n) : A u v = if dot u v then 1 else 0 := by
  rw [A, chi_dot]
  cases dot u v <;> decide

theorem A_char (u v : V n) : 2 * A u v = 1 - chi u v := by
  rcases chi_sign u v with h | h <;> simp [A, h]

theorem AB_entry (u w v : V n) : 2 * (A u v * B v w) = -chi w v + chi (xor u w) v := by
  have h := A_char u v
  have hp := chi_product u w v
  simp [B]; grind

theorem row_sum (u : V (n+1)) (hu : u ≠ zero (n+1)) :
    sumV (n+1) (A u) = (2:Int)^n := by
  have h : 2 * sumV (n+1) (A u) = (2:Int)^(n+1) := by
    rw [← sum_mul]
    rw [sum_congr _ _ (fun v => 1 + (-1)*chi u v) (by intro v; have := A_char u v; grind)]
    rw [sum_add, sum_const, sum_mul, sum_chi]
    simp [hu]
  rw [Int.pow_succ] at h
  omega

theorem inverse_entry (u w : V (n+1)) (hw : w ≠ zero (n+1)) :
    sumV (n+1) (fun v => A u v * B v w) = if u = w then (2:Int)^n else 0 := by
  have h : 2 * sumV (n+1) (fun v => A u v * B v w) =
      if u = w then (2:Int)^(n+1) else 0 := by
    rw [← sum_mul]
    rw [sum_congr _ _ (fun v => (-1)*chi w v + chi (xor u w) v) (by intro v; have := AB_entry u w v; grind)]
    rw [sum_add, sum_mul, sum_chi, sum_chi]
    simp [hw, xor_zero_iff]
  rw [Int.pow_succ] at h
  by_cases he : u = w <;> simp [he] at h ⊢ <;> omega

/-- Distinct nonzero forms define distinct incidence rows: the theorem
    is checked on the actual binary vectors, not an assumed design. -/
theorem row_injective (u w : V (n+1)) (hw : w ≠ zero (n+1))
    (h : ∀ v, A u v = A w v) : u = w := by
  have he := sum_congr (n+1) (fun v => A u v * B v w) (fun v => A w v * B v w) (by intro v; rw [h v])
  rw [inverse_entry u w hw, inverse_entry w w hw] at he
  simp at he
  by_cases hn : u = w
  · exact hn
  · simp [hn] at he
    have hp : (0:Int) < 2^n := Int.pow_pos (by decide)
    omega

theorem sum_delta (u : V n) (f : V n -> Int) :
    sumV n (fun w => if w = u then f w else 0) = f u := by
  induction u with
  | nil => simp [sumV]
  | cons a u ih =>
    cases a <;> simp [sumV, ih, sum_const]

def bit (b : Bool) : Int := if b then 1 else 0

def weight (P : V n -> Bool) (v : V n) : Int :=
    1 + (2:Int)^n + sumV n (fun w => B v w * bit (P w))

theorem positive_weight (P : V n -> Bool) (v : V n) : 0 < weight P v := by
  have h := sum_lower n (-1) (fun w => B v w * bit (P w)) (by
    intro w
    rcases chi_sign w v with h | h <;> cases P w <;> simp [B, bit, h])
  simp [weight] at *
  omega

theorem weight_sum (P : V (n+1) -> Bool) (hP : P (zero (n+1)) = false)
    (u : V (n+1)) (hu : u ≠ zero (n+1)) :
    sumV (n+1) (fun v => A u v * weight P v) =
      (2:Int)^n * (1+(2:Int)^(n+1)+bit (P u)) := by
  let c : Int := 1+(2:Int)^(n+1)
  have splitSum : sumV (n+1) (fun v => A u v * weight P v) =
      c*sumV (n+1) (A u) + sumV (n+1) (fun v => sumV (n+1) (fun w => (A u v * B v w) * bit (P w))) := by
    rw [← sum_mul, ← sum_add]
    apply sum_congr
    intro v
    simp only [weight]
    rw [show sumV (n+1) (fun w => A u v * B v w * bit (P w)) = A u v * sumV (n+1) (fun w => B v w * bit (P w)) from by
      rw [← sum_mul]; apply sum_congr; intro w; grind]
    dsimp [c]
    grind
  rw [splitSum, row_sum u hu, sum_swap]
  have hs : sumV (n+1) (fun w => sumV (n+1) (fun v => A u v * B v w * bit (P w))) =
      (2:Int)^n * bit (P u) := by
    rw [sum_congr _ _ (fun w => if w = u then (2:Int)^n * bit (P w) else 0) (by
      intro w
      rw [show sumV (n+1) (fun v => A u v * B v w * bit (P w)) = bit (P w) * sumV (n+1) (fun v => A u v * B v w) from by
        rw [← sum_mul]; apply sum_congr; intro v; grind]
      by_cases hw : w = zero (n+1)
      · subst w; simp [hP, bit, Ne.symm hu]
      · rw [inverse_entry u w hw]
        by_cases he : w = u
        · subst w; simp; grind
        · simp [he, Ne.symm he])]
    rw [sum_delta]
  rw [hs]
  dsimp [c]
  grind

/-- Literal finite binary-projective incidence question. For rank n+2,
    every labelled circuit bipartition has positive integral subdivision
    weights and two positive, distinct, even circuit sizes. Both labels
    are realized if the given nonzero-form partition uses both. -/
theorem literal_binary_projective_partition (n : Nat) (P : V (n+2) -> Bool)
    (hP : P (zero (n+2)) = false) :
    ∃ (x : V (n+2) -> Int) (c d : Int),
      0 < c ∧ c < d ∧ c % 2 = 0 ∧ d % 2 = 0 ∧
      (∀ v, v ≠ zero (n+2) -> 0 < x v) ∧
      (∀ u, u ≠ zero (n+2) ->
        sumV (n+2) (fun v => A u v * x v) = if P u then d else c) := by
  let k := (2:Int)^(n+1)
  let C := 1+(2:Int)^(n+2)
  refine ⟨weight P, k*C, k*(C+1), ?_, ?_, ?_, ?_, ?_, ?_⟩
  · have hk : 0 < k := by dsimp [k]; exact Int.pow_pos (by decide)
    have hC : 0 < C := by dsimp [C]; have h : 0 < (2:Int)^(n+2) := Int.pow_pos (by decide); omega
    exact Int.mul_pos hk hC
  · have hk : 0 < k := by dsimp [k]; exact Int.pow_pos (by decide)
    grind
  · dsimp [k]; rw [Int.pow_succ]; rw [show (2:Int)^n * 2 * C = ((2:Int)^n * C)*2 by grind]; omega
  · dsimp [k]; rw [Int.pow_succ]; rw [show (2:Int)^n * 2 * (C+1) = ((2:Int)^n * (C+1))*2 by grind]; omega
  · intro v _; exact positive_weight P v
  · intro u hu
    rw [weight_sum P hP u hu]
    cases P u <;> simp [bit,k,C]

/-- Nontriviality of the source partition ensures both sizes occur. -/
theorem literal_nontrivial_partition (n : Nat) (P : V (n+2) -> Bool)
    (hP : P (zero (n+2)) = false)
    (hSmall : ∃ u, u ≠ zero (n+2) ∧ P u = false)
    (hLarge : ∃ u, u ≠ zero (n+2) ∧ P u = true) :
    ∃ (x : V (n+2) -> Int) (c d : Int),
      0 < c ∧ c < d ∧ c % 2 = 0 ∧ d % 2 = 0 ∧
      (∀ v, v ≠ zero (n+2) -> 0 < x v) ∧
      (∀ u, u ≠ zero (n+2) ->
        sumV (n+2) (fun v => A u v * x v) = if P u then d else c) ∧
      (∃ u, u ≠ zero (n+2) ∧ sumV (n+2) (fun v => A u v * x v) = c) ∧
      (∃ u, u ≠ zero (n+2) ∧ sumV (n+2) (fun v => A u v * x v) = d) := by
  obtain ⟨x,c,d,hc,hd,hce,hde,hpos,heq⟩ := literal_binary_projective_partition n P hP
  obtain ⟨u,hu,hPu⟩ := hSmall
  obtain ⟨v,hv,hPv⟩ := hLarge
  refine ⟨x,c,d,hc,hd,hce,hde,hpos,heq,⟨u,hu,?_⟩,⟨v,hv,?_⟩⟩
  · rw [heq u hu]; simp [hPu]
  · rw [heq v hv]; simp [hPv]

/- Binary affine geometry: complementary circuit pairs must have one
   member of each length, and this condition is sufficient. -/
def sign (b : Bool) : Int := if b then -1 else 1

def Aff (u : V n) (a : Bool) (v : V n) : Int := if dot u v != a then 1 else 0

theorem aff_char (u : V n) (a : Bool) (v : V n) :
    2 * Aff u a v = 1 - sign a * chi u v := by
  rw [chi_dot]
  cases a <;> cases e : dot u v <;> simp [Aff,sign,e]

theorem aff_row_sum (u : V (n+1)) (hu : u ≠ zero (n+1)) (a : Bool) :
    sumV (n+1) (Aff u a) = (2:Int)^n := by
  have h : 2*sumV (n+1) (Aff u a) = (2:Int)^(n+1) := by
    rw [← sum_mul]
    rw [sum_congr _ _ (fun v => 1+(-sign a)*chi u v) (by intro v; have := aff_char u a v; grind)]
    rw [sum_add,sum_const,sum_mul,sum_chi]
    simp [hu]
  rw [Int.pow_succ] at h
  omega

theorem aff_character_sum (u w : V (n+1)) (hw : w ≠ zero (n+1)) (a : Bool) :
    sumV (n+1) (fun v => Aff u a v * chi w v) =
      if u = w then -sign a * (2:Int)^n else 0 := by
  have h : 2*sumV (n+1) (fun v => Aff u a v * chi w v) =
      if u = w then -sign a*(2:Int)^(n+1) else 0 := by
    rw [← sum_mul]
    rw [sum_congr _ _ (fun v => chi w v + (-sign a)*chi (xor u w) v) (by
      intro v; have := aff_char u a v; have := chi_product u w v; grind)]
    rw [sum_add,sum_mul,sum_chi,sum_chi]
    simp [hw,xor_zero_iff]
    split <;> simp
  rw [Int.pow_succ] at h
  by_cases he : u=w <;> simp [he] at h ⊢ <;> grind

def coeff (choice : V n -> Bool) (w : V n) : Int :=
    if w = zero n then 0 else sign (choice w)

def affWeight (choice : V n -> Bool) (v : V n) : Int :=
    1+(2:Int)^n + sumV n (fun w => -coeff choice w * chi w v)

theorem aff_positive (choice : V n -> Bool) (v : V n) : 0 < affWeight choice v := by
  have h := sum_lower n (-1) (fun w => -coeff choice w * chi w v) (by
    intro w
    rcases chi_sign w v with hh | hh <;> by_cases he : w=zero n <;>
      cases e : choice w <;> simp [coeff,he,sign,hh,e])
  simp [affWeight] at *
  omega

theorem aff_weight_sum (choice : V (n+1) -> Bool) (u : V (n+1))
    (hu : u ≠ zero (n+1)) (a : Bool) :
    sumV (n+1) (fun v => Aff u a v * affWeight choice v) =
      (2:Int)^n * (1+(2:Int)^(n+1)+sign a*sign (choice u)) := by
  let C : Int := 1+(2:Int)^(n+1)
  have splitSum : sumV (n+1) (fun v => Aff u a v * affWeight choice v) =
      C*sumV (n+1) (Aff u a) + sumV (n+1) (fun v => sumV (n+1) (fun w => (Aff u a v * chi w v) * (-coeff choice w))) := by
    rw [← sum_mul,← sum_add]
    apply sum_congr
    intro v
    simp only [affWeight]
    rw [show sumV (n+1) (fun w => Aff u a v * chi w v * (-coeff choice w)) = Aff u a v * sumV (n+1) (fun w => -coeff choice w * chi w v) from by
      rw [← sum_mul]; apply sum_congr; intro w; grind]
    dsimp [C]
    grind
  rw [splitSum, aff_row_sum u hu a, sum_swap]
  have hs : sumV (n+1) (fun w => sumV (n+1) (fun v => Aff u a v * chi w v * (-coeff choice w))) =
      (2:Int)^n * sign a * sign (choice u) := by
    rw [sum_congr _ _ (fun w => if w=u then (2:Int)^n * sign a * sign (choice w) else 0) (by
      intro w
      rw [show sumV (n+1) (fun v => Aff u a v * chi w v * (-coeff choice w)) = (-coeff choice w) * sumV (n+1) (fun v => Aff u a v * chi w v) from by
        rw [← sum_mul]; apply sum_congr; intro v; grind]
      by_cases hw : w=zero (n+1)
      · subst w; simp [coeff,Ne.symm hu]
      · rw [aff_character_sum u w hw a]
        by_cases he : w=u
        · subst w; simp [coeff,hu]; grind
        · simp [he,Ne.symm he])]
    rw [sum_delta]
  rw [hs]
  dsimp [C]
  grind

/-- The selected longer complementary circuit has hyperplane label choice u.
    All nonzero directions are quantified, all points are positive, and both
    circuit sizes are positive distinct even integers, including dimension 1. -/
theorem affine_sufficiency (n : Nat) (choice : V (n+1) -> Bool) :
    ∃ (x : V (n+1) -> Int) (c d : Int),
      0<c ∧ c<d ∧ c%2=0 ∧ d%2=0 ∧ (∀ v, 0<x v) ∧
      (∀ u, u≠zero (n+1) -> ∀ a,
        sumV (n+1) (fun v => Aff u a v * x v) = if a=choice u then d else c) := by
  let k := (2:Int)^n
  let C := (2:Int)^(n+1)
  have hk : 0<k := Int.pow_pos (by decide)
  have hC : 0<C := Int.pow_pos (by decide)
  refine ⟨affWeight choice,k*C,k*(C+2),Int.mul_pos hk hC,?_,?_,?_,aff_positive choice,?_⟩
  · grind
  · dsimp [C]; rw [Int.pow_succ]; rw [show k*(2^n*2)=k*2^n*2 by grind]; omega
  · dsimp [C]; rw [Int.pow_succ]; rw [show k*(2^n*2+2)=k*(2^n+1)*2 by grind]; omega
  · intro u hu a
    rw [aff_weight_sum choice u hu a]
    dsimp [k,C]
    cases a <;> cases choice u <;> simp [sign] <;> grind

theorem aff_pair_sum (u : V n) (x : V n -> Int) :
    sumV n (fun v => Aff u false v * x v) + sumV n (fun v => Aff u true v * x v) = sumV n x := by
  rw [← sum_add]
  apply sum_congr
  intro v
  cases e : dot u v <;> simp [Aff,e]

/-- The pair balance is forced by exact lengths and global nontriviality. -/
theorem affine_necessity (n : Nat) (P : V (n+1) -> Bool -> Bool)
    (x : V (n+1) -> Int) (c d : Int) (hd : c<d)
    (heq : ∀ u, u≠zero (n+1) -> ∀ a,
        sumV (n+1) (fun v => Aff u a v * x v) = if P u a then d else c)
    (hSmall : ∃ u a, u≠zero (n+1) ∧ P u a=false)
    (hLarge : ∃ u a, u≠zero (n+1) ∧ P u a=true) :
    ∀ u, u≠zero (n+1) -> P u false ≠ P u true := by
  intro u hu hbad
  have h := aff_pair_sum u x
  rw [heq u hu false,heq u hu true] at h
  rw [← hbad] at h
  cases e : P u false
  · simp [e] at h
    obtain ⟨w,a,hw,hL⟩ := hLarge
    have h' := aff_pair_sum w x
    rw [heq w hw false,heq w hw true,← h] at h'
    cases a <;> simp [hL] at h' <;> split at h' <;> omega
  · simp [e] at h
    obtain ⟨w,a,hw,hS⟩ := hSmall
    have h' := aff_pair_sum w x
    rw [heq w hw false,heq w hw true,← h] at h'
    cases a <;> simp [hS] at h' <;> split at h' <;> omega

#print axioms affine_sufficiency
#print axioms affine_necessity
#print axioms aff_character_sum
/- Exact scalar reductions for the analytic worst-case optimization. -/
def excess (N s b M : Int) : Int := min (s+N*b) (N*M-s)

theorem complement_excess (N s b M : Int) :
    excess N (N-s) (M-1) (b+1) = excess N s b M := by
  unfold excess
  rw [show N-s+N*(M-1) = N*M-s by grind,
      show N*(b+1)-(N-s) = s+N*b by grind, Int.min_comm]

theorem excess_range (N s b M k : Int) (hN : 0 ≤ N) (hr : b+M ≤ k) :
    2 * excess N s b M ≤ N*k := by
  have h1 := Int.min_le_left (s+N*b) (N*M-s)
  have h2 := Int.min_le_right (s+N*b) (N*M-s)
  have h3 := Int.mul_le_mul_of_nonneg_left hr hN
  unfold excess
  grind

theorem even_center (N s K : Int) (hs : 0 ≤ s) :
    excess N s K K = N*K-s := by
  unfold excess
  exact Int.min_eq_right (by omega)

theorem even_offcenter (N s b M K : Int) (hN : 0 ≤ N)
    (hs : 0 ≤ s) (hS : s ≤ N) (hr : b+M = 2*K)
    (hb : b ≠ K) (hb' : b ≠ K-1) :
    excess N s b M ≤ N*K-N := by
  by_cases hh : b ≤ K-2
  · have h1 := Int.mul_le_mul_of_nonneg_left hh hN
    unfold excess
    have h2 := Int.min_le_left (s+N*b) (N*M-s)
    grind
  · have h1 : M ≤ K-1 := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 hN
    unfold excess
    have h3 := Int.min_le_right (s+N*b) (N*M-s)
    grind

theorem odd_center (N s K : Int) :
    excess N s K (K+1) = N*K + min s (N-s) := by
  unfold excess
  by_cases hh : s ≤ N-s
  · rw [Int.min_eq_left hh, Int.min_eq_left (by grind)]
    grind
  · have hn : N-s ≤ s := by omega
    rw [Int.min_eq_right hn, Int.min_eq_right (by grind)]
    grind

theorem odd_offcenter (N s b M K : Int) (hN : 0 ≤ N)
    (hs : 0 ≤ s) (hS : s ≤ N) (hr : b+M = 2*K+1)
    (hb : b ≠ K) : excess N s b M ≤ N*K := by
  by_cases hh : b ≤ K-1
  · have h1 := Int.mul_le_mul_of_nonneg_left hh hN
    unfold excess
    have h2 := Int.min_le_left (s+N*b) (N*M-s)
    grind
  · have h1 : M ≤ K := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 hN
    unfold excess
    have h3 := Int.min_le_right (s+N*b) (N*M-s)
    grind

theorem odd_half_lattice (N s q p l : Int) (hq : 0 ≤ q)
    (h : 2*s-N = q*(2*p-(2*l+1))) : 2*min s (N-s) ≤ N-q := by
  by_cases hh : p ≤ l
  · have h1 : 2*p-(2*l+1) ≤ -1 := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 hq
    have h3 := Int.min_le_left s (N-s)
    grind
  · have h1 : 1 ≤ 2*p-(2*l+1) := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 hq
    have h3 := Int.min_le_right s (N-s)
    grind

theorem labelled_cap (N s b k q L : Int) (hN : 1 ≤ N)
    (hs : s ≤ q*L-b) (hb : b ≤ k-2) :
    s+N*b ≤ q*L+(N-1)*(k-2) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hb (show 0 ≤ N-1 by omega)
  grind

#print axioms complement_excess
#print axioms excess_range
#print axioms even_center
#print axioms even_offcenter
#print axioms odd_center
#print axioms odd_offcenter
#print axioms odd_half_lattice
#print axioms labelled_cap
#print axioms literal_nontrivial_partition
#print axioms A_dot
#print axioms row_injective
#print axioms literal_binary_projective_partition
#print axioms inverse_entry
#print axioms positive_weight

end ProjectiveSpectrum71
