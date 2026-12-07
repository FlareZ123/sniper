import Std

namespace Pivot69

def weight (w : α → Nat) (xs : List α) : Nat := (xs.map w).sum

@[simp] theorem weight_nil (w : α → Nat) : weight w [] = 0 := rfl
@[simp] theorem weight_cons (w : α → Nat) (x : α) (xs : List α) :
    weight w (x :: xs) = w x + weight w xs := rfl

def split (w : α → Nat) (xs : List α) : List α × List α :=
  match xs with
  | [] => ([], [])
  | x :: rest =>
    let (a,b) := split w rest
    if weight w a ≤ weight w b then (x :: a,b) else (a,x :: b)

private theorem move_cons (x : α) (a b : List α) :
    (a ++ x :: b).Perm (x :: (a ++ b)) := by
  induction a with
  | nil => simp
  | cons y ys ih =>
    simpa using (List.Perm.cons y ih).trans (List.Perm.swap x y (ys ++ b))

theorem split_spec (w : α → Nat) (xs : List α) (p : Nat)
    (h : ∀ x ∈ xs, w x ≤ p) :
    let (a,b) := split w xs
    (a ++ b).Perm xs ∧ weight w a + weight w b = weight w xs ∧
      weight w a ≤ weight w b + p ∧ weight w b ≤ weight w a + p := by
  induction xs with
  | nil => simp [split]
  | cons x xs ih =>
    have hx : w x ≤ p := h x (by simp)
    have hh : ∀ y ∈ xs, w y ≤ p := by
      intro y hy
      exact h y (by simp [hy])
    cases he : split w xs with
    | mk a b =>
      have hrec := ih hh
      rw [he] at hrec
      obtain ⟨hp, hs, hl, hr⟩ := hrec
      by_cases hle : weight w a ≤ weight w b
      · simp only [split, he, ite_eq_left hle]
        refine ⟨?_, ?_, ?_, ?_⟩
        · simpa only [List.cons_append] using List.Perm.cons x hp
        · simp only [weight_cons]; omega
        · simp only [weight_cons]; omega
        · simp only [weight_cons]; omega
      · simp only [split, he, ite_eq_right hle]
        refine ⟨(move_cons x a b).trans (List.Perm.cons x hp), ?_, ?_, ?_⟩
        · simp only [weight_cons]; omega
        · simp only [weight_cons]; omega
        · simp only [weight_cons]; omega

theorem pivot_cover (w : α → Nat) (xs : List α) (p R : Nat)
    (h : ∀ x ∈ xs, w x ≤ p) (hR : weight w xs + p ≤ R) :
    ∃ a b : List α, (a ++ b).Perm xs ∧ weight w a + weight w b = weight w xs ∧
      weight w a ≤ weight w b ∧ weight w a ≤ (R-p)/2 ∧ weight w b ≤ R/2 := by
  cases he : split w xs with
  | mk a b =>
    have hrec := split_spec w xs p h
    rw [he] at hrec
    obtain ⟨hp, hs, hl, hr⟩ := hrec
    by_cases hab : weight w a ≤ weight w b
    · exact ⟨a,b,hp,hs,hab,by omega,by omega⟩
    · exact ⟨b,a,(List.perm_append_comm).trans hp,by omega,by omega,by omega,by omega⟩

-- Divisibility of the scaled rational-coordinate residual forces each linear key.
def lin4 (c x : Int × Int × Int × Int) : Int :=
  c.1*x.1 + c.2.1*x.2.1 + c.2.2.1*x.2.2.1 + c.2.2.2*x.2.2.2

theorem key_necessary (m C : Int) (c z v q : Int × Int × Int × Int)
    (hm : m ∣ C)
    (h1 : z.1 - v.1 = C*q.1)
    (h2 : z.2.1 - v.2.1 = C*q.2.1)
    (h3 : z.2.2.1 - v.2.2.1 = C*q.2.2.1)
    (h4 : z.2.2.2 - v.2.2.2 = C*q.2.2.2) :
    m ∣ lin4 c z - lin4 c v := by
  have h : lin4 c z - lin4 c v = C * lin4 c q := by
    simp only [lin4, Int.mul_add, Int.mul_left_comm C]
    rw [← h1, ← h2, ← h3, ← h4]
    simp only [Int.mul_sub]
    omega
  rw [h]
  exact Int.dvd_mul_of_dvd_left hm

#print axioms split_spec
#print axioms pivot_cover
#print axioms key_necessary
end Pivot69
