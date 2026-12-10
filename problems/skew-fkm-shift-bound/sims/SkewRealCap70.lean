import Std
import Lean

/-! Agent 70: scalar and weighted-incidence core of the skew real-cone bound.
The connected-skew flag identity, graph deletion lemma and FMP linear-term
formula are proved/cited in the companion manuscript, not asserted here. -/
set_option warningAsError true
namespace SkewRealCap70

def sumBy (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

theorem sumBy_le (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : sumBy xs f ≤ sumBy xs g := by
  induction xs with
  | nil => simp [sumBy]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp [sumBy] at ht ⊢
    omega

theorem sumBy_add (xs : List α) (f g : α → Nat) :
    sumBy xs (fun x => f x + g x) = sumBy xs f + sumBy xs g := by
  induction xs with
  | nil => simp [sumBy]
  | cons a xs ih =>
    simp [sumBy] at ih ⊢
    omega

theorem sumBy_mul (xs : List α) (f : α → Nat) (c : Nat) :
    sumBy xs (fun x => c * f x) = c * sumBy xs f := by
  induction xs with
  | nil => simp [sumBy]
  | cons a xs ih =>
    simp [sumBy] at ih ⊢
    rw [ih, Nat.mul_add]

theorem sumBy_zero (xs : List α) : sumBy xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => simp [sumBy]
  | cons a xs ih => simpa [sumBy] using ih

theorem sumBy_swap (xs : List α) (ys : List β) (f : α → β → Nat) :
    sumBy xs (fun x => sumBy ys (f x)) =
    sumBy ys (fun y => sumBy xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    change 0 = sumBy ys (fun _ => 0)
    exact (sumBy_zero ys).symm
  | cons a xs ih =>
    have eq1 : sumBy (a :: xs) (fun x => sumBy ys (f x)) =
        sumBy ys (f a) + sumBy xs (fun x => sumBy ys (f x)) := by simp [sumBy]
    have eq2 : sumBy ys (fun y => sumBy (a :: xs) (fun x => f x y)) =
        sumBy ys (fun y => f a y + sumBy xs (fun x => f x y)) := by simp [sumBy]
    rw [eq1, eq2, sumBy_add, ih]

theorem double_count (xs : List α) (ys : List β) (w : α → Nat) (v : β → Nat)
    (q : α → β → Nat) (n k : Nat)
    (rowLower : ∀ x ∈ xs, 2 * (n-k) * w x ≤ sumBy ys (q x))
    (colUpper : ∀ y ∈ ys, sumBy xs (fun x => q x y) ≤ (2*n-k-2) * v y) :
    2 * (n-k) * sumBy xs w ≤ (2*n-k-2) * sumBy ys v := by
  have h1 := sumBy_le xs _ _ rowLower
  have h2 := sumBy_le ys _ _ colUpper
  rw [sumBy_mul] at h1 h2
  rw [sumBy_swap] at h1
  exact Nat.le_trans h1 h2

def mergeBudget : List Nat → Nat
  | a :: b :: xs => a+b-1 + mergeBudget (b :: xs)
  | _ => 0

def last (a : Nat) : List Nat → Nat
  | [] => a
  | b :: xs => last b xs

theorem last_pos (a : Nat) (xs : List Nat) (h : ∀ x ∈ a :: xs, 0 < x) :
    0 < last a xs := by
  induction xs generalizing a with
  | nil => simpa [last] using h a (by simp)
  | cons b xs ih =>
    simp only [last]
    exact ih b (fun x hx => h x (by simp [hx]))

theorem mergeBudget_eq (a : Nat) (xs : List Nat) (h : ∀ x ∈ a :: xs, 0 < x) :
    mergeBudget (a :: xs) + a + last a xs + xs.length = 2 * (a :: xs).sum := by
  induction xs generalizing a with
  | nil => simp [mergeBudget, last]; omega
  | cons b xs ih =>
    have hb := h b (by simp)
    have ha := h a (by simp)
    have ht := ih b (fun x hx => h x (by simp [hx]))
    simp only [mergeBudget, last, List.length_cons, List.sum_cons] at ht ⊢
    omega

theorem mergeBudget_le (a : Nat) (xs : List Nat) (h : ∀ x ∈ a :: xs, 0 < x) :
    mergeBudget (a :: xs) ≤ 2*(a :: xs).sum - xs.length - 2 := by
  have he := mergeBudget_eq a xs h
  have hp := last_pos a xs h
  have ha := h a (by simp)
  omega

theorem cap_bound (n m A : Nat) (hm : 1 ≤ m) (hmn : m ≤ n)
    (hA : 2*A = n*(n-1)) : m*(2*n-m-1) ≤ 2*A := by
  let u := n-m
  let v := m-1
  have hn : n = v+1+u := by omega
  have h₁ : 2*n-m-1 = v+2*u := by omega
  have h₂ : n-1 = v+u := by omega
  have h₃ : m = v+1 := by omega
  rw [hA, h₁, h₃, h₂, hn]
  cases u with
  | zero => simp
  | succ u =>
    have he : (v+1+(u+1))*(v+(u+1)) = (v+1)*(v+2*(u+1)) + u*(u+1) := by grind
    rw [he]
    omega

theorem ratio_from_refinement (n k A c d : Nat) (hk : k < n)
    (hA : 2*A = n*(n-1))
    (h : 2*(n-k)*c ≤ (k+1)*(2*n-k-2)*d) : (n-k)*c ≤ A*d := by
  have hb := cap_bound n (k+1) A (by omega) (by omega) hA
  have he : 2*n-(k+1)-1 = 2*n-k-2 := by omega
  rw [he] at hb
  have hc := Nat.mul_le_mul_right d hb
  have ht := Nat.le_trans h hc
  have h₁ : 2*(n-k)*c = 2*((n-k)*c) := by grind
  have h₂ : 2*A*d = 2*(A*d) := by grind
  rw [h₁, h₂] at ht
  omega

-- Pascal recursion and the exact binomial adjacent-index identity.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

theorem choose_one (n : Nat) : choose n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [choose, ih]; omega

theorem choose_mul_index (n k : Nat) : (k+1)*choose (n+1) (k+1) = (n+1)*choose n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [choose]
  | succ n ih =>
    cases k with
    | zero => simp [choose_one, choose]; omega
    | succ k =>
      have h₁ := ih k
      have h₂ := ih (k+1)
      simp only [choose] at *
      -- The recursion above expands choose (n+1) repeatedly only once.
      grind

def term (n r A : Nat) (C : Nat → Nat) (j : Nat) : Nat :=
  choose (n-j) (r-j) * A^j * C j

theorem term_mono (n r A j : Nat) (C : Nat → Nat) (hr : r ≤ n) (hj : j < r)
    (h : (n-j)*C j ≤ A*C (j+1)) : term n r A C j ≤ term n r A C (j+1) := by
  let m := n-(j+1)
  let l := r-(j+1)
  have hm : n-j = m+1 := by omega
  have hl : r-j = l+1 := by omega
  have hi := choose_mul_index m l
  have he : (l+1)*term n r A C j = choose m l * A^j * ((m+1)*C j) := by
    rw [term, hm, hl]
    calc
      (l+1)*(choose (m+1) (l+1)*A^j*C j) = ((l+1)*choose (m+1) (l+1))*A^j*C j := by grind
      _ = ((m+1)*choose m l)*A^j*C j := by rw [hi]
      _ = choose m l * A^j * ((m+1)*C j) := by grind
  have hh : (m+1)*C j ≤ A*C (j+1) := by simpa [hm] using h
  have he2 := Nat.mul_le_mul_left (choose m l * A^j) hh
  have he3 : choose m l * A^j * (A*C (j+1)) = term n r A C (j+1) := by
    simp only [term, Nat.pow_succ, m, l]
    grind
  rw [← he, he3] at he2
  have hp : term n r A C j ≤ (l+1)*term n r A C j := by
    have ht := Nat.mul_le_mul_right (term n r A C j) (show 1 ≤ l+1 by omega)
    simpa using ht
  exact Nat.le_trans hp he2

def terms (n r A : Nat) (C : Nat → Nat) : Nat → List Nat
  | 0 => [term n r A C 0]
  | j+1 => term n r A C (j+1) :: terms n r A C j

def alt : List Nat → Int
  | [] => 0
  | [a] => (a : Int)
  | a :: b :: xs => (a : Int) - (b : Int) + alt xs

theorem alt_terms_nonneg (n r A : Nat) (C : Nat → Nat) (hr : r ≤ n)
    (h : ∀ j, j < r → (n-j)*C j ≤ A*C (j+1)) (j : Nat) (hj : j ≤ r) :
    0 ≤ alt (terms n r A C j) := by
  match j with
  | 0 => simp [terms, alt]
  | 1 =>
    have hp := term_mono n r A 0 C hr (by omega) (h 0 (by omega))
    simp [terms, alt]
    omega
  | j+2 =>
    have hp := term_mono n r A (j+1) C hr (by omega) (h (j+1) (by omega))
    have ht := alt_terms_nonneg n r A C hr h j (by omega)
    simp only [terms, alt]
    -- Unfold only the outer two list constructors, not the recursive tail.
    omega
  termination_by j

theorem transformed_coeff_nonneg (n r A : Nat) (C : Nat → Nat) (hr : r ≤ n)
    (h : ∀ j, j < n → (n-j)*C j ≤ A*C (j+1)) :
    0 ≤ alt (terms n r A C r) :=
  alt_terms_nonneg n r A C hr (fun j hj => h j (by omega)) r (by omega)

#print axioms double_count
#print axioms mergeBudget_eq
#print axioms mergeBudget_le
#print axioms cap_bound
#print axioms ratio_from_refinement
#print axioms choose_mul_index
#print axioms term_mono
#print axioms transformed_coeff_nonneg
end SkewRealCap70
