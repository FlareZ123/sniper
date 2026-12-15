import Std

/-! Ring-level identities for reduction modulo valuation ideals. Unlike the
field kernel, these allow zero divisors and assume a unit coordinate for
projective directions. The geometric embedding and valuation argument remain
analytic; the recurrence is the exact numerical consequence of that argument. -/
namespace ValuationGap37
open Lean.Grind
variable {R : Type u} [CommRing R]
abbrev P (R : Type u) := R × R
def cross (p q : P R) : R := p.1*q.2-p.2*q.1
def subP (p q : P R) : P R := (p.1-q.1,p.2-q.2)
def hasUnitCoord (p : P R) : Prop := (∃ i : R, i*p.1=1) ∨ (∃ i : R, i*p.2=1)
def det (p q r : R × R × R) : R :=
  p.1 * (q.2.1*r.2.2-q.2.2*r.2.1) -
  p.2.1 * (q.1*r.2.2-q.2.2*r.1) +
  p.2.2 * (q.1*r.2.1-q.2.1*r.1)
def finite (p : P R) : R × R × R := (p.1,p.2,1)
def infinity (p : P R) : R × R × R := (p.1,p.2,0)
theorem finite_det (p q r : P R) :
  det (finite p) (finite q) (finite r) = cross p q + cross q r + cross r p := by
  simp [det, finite, cross]; grind
theorem two_infinite (p d e : P R) :
  det (finite p) (infinity d) (infinity e) = cross d e := by
  simp [det, finite, infinity, cross]; grind
theorem one_infinite (p q d : P R) :
  det (finite p) (finite q) (infinity d) = cross (subP q p) d := by
  simp [det, finite, infinity, subP, cross]; grind
/-- The nonzero-coordinate field proof is invalid in quotient rings; unit
coordinates give exactly the cancellation needed. -/
theorem cross_trans_unit (a b c : P R) (hb : hasUnitCoord b)
    (hab : cross a b = 0) (hbc : cross b c = 0) : cross a c = 0 := by
  have h1 : b.1 * cross a c = a.1 * cross b c + c.1 * cross a b := by
    simp [cross]; grind
  have h2 : b.2 * cross a c = a.2 * cross b c + c.2 * cross a b := by
    simp [cross]; grind
  rw [hab,hbc] at h1 h2
  rcases hb with ⟨i,hi⟩ | ⟨i,hi⟩
  · have hh := congrArg (fun x : R => i*x) h1
    grind
  · have hh := congrArg (fun x : R => i*x) h2
    grind

theorem parallel_chain (d p q r : P R)
    (hpq : cross (subP q p) d = 0) (hqr : cross (subP r q) d = 0) :
    cross (subP r p) d = 0 := by
  have h : cross (subP r p) d = cross (subP q p) d + cross (subP r q) d := by
    simp [cross,subP]; grind
  grind

theorem collinear_edge (base p q d : P R) (hd : hasUnitCoord d)
    (hp : cross (subP p base) d = 0) (hq : cross (subP q base) d = 0) :
    cross p q = cross base q - cross base p := by
  have hq' : cross d (subP q base) = 0 := by
    simp [cross,subP] at hq ⊢; grind
  have h := cross_trans_unit (subP p base) d (subP q base) hd hp hq'
  simp [cross,subP] at h ⊢; grind

def walkArea (p : P R) : List (P R) → R
  | [] => 0
  | q::rest => cross p q + walkArea q rest

def endPoint (p : P R) : List (P R) → P R
  | [] => p
  | q::rest => endPoint q rest

def parallelWalk (d p : P R) : List (P R) → Prop
  | [] => True
  | q::rest => cross (subP q p) d = 0 ∧ parallelWalk d q rest

theorem walk_telescope (d base p : P R) (hd : hasUnitCoord d)
    (hp : cross (subP p base) d = 0) (xs : List (P R))
    (hw : parallelWalk d p xs) :
    walkArea p xs = cross base (endPoint p xs) - cross base p := by
  induction xs generalizing p with
  | nil => simp [walkArea,endPoint]; grind
  | cons q rest ih =>
    change cross (subP q p) d = 0 ∧ parallelWalk d q rest at hw
    obtain ⟨hpq,hrest⟩ := hw
    have hq := parallel_chain d base p q hp hpq
    have he := collinear_edge base p q d hd hp hq
    have hi := ih q hq hrest
    simp [walkArea,endPoint,he,hi]; grind

theorem closed_parallel_walk (d p : P R) (hd : hasUnitCoord d)
    (xs : List (P R)) (hw : parallelWalk d p xs) (hc : endPoint p xs = p) :
    walkArea p xs = 0 := by
  have hp : cross (subP p p) d = 0 := by simp [cross,subP]; grind
  have h := walk_telescope d p p hd hp xs hw
  rw [hc] at h; grind

def directionChain (d : P R) : List (P R) → Prop
  | [] => True
  | e::es => cross d e = 0 ∧ hasUnitCoord e ∧ directionChain e es

theorem directionChain_all (d : P R) (es : List (P R))
    (h : directionChain d es) : ∀ e ∈ es, cross d e = 0 := by
  induction es generalizing d with
  | nil => simp
  | cons e es ih =>
    change cross d e = 0 ∧ hasUnitCoord e ∧ directionChain e es at h
    obtain ⟨hde,hne,ht⟩ := h
    intro f hf
    rcases List.mem_cons.mp hf with heq | hm
    · subst f; exact hde
    · exact cross_trans_unit d e f hne hde (ih e ht f hm)

theorem common_direction (d e p q : P R) (he : hasUnitCoord e)
    (hde : cross e d = 0) (hdet : det (finite p) (finite q) (infinity e) = 0) :
    cross (subP q p) d = 0 := by
  rw [one_infinite] at hdet
  exact cross_trans_unit (subP q p) e d he hdet hde

def gapBound (L : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => 3*gapBound L n + L

theorem gap_recurrence (D : Nat → Rat) (L : Rat) (h0 : D 0 ≤ 0)
    (hstep : ∀ n, D (n+1) ≤ 3*D n + L) :
    ∀ n, D n ≤ gapBound L n := by
  intro n
  induction n with
  | zero => simpa [gapBound] using h0
  | succ n ih =>
    have hh := hstep n
    change D (n+1) ≤ 3*gapBound L n + L
    grind

theorem gapBound_closed (L : Rat) (n : Nat) :
    2*gapBound L n = ((3:Rat)^n-1)*L := by
  induction n with
  | zero => simp [gapBound]; grind
  | succ n ih =>
    rw [gapBound, Rat.pow_succ]
    grind

end ValuationGap37
#print axioms ValuationGap37.finite_det
#print axioms ValuationGap37.two_infinite
#print axioms ValuationGap37.one_infinite
#print axioms ValuationGap37.cross_trans_unit
#print axioms ValuationGap37.parallel_chain
#print axioms ValuationGap37.collinear_edge
#print axioms ValuationGap37.walk_telescope
#print axioms ValuationGap37.closed_parallel_walk
#print axioms ValuationGap37.directionChain_all
#print axioms ValuationGap37.common_direction
#print axioms ValuationGap37.gap_recurrence
#print axioms ValuationGap37.gapBound_closed
