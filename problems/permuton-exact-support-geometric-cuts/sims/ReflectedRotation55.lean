import Lean

/- Algebraic core of the two-marginal reflected-rotation theorem.
   No measure-theory or irrational-ergodicity assertion is encoded here. -/
namespace ReflectedRotation55

theorem pair_invariance {A B : Type} (r c : A → A) (p : A → B) (flip : B → B)
    (hf : ∀ v, flip (flip v) = v)
    (hr : ∀ x, p (r x) = flip (p x))
    (hc : ∀ x, p (c x) = flip (p x)) (x : A) :
    p (c (r x)) = p x := by
  rw [hc, hr, hf]

theorem reverse_pair_invariance {A B : Type} (r c : A → A) (p : A → B) (flip : B → B)
    (hf : ∀ v, flip (flip v) = v)
    (hr : ∀ x, p (r x) = flip (p x))
    (hc : ∀ x, p (c x) = flip (p x)) (x : A) :
    p (r (c x)) = p x := by
  rw [hr, hc, hf]

theorem recover_column {A B : Type} (r c : A → A) (p : A → B) (flip : B → B)
    (hir : ∀ x, r (r x) = x)
    (hr : ∀ x, p (r x) = flip (p x))
    (hp : ∀ x, p (c (r x)) = p x) (x : A) :
    p (c x) = flip (p x) := by
  have h := hp (r x)
  rw [hir, hr] at h
  exact h

theorem fixed_constant {A B : Type} (r : A → A) (p : A → B) (flip : B → B)
    (x : A) (v m : B) (hc : ∀ y, p y = v)
    (hr : ∀ y, p (r y) = flip (p y))
    (hu : ∀ w, flip w = w → w = m) : v = m := by
  apply hu
  have h := hr x
  rw [hc, hc] at h
  exact h.symm

def iter {A : Type} (g : A → A) : Nat → A → A
  | 0, x => x
  | n+1, x => g (iter g n x)

theorem iter_invariance {A B : Type} (g : A → A) (p : A → B)
    (h : ∀ x, p (g x) = p x) (n : Nat) (x : A) : p (iter g n x) = p x := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter, h, ih]

def forward (n b x : Int) : Int := if x+b ≤ n then x+b else 2*n-b-x

def backward (_n b x : Int) : Int := if b ≤ x then x-b else b-x

theorem forward_bounds (n b x : Int) (hb : 0 < b ∧ b < n) (hx : 0 ≤ x ∧ x ≤ n) :
    0 ≤ forward n b x ∧ forward n b x ≤ n := by
  unfold forward
  split <;> omega

theorem backward_bounds (n b x : Int) (hb : 0 < b ∧ b < n) (hx : 0 ≤ x ∧ x ≤ n) :
    0 ≤ backward n b x ∧ backward n b x ≤ n := by
  unfold backward
  split <;> omega

theorem distinct_branches (n b x : Int) (hb : 0 < b ∧ b < n) (hx : 0 < x ∧ x < n) :
    forward n b x ≠ backward n b x := by
  unfold forward backward
  split <;> split <;> omega

-- On the midpoint grid of a circle of circumference 2n, each marginal
-- folds by a reflection. Their product rotates by -2b, exactly modulo 2n.
def rowRef (n i : Int) : Int := 2*n-1-i

def colRef (n b i : Int) : Int := (2*n-1-i-2*b) % (2*n)

theorem row_involution (n i : Int) : rowRef n (rowRef n i) = i := by
  unfold rowRef
  omega

theorem reflection_product (n b i : Int) :
    colRef n b (rowRef n i) = (i-2*b) % (2*n) := by
  unfold colRef rowRef
  congr 1
  omega

theorem midpoint_no_fixed_row (n i : Int) : rowRef n i ≠ i := by
  unfold rowRef
  omega

theorem midpoint_column_involution (n b i : Int) (_hn : 0 < n) (hi : 0 ≤ i ∧ i < 2*n) :
    colRef n b (colRef n b i) = i := by
  unfold colRef
  have h : (2*n-1-2*b-(2*n-1-i-2*b) % (2*n)) % (2*n) =
      (2*n-1-2*b-(2*n-1-i-2*b)) % (2*n) := by
    rw [Int.sub_emod, Int.sub_emod (2*n-1-2*b) (2*n-1-i-2*b), Int.emod_emod]
  have he : 2*n-1-(2*n-1-i-2*b) % (2*n)-2*b = 2*n-1-2*b-(2*n-1-i-2*b) % (2*n) := by omega
  rw [he, h]
  have he2 : 2*n-1-2*b-(2*n-1-i-2*b) = i := by omega
  rw [he2, Int.emod_eq_of_lt hi.1 hi.2]

#print axioms pair_invariance
#print axioms reverse_pair_invariance
#print axioms recover_column
#print axioms fixed_constant
#print axioms iter_invariance
#print axioms forward_bounds
#print axioms backward_bounds
#print axioms distinct_branches
#print axioms row_involution
#print axioms reflection_product
#print axioms midpoint_no_fixed_row
#print axioms midpoint_column_involution
end ReflectedRotation55
