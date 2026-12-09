import Std

/- Finite arithmetic companion to the sharp threshold resolvent theorem.
   The 256 rational half-angle intervals use a closed antiderivative
   expression for the whole kernel row, independent of the 128x128
   Python box sum. Integer endpoint arithmetic is outward, and each
   radical explicitly checks its two squared-endpoint inequalities.
   This checks the finite arithmetic, not real integrals or their
   analytic derivation. No native_decide, sorry, or new axioms. -/
namespace EllipseThreshold23
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def scale : Int := 1099511627776

structure IV where
  lo : Int
  hi : Int
  ok : Bool
  deriving Repr

def box (l h : Int) (ok : Bool) : IV :=
  ⟨l,h,ok && decide (l <= h)⟩

def exact (n : Int) : IV := box (n*scale) (n*scale) true
instance (n : Nat) : OfNat IV n := ⟨exact (Int.ofNat n)⟩

def ceilDiv (n d : Int) : Int := -((-n)/d)

def rationalRange (ln ld hn hd : Int) : IV :=
  box (ln*scale/ld) (ceilDiv (hn*scale) hd)
    (decide (0 < ld ∧ 0 < hd))

def ivAdd (a b : IV) : IV := box (a.lo+b.lo) (a.hi+b.hi) (a.ok && b.ok)
def ivNeg (a : IV) : IV := box (-a.hi) (-a.lo) a.ok
def ivSub (a b : IV) : IV := ivAdd a (ivNeg b)
def ivMul (a b : IV) : IV :=
  let p := a.lo*b.lo
  let q := a.lo*b.hi
  let r := a.hi*b.lo
  let s := a.hi*b.hi
  box ((min (min p q) (min r s))/scale)
    (ceilDiv (max (max p q) (max r s)) scale) (a.ok && b.ok)
def invalid : IV := ⟨0,0,false⟩
def ivDiv (a b : IV) : IV :=
  if 0 < b.lo then
    let l := a.lo*scale
    let h := a.hi*scale
    let p := l/b.lo
    let q := l/b.hi
    let r := h/b.lo
    let s := h/b.hi
    let P := ceilDiv l b.lo
    let Q := ceilDiv l b.hi
    let R := ceilDiv h b.lo
    let S := ceilDiv h b.hi
    box (min (min p q) (min r s)) (max (max P Q) (max R S)) (a.ok && b.ok)
  else invalid
instance : Add IV := ⟨ivAdd⟩
instance : Neg IV := ⟨ivNeg⟩
instance : Sub IV := ⟨ivSub⟩
instance : Mul IV := ⟨ivMul⟩
instance : Div IV := ⟨ivDiv⟩

def sq (a : IV) : IV :=
  let l := if a.lo <= 0 ∧ 0 <= a.hi then 0
           else min (a.lo*a.lo) (a.hi*a.hi)
  let h := max (a.lo*a.lo) (a.hi*a.hi)
  box (l/scale) (ceilDiv h scale) a.ok

def root (a : IV) : IV :=
  if 0 <= a.lo then
    let l : Int := Int.ofNat (Nat.sqrt (Int.toNat (a.lo*scale)))
    let h0 : Int := Int.ofNat (Nat.sqrt (Int.toNat (a.hi*scale)))
    let h := if h0*h0 == a.hi*scale then h0 else h0+1
    box l h (a.ok && decide (0 <= l ∧ l*l <= a.lo*scale ∧ a.hi*scale <= h*h))
  else invalid

def invpow3 (a : IV) : IV := 1/(a*root a)

def aspect : IV := rationalRange 13 5 2601 1000

-- q=tan(t/2); row expression obtained by integrating the two N terms
-- in Kraw=P-N, using int(P+N)=4S. Its validity is analytic.
def cell (i : Nat) : IV × IV :=
  let q := rationalRange (Int.ofNat i) 256 (Int.ofNat (i+1)) 256
  let a := aspect
  let a2 := sq a
  let q2 := sq q
  let S := root (sq (1-q2)+4*a2*q2)/(1+q2)
  let st := 2*q/(1+q2)
  let ct := (1-q2)/(1+q2)
  let A (sn cs : IV) := (a2*st*sn+ct*cs)/root (sq cs+a2*sq sn)
  let B (sn cs : IV) := (ct*sn-a2*st*cs)/root (sq sn+a2*sq cs)
  let row := (A q 1 + A (1+q) (1-q) - B (1+q) (1-q) + B q 1)/S-1
  let den := root (2*(1+q2))
  let sn := (1-q)/den
  let cs := (1+q)/den
  let sd := 1+(a2-1)*sq sn
  let sc := 1+(a2-1)*sq cs
  let k1 := a2*(sn*invpow3 sd*(3*(a2-1)*sq cs/sd-1)
                  +cs*invpow3 sc*(1-3*(a2-1)*sq sn/sc))/(4*S)
  let norm := (S/a)*sq k1*(2/(1+q2))/256
  (row,norm)

structure Acc where
  row : Int
  norm : Int
  ok : Bool
  deriving Repr

def aggregate : Acc :=
  (List.range 256).foldl (fun s i =>
    let p := cell i
    ⟨max s.row p.1.hi,s.norm+p.2.hi,s.ok && p.1.ok && p.2.ok⟩)
    ⟨0,0,true⟩

def corner : IV := aspect*(3*sq aspect-4)/8

-- Exact alternative row formula and norm arithmetic, all cells checked.
theorem finite_certificate :
    aggregate.ok = true ∧
    aggregate.row <= 591179043223 ∧
    aggregate.norm <= 1118839501820 ∧
    corner.ok = true ∧
    5817516022557 <= corner.lo := by decide +kernel

theorem positive_resolvent_margin :
    (5817516022557 : Rat)/1099511627776 -
      ((1118839501820 : Rat)/1099511627776)/
      (1-(591179043223 : Rat)/1099511627776) > 3 := by decide +kernel

-- Exact scalar part of the differentiability lemma. This is the convex
-- positive-part remainder used before the shrinking-support integral.
def pos (x : Rat) : Rat := max 0 x
def rem (p e : Rat) : Rat := pos (p+e)-pos p-(if 0 < p then e else 0)

theorem remainder_bounds (p e : Rat) :
    0 <= rem p e ∧ rem p e <= max e (-e) := by
  unfold rem pos
  split <;> grind

theorem remainder_vanish (p e : Rat) (h : max e (-e) < max p (-p)) :
    rem p e = 0 := by
  unfold rem pos
  split <;> grind

-- Quadratic corner expansion: signed angular half-sums differ by xy.
theorem corner_difference (x y : Rat) :
    ((x-y)/2)^2-((x+y)/2)^2 = -x*y := by grind

theorem raw_corner_coefficient (a x y : Rat) :
    ((a^2-3*a^2*(a^2-1))/2)*(-x*y) =
      a^2*(3*a^2-4)*x*y/2 := by grind

-- Scalar moments after x=Lz and gamma L^2=alpha.
theorem first_moment : (1/3-1/5 : Rat) = 2/15 := by decide +kernel
theorem profile_at_edge : (1/4-1/6+1/20 : Rat) = 2/15 := by decide +kernel
theorem diagonal_moment : (1/3-2/5+1/7 : Rat) = 8/105 := by decide +kernel
theorem second_moment : (1/5-2/7+1/9 : Rat) = 8/315 := by decide +kernel
theorem interaction_moment :
    (1-4/3+6/5-4/7+1/9 : Rat)/16 = 8/315 := by decide +kernel
theorem leading_gap_normalization :
    (2*4*(8/105) : Rat) = 64/105 := by decide +kernel
theorem first_shift_normalization :
    ((1/4)*(2/15)/2 : Rat) = 1/60 := by decide +kernel

#print axioms finite_certificate
#print axioms positive_resolvent_margin
#print axioms remainder_bounds
#print axioms remainder_vanish
#print axioms corner_difference
#print axioms raw_corner_coefficient
#print axioms first_moment
#print axioms profile_at_edge
#print axioms diagonal_moment
#print axioms second_moment
#print axioms interaction_moment
#print axioms leading_gap_normalization
#print axioms first_shift_normalization
end EllipseThreshold23
