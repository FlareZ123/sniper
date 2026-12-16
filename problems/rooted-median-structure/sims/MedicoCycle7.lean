import Std

namespace MedicoCycle7

/-- Cardinality of a Boolean subset on a listed coordinate set. -/
def mass (u : α → Bool) : List α → Nat
  | [] => 0
  | x :: xs => (if u x then 1 else 0) + mass u xs

/-- With complementary total cardinalities, disjoint supports must partition the coordinates. -/
theorem disjoint_balance (u v : α → Bool) (xs : List α)
    (h : ∀ x ∈ xs, !(u x && v x) = true)
    (e : mass u xs + mass v xs = xs.length) :
    ∀ x ∈ xs, u x = !v x := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, !(u x && v x) = true := fun x hx => h x (by simp [hx])
    have bound : mass u xs + mass v xs ≤ xs.length := by
      clear e ih ha h a
      induction xs with
      | nil => simp [mass]
      | cons b ys ih =>
        have hb := ht b (by simp)
        have hh := ih (fun x hx => ht x (by simp [hx]))
        cases hu : u b <;> cases hv : v b <;> simp [hu, hv] at hb <;>
          simp [mass, hu, hv] <;> omega
    have hc : u a = !v a := by
      cases hu : u a <;> cases hv : v a <;> simp_all [mass] <;> omega
    have et : mass u xs + mass v xs = xs.length := by
      cases hu : u a <;> cases hv : v a <;> simp_all [mass] <;> omega
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hc
    · exact ih ht et x hx

/-- The dual covering condition has the same rigidity. -/
theorem cover_balance (u v : α → Bool) (xs : List α)
    (h : ∀ x ∈ xs, (u x || v x) = true)
    (e : mass u xs + mass v xs = xs.length) :
    ∀ x ∈ xs, u x = !v x := by
  have comp (w : α → Bool) (ys : List α) :
      mass w ys + mass (fun a => !w a) ys = ys.length := by
    induction ys with
    | nil => simp [mass]
    | cons a ys ih => cases hw : w a <;> simp [mass, hw] <;> omega
  have hd : ∀ x ∈ xs, !(!u x && !v x) = true := by
    intro x hx
    have hh := h x hx
    cases hu : u x <;> cases hv : v x <;> simp_all
  have ee : mass (fun a => !u a) xs + mass (fun a => !v a) xs = xs.length := by
    have h1 := comp u xs
    have h2 := comp v xs
    omega
  have hh := disjoint_balance (fun a => !u a) (fun a => !v a) xs hd ee
  intro x hx
  have hx' := hh x hx
  cases hu : u x <;> cases hv : v x <;> simp_all

/-- Equal-rank members of one branch coincide when compared with a member of the other branch at complementary rank. -/
theorem branch_unique (u u' v : α → Bool) (xs : List α)
    (hu : (∀ x ∈ xs, !(u x && v x) = true) ∨ (∀ x ∈ xs, (u x || v x) = true))
    (hu' : (∀ x ∈ xs, !(u' x && v x) = true) ∨ (∀ x ∈ xs, (u' x || v x) = true))
    (e : mass u xs + mass v xs = xs.length)
    (e' : mass u' xs + mass v xs = xs.length) :
    ∀ x ∈ xs, u x = u' x := by
  have h1 := hu.elim (fun h => disjoint_balance u v xs h e) (fun h => cover_balance u v xs h e)
  have h2 := hu'.elim (fun h => disjoint_balance u' v xs h e') (fun h => cover_balance u' v xs h e')
  intro x hx
  exact (h1 x hx).trans (h2 x hx).symm

/-- Any walk with no direct edge between the two nonterminal branches meets a terminal. -/
inductive Walk (E : α → α → Prop) : α → α → List α → Prop
  | nil (x) : Walk E x x [x]
  | cons {x y z xs} : E x y → Walk E y z xs → Walk E x z (x :: xs)

theorem walk_separator {E : α → α → Prop} (side : α → Bool) (terminal : α → Prop)
    (edge : ∀ x y, E x y → ¬ terminal x → ¬ terminal y → side x = side y)
    {x y : α} {xs : List α} (w : Walk E x y xs)
    (clean : ∀ z ∈ xs, ¬ terminal z) : side x = side y := by
  induction w with
  | nil => rfl
  | @cons x y z xs hxy tail ih =>
    have hy : y ∈ xs := by cases tail <;> simp
    exact (edge x y hxy (clean x (by simp)) (clean y (by simp [hy]))).trans
      (ih (fun t ht => clean t (by simp [ht])))

/-- Exact three-coordinate punctured-cube filter, with the absent corner normalized to 000. -/
abbrev Bits3 := Bool × Bool × Bool

def maj (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)
def majority (a b c : Bits3) : Bits3 :=
  (maj a.1 b.1 c.1, maj a.2.1 b.2.1 c.2.1, maj a.2.2 b.2.2 c.2.2)
def zero : Bits3 := (false,false,false)
def wt (a : Bits3) : Nat := (if a.1 then 1 else 0) + (if a.2.1 then 1 else 0) + (if a.2.2 then 1 else 0)

theorem puncture_clause (r : Bits3) :
    2 ≤ wt r ↔ ∀ x y : Bits3, x ≠ zero → y ≠ zero → majority r x y ≠ zero := by
  rcases r with ⟨a,b,c⟩
  cases a <;> cases b <;> cases c <;> simp [wt, majority, maj, zero]

#print axioms disjoint_balance
#print axioms cover_balance
#print axioms branch_unique
#print axioms walk_separator
#print axioms puncture_clause
end MedicoCycle7
