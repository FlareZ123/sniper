import Std
namespace NearCut66

/-- In a doubled row, rejection of the following label at both slots forces
    the two slots to be two steps apart.  The successor is injective, and
    the slots are neither equal nor adjacent. -/
theorem double_near {I : Type} (succ pred : I → I)
    (inj : Function.Injective succ) (inv : ∀ i, succ (pred i) = i)
    (p q c : I) (neq : p ≠ q) (na : succ p ≠ q) (nb : succ q ≠ p)
    (hp : succ p = q ∨ succ p = pred q ∨ succ p = c)
    (hq : succ q = p ∨ succ q = pred p ∨ succ q = c) :
    succ (succ p) = q ∨ succ (succ q) = p := by
  rcases hp with h|h|h
  · exact False.elim (na h)
  · exact Or.inl (by rw [h, inv])
  · rcases hq with h'|h'|h'
    · exact False.elim (nb h')
    · exact Or.inr (by rw [h', inv])
    · exact False.elim (neq (inj (h.trans h'.symm)))

/-- If the orientation is p,p+2, and the cycle is not of length 4,
    the retained label must be the one following q. -/
theorem double_fixed {I : Type} (succ pred : I → I)
    (inv : ∀ i, succ (pred i) = i)
    (p q c : I) (nb : succ q ≠ p) (notrev : succ (succ q) ≠ p)
    (hq : succ q = p ∨ succ q = pred p ∨ succ q = c) : c = succ q := by
  rcases hq with h|h|h
  · exact False.elim (nb h)
  · exact False.elim (notrev (by rw [h, inv]))
  · exact h.symm

/-- The counting inequality: 2s near pairs need s+r blocking incidences
    after grouping the double-row pairs. -/
theorem all_repeated (s t d r m : Nat) (hs : s = t + 2*d)
    (hm : m+d ≤ r) (hc : 2*s ≤ t+3*d+m) : s ≤ r := by omega

theorem near_exists (s t d r m : Nat) (hs : s = t+2*d)
    (hm : m+d ≤ r) (hr : r < s) : t+3*d+m < 2*s := by omega

theorem five_single (r : Nat) (hr : r ≤ 4) : 5+r < 10 := by omega

/-- The interval sizes 1 and 2 have exact costs 0 and 1; induction with a
    one-swap cut does not increase the length budget. -/
theorem short_cut_budget (s t a b : Nat) (h : s = t+a)
    (ha : a = 1 ∨ a = 2) (hb : b ≤ a-1) : 1+t+b ≤ s := by omega

/-- Overhead budget for the general repeated-mover estimate. -/
theorem overhead_merge (r1 r2 : Nat) (h1 : 5 ≤ r1) (h2 : 5 ≤ r2) :
    (r1-3)/2 + (r2-3)/2 ≤ (r1+r2-3)/2 := by omega

theorem overhead_mono (r r' : Nat) (h : r ≤ r') :
    (r-3)/2 ≤ (r'-3)/2 := by omega

/-- On a 5-cycle two disjoint oriented doubles force a pair collision.
    We formalize the tiny modular check, independent of basis status. -/
def succ5 (i : Fin 5) : Fin 5 := (i+1)
def near2 (i : Fin 5) : Fin 5 := succ5 (succ5 i)
def fixed5 (i : Fin 5) : Fin 5 := succ5 (near2 i)
def pred5 (i : Fin 5) : Fin 5 := i+4
def tripleA (i : Fin 5) : List (Fin 5) := [fixed5 i,i,pred5 i]
def tripleB (i : Fin 5) : List (Fin 5) := [fixed5 i,near2 i,pred5 (near2 i)]
def inter (a b : List (Fin 5)) : Nat := (a.filter fun x => b.contains x).length

theorem five_two_double_collision : ∀ p q : Fin 5,
    p ≠ q → p ≠ near2 q → near2 p ≠ q → near2 p ≠ near2 q →
    (inter (tripleA p) (tripleA q) = 2 ∨
     inter (tripleA p) (tripleB q) = 2 ∨
     inter (tripleB p) (tripleA q) = 2 ∨
     inter (tripleB p) (tripleB q) = 2) := by decide

#print axioms double_near
#print axioms double_fixed
#print axioms all_repeated
#print axioms near_exists
#print axioms five_single
#print axioms short_cut_budget
#print axioms overhead_merge
#print axioms overhead_mono
#print axioms five_two_double_collision
end NearCut66
