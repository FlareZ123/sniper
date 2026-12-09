import Std

namespace QuarticDeficit75
open Lean.Grind Std

-- The first two coefficients of a product of (1+t_i Y) cannot both
-- vanish if the t_i are nonzero real numbers. This is the ordered-field
-- high-contact gate for a real-rooted polynomial at a nonroot.
def pairSum {R : Type} [CommRing R] : List R → R
  | [] => 0
  | t::ts => t*ts.sum + pairSum ts

theorem squareSumIdentity {R : Type} [CommRing R] (ts : List R) :
    ts.sum * ts.sum = (ts.map (fun t => t*t)).sum + 2*pairSum ts := by
  induction ts with
  | nil => simp [pairSum, Semiring.zero_mul, Semiring.mul_zero, Semiring.add_zero]
  | cons t ts ih => simp only [List.sum_cons, List.map_cons, pairSum]; grind

theorem positiveSquares {R : Type} [CommRing R] [LE R] [LT R]
    [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
    (ts : List R) (hne : ts ≠ []) (hnz : ∀ t ∈ ts, t ≠ 0) :
    0 < (ts.map (fun t => t*t)).sum := by
  induction ts with
  | nil => contradiction
  | cons t ts ih =>
    have ht : t ≠ 0 := hnz t (by simp)
    have ht2 : 0 < t*t := by
      simpa [Semiring.pow_two] using (OrderedRing.sq_pos ht)
    have htail : ∀ a ∈ ts, a ≠ 0 := fun a ha => hnz a (by simp [ha])
    cases ts with
    | nil => simp [Semiring.add_zero]; exact ht2
    | cons u us =>
      have hp := ih (by simp) htail
      simp only [List.map_cons, List.sum_cons] at hp ⊢
      grind

theorem noSecondContact {R : Type} [CommRing R] [LE R] [LT R]
    [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
    (ts : List R) (hne : ts ≠ []) (hnz : ∀ t ∈ ts, t ≠ 0)
    (h1 : ts.sum = 0) (h2 : pairSum ts = 0) : False := by
  have hp := positiveSquares ts hne hnz
  have he := squareSumIdentity ts
  grind

-- Two external matching edges of type B have common coordinate sum s.
-- Their outside endpoints are distinct, forcing lambda=-1 and s=c.
theorem twoPathArms {R : Type} [Field R] (u v x y s l c z : R)
    (hxy : x ≠ y) (hz : z ≠ 0)
    (hs1 : u+x=s) (hs2 : v+y=s)
    (hx : u=l*x+c) (hy : v=l*y+c)
    (hu : x+z=l*u+c) : False := by
  have h : (l+1)*(x-y)=0 := by grind
  have h' : x-y ≠ 0 := by grind
  have hl : l = -1 := by grind
  exact hz (by grind)

-- A triangle pair and a length-two arm cannot have the same coordinate sum.
theorem triangleAndPath {R : Type} [Field R] (a b u x s l c z : R)
    (hab : a ≠ b) (hz : z ≠ 0)
    (hs1 : a+b=s) (hs2 : u+x=s)
    (ha : b+z=l*a+c) (hb : a+z=l*b+c)
    (hx : u=l*x+c) : False := by
  have h : (l+1)*(a-b)=0 := by grind
  have h' : a-b ≠ 0 := by grind
  have hl : l = -1 := by grind
  exact hz (by grind)

-- For two nonsymmetric padded polynomials, peeling stops in sets of sizes
-- u,v. A vertex outside their union exists and its degree interval has
-- width at least u+v+2. The following two arithmetic gates check this.
theorem outsideBoth (s p q D u v : Nat)
    (hs : 2 ≤ s) (hD : D < s) (hsum : p+q=s-1+D)
    (hu : 2*u+1 ≤ p) (hv : 2*v+1 ≤ q) : u+v < s := by omega

theorem spreadGate (p delta u v deg : Nat)
    (hu : 1 ≤ u) (hv : 1 ≤ v)
    (hupper : deg+1+u ≤ p) (hlower : delta+1+v ≤ deg) :
    4 ≤ p-delta := by omega

-- In the borderline spread-four case both peeling sets have one vertex.
theorem spreadFourPeeling (p delta u v deg : Nat)
    (hu : 1 ≤ u) (hv : 1 ≤ v) (hd : p=delta+4)
    (hupper : deg+1+u ≤ p) (hlower : delta+1+v ≤ deg) :
    u=1 ∧ v=1 ∧ deg=delta+2 := by omega

#print axioms squareSumIdentity
#print axioms positiveSquares
#print axioms noSecondContact
#print axioms twoPathArms
#print axioms triangleAndPath
#print axioms outsideBoth
#print axioms spreadGate
#print axioms spreadFourPeeling

end QuarticDeficit75
