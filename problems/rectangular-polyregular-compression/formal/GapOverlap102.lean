import Std

set_option warningAsError true
set_option maxHeartbeats 1500000
namespace GapOverlap102

/-- Every path with more recorded boundary states than the state space
    contains a repeated state. Applied to the first n+1 block boundaries. -/
theorem repeated_state {n : Nat} (xs : List (Fin n)) (hl : n < xs.length) :
    ∃ (i j : Nat) (hi : i < xs.length) (hj : j < xs.length),
      i < j ∧ xs[i] = xs[j] := by
  have hn : ¬ xs.Nodup := by
    intro h
    have hb := h.length_le_of_subset (show xs ⊆ List.finRange n from
      fun x _ => List.mem_finRange x)
    simp at hb
    omega
  classical
  by_cases h : ∃ (i j : Nat) (hi : i < xs.length) (hj : j < xs.length),
      i < j ∧ xs[i] = xs[j]
  · exact h
  · exfalso
    apply hn
    rw [List.nodup_iff_eq_of_getElem_eq]
    intro i j hi hj he
    by_cases hij : i = j
    · exact hij
    · have hh : i < j ∨ j < i := by omega
      rcases hh with hh | hh
      · exact False.elim (h ⟨i,j,hi,hj,hh,he⟩)
      · exact False.elim (h ⟨j,i,hj,hi,hh,he.symm⟩)

/-- A prefix of a periodic word can always be extended to a multiple of a
    known positive return period. Literal natural-number exponent statement. -/
theorem extend_period (k p : Nat) (hp : 0 < p) :
    ∃ t : Nat, k + t = (k+1)*p ∧ 0 < k+t := by
  have h1 : k+1 ≤ (k+1)*p := by
    calc
      k+1 = (k+1)*1 := by simp
      _ ≤ (k+1)*p := Nat.mul_le_mul_left _ (by omega)
  exact ⟨(k+1)*p-k, by omega, by omega⟩

variable {M : Type} (mul : M → M → M)
local infixl:70 " *ₘ " => mul
variable (assoc : ∀ a b c : M, mul (mul a b) c = mul a (mul b c))
include assoc

/-- Regular elements cannot carry a bounded-overlap support type: if x*y*x=x,
    arbitrarily many nested words (xy)^k x have precisely type x. -/
def nested (x y : M) : Nat → M
  | 0 => x
  | k+1 => mul (mul x y) (nested x y k)

omit assoc in
theorem nested_constant (x y : M) (h : x *ₘ y *ₘ x = x) (k : Nat) :
    nested mul x y k = x := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [nested,ih,h]

/-- Reflexive inverse sandwich in the cycle condition. -/
theorem cycle_sandwich (x m y e : M)
    (h : x *ₘ m *ₘ y = e) (he : e *ₘ e = e) :
    let n := y *ₘ e *ₘ x
    n *ₘ m *ₘ n = n ∧ (m *ₘ y) *ₘ e *ₘ (x *ₘ m) = m *ₘ n *ₘ m := by
  dsimp
  constructor
  · calc
      _ = y *ₘ (e *ₘ (x *ₘ m *ₘ y) *ₘ e) *ₘ x := by simp only [assoc]
      _ = _ := by rw [h,he,he]
  · simp only [assoc]

omit assoc

/-- Pointwise cover of nonnegative path weights: counting paths through every
    candidate repeated boundary can overcount but cannot undercount. -/
def wtSum {A : Type} (w : A → Nat) : List A → Nat
  | [] => 0
  | a::as => w a + wtSum w as

def coverSum {A B : Type} (w : A → Nat) (p : B → A → Bool) (a : A) : List B → Nat
  | [] => 0
  | b::bs => (if p b a then w a else 0) + coverSum w p a bs

theorem covered_one {A B : Type} (w : A → Nat) (p : B → A → Bool)
    (a : A) (bs : List B) (h : ∃ b ∈ bs, p b a = true) :
    w a ≤ coverSum w p a bs := by
  induction bs with
  | nil => simp at h
  | cons b bs ih =>
    rcases h with ⟨c,hc,hp⟩
    simp only [List.mem_cons] at hc
    rcases hc with rfl | hc
    · simp [coverSum,hp]
    · have hh := ih ⟨c,hc,hp⟩
      simp only [coverSum]
      omega

theorem cover_distribute {A B : Type} (w : A → Nat) (p : B → A → Bool)
    (as : List A) (bs : List B) :
    wtSum (fun a => coverSum w p a bs) as =
      wtSum (fun b => wtSum (fun a => if p b a then w a else 0) as) bs := by
  induction bs with
  | nil =>
    simp only [wtSum]
    induction as with
    | nil => rfl
    | cons a as ih =>
      change wtSum (fun _ => 0) as = 0 at ih
      simp only [wtSum,coverSum,Nat.zero_add,ih]
  | cons b bs ih =>
    have hadd : ∀ xs : List A,
        wtSum (fun a => (if p b a then w a else 0) + coverSum w p a bs) xs =
        wtSum (fun a => if p b a then w a else 0) xs +
          wtSum (fun a => coverSum w p a bs) xs := by
      intro xs
      induction xs with
      | nil => rfl
      | cons a xs ih2 => simp only [wtSum,ih2]; omega
    simp only [wtSum,coverSum,hadd,ih]

theorem weighted_cover_bound {A B : Type} (w : A → Nat) (p : B → A → Bool)
    (as : List A) (bs : List B) (h : ∀ a ∈ as, ∃ b ∈ bs, p b a = true) :
    wtSum w as ≤ wtSum (fun b => wtSum (fun a => if p b a then w a else 0) as) bs := by
  rw [← cover_distribute]
  induction as with
  | nil => simp [wtSum]
  | cons a as ih =>
    have ha := covered_one w p a bs (h a (by simp))
    have hs := ih (fun x hx => h x (by simp [hx]))
    simp only [wtSum]
    omega

/-- Cap at C: an envelope comparison against a regular-type baseline already
    <= C cannot fail solely due to truncating the higher actual value. -/
theorem cap_envelope (a b C : Nat) (hb : b ≤ C) :
    b ≤ min a C ↔ b ≤ a := by omega

#print axioms repeated_state
#print axioms extend_period
#print axioms nested_constant
#print axioms cycle_sandwich
#print axioms covered_one
#print axioms cover_distribute
#print axioms weighted_cover_bound
#print axioms cap_envelope
end GapOverlap102
