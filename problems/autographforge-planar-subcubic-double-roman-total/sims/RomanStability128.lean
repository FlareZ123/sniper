import Std

namespace RomanStability128

-- A component of the Tutte-Berge deletion graph. `kept` counts
-- vertices in a single retained triangle, or zero if none is kept.
structure Part where
  m : Nat
  a : Nat
  kept : Nat

def Part.cost (p : Part) : Nat := p.m - p.kept
def Part.odd (p : Part) : Nat := p.m % 2

-- The small exceptional orders are exactly those where the elementary
-- color bound by itself is insufficient. The graph-theoretic proof
-- supplies a triangle at these orders using alpha=1 or Ramsey bounds.
theorem partFour (m a k : Nat) (hm : 0 < m) (hc : m <= 4*a)
    (hk : k = 0 ∨ k = 3) (hkm : k <= m)
    (hsmall : (m = 3 ∧ a = 1) ∨ (m = 7 ∧ a <= 2) ∨ (m = 11 ∧ a <= 3) -> k = 3) :
    2*(m-k) + 5*(m+3*(m%2)) <= 30*a := by
  rcases hk with hk | hk <;> subst k
  · by_cases he : m%2 = 0
    · omega
    have ho : m%2 = 1 := by omega
    have hceil : m+1 <= 4*a := by omega
    by_cases hlarge : 4 <= a
    · omega
    have h3 : ¬ (m = 3 ∧ a = 1) := by intro h; have := hsmall (Or.inl h); omega
    have h7 : ¬ (m = 7 ∧ a <= 2) := by intro h; have := hsmall (Or.inr (Or.inl h)); omega
    have h11 : ¬ (m = 11 ∧ a <= 3) := by intro h; have := hsmall (Or.inr (Or.inr h)); omega
    have cases : a = 1 ∨ a = 2 ∨ a = 3 := by omega
    rcases cases with h | h | h <;> subst a <;> omega
  · by_cases he : m%2 = 0
    · omega
    have ho : m%2 = 1 := by omega
    have hceil : m+1 <= 4*a := by omega
    omega

-- In a planar component, Grotzsch gives m <= 3*a if it has no
-- triangle. Retaining one triangle otherwise yields the sharper factor 4.
theorem partPlanar (m a k : Nat) (hm : 0 < m) (hc : m <= 4*a)
    (hk : k = 0 ∨ k = 3) (hkm : k <= m)
    (hfree : k = 0 -> m <= 3*a)
    (hsmall : m = 3 ∧ a = 1 -> k = 3) :
    (m-k) + 2*(m+3*(m%2)) <= 12*a := by
  rcases hk with hk | hk <;> subst k
  · have hc' := hfree rfl
    by_cases he : m%2 = 0
    · omega
    have ho : m%2 = 1 := by omega
    have h3 : ¬ (m = 3 ∧ a = 1) := by intro h; have := hsmall h; omega
    omega
  · by_cases he : m%2 = 0
    · omega
    have ho : m%2 = 1 := by omega
    have hceil : m+1 <= 4*a := by omega
    omega

-- Brooks: components other than K4 are 3-colorable; the K4 retains
-- a triangle. At order 9, alpha <= 3 forces a triangle by R(3,4)=9.
theorem partSubcubic (m a k : Nat) (hm : 0 < m)
    (hc : m <= 3*a ∨ (m = 4 ∧ a = 1 ∧ k = 3))
    (hk : k = 0 ∨ k = 3) (hkm : k <= m)
    (hsmall : (m = 3 ∧ a = 1) ∨ (m = 9 ∧ a <= 3) -> k = 3) :
    4*(m-k) + 5*(m+3*(m%2)) <= 30*a := by
  rcases hk with hk | hk <;> subst k
  · have hc' : m <= 3*a := by omega
    by_cases he : m%2 = 0
    · omega
    have ho : m%2 = 1 := by omega
    by_cases hlarge : 5 <= a
    · omega
    have h3 : ¬ (m = 3 ∧ a = 1) := by intro h; have := hsmall (Or.inl h); omega
    have h9 : ¬ (m = 9 ∧ a <= 3) := by intro h; have := hsmall (Or.inr h); omega
    have cases : a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 := by omega
    rcases cases with h | h | h | h <;> subst a <;> omega
  · rcases hc with h | h
    · omega
    · omega

def order (ps : List Part) : Nat := (ps.map Part.m).sum
def indep (ps : List Part) : Nat := (ps.map Part.a).sum
def cost (ps : List Part) : Nat := (ps.map Part.cost).sum
def odd (ps : List Part) : Nat := (ps.map Part.odd).sum

theorem aggregate (c : Nat) (ps : List Part)
    (h : ∀ p, p ∈ ps -> c*p.cost + 5*(p.m+3*p.odd) <= 30*p.a) :
    c*cost ps + 5*(order ps+3*odd ps) <= 30*indep ps := by
  induction ps with
  | nil => simp [cost, order, odd, indep]
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [cost, order, odd, indep, List.map_cons, List.sum_cons, Nat.mul_add] at *
    omega

theorem aggregatePlanar (ps : List Part)
    (h : ∀ p, p ∈ ps -> p.cost + 2*(p.m+3*p.odd) <= 12*p.a) :
    cost ps + 2*(order ps+3*odd ps) <= 12*indep ps := by
  induction ps with
  | nil => simp [cost, order, odd, indep]
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [cost, order, odd, indep, List.map_cons, List.sum_cons, Nat.mul_add] at *
    omega

-- Conditional on the Tutte-Berge exact equality and the disjoint
-- component bounds. No claim to formalize the graph theorem itself.
theorem deletionFour (ps : List Part) (n s alpha nu : Nat)
    (hn : order ps+s = n) (ha : indep ps <= alpha)
    (htb : 2*nu+odd ps = n+s)
    (hp : ∀ p, p ∈ ps -> 2*p.cost+5*(p.m+3*p.odd) <= 30*p.a) :
    2*(s+cost ps)+20*n <= 30*(alpha+nu) := by
  have h := aggregate 2 ps hp
  omega

theorem deletionPlanar (ps : List Part) (n s alpha nu : Nat)
    (hn : order ps+s = n) (ha : indep ps <= alpha)
    (htb : 2*nu+odd ps = n+s)
    (hp : ∀ p, p ∈ ps -> p.cost+2*(p.m+3*p.odd) <= 12*p.a) :
    s+cost ps+8*n <= 12*(alpha+nu) := by
  have h := aggregatePlanar ps hp
  omega

theorem deletionSubcubic (ps : List Part) (n s alpha nu : Nat)
    (hn : order ps+s = n) (ha : indep ps <= alpha)
    (htb : 2*nu+odd ps = n+s)
    (hp : ∀ p, p ∈ ps -> 4*p.cost+5*(p.m+3*p.odd) <= 30*p.a) :
    4*(s+cost ps)+20*n <= 30*(alpha+nu) := by
  have h := aggregate 4 ps hp
  omega

-- r is the deletion count in the nonisolated witness graph. Adding
-- isolated 2-labels gives an actual deletion count in the full graph.
theorem transferFour (a b i n alpha nu g r : Nat)
    (ha : a = i+n) (hc : g+alpha+nu <= 2*b+i+2*n)
    (hr : 2*r+20*n <= 30*(alpha+nu)) :
    2*(i+r)+30*g <= 20*(2*a+3*b) := by omega

theorem transferPlanar (a b i n alpha nu g r : Nat)
    (ha : a = i+n) (hc : g+alpha+nu <= 2*b+i+2*n)
    (hr : r+8*n <= 12*(alpha+nu)) :
    i+r+12*g <= 8*(2*a+3*b) := by omega

theorem transferSubcubic (a b i n alpha nu g r : Nat)
    (ha : a = i+n) (hc : g+alpha+nu <= 2*b+i+2*n)
    (hr : 4*r+20*n <= 30*(alpha+nu)) :
    4*(i+r)+30*g <= 20*(2*a+3*b) := by omega

-- Exact finite auxiliary sharp witnesses. Each mask is an actual vertex
-- subset; no arithmetic or graph predicate is replaced by a claimed result.
def edges4 : List (Nat × Nat) :=
  [(0,1),(0,3),(0,4),(1,3),(1,4),(3,4),(2,5),(2,6),(5,6),(1,2),(2,4)]
def edgesC5 : List (Nat × Nat) := [(0,1),(1,2),(2,3),(3,4),(0,4)]
def adj (es : List (Nat × Nat)) (u v : Nat) : Bool :=
  es.contains (u,v) || es.contains (v,u)
def subsets (n : Nat) : List (List Nat) :=
  (List.range (2^n)).map (fun mask => (List.range n).filter (fun v => mask.testBit v))
def independent (es : List (Nat × Nat)) (xs : List Nat) : Bool :=
  xs.all (fun u => xs.all (fun v => !(adj es u v)))
def triangles (es : List (Nat × Nat)) (xs : List Nat) : Bool :=
  xs.all (fun u => match xs.filter (adj es u) with
    | [v,w] => adj es v w
    | _ => false)
def maxSize (ps : List (List Nat)) (ok : List Nat → Bool) : Nat :=
  ((ps.filter ok).map List.length).foldl max 0

theorem planarSharpAlpha : maxSize (subsets 7) (independent edges4) = 2 := by decide
theorem planarSharpKeep : maxSize (subsets 7) (triangles edges4) = 3 := by decide
theorem subcubicSharpAlpha : maxSize (subsets 5) (independent edgesC5) = 2 := by decide
theorem subcubicSharpKeep : maxSize (subsets 5) (triangles edgesC5) = 0 := by decide

end RomanStability128

#print axioms RomanStability128.partFour
#print axioms RomanStability128.partSubcubic
#print axioms RomanStability128.aggregate
#print axioms RomanStability128.deletionFour
#print axioms RomanStability128.deletionSubcubic
#print axioms RomanStability128.transferFour
#print axioms RomanStability128.transferSubcubic
#print axioms RomanStability128.partPlanar
#print axioms RomanStability128.aggregatePlanar
#print axioms RomanStability128.deletionPlanar
#print axioms RomanStability128.transferPlanar
#print axioms RomanStability128.planarSharpAlpha
#print axioms RomanStability128.planarSharpKeep
#print axioms RomanStability128.subcubicSharpAlpha
#print axioms RomanStability128.subcubicSharpKeep
