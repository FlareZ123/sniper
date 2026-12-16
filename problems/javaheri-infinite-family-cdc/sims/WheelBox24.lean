import Std

namespace WheelBox24

-- All numbers are signed normalized counts; actual parity lattices have
-- spacing two.  An error is twice the error of rounding a normalized mean.
def Err (odd : Bool) (e : Int) : Prop :=
  if odd then e = -1 ∨ e = 1 else e = 0

def errors (pt pd pb : Bool) (ex ey : Int) : Int × Int × Int :=
  match pt, pd, pb with
  | false, false, false => (0,0,0)
  | true, false, false => (ex,0,0)
  | false, true, false => (0,ex,0)
  | false, false, true => (0,0,ey)
  | true, true, false => (ey,-ey,0)
  | true, false, true => (ex,0,-ex)
  | false, true, true => (0,ex,ey)
  | true, true, true => (-1,1,1)

-- Eight fractional-status cases. A shared half-state determines a sign;
-- two consecutive half-states constrain signs to agree or disagree.
theorem local_round (pt pd pb : Bool) (ex ey : Int)
    (hx : Err (Bool.xor pt pd) ex) (hy : Err (Bool.xor pt pb) ey)
    (hc : Bool.xor pt pd = true → Bool.xor pt pb = true →
      (if pt then ex = ey else ex = -ey)) :
    let (et,ed,eb) := errors pt pd pb ex ey
    Err pt et ∧ Err pd ed ∧ Err pb eb ∧ et+ed=ex ∧ et+eb=ey ∧
      Err (Bool.xor (Bool.xor pt pd) pb) (et+ed+eb) ∧
      (if pd then
        if Bool.xor pt pd then ed=ex
        else if Bool.xor pt pb then ed = -ey else ed=1
       else ed=0) := by
  cases pt <;> cases pd <;> cases pb <;>
    simp [Err, errors] at * <;> omega

-- Interior of a block of half-state coordinates. The death error
-- telescopes exactly through flips and through unchanged signs.
theorem half_block_step (s t ed : Int)
    (_hs : s = -1 ∨ s=1) (_ht : t = -1 ∨ t=1)
    (h : (s=t ∧ ed=0) ∨ (s = -t ∧ ed=s)) :
    2*ed = s-t := by omega

def partError (s0 s : Int) (a : Bool) : Int :=
  (s0-s)/2 - (if a then s0 else 0)

def blockError (s0 s : Int) (a b : Bool) : Int :=
  partError s0 s a + (if b then s else 0)

theorem partial_error_bound (s0 s : Int)
    (h0 : s0 = -1 ∨ s0=1) (h : s = -1 ∨ s=1) (a : Bool) :
    -1 ≤ partError s0 s a ∧ partError s0 s a ≤ 1 := by
  cases a <;> simp [partError] <;> omega

theorem block_error_bound (s0 s : Int)
    (h0 : s0 = -1 ∨ s0=1) (h : s = -1 ∨ s=1) (a b : Bool) :
    -1 ≤ blockError s0 s a b ∧ blockError s0 s a b ≤ 1 := by
  cases a <;> cases b <;> simp [blockError,partError] <;> omega

theorem block_reverse (s0 s : Int)
    (h0 : s0 = -1 ∨ s0=1) (h : s = -1 ∨ s=1) (a b : Bool) :
    blockError (-s0) (-s) a b = -blockError s0 s a b := by
  cases a <;> cases b <;> simp [blockError,partError] <;> omega

theorem block_sign_choice (s0 s : Int)
    (h0 : s0 = -1 ∨ s0=1) (h : s = -1 ∨ s=1) (a b : Bool) :
    (0 ≤ blockError s0 s a b) ∨ (0 ≤ blockError (-s0) (-s) a b) := by
  rw [block_reverse s0 s h0 h a b]
  omega

-- Integer counts relative to a constant deathless reference.  The reference
-- value c is subtracted from the through, union, and state counts, and then
-- all six counts are divided by two.
structure Row where
  t : Int
  d : Int
  b : Int
  deriving Repr

def Row.x (r : Row) : Int := r.t+r.d
def Row.y (r : Row) : Int := r.t+r.b
def Row.u (r : Row) : Int := r.t+r.d+r.b

def pos (r : Row) : Row :=
  ⟨max r.t 0, max r.x 0 - max r.t 0, max r.y 0 - max r.t 0⟩

def neg (r : Row) : Row :=
  ⟨min r.t 0, min r.x 0 - min r.t 0, min r.y 0 - min r.t 0⟩

-- Positive/negative state clipping conserves births and deaths, and every
-- coordinate stays in the segment from zero to the old value. Thus any
-- coordinate interval containing zero is preserved on both sides.
theorem clipping (r : Row) (hd : 0 ≤ r.d) (hb : 0 ≤ r.b) :
    (pos r).x = max r.x 0 ∧ (pos r).y = max r.y 0 ∧
    (neg r).x = min r.x 0 ∧ (neg r).y = min r.y 0 ∧
    (pos r).t+(neg r).t=r.t ∧
    0 ≤ (pos r).d ∧ 0 ≤ (neg r).d ∧ (pos r).d+(neg r).d=r.d ∧
    0 ≤ (pos r).b ∧ 0 ≤ (neg r).b ∧ (pos r).b+(neg r).b=r.b ∧
    (pos r).u+(neg r).u=r.u ∧
    0 ≤ (pos r).u ∧ (pos r).u ≤ max r.u 0 ∧
    min r.u 0 ≤ (neg r).u ∧ (neg r).u ≤ max r.u 0 := by
  simp [pos, neg, Row.x, Row.y, Row.u] at *
  omega

-- A negative-side row with positive union would allow the forbidden
-- stationary turnover (t,d,b,u)=(-1,1,1,1) at reference state zero.
theorem forbidden_turnover (r : Row) (hx : r.x ≤ 0) (hy : r.y ≤ 0)
    (hu : 0 < r.u) : r.t ≤ -1 ∧ 1 ≤ r.d ∧ 1 ≤ r.b ∧ 1 ≤ r.u := by
  simp [Row.x, Row.y, Row.u] at *
  omega

-- In absence of stationary turnover, a negative deviation is a genuine
-- nonnegative hole profile; hole births are actual deaths and vice versa.
def holes (r : Row) : Row := ⟨-r.u,r.b,r.d⟩

theorem hole_identity (r : Row) (hd : 0≤r.d) (hb : 0≤r.b) (hu : r.u≤0) :
    0≤(holes r).t ∧ 0≤(holes r).d ∧ 0≤(holes r).b ∧
    (holes r).x = -r.x ∧ (holes r).y = -r.y ∧ (holes r).u = -r.t := by
  simp [holes, Row.x, Row.y, Row.u] at *
  omega

theorem unit_interval (lo hi old unit : Int)
    (hlo : lo≤0) (_hhi : 0≤hi) (hold : lo≤old ∧ old≤hi)
    (hunit : 0≤unit ∧ unit≤old) : lo≤unit ∧ unit≤hi := by omega

theorem safe_clear_impossible (c r dpos dneg : Int)
    (hc : 0<c) (_hr : 0≤r) (hp : dpos≤r) (hn : dneg=0) :
    2*(dpos+dneg) < c+2*r := by omega

-- Exact finite certificate for the rank-four kernel of the 15-mask
-- moment-plus-Z matrix. All determinant computations are integer reductions.
def kernelRows : List (List Int) :=
  [[-1, 0, 0, 0], [0, -1, 0, 0], [1, 1, 0, 1], [0, 0, -1, 0], [1, 0, 1, 1], [0, 1, 1, 1], [-1, -1, -1, -2], [1, 1, 1, 2], [0, -1, -1, -1], [-1, 0, -1, -1], [0, 0, 1, 0], [-1, -1, 0, -1], [0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1]]

def choose {α : Type} : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (fun ys => x::ys) ++ choose (k+1) xs

def det4 : List (List Int) → Int
  | [[a,b,c,d],[e,f,g,h],[i,j,k,l],[m,n,o,p]] =>
    a*(f*(k*p-l*o)-g*(j*p-l*n)+h*(j*o-k*n))
    - b*(e*(k*p-l*o)-g*(i*p-l*m)+h*(i*o-k*m))
    + c*(e*(j*p-l*n)-f*(i*p-l*m)+h*(i*n-j*m))
    - d*(e*(j*o-k*n)-f*(i*o-k*m)+g*(i*n-j*m))
  | _ => 0

def minors : List (List (List Int)) := choose 4 kernelRows

def determinants : List Nat := minors.map (fun m => (det4 m).natAbs)

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem det_distribution :
    determinants.length=1365 ∧ determinants.count 0=669 ∧
      determinants.count 1=672 ∧ determinants.count 2=24 := by decide

def dot (a b : List Int) : Int := (a.zip b).foldl (fun z p => z+p.1*p.2) 0

def vectors : List (List Int) := (List.range 15).map (fun n =>
  (List.range 4).map (fun j => Int.ofNat (((n+1)/2^j)%2)))

def fractionPattern (v : List Int) : List Nat :=
  (List.range 15).filterMap (fun j =>
    if dot (kernelRows[j]?.getD []) v % 2 = 1 then some (j+1) else none)

def halfPatternCheck (m : List (List Int)) : Bool :=
  vectors.all (fun v =>
    !(m.all (fun r => dot r v % 2 == 0)) ||
    fractionPattern v == [1,2,4,7,8,11,13,14] ||
    fractionPattern v == [3,5,6,9,10,12,15])

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem half_pattern_certificate :
    (minors.filter (fun m => (det4 m).natAbs == 2)).all halfPatternCheck = true := by decide

#print axioms local_round
#print axioms half_block_step
#print axioms partial_error_bound
#print axioms block_error_bound
#print axioms block_reverse
#print axioms block_sign_choice
#print axioms clipping
#print axioms forbidden_turnover
#print axioms hole_identity
#print axioms unit_interval
#print axioms safe_clear_impossible
#print axioms det_distribution
#print axioms half_pattern_certificate

end WheelBox24
