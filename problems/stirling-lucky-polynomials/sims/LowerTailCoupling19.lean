import Std

namespace LowerTail19

/-- The target high has at most the source's zero coordinate, but at least half. -/
def R (a b : Nat) : Prop := a ≤ b ∧ b ≤ 2*a

inductive Rel : List Nat → List Nat → Prop where
  | nil : Rel [] []
  | cons {a b : Nat} {xs ys : List Nat} : R a b → Rel xs ys → Rel (a::xs) (b::ys)

def sorted (xs : List Nat) : Prop := xs.Pairwise (· ≤ ·)

def ins (a : Nat) : List Nat → List Nat
  | [] => [a]
  | x::xs => if a ≤ x then a::x::xs else x::ins a xs

theorem ins_front {a : Nat} {xs : List Nat} (h : ∀ x ∈ xs, a ≤ x) : ins a xs = a::xs := by
  cases xs with
  | nil => rfl
  | cons x xs => simp [ins, h x (by simp)]

theorem ins_mem {a x : Nat} {xs : List Nat} : x ∈ ins a xs ↔ x = a ∨ x ∈ xs := by
  induction xs with
  | nil => simp [ins]
  | cons b bs ih =>
    by_cases h : a ≤ b
    · simp [ins, h]
    · simp [ins, h, ih, or_left_comm]

theorem ins_sorted {a : Nat} {xs : List Nat} (h : sorted xs) : sorted (ins a xs) := by
  induction xs with
  | nil => simp [sorted, ins]
  | cons b bs ih =>
    have hb := List.pairwise_cons.mp h
    by_cases hab : a ≤ b
    · simp only [ins, ite_eq_left hab, sorted, List.pairwise_cons, List.mem_cons]
      constructor
      · intro x hx
        rcases hx with rfl | hx
        · exact hab
        · exact Nat.le_trans hab (hb.1 x hx)
      · exact hb
    · simp only [ins, ite_eq_right hab, sorted, List.pairwise_cons]
      constructor
      · intro x hx
        rcases ins_mem.mp hx with rfl | hx
        · omega
        · exact hb.1 x hx
      · exact ih hb.2

theorem ins_rel {a b : Nat} {xs ys : List Nat} (hab : R a b) (h : Rel xs ys)
    (sx : sorted xs) (sy : sorted ys) : Rel (ins a xs) (ins b ys) := by
  induction h generalizing a b with
  | nil => exact Rel.cons hab Rel.nil
  | @cons x y xs ys hxy hrest ih =>
    have hx := List.pairwise_cons.mp sx
    have hy := List.pairwise_cons.mp sy
    by_cases hax : a ≤ x <;> by_cases hby : b ≤ y
    · simpa [ins, hax, hby] using Rel.cons hab (Rel.cons hxy hrest)
    · have h1 : R a y := by unfold R at *; omega
      have h2 : R x b := by unfold R at *; omega
      have htail := ih h2 hx.2 hy.2
      rw [ins_front hx.1] at htail
      simpa [ins, hax, hby] using Rel.cons h1 htail
    · have h1 : R x b := by unfold R at *; omega
      have h2 : R a y := by unfold R at *; omega
      have htail := ih h2 hx.2 hy.2
      rw [ins_front hy.1] at htail
      simpa [ins, hax, hby] using Rel.cons h1 htail
    · simpa [ins, hax, hby] using Rel.cons hxy (ih hab hx.2 hy.2)

theorem rel_succ {xs ys : List Nat} (h : Rel xs ys) : Rel (xs.map (·+1)) (ys.map (·+1)) := by
  induction h with
  | nil => exact Rel.nil
  | @cons a b xs ys hxy hrest ih =>
    apply Rel.cons _ ih
    change R (a+1) (b+1)
    unfold R at *
    omega

theorem sorted_succ {xs : List Nat} (h : sorted xs) : sorted (xs.map (·+1)) := by
  unfold sorted at *
  rw [List.pairwise_map]
  exact h.imp (by intro a b hab; omega)

/-- A B step deletes the smallest coordinate, increments survivors, inserts two copies. -/
def B (s : Nat) (xs : List Nat) : List Nat :=
  ins (s+1) (ins (s+1) (xs.tail.map (·+1)))

/-- A step inserts a new least zero coordinate, and increments all old ones. -/
def A (g : Nat) (xs : List Nat) : List Nat := (g+1)::xs.map (·+1)

theorem B_rel {a b s t : Nat} {xs ys : List Nat} (_hh : R a b) (h : Rel xs ys)
    (st : R s t) (sx : sorted xs) (sy : sorted ys) : Rel (B s (a::xs)) (B t (b::ys)) := by
  have st' : R (s+1) (t+1) := by unfold R at *; omega
  have hs := sorted_succ sx
  have ht := sorted_succ sy
  exact ins_rel st' (ins_rel st' (rel_succ h) hs ht) (ins_sorted hs) (ins_sorted ht)

/-- The ceiling-half gap map is legal, preserves the invariant, and has two preimages. -/
def half (y : Nat) := (y+1)/2

theorem half_bounds {y : Nat} (hy : 0 < y) : 0 < half y ∧ R (half y) y := by
  unfold half R
  omega

theorem half_legal {a b y : Nat} (h : R a b) (_hy : 0 < y) (hy' : y ≤ b+1) : half y ≤ a+1 := by
  unfold R at h
  unfold half
  omega

theorem half_preimage {y z : Nat} (h : half y = z) : y = 2*z ∨ y+1 = 2*z := by
  unfold half at h
  omega

theorem A_rel {xs ys : List Nat} {y : Nat} (h : Rel xs ys) (hy : 0 < y) :
    Rel (A (half y-1) xs) (A (y-1) ys) := by
  have hb := half_bounds hy
  have h1 : half y-1+1 = half y := by omega
  have h2 : y-1+1 = y := by omega
  unfold A
  rw [h1,h2]
  exact Rel.cons hb.2 (rel_succ h)

theorem rel_refl (xs : List Nat) : Rel xs xs := by
  induction xs with
  | nil => exact Rel.nil
  | cons x xs ih => exact Rel.cons (by unfold R; omega) ih

/-- Initial flip from B to any sufficiently late A gap in a common parent. -/
theorem flip_rel {m z s y : Nat} {xs : List Nat} (hs : sorted (z::xs))
    (hzs : z ≤ s) (hsm : s ≤ m) (hy0 : 0 < y) (hy1 : y ≤ z+1)
    (hy2 : half (m+1) ≤ y) :
    Rel (A (y-1) (z::xs)) (B s (z::xs)) := by
  have hy : R y (s+1) := by unfold R half at *; omega
  have hz : R (z+1) (s+1) := by unfold R half at *; omega
  have ht := sorted_succ (List.pairwise_cons.mp hs).2
  have hfront : ∀ x ∈ xs.map (·+1), z+1 ≤ x := by
    intro x hx
    rcases List.mem_map.mp hx with ⟨a,ha,rfl⟩
    have h := (List.pairwise_cons.mp hs).1 a ha
    omega
  have h1 := ins_rel hz (rel_refl (xs.map (·+1))) ht ht
  have h2 := ins_rel hy h1 (ins_sorted ht) (ins_sorted ht)
  have heq : ins (z+1) (xs.map (·+1)) = (z+1)::xs.map (·+1) := ins_front hfront
  rw [heq] at h2
  have heq2 : ins y ((z+1)::xs.map (·+1)) = y::(z+1)::xs.map (·+1) := by
    simp [ins, hy1]
  rw [heq2] at h2
  unfold A B
  have hyy : y-1+1 = y := by omega
  rw [hyy]
  exact h2

/-- Local capacity at B number j of a run after prefix length p. -/
def cap (p j : Nat) : Nat := j+2-half (p+j+1)

theorem cap_bound (p j : Nat) : j+2 ≤ p ∨ j+2-p ≤ 2*cap p j := by
  unfold cap half
  omega

theorem cap_positive (p j : Nat) (h : p ≤ j) : 0 < cap p j := by
  unfold cap half
  omega

#print axioms ins_sorted
#print axioms ins_rel
#print axioms rel_succ
#print axioms B_rel
#print axioms half_bounds
#print axioms half_legal
#print axioms half_preimage
#print axioms A_rel
#print axioms flip_rel
#print axioms cap_bound
#print axioms cap_positive

end LowerTail19
