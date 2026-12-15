import Std
namespace ClawRoman123
variable {V : Type}

-- Leaves of a claw have to be distinct. The graph is simple, symmetric.
def ClawFree (E : V → V → Prop) : Prop :=
  ∀ c x y z, E c x → E c y → E c z →
    x ≠ y → x ≠ z → y ≠ z → E x y ∨ E x z ∨ E y z

-- At a core, the nonadjacency graph on its witnesses is triangle-free.
theorem localTriangle (E : V → V → Prop) (h : ClawFree E) (a x y z : V)
    (hx : E a x) (hy : E a y) (hz : E a z)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (nxy : ¬ E x y) (nxz : ¬ E x z) : E y z := by
  rcases h a x y z hx hy hz hxy hxz hyz with e | e | e
  · exact False.elim (nxy e)
  · exact False.elim (nxz e)
  · exact e

-- For a witness w, its second core t(w) is adjacent exactly to witnesses
-- of its own type in the local neighborhood. This is the key edge/type rule.
theorem localTypeRule (E : V → V → Prop) (h : ClawFree E) (t : V → V)
    (x y w : V) (xy : x ≠ y) (xt : x ≠ t w) (yt : y ≠ t w)
    (wx : E w x) (wy : E w y) (wt : E w (t w))
    (nx : ¬ E x y)
    (tx : E x (t w) → t x = t w)
    (ty : E y (t w) → t y = t w) : t x = t w ∨ t y = t w := by
  rcases h w x y (t w) wx wy wt xy xt yt with e | e | e
  · exact False.elim (nx e)
  · exact Or.inl (tx e)
  · exact Or.inr (ty e)

-- A finite list of two-valued marks, one hit in every disjoint pair.
def marks (f : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n+1 => marks f n + (if f n then 1 else 0)

theorem pairHits (f : Nat → Bool) (n : Nat)
    (h : ∀ i, i < n → f (2*i) = true ∨ f (2*i+1) = true) :
    n ≤ marks f (2*n) := by
  induction n with
  | zero => simp [marks]
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    rw [show 2*(n+1)=2*n+1+1 by omega, marks, marks]
    rcases hn with hn | hn
    · simp [hn]; omega
    · simp [hn]; omega

-- Three colors cannot each have (ell-1)/2 vertices on an odd ell-cycle.
-- ell = 2m+3 and the above disjoint-pair bound gives m+1 of each color.
theorem twoTypes (m a b c : Nat) (hm : 1 ≤ m)
    (ha : m+1 ≤ a) (hb : m+1 ≤ b) (hc : m+1 ≤ c) :
    ¬ a+b+c ≤ 2*m+3 := by omega

-- On an odd cycle, an independent vertex cover would alternate every edge.
-- An alternating Boolean sequence returns to its first value after an even
-- number of steps, and the opposite value after an odd number.
theorem alternate (f : Nat → Bool) (h : ∀ i, f (i+1) = !(f i)) (n : Nat) :
    f n = (if n%2=0 then f 0 else !(f 0)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [h,ih]
    by_cases H : n%2=0
    · have h' : (n+1)%2 ≠ 0 := by omega
      simp [H,h']
    · have h' : (n+1)%2=0 := by omega
      simp [H,h']

theorem oddCoverImpossible (f : Nat → Bool) (n : Nat)
    (hodd : n%2=1) (h : ∀ i, f (i+1) = !(f i)) (hclose : f n=f 0) : False := by
  have H := alternate f h n
  have hn : n%2 ≠ 0 := by omega
  rw [hclose] at H
  cases h0 : f 0 <;> simp [h0, hn] at H

-- If selected root edges have a common endpoint with every root edge,
-- the faithful edge-to-vertex map transfers this to total domination.
def Shares {R : Type} (ends : V → R × R) (u v : V) : Prop :=
  (ends u).1 = (ends v).1 ∨ (ends u).1 = (ends v).2 ∨
  (ends u).2 = (ends v).1 ∨ (ends u).2 = (ends v).2

theorem rootTransfer {R : Type} (E : V → V → Prop) (ends : V → R × R)
    (S : V → Prop)
    (faithful : ∀ u v, u≠v → Shares ends u v → E u v)
    (edgeDom : ∀ v, ∃ u, u≠v ∧ Shares ends v u ∧ S u) :
    ∀ v, ∃ u, S u ∧ E v u := by
  intro v
  obtain ⟨u,hn,hs,hu⟩ := edgeDom v
  exact ⟨u,hu,faithful v u (Ne.symm hn) hs⟩

-- The root path-packing cost: 2 per packed triple, 1 per leftover pair.
theorem edgePackingCost (n p q s : Nat) (hn : 3*p+2*q ≤ n)
    (hs : s ≤ 2*p+q) : 3*s ≤ 2*n := by omega

-- Peeling a degree 0,1,2 core removes d+1 cores for at most 1,2,4 cost.
theorem peelCost (d : Nat) (hd : d≤2) :
    3*(if d=0 then 1 else 2*d) ≤ 4*(d+1) := by
  by_cases h : d=0 <;> simp [h] <;> omega

-- Combine the initially dominated positive support, the peeling steps,
-- and the root's 2n endpoints, with no counting of a vertex twice.
theorem transferBudget (a b g n p r s : Nat) (ha : a=g+p+n)
    (hpeel : 3*r≤4*p) (hroot : 3*s≤4*n) :
    3*(2*b+g+r+s) ≤ 2*(2*a+3*b) := by omega

end ClawRoman123
#print axioms ClawRoman123.localTriangle
#print axioms ClawRoman123.localTypeRule
#print axioms ClawRoman123.pairHits
#print axioms ClawRoman123.twoTypes
#print axioms ClawRoman123.alternate
#print axioms ClawRoman123.oddCoverImpossible
#print axioms ClawRoman123.rootTransfer
#print axioms ClawRoman123.edgePackingCost
#print axioms ClawRoman123.peelCost
#print axioms ClawRoman123.transferBudget
