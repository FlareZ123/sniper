import Std

namespace Q8Moments22

/-- The first character moment of a pure-parity near-packing has
    a five-sign imbalance when the singleton count is odd. -/
theorem pure_first_moment (b s h : Int)
    (hs : s % 2 = 1) (hlo : -9 <= s+h) (hhi : s+h <= 9)
    (eq : 10*b+6*s+h=0) : s+h = 5 \/ s+h = -5 := by
  omega

/-- With even singleton count and total absolute exception mass < 10,
    the signed first moment vanishes. -/
theorem defect_first_moment (b s h delta : Int)
    (hs : s % 2 = 0) (hlo : -8 <= s+h-delta) (hhi : s+h-delta <= 8)
    (eq : 10*b+6*s+h-delta=0) : s+h-delta=0 := by
  omega

/-- If the second exception moment is nonzero modulo three, some pair
    must have precisely the two indicated coordinate directions. -/
theorem forced_direction (a b s h delta : Int)
    (eq : 6*b+10*a+4*s+h-delta=0)
    (nonzero : (s+h-delta) % 3 ≠ 0) : a ≠ 0 := by
  omega

/-- Distinct size-two minority columns among nine exception rows have
    a second moment of magnitude one or five. -/
theorem minority_cross_nonzero (k : Int) (h0 : 0 <= k) (h1 : k <= 1) :
    (1+4*k) % 3 ≠ 0 /\ (-(1+4*k)) % 3 ≠ 0 := by
  omega

/-- Equal or unequal singleton-minority columns in a defect case have
    signed second moment +2 or -2. -/
theorem defect_cross_nonzero (x : Int) (hx : x=2 \/ x = -2) :
    x % 3 ≠ 0 := by
  omega

/-- Four distinct size-two minority columns are necessary if nine rows
    are distinct: with at most three such columns the union has at most
    six rows, so at least three rows would be identical majority rows. -/
theorem four_types_required (types touched : Nat)
    (hcover : touched <= 2*types) (hunique : 9 <= touched+1) :
    4 <= types := by
  omega

/-- Four representative columns have six cross pairs. Each of the four
    other columns differs from at least three representatives. -/
theorem pure_cross_count (c : Nat) (h : 6 + 4*3 <= c) : 8 < c := by
  omega

/-- In a defect case at most three exceptional coordinates are removed;
    at least ten coordinate pairs remain, more than eight center pairs. -/
theorem defect_cross_count (j : Fin 4) :
    8 < (8-j.val)*(7-j.val)/2 := by decide +kernel +revert

/-- The local second-neighbor obstruction covers every minority size
    from 2 through 9 with nine or fewer low-low edges. -/
theorem local_obstruction (m : Fin 8) :
    let n := m.val+2
    let h := 8-9/n
    h < h*(h-1)/2 - (n-1) := by decide +kernel +revert

/-- For pure parity, exactly nine exceptional rows remain after
    accounting for the singleton centers and uncovered opposite points. -/
theorem pure_exception_count (p s holes : Nat)
    (hcenters : 2*p+s=17) (hvolume : 14*p+8*s+holes=128) :
    s+holes=9 /\ s%2=1 /\ p<=8 := by omega

/-- For the one-hole grouping, the overlap correction leaves 2+t
    positive exceptions and at most eight pairs (at least one singleton). -/
theorem defect_exception_count (p s holes t : Nat)
    (hcenters : 2*p+s=18) (hvolume : 14*p+8*s+holes=128+t)
    (hs : 1 <= s) (ht : t <= 3) :
    s+holes=2+t /\ s%2=0 /\ p<=8 /\ s+holes+t<=8 := by omega

#print axioms pure_first_moment
#print axioms defect_first_moment
#print axioms forced_direction
#print axioms minority_cross_nonzero
#print axioms defect_cross_nonzero
#print axioms four_types_required
#print axioms pure_cross_count
#print axioms defect_cross_count
#print axioms local_obstruction
#print axioms pure_exception_count
#print axioms defect_exception_count

end Q8Moments22
