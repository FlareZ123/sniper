import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace PaletteCubicFourCut21

-- A negative parity-factor deficit is at most -4 after doubling.
-- d is the root-containing boundary and t its counted components.
theorem proper_budget (C g d t : Int)
    (hg : 0 <= g) (ht : 0 <= t) (hd : 4 <= d)
    (hcut : 4*t <= d) (hbad : C + 2*g + d - 2*t <= -4) :
    C <= -6 ∧ d <= 2*(-4-C-2*g) := by omega

theorem six_budget (W C P F g d t : Int)
    (hw : W <= 6) (hp : 0 <= P) (hf : 0 <= F)
    (hc : -W+P+3*F <= C) (hg : 0 <= g) (ht : 0 <= t)
    (hd : 4 <= d) (hcut : 4*t <= d)
    (hbad : C+2*g+d-2*t <= -4) :
    W=6 ∧ P=0 ∧ F=0 ∧ C= -6 ∧ g=0 ∧ d=4 ∧ t=1 := by omega

theorem eight_budget (W C P F g d t : Int)
    (hw : W <= 8) (hp : 0 <= P) (hf : 0 <= F)
    (hc : -W+P+3*F <= C) (hg : 0 <= g) (ht : 0 <= t)
    (hd : 4 <= d) (hcut : 4*t <= d)
    (hbad : C+2*g+d-2*t <= -4) :
    F=0 ∧ P<=2 ∧ -8<=C ∧ d<=8 := by omega

theorem full_deletion_safe (W C F g : Int) (hw : W<=8)
    (hf : 2<=F) (hc : -W+3*F<=C) (hg : 0<=g) :
    -4 < C+2*g := by omega

-- q=0 omitted, q=1 adverse, q=2 nonadverse.
def sel (q : Fin 3) : Int := if q.val=0 then 0 else 1
def corr (w : Int) (q : Fin 3) : Int :=
  if q.val=0 then 0 else if q.val=1 then -w else w
def rev (q : Fin 3) : Bool := q.val == 2
-- On an adverse center/neighbor edge the transformed sides agree iff B differs.
-- Reversing exactly one selected endpoint complements the credit.
def credit (b : Bool) (q r : Fin 3) : Int :=
  if q.val=0 || r.val=0 then 0
  else if (b != (rev q != rev r)) then 1 else 0

def weights (a : Bool) : Int × Int × Int × Int :=
  if a then (3,3,1,1) else (1,1,3,3)

def bad (a b1 b2 b3 : Bool) (q0 q1 q2 q3 : Fin 3)
    (d : Fin 9) (t : Fin 3) : Bool :=
  let (w0,w1,w2,w3) := weights a
  let C := corr w0 q0 + corr w1 q1 + corr w2 q2 + corr w3 q3
  let g := credit b1 q0 q1 + credit b2 q0 q2 + credit b3 q0 q3
  let z := sel q0 + sel q1 + sel q2 + sel q3
  let e := sel q0 * (sel q1 + sel q2 + sel q3)
  let D : Int := d.val
  let T : Int := t.val
  decide (4 <= D ∧ 4*T <= D ∧ D >= 3*z-2*e ∧ D%2=z%2 ∧
          C+2*g+D-2*T <= -4)

def phase0Shape (b1 b2 b3 : Bool) (q0 q1 q2 q3 : Fin 3)
    (d : Fin 9) (t : Fin 3) : Bool :=
  decide (q0.val=1 ∧ q2.val=1 ∧ q3.val=1 ∧ b2=false ∧ b3=false ∧
    ((q1.val=0 ∧ d.val=5 ∧ t.val=1) ∨
     (q1.val=1 ∧ b1=false ∧ ((d.val=6 ∧ t.val=1) ∨ (d.val=8 ∧ t.val=2)))))

-- Finite exhaustive check of every signed cubic independent-neighborhood
-- scalar profile for the two m=2 orientations.
theorem phase0_profiles : ∀ (b1 b2 b3 : Bool) (q0 q1 q2 q3 : Fin 3)
    (d : Fin 9) (t : Fin 3),
    bad false b1 b2 b3 q0 q1 q2 q3 d t = true →
      phase0Shape b1 b2 b3 q0 q1 q2 q3 d t = true := by decide

theorem phase1_profiles : ∀ (b1 b2 b3 : Bool) (q0 q1 q2 q3 : Fin 3)
    (d : Fin 9) (t : Fin 3),
    bad true b1 b2 b3 q0 q1 q2 q3 d t = true → b1=false := by decide

-- If the root-cut minimum is four, singleton cuts have odd size and
-- thus at least five; three distinguished incidences leave two reserves.
theorem singleton_reserve (cut reserve : Int) (hcut : 4<=cut)
    (hodd : cut%2=1) (hres : cut<=3+reserve) : 2<=reserve := by omega

theorem crossing_ledger (n s total : Int) (hs : s<=n)
    (hlo : 2*n<=total) (hhi : total<=2*s) : s=n ∧ total=2*n := by omega

-- K3,3 cannot have precisely two opposite colors at each vertex.
def diff (x y : Bool) : Nat := if x=y then 0 else 1
def opposites (x a b c : Bool) : Nat := diff x a+diff x b+diff x c

theorem k33_no_signed_twofactor : ∀ (a b c x y z : Bool),
    ¬ (opposites a x y z=2 ∧ opposites b x y z=2 ∧ opposites c x y z=2 ∧
       opposites x a b c=2 ∧ opposites y a b c=2 ∧ opposites z a b c=2) := by decide

#print axioms proper_budget
#print axioms six_budget
#print axioms eight_budget
#print axioms full_deletion_safe
#print axioms phase0_profiles
#print axioms phase1_profiles
#print axioms singleton_reserve
#print axioms crossing_ledger
#print axioms k33_no_signed_twofactor
end PaletteCubicFourCut21
