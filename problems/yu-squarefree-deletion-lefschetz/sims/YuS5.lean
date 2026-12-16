import Std
open Lean.Grind
namespace YuS5
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- The core five-variable counterexample is due to Agent30 (YuR630.lean).
def U {R : Type u} [CommRing R] (x y z : R) : R := x+y+z
def V {R : Type u} [CommRing R] (x y z t : R) : R := x+t*t*y+t*z
def F {R : Type u} [CommRing R] (x y z t : R) : R := z*((1+t)*x+t*(1+t)*y-t*z)
def P {R : Type u} [CommRing R] (x y z t : R) : R := (1+2*t)*(x-y)-t*z
def Q {R : Type u} [CommRing R] (x y z t : R) : R := (-7-2*t)*x+(1+2*t)*y-z

/-- Independent reconstruction of the common-image obstruction. -/
theorem core_identities {R : Type u} [CommRing R] (x y z t : R)
    (hx : x*x=0) (hy : y*y=0) (hz : z*z*z*z=0) (ht : t*t+4*t+1=0) :
    U x y z * P x y z t = F x y z t ∧
    V x y z t * Q x y z t = F x y z t ∧
    U x y z * V x y z t * F x y z t = 0 := by
  unfold U V F P Q
  constructor
  · grind
  constructor <;> grind

/-- An arbitrary extra square-zero variable makes an even six-variable
    restriction with a nonzero evaluated kernel witness. -/
theorem extend_single {R : Type u} [CommRing R] (u v f p q w a b : R)
    (hup : u*p=f) (hvq : v*q=f) (huvf : u*v*f=0) (hw : w*w=0) :
    (u+a*w)*(v+b*w)*(f-w*(a*p+b*q))=0 := by grind

/-- Appending a pair whose ratios agree preserves annihilation. -/
theorem append_pair {R : Type u} [CommRing R] (u v f r s a b : R)
    (h : u*v*f=0) (hr : r*r=0) (hs : s*s=0) :
    (u+a*(r+s))*(v+b*(r+s))*(f*(r-s))=0 := by grind

/-- All restrictions have six core variables plus two disjoint equal-ratio
    pairs. This universal identity is the algebraic content of every case. -/
theorem all_restriction_identity {R : Type u} [CommRing R]
    (x y z t w b r s c d e h : R)
    (hx : x*x=0) (hy : y*y=0) (hz : z*z*z*z=0) (ht : t*t+4*t+1=0)
    (hw : w*w=0) (hr : r*r=0) (hs : s*s=0) (hd : d*d=0) (he : e*e=0) :
    (U x y z+w+(r+s)+(d+e))*(V x y z t+b*w+c*(r+s)+h*(d+e))*
      ((F x y z t-w*(P x y z t+b*Q x y z t))*(r-s)*(d-e))=0 := by
  obtain ⟨hp,hq,hf⟩ := core_identities x y z t hx hy hz ht
  have h0 := extend_single (U x y z) (V x y z t) (F x y z t)
    (P x y z t) (Q x y z t) w 1 b hp hq hf hw
  simp only [Semiring.one_mul] at h0
  have h1 := append_pair (U x y z+w) (V x y z t+b*w)
    (F x y z t-w*(P x y z t+b*Q x y z t)) r s 1 c h0 hr hs
  simp only [Semiring.one_mul] at h1
  have h2 := append_pair (U x y z+w+(r+s)) (V x y z t+b*w+c*(r+s))
    ((F x y z t-w*(P x y z t+b*Q x y z t))*(r-s)) d e 1 h h1 hd he
  simpa only [Semiring.one_mul] using h2

-- Literal 11-variable squarefree coefficient model over Z[t]/(t^2+4t+1).
structure C where
  re : Int
  im : Int
  deriving DecidableEq, BEq, Repr

def cz : C := ⟨0,0⟩
def co : C := ⟨1,0⟩
def ct : C := ⟨0,1⟩
def ca (a b : C) : C := ⟨a.re+b.re,a.im+b.im⟩
def cn (a : C) : C := ⟨-a.re,-a.im⟩
def cm (a b : C) : C := ⟨a.re*b.re-a.im*b.im,a.re*b.im+a.im*b.re-4*a.im*b.im⟩

abbrev Term := Nat × C
abbrev Poly := List Term

def atom (m : Nat) (c : C) : Poly := [(m,c)]
def xvar (i : Nat) : Poly := atom (2^i) co
def sumVars (is : List Nat) : Poly := is.flatMap xvar
def scale (c : C) (p : Poly) : Poly := p.map (fun t => (t.1,cm c t.2))
def neg (p : Poly) : Poly := p.map (fun t => (t.1,cn t.2))
def mul (p q : Poly) : Poly := p.flatMap (fun x => q.filterMap (fun y =>
  if x.1 &&& y.1 == 0 then some (x.1 ||| y.1,cm x.2 y.2) else none))
def coeff (p : Poly) (m : Nat) : C := p.foldl (fun c t => if t.1 == m then ca c t.2 else c) cz

def isZero (p : Poly) : Bool := ((p.map Prod.fst).eraseDups).all (fun m => coeff p m == cz)
def eqPoly (p q : Poly) : Bool := isZero (p++neg q)
def deg (m : Nat) : Nat := ((List.range 11).filter (Nat.testBit m)).length

def homogeneous (p : Poly) (k : Nat) : Bool := p.all (fun t => t.1<2048 && deg t.1 == k)
def ratio (i : Nat) : C := if i<3 then co else if i<6 then cm ct ct else ct

def aGroup : List Nat := [0,1,2]
def bGroup : List Nat := [3,4,5]
def cGroup : List Nat := [6,7,8,9,10]
def remove (i : Nat) (l : List Nat) : List Nat := l.filter (· != i)

def aRest (i : Nat) := (remove i aGroup).drop 1
def bRest (i : Nat) := (remove i bGroup).drop 1
def cRest (i : Nat) := (remove i cGroup).drop 3

def xIndex (i : Nat) := (remove i aGroup).head!
def yIndex (i : Nat) := (remove i bGroup).head!
def zIndices (i : Nat) := (remove i cGroup).take 3

def wIndex (i : Nat) : Nat :=
  if i<3 then (aRest i).head! else if i<6 then (bRest i).head! else (cRest i).head!
def pairOne (i : Nat) : List Nat := if i<3 then bRest i else aRest i
def pairTwo (i : Nat) : List Nat := if i<6 then cRest i else bRest i

def retained (i : Nat) : List Nat := remove i (List.range 11)
def uRestr (i : Nat) : Poly := sumVars (retained i)
def vRestr (i : Nat) : Poly := (retained i).flatMap (fun j => atom (2^j) (ratio j))
def fullU := sumVars (List.range 11)
def fullV := (List.range 11).flatMap (fun j => atom (2^j) (ratio j))

def baseX (i : Nat) := xvar (xIndex i)
def baseY (i : Nat) := xvar (yIndex i)
def baseZ (i : Nat) := sumVars (zIndices i)
def baseF (i : Nat) := mul (baseZ i)
  (scale (ca co ct) (baseX i) ++ scale (cm ct (ca co ct)) (baseY i) ++ scale (cn ct) (baseZ i))
def baseP (i : Nat) := scale ⟨1,2⟩ (baseX i ++ neg (baseY i)) ++ scale (cn ct) (baseZ i)
def baseQ (i : Nat) := scale ⟨-7,-2⟩ (baseX i) ++ scale ⟨1,2⟩ (baseY i) ++ neg (baseZ i)
def baseLift (i : Nat) := baseF i ++ neg (mul (xvar (wIndex i))
  (baseP i ++ scale (ratio (wIndex i)) (baseQ i)))
def pairDiff (l : List Nat) := xvar (l.head!) ++ neg (xvar (l[1]!))
def witness (i : Nat) := mul (mul (baseLift i) (pairDiff (pairOne i))) (pairDiff (pairTwo i))
def witnessMask (i : Nat) := 2^(zIndices i).head! + 2^((zIndices i)[1]!) + 2^(pairOne i).head! + 2^(pairTwo i).head!

def partition (i : Nat) := [xIndex i,yIndex i] ++ zIndices i ++ [wIndex i] ++ pairOne i ++ pairTwo i

def partitionOK (i : Nat) : Bool :=
  (partition i).length == 10 && ((partition i).eraseDups).length == 10 &&
  (partition i).all (fun j => j<11 && j != i) &&
  (pairOne i).length == 2 && (pairTwo i).length == 2 &&
  ratio ((pairOne i).head!) == ratio ((pairOne i)[1]!) &&
  ratio ((pairTwo i).head!) == ratio ((pairTwo i)[1]!)

/-- Every deletion, not just one representative, has the six-plus-pairs partition. -/
theorem all_partitions : (List.range 11).all partitionOK = true := by decide

theorem full_support : (List.range 11).all (fun i =>
  coeff fullU (2^i) != cz && coeff fullV (2^i) != cz) = true := by decide

theorem all_witness_degrees : (List.range 11).all (fun i => homogeneous (witness i) 4) = true := by decide

theorem all_witness_avoid_deleted : (List.range 11).all (fun i =>
  (witness i).all (fun term => !(term.1.testBit i))) = true := by decide

theorem all_witness_nonzero : (List.range 11).all (fun i =>
  coeff (witness i) (witnessMask i) == ⟨0,-2⟩) = true := by decide

/-- Actual ring expressions on all eleven original coordinate labels. -/
def ratioR {R : Type u} [CommRing R] (t : R) (i : Nat) : R :=
  if i<3 then 1 else if i<6 then t*t else t

def uR {R : Type u} [CommRing R] (x : Nat → R) (i : Nat) : R :=
  (retained i).foldr (fun j acc => x j+acc) 0

def vR {R : Type u} [CommRing R] (x : Nat → R) (t : R) (i : Nat) : R :=
  (retained i).foldr (fun j acc => ratioR t j*x j+acc) 0

def zR {R : Type u} [CommRing R] (x : Nat → R) (i : Nat) : R :=
  x ((zIndices i).head!)+x ((zIndices i)[1]!)+x ((zIndices i)[2]!)

def witnessR {R : Type u} [CommRing R] (x : Nat → R) (t : R) (i : Nat) : R :=
  (F (x (xIndex i)) (x (yIndex i)) (zR x i) t - x (wIndex i)*
    (P (x (xIndex i)) (x (yIndex i)) (zR x i) t +
      ratioR t (wIndex i)*Q (x (xIndex i)) (x (yIndex i)) (zR x i) t))*
    (x ((pairOne i).head!)-x ((pairOne i)[1]!))*
    (x ((pairTwo i).head!)-x ((pairTwo i)[1]!))

theorem triple_nilpotent {R : Type u} [CommRing R] (a b c : R)
    (ha : a*a=0) (hb : b*b=0) (hc : c*c=0) :
    (a+b+c)*(a+b+c)*(a+b+c)*(a+b+c)=0 := by grind

/-- Universal annihilation for the actual restrictions on all 11 coordinates.
    No field arithmetic or finite sampling is used for this identity. -/
theorem actual_all_deletions {R : Type u} [CommRing R] (x : Nat → R) (t : R)
    (hx : ∀ i : Nat, i<11 → x i*x i=0) (ht : t*t+4*t+1=0) (i : Fin 11) :
    uR x i.val * vR x t i.val * witnessR x t i.val = 0 := by
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · have hu : uR x 0 = U (x 1) (x 3) (x 6+x 7+x 8)+x 2+(x 4+x 5)+(x 9+x 10) := by
      change (x 1+(x 2+(x 3+(x 4+(x 5+(x 6+(x 7+(x 8+(x 9+(x 10+0)))))))))) = _
      unfold U; grind
    have hv : vR x t 0 = V (x 1) (x 3) (x 6+x 7+x 8) t+1*x 2+(t*t)*(x 4+x 5)+t*(x 9+x 10) := by
      change (1*x 1+(1*x 2+((t*t)*x 3+((t*t)*x 4+((t*t)*x 5+(t*x 6+(t*x 7+(t*x 8+(t*x 9+(t*x 10+0)))))))))) = _
      unfold V; grind
    have hw : witnessR x t 0 = (F (x 1) (x 3) (x 6+x 7+x 8) t - x 2*(P (x 1) (x 3) (x 6+x 7+x 8) t+1*Q (x 1) (x 3) (x 6+x 7+x 8) t))*(x 4-x 5)*(x 9-x 10) := by rfl
    change uR x 0 * vR x t 0 * witnessR x t 0 = 0
    rw [hu,hv,hw]
    exact all_restriction_identity (x 1) (x 3) (x 6+x 7+x 8) t (x 2) 1 (x 4) (x 5) (t*t) (x 9) (x 10) t
      (hx 1 (by decide)) (hx 3 (by decide)) (triple_nilpotent (x 6) (x 7) (x 8) (hx 6 (by decide)) (hx 7 (by decide)) (hx 8 (by decide))) ht
      (hx 2 (by decide)) (hx 4 (by decide)) (hx 5 (by decide)) (hx 9 (by decide)) (hx 10 (by decide))
  · have hu : uR x 1 = U (x 0) (x 3) (x 6+x 7+x 8)+x 2+(x 4+x 5)+(x 9+x 10) := by
      change (x 0+(x 2+(x 3+(x 4+(x 5+(x 6+(x 7+(x 8+(x 9+(x 10+0)))))))))) = _
      unfold U; grind
    have hv : vR x t 1 = V (x 0) (x 3) (x 6+x 7+x 8) t+1*x 2+(t*t)*(x 4+x 5)+t*(x 9+x 10) := by
      change (1*x 0+(1*x 2+((t*t)*x 3+((t*t)*x 4+((t*t)*x 5+(t*x 6+(t*x 7+(t*x 8+(t*x 9+(t*x 10+0)))))))))) = _
      unfold V; grind
    have hw : witnessR x t 1 = (F (x 0) (x 3) (x 6+x 7+x 8) t - x 2*(P (x 0) (x 3) (x 6+x 7+x 8) t+1*Q (x 0) (x 3) (x 6+x 7+x 8) t))*(x 4-x 5)*(x 9-x 10) := by rfl
    change uR x 1 * vR x t 1 * witnessR x t 1 = 0
    rw [hu,hv,hw]
    exact all_restriction_identity (x 0) (x 3) (x 6+x 7+x 8) t (x 2) 1 (x 4) (x 5) (t*t) (x 9) (x 10) t
      (hx 0 (by decide)) (hx 3 (by decide)) (triple_nilpotent (x 6) (x 7) (x 8) (hx 6 (by decide)) (hx 7 (by decide)) (hx 8 (by decide))) ht
      (hx 2 (by decide)) (hx 4 (by decide)) (hx 5 (by decide)) (hx 9 (by decide)) (hx 10 (by decide))
  · have hu : uR x 2 = U (x 0) (x 3) (x 6+x 7+x 8)+x 1+(x 4+x 5)+(x 9+x 10) := by
      change (x 0+(x 1+(x 3+(x 4+(x 5+(x 6+(x 7+(x 8+(x 9+(x 10+0)))))))))) = _
      unfold U; grind
    have hv : vR x t 2 = V (x 0) (x 3) (x 6+x 7+x 8) t+1*x 1+(t*t)*(x 4+x 5)+t*(x 9+x 10) := by
      change (1*x 0+(1*x 1+((t*t)*x 3+((t*t)*x 4+((t*t)*x 5+(t*x 6+(t*x 7+(t*x 8+(t*x 9+(t*x 10+0)))))))))) = _
      unfold V; grind
    have hw : witnessR x t 2 = (F (x 0) (x 3) (x 6+x 7+x 8) t - x 1*(P (x 0) (x 3) (x 6+x 7+x 8) t+1*Q (x 0) (x 3) (x 6+x 7+x 8) t))*(x 4-x 5)*(x 9-x 10) := by rfl
    change uR x 2 * vR x t 2 * witnessR x t 2 = 0
    rw [hu,hv,hw]
    exact all_restriction_identity (x 0) (x 3) (x 6+x 7+x 8) t (x 1) 1 (x 4) (x 5) (t*t) (x 9) (x 10) t
      (hx 0 (by decide)) (hx 3 (by decide)) (triple_nilpotent (x 6) (x 7) (x 8) (hx 6 (by decide)) (hx 7 (by decide)) (hx 8 (by decide))) ht
      (hx 1 (by decide)) (hx 4 (by decide)) (hx 5 (by decide)) (hx 9 (by decide)) (hx 10 (by decide))
  · have hu : uR x 3 = U (x 0) (x 4) (x 6+x 7+x 8)+x 5+(x 1+x 2)+(x 9+x 10) := by
      change (x 0+(x 1+(x 2+(x 4+(x 5+(x 6+(x 7+(x 8+(x 9+(x 10+0)))))))))) = _
      unfold U; grind
    have hv : vR x t 3 = V (x 0) (x 4) (x 6+x 7+x 8) t+(t*t)*x 5+1*(x 1+x 2)+t*(x 9+x 10) := by
      change (1*x 0+(1*x 1+(1*x 2+((t*t)*x 4+((t*t)*x 5+(t*x 6+(t*x 7+(t*x 8+(t*x 9+(t*x 10+0)))))))))) = _
      unfold V; grind
    have hw : witnessR x t 3 = (F (x 0) (x 4) (x 6+x 7+x 8) t - x 5*(P (x 0) (x 4) (x 6+x 7+x 8) t+(t*t)*Q (x 0) (x 4) (x 6+x 7+x 8) t))*(x 1-x 2)*(x 9-x 10) := by rfl
    change uR x 3 * vR x t 3 * witnessR x t 3 = 0
    rw [hu,hv,hw]
    exact all_restriction_identity (x 0) (x 4) (x 6+x 7+x 8) t (x 5) (t*t) (x 1) (x 2) 1 (x 9) (x 10) t
      (hx 0 (by decide)) (hx 4 (by decide)) (triple_nilpotent (x 6) (x 7) (x 8) (hx 6 (by decide)) (hx 7 (by decide)) (hx 8 (by decide))) ht
      (hx 5 (by decide)) (hx 1 (by decide)) (hx 2 (by decide)) (hx 9 (by decide)) (hx 10 (by decide))
  · have hu : uR x 4 = U (x 0) (x 3) (x 6+x 7+x 8)+x 5+(x 1+x 2)+(x 9+x 10) := by
      change (x 0+(x 1+(x 2+(x 3+(x 5+(x 6+(x 7+(x 8+(x 9+(x 10+0)))))))))) = _
      unfold U; grind
    have hv : vR x t 4 = V (x 0) (x 3) (x 6+x 7+x 8) t+(t*t)*x 5+1*(x 1+x 2)+t*(x 9+x 10) := by
      change (1*x 0+(1*x 1+(1*x 2+((t*t)*x 3+((t*t)*x 5+(t*x 6+(t*x 7+(t*x 8+(t*x 9+(t*x 10+0)))))))))) = _
      unfold V; grind
    have hw : witnessR x t 4 = (F (x 0) (x 3) (x 6+x 7+x 8) t - x 5*(P (x 0) (x 3) (x 6+x 7+x 8) t+(t*t)*Q (x 0) (x 3) (x 6+x 7+x 8) t))*(x 1-x 2)*(x 9-x 10) := by rfl
    change uR x 4 * vR x t 4 * witnessR x t 4 = 0
    rw [hu,hv,hw]
    exact all_restriction_identity (x 0) (x 3) (x 6+x 7+x 8) t (x 5) (t*t) (x 1) (x 2) 1 (x 9) (x 10) t
      (hx 0 (by decide)) (hx 3 (by decide)) (triple_nilpotent (x 6) (x 7) (x 8) (hx 6 (by decide)) (hx 7 (by decide)) (hx 8 (by decide))) ht
      (hx 5 (by decide)) (hx 1 (by decide)) (hx 2 (by decide)) (hx 9 (by decide)) (hx 10 (by decide))
  · have hu : uR x 5 = U (x 0) (x 3) (x 6+x 7+x 8)+x 4+(x 1+x 2)+(x 9+x 10) := by
      change (x 0+(x 1+(x 2+(x 3+(x 4+(x 6+(x 7+(x 8+(x 9+(x 10+0)))))))))) = _
      unfold U; grind
    have hv : vR x t 5 = V (x 0) (x 3) (x 6+x 7+x 8) t+(t*t)*x 4+1*(x 1+x 2)+t*(x 9+x 10) := by
      change (1*x 0+(1*x 1+(1*x 2+((t*t)*x 3+((t*t)*x 4+(t*x 6+(t*x 7+(t*x 8+(t*x 9+(t*x 10+0)))))))))) = _
      unfold V; grind
    have hw : witnessR x t 5 = (F (x 0) (x 3) (x 6+x 7+x 8) t - x 4*(P (x 0) (x 3) (x 6+x 7+x 8) t+(t*t)*Q (x 0) (x 3) (x 6+x 7+x 8) t))*(x 1-x 2)*(x 9-x 10) := by rfl
    change uR x 5 * vR x t 5 * witnessR x t 5 = 0
    rw [hu,hv,hw]
    exact all_restriction_identity (x 0) (x 3) (x 6+x 7+x 8) t (x 4) (t*t) (x 1) (x 2) 1 (x 9) (x 10) t
      (hx 0 (by decide)) (hx 3 (by decide)) (triple_nilpotent (x 6) (x 7) (x 8) (hx 6 (by decide)) (hx 7 (by decide)) (hx 8 (by decide))) ht
      (hx 4 (by decide)) (hx 1 (by decide)) (hx 2 (by decide)) (hx 9 (by decide)) (hx 10 (by decide))
  · have hu : uR x 6 = U (x 0) (x 3) (x 7+x 8+x 9)+x 10+(x 1+x 2)+(x 4+x 5) := by
      change (x 0+(x 1+(x 2+(x 3+(x 4+(x 5+(x 7+(x 8+(x 9+(x 10+0)))))))))) = _
      unfold U; grind
    have hv : vR x t 6 = V (x 0) (x 3) (x 7+x 8+x 9) t+t*x 10+1*(x 1+x 2)+(t*t)*(x 4+x 5) := by
      change (1*x 0+(1*x 1+(1*x 2+((t*t)*x 3+((t*t)*x 4+((t*t)*x 5+(t*x 7+(t*x 8+(t*x 9+(t*x 10+0)))))))))) = _
      unfold V; grind
    have hw : witnessR x t 6 = (F (x 0) (x 3) (x 7+x 8+x 9) t - x 10*(P (x 0) (x 3) (x 7+x 8+x 9) t+t*Q (x 0) (x 3) (x 7+x 8+x 9) t))*(x 1-x 2)*(x 4-x 5) := by rfl
    change uR x 6 * vR x t 6 * witnessR x t 6 = 0
    rw [hu,hv,hw]
    exact all_restriction_identity (x 0) (x 3) (x 7+x 8+x 9) t (x 10) t (x 1) (x 2) 1 (x 4) (x 5) (t*t)
      (hx 0 (by decide)) (hx 3 (by decide)) (triple_nilpotent (x 7) (x 8) (x 9) (hx 7 (by decide)) (hx 8 (by decide)) (hx 9 (by decide))) ht
      (hx 10 (by decide)) (hx 1 (by decide)) (hx 2 (by decide)) (hx 4 (by decide)) (hx 5 (by decide))
  · have hu : uR x 7 = U (x 0) (x 3) (x 6+x 8+x 9)+x 10+(x 1+x 2)+(x 4+x 5) := by
      change (x 0+(x 1+(x 2+(x 3+(x 4+(x 5+(x 6+(x 8+(x 9+(x 10+0)))))))))) = _
      unfold U; grind
    have hv : vR x t 7 = V (x 0) (x 3) (x 6+x 8+x 9) t+t*x 10+1*(x 1+x 2)+(t*t)*(x 4+x 5) := by
      change (1*x 0+(1*x 1+(1*x 2+((t*t)*x 3+((t*t)*x 4+((t*t)*x 5+(t*x 6+(t*x 8+(t*x 9+(t*x 10+0)))))))))) = _
      unfold V; grind
    have hw : witnessR x t 7 = (F (x 0) (x 3) (x 6+x 8+x 9) t - x 10*(P (x 0) (x 3) (x 6+x 8+x 9) t+t*Q (x 0) (x 3) (x 6+x 8+x 9) t))*(x 1-x 2)*(x 4-x 5) := by rfl
    change uR x 7 * vR x t 7 * witnessR x t 7 = 0
    rw [hu,hv,hw]
    exact all_restriction_identity (x 0) (x 3) (x 6+x 8+x 9) t (x 10) t (x 1) (x 2) 1 (x 4) (x 5) (t*t)
      (hx 0 (by decide)) (hx 3 (by decide)) (triple_nilpotent (x 6) (x 8) (x 9) (hx 6 (by decide)) (hx 8 (by decide)) (hx 9 (by decide))) ht
      (hx 10 (by decide)) (hx 1 (by decide)) (hx 2 (by decide)) (hx 4 (by decide)) (hx 5 (by decide))
  · have hu : uR x 8 = U (x 0) (x 3) (x 6+x 7+x 9)+x 10+(x 1+x 2)+(x 4+x 5) := by
      change (x 0+(x 1+(x 2+(x 3+(x 4+(x 5+(x 6+(x 7+(x 9+(x 10+0)))))))))) = _
      unfold U; grind
    have hv : vR x t 8 = V (x 0) (x 3) (x 6+x 7+x 9) t+t*x 10+1*(x 1+x 2)+(t*t)*(x 4+x 5) := by
      change (1*x 0+(1*x 1+(1*x 2+((t*t)*x 3+((t*t)*x 4+((t*t)*x 5+(t*x 6+(t*x 7+(t*x 9+(t*x 10+0)))))))))) = _
      unfold V; grind
    have hw : witnessR x t 8 = (F (x 0) (x 3) (x 6+x 7+x 9) t - x 10*(P (x 0) (x 3) (x 6+x 7+x 9) t+t*Q (x 0) (x 3) (x 6+x 7+x 9) t))*(x 1-x 2)*(x 4-x 5) := by rfl
    change uR x 8 * vR x t 8 * witnessR x t 8 = 0
    rw [hu,hv,hw]
    exact all_restriction_identity (x 0) (x 3) (x 6+x 7+x 9) t (x 10) t (x 1) (x 2) 1 (x 4) (x 5) (t*t)
      (hx 0 (by decide)) (hx 3 (by decide)) (triple_nilpotent (x 6) (x 7) (x 9) (hx 6 (by decide)) (hx 7 (by decide)) (hx 9 (by decide))) ht
      (hx 10 (by decide)) (hx 1 (by decide)) (hx 2 (by decide)) (hx 4 (by decide)) (hx 5 (by decide))
  · have hu : uR x 9 = U (x 0) (x 3) (x 6+x 7+x 8)+x 10+(x 1+x 2)+(x 4+x 5) := by
      change (x 0+(x 1+(x 2+(x 3+(x 4+(x 5+(x 6+(x 7+(x 8+(x 10+0)))))))))) = _
      unfold U; grind
    have hv : vR x t 9 = V (x 0) (x 3) (x 6+x 7+x 8) t+t*x 10+1*(x 1+x 2)+(t*t)*(x 4+x 5) := by
      change (1*x 0+(1*x 1+(1*x 2+((t*t)*x 3+((t*t)*x 4+((t*t)*x 5+(t*x 6+(t*x 7+(t*x 8+(t*x 10+0)))))))))) = _
      unfold V; grind
    have hw : witnessR x t 9 = (F (x 0) (x 3) (x 6+x 7+x 8) t - x 10*(P (x 0) (x 3) (x 6+x 7+x 8) t+t*Q (x 0) (x 3) (x 6+x 7+x 8) t))*(x 1-x 2)*(x 4-x 5) := by rfl
    change uR x 9 * vR x t 9 * witnessR x t 9 = 0
    rw [hu,hv,hw]
    exact all_restriction_identity (x 0) (x 3) (x 6+x 7+x 8) t (x 10) t (x 1) (x 2) 1 (x 4) (x 5) (t*t)
      (hx 0 (by decide)) (hx 3 (by decide)) (triple_nilpotent (x 6) (x 7) (x 8) (hx 6 (by decide)) (hx 7 (by decide)) (hx 8 (by decide))) ht
      (hx 10 (by decide)) (hx 1 (by decide)) (hx 2 (by decide)) (hx 4 (by decide)) (hx 5 (by decide))
  · have hu : uR x 10 = U (x 0) (x 3) (x 6+x 7+x 8)+x 9+(x 1+x 2)+(x 4+x 5) := by
      change (x 0+(x 1+(x 2+(x 3+(x 4+(x 5+(x 6+(x 7+(x 8+(x 9+0)))))))))) = _
      unfold U; grind
    have hv : vR x t 10 = V (x 0) (x 3) (x 6+x 7+x 8) t+t*x 9+1*(x 1+x 2)+(t*t)*(x 4+x 5) := by
      change (1*x 0+(1*x 1+(1*x 2+((t*t)*x 3+((t*t)*x 4+((t*t)*x 5+(t*x 6+(t*x 7+(t*x 8+(t*x 9+0)))))))))) = _
      unfold V; grind
    have hw : witnessR x t 10 = (F (x 0) (x 3) (x 6+x 7+x 8) t - x 9*(P (x 0) (x 3) (x 6+x 7+x 8) t+t*Q (x 0) (x 3) (x 6+x 7+x 8) t))*(x 1-x 2)*(x 4-x 5) := by rfl
    change uR x 10 * vR x t 10 * witnessR x t 10 = 0
    rw [hu,hv,hw]
    exact all_restriction_identity (x 0) (x 3) (x 6+x 7+x 8) t (x 9) t (x 1) (x 2) 1 (x 4) (x 5) (t*t)
      (hx 0 (by decide)) (hx 3 (by decide)) (triple_nilpotent (x 6) (x 7) (x 8) (hx 6 (by decide)) (hx 7 (by decide)) (hx 8 (by decide))) ht
      (hx 9 (by decide)) (hx 1 (by decide)) (hx 2 (by decide)) (hx 4 (by decide)) (hx 5 (by decide))

#print axioms core_identities
#print axioms extend_single
#print axioms append_pair
#print axioms all_restriction_identity
#print axioms actual_all_deletions
#print axioms all_partitions
#print axioms full_support
#print axioms all_witness_degrees
#print axioms all_witness_avoid_deleted
#print axioms all_witness_nonzero
end YuS5
