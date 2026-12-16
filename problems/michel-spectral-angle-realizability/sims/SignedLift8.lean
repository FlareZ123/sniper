import Std

namespace SignedLift8

/-- The non-antipodal exchange increment is uniquely determined by the
    residue and the closed semicircle bound, in quarter-turn units. -/
theorem quarter_increment_unique (a b : Int)
    (ha : -2 ≤ a) (ha' : a ≤ 2) (hb : -2 ≤ b) (hb' : b ≤ 2)
    (hmod : a%4=b%4) (hn : a%4 ≠ 2) : a=b := by omega

/-- In a two-exchange square, one non-antipodal direction suffices for the
    exact rectangle identity.  The other direction may be antipodal. -/
theorem quarter_square (a b c d : Int)
    (h1 : -2 ≤ b-a) (h2 : b-a ≤ 2)
    (h3 : -2 ≤ d-c) (h4 : d-c ≤ 2)
    (hm : (b-a)%4=(d-c)%4) (hn : (b-a)%4 ≠ 2) : a+d=b+c := by
  have hh := quarter_increment_unique (b-a) (d-c) h1 h2 h3 h4 hm hn
  omega

/-- The exact tail-switch identity produces a context-independent
    increment along an edge after subtracting the reference path label. -/
theorem tail_switch_advance (fOld fNew refOld refNew : Int)
    (h : fNew+refOld=fOld+refNew) :
    fNew=fOld+(refNew-refOld) := by omega

/-- Summing the local reference increments along an arbitrary finite path
    telescopes, proving the edge-lift construction once switching is known. -/
def increments : List Int → List Int
  | [] => []
  | [_] => []
  | a::b::cs => (b-a)::increments (b::cs)

def finalValue (a : Int) : List Int → Int
  | [] => a
  | b::bs => finalValue b bs

theorem telescope (a : Int) (xs : List Int) :
    (increments (a::xs)).sum = finalValue a xs-a := by
  induction xs generalizing a with
  | nil => simp [increments, finalValue]
  | cons b cs ih =>
    simp only [increments, List.sum_cons, finalValue]
    rw [ih b]
    omega

/-- The backward argument induction's interval propagation: choosing the
    new lift between the extremal outgoing term lifts preserves all pair
    difference bounds.  The term witnesses are abstract here; the DAG
    coalescence and complex cone facts are analytic. -/
theorem propagate_interval (new ref lower upper lterm uterm : Int)
    (hlo : lower ≤ lterm-ref) (hhi : uterm-ref ≤ upper)
    (hnlo : lterm ≤ new) (hnhi : new ≤ uterm) :
    lower ≤ new-ref ∧ new-ref ≤ upper := by omega

/-- Two antipodal directions can genuinely obstruct additivity even with
    every edge of the exchange square respecting the semicircle bound. -/
theorem antipodal_square_nonadditive :
    ∃ a b c d : Int, -2 ≤ b-a ∧ b-a ≤ 2 ∧
      -2 ≤ d-c ∧ d-c ≤ 2 ∧ -2 ≤ c-a ∧ c-a ≤ 2 ∧
      -2 ≤ d-b ∧ d-b ≤ 2 ∧
      (b-a)%4=(d-c)%4 ∧ (c-a)%4=(d-b)%4 ∧ a+d ≠ b+c := by
  exact ⟨0,2,2,0,by decide,by decide,by decide,by decide,
    by decide,by decide,by decide,by decide,by decide,by decide,by decide⟩

/-- In an A/B pair exchange cube with at least one odd direction, no mixed
    zero-phase selection forces k=4 without phase-2 exchanges, or k=2
    when a phase-2 exchange is present. -/
theorem opposite_cube_profile (k e : Nat) (hk : 0<k)
    (ht : (k+2*e)%4=0)
    (hn : ∀ j ≤ k, ∀ h ≤ e, (j+2*h)%4=0 → j=0 ∨ j=k) :
    (k=4 ∧ e=0) ∨ (k=2 ∧ e%2=1) := by
  have heven : k%2=0 := by omega
  by_cases he : e=0
  · left
    have hb : ¬ 4<k := by
      intro h
      have hh := hn 4 (by omega) 0 (by omega) (by decide)
      omega
    omega
  · right
    have hb : ¬ 2<k := by
      intro h
      have hh := hn 2 (by omega) 1 (by omega) (by decide)
      omega
    omega

/-- The non-additive same-endpoint step. If two families of term lifts
    each span at most a semicircle, and differences between corresponding
    terms realize the two endpoints of a full-circle interval, any choice
    between their respective term extrema has difference in that interval.
    Here H is the semicircle width; the modular and real cone facts are
    established analytically in the manuscript. -/
theorem same_endpoint_varying (amin amax bmin bmax dmin dmax A B H : Int)
    (hA : amin ≤ A ∧ A ≤ amax) (hB : bmin ≤ B ∧ B ≤ bmax)
    (ha : amax-amin ≤ H) (hb : bmax-bmin ≤ H)
    (hdlo : amin-bmax ≤ dmin) (hdhi : dmax ≤ amax-bmin)
    (hspan : 2*H ≤ dmax-dmin) :
    dmin ≤ A-B ∧ A-B ≤ dmax := by omega

/-- Constant same-edge differences yield identical translated argument
    intervals. In quarter-turn units, congruence and interval width at
    most two then force the same difference for the selected sum lifts. -/
theorem same_endpoint_constant (lo hi c A B : Int)
    (hspan : hi-lo ≤ 2) (ha : lo+c ≤ A ∧ A ≤ hi+c)
    (hb : lo ≤ B ∧ B ≤ hi) (hmod : (A-B)%4=c%4) :
    A-B=c := by omega

#print axioms quarter_increment_unique
#print axioms quarter_square
#print axioms tail_switch_advance
#print axioms telescope
#print axioms propagate_interval
#print axioms antipodal_square_nonadditive
#print axioms opposite_cube_profile
#print axioms same_endpoint_varying
#print axioms same_endpoint_constant
end SignedLift8
