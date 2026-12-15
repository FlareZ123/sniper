import Std
import Init.Grind.Ordered.Rat

/- Independent Lean arithmetic for Agent26's Genkin second-order gap proof.
   Core and central checks use kernel reduction. Large layer arithmetic
   uses native_decide, with the additional native axiom printed below.
   This is not a full formalization of the group-theoretic argument. -/
namespace GenkinSecondGap

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def C (n k : Int) : Nat :=
  if n < 0 || k < 0 || k > n then 0 else
    (List.range k.toNat).foldl (fun a i => a * (n.toNat-i) / (i+1)) 1

def cR (n k : Int) : Rat := (C n k : Rat)
def ratN (n : Nat) : Rat := n

def compatible (a b : Nat × Nat) : Bool :=
  let (p,q) := a; let (r,s) := b
  p != r && q != s && (p &&& s) != 0 && (q &&& r) != 0 &&
    ((p ||| q) != (r ||| s) || (p == s && q == r))

def core (b : Nat) : Nat × Nat := Id.run do
  let masks := (List.range (2^b)).filter (fun m => ((List.range b).filter (fun i => m.testBit i)).length == 2)
  let rows := masks.flatMap (fun p => (masks.filter (fun q => (p &&& q) == 0)).map (fun q => (p,q)))
  let first := (3,12)
  let candidates := rows.filter (compatible first)
  let mut count := 0
  let mut mx := 0
  for i in [:candidates.length] do
    let a := candidates[i]!
    for c in candidates.drop (i+1) do
      if compatible a c && ((first.1 ||| first.2 ||| a.1 ||| a.2 ||| c.1 ||| c.2) == 2^b-1) then
        count := count+1
        let free := ((List.range (2^b)).filter (fun T => [first,a,c].all (fun (p,q) => (p &&& T) != p && (q &&& T) != 0))).length
        mx := max mx free
  return (count,mx)

theorem core4 : core 4 = (0,0) := by decide +kernel
theorem core5 : core 5 = (24,5) := by decide +kernel
theorem core6 : core 6 = (60,7) := by decide +kernel

def central (n j k : Nat) : Rat :=
  let s : Int := (n/2 : Nat)
  let t : Int := ((n+1)/2 : Nat)
  let ni : Int := n
  let a := 2*ratN n*cR ni (s-2)/(ratN (j+1))
  let b := 2*ratN n*cR ni (t-2)/(ratN (k+1))
  let w := ((List.range (n/2)).map (fun (rr : Nat) =>
    let r : Int := Int.ofNat (rr+1)
    let e := ratN (4^(rr+1 : Nat))
    2*e*cR (ni-2*r) (s-2-r)/ratN (j*(j+1)) +
    2*e*cR (ni-2*r) (t-2-r)/ratN (k*(k+1)))).foldl max 0
  (cR ni s + a + b - cR ni 2*w/3)/ratN (2^n)

def centralWitnesses : List (Nat × Nat × Nat) :=
  [(4,1,1),(5,1,1),(6,1,1),(7,1,2),(8,2,2),(9,2,2),(10,2,3),(11,2,3),
   (12,3,3),(13,3,3),(14,3,4),(15,3,5),(16,4,4),(17,4,5),(18,4,6),
   (19,5,5),(20,5,6),(21,5,6),(22,6,6),(23,6,7),(24,7,7),(25,7,8),(26,8,9)]

theorem centralCoverage : centralWitnesses.map (fun x => x.1) = (List.range 23).map (·+4) := by decide +kernel
theorem centralCases : centralWitnesses.all (fun (n,j,k) => decide (central n j k > (3/4 : Rat))) = true := by decide +kernel
theorem largeThreshold : 36*(34-2) ≤ 34^2 ∧ 2*34 > 36 ∧ (23*34/864 : Rat) > 8/9 := by decide +kernel

/- Algebraic soundness of box lower bounds and signed multipliers. -/
def lowerTerm (c u : Rat) : Rat := min 0 (c*u)

theorem lowerTerm_le (c u x : Rat) (h0 : 0 ≤ x) (h1 : x ≤ u) : lowerTerm c u ≤ c*x := by
  unfold lowerTerm
  by_cases hc : 0 ≤ c
  · have hm := Rat.mul_nonneg hc h0
    exact Rat.le_trans (by grind) hm
  · have hc' : c ≤ 0 := by grind
    have h := Rat.mul_le_mul_of_nonneg_left h1 (show 0 ≤ -c by grind)
    have h' : c*u ≤ c*x := by grind
    exact Rat.le_trans (by grind) h'

def dot (cs xs : List Rat) : Rat :=
  match cs,xs with
  | c::ct,x::xt => c*x + dot ct xt
  | _,_ => 0

def boxLower (cs us : List Rat) : Rat :=
  match cs,us with
  | c::ct,u::ut => lowerTerm c u + boxLower ct ut
  | _,_ => 0

def inBox (us xs : List Rat) : Prop :=
  match us,xs with
  | u::ut,x::xt => 0 ≤ x ∧ x ≤ u ∧ inBox ut xt
  | [],[] => True
  | _,_ => False

theorem boxLower_le_dot (cs us xs : List Rat) (h : inBox us xs) : boxLower cs us ≤ dot cs xs := by
  induction cs generalizing us xs with
  | nil => simp [boxLower,dot]
  | cons c cs ih =>
    cases us <;> cases xs <;> simp [inBox,boxLower,dot] at h ⊢
    rename_i u us x xs
    have hA := lowerTerm_le c u x h.1 h.2.1
    have hB := ih us xs h.2.2
    grind

theorem weightedIneq (w a b : Rat) (hw : 0 ≤ w) (h : a ≤ b) : w*a ≤ w*b :=
  Rat.mul_le_mul_of_nonneg_left h hw
theorem weightedEq (w a b : Rat) (h : a = b) : w*a ≤ w*b := by rw [h]; exact Rat.le_refl

theorem infeasibleFromCombination (cs us xs : List Rat) (rhs : Rat)
    (hbox : inBox us xs) (hcombined : dot cs xs ≤ rhs) (hcert : rhs < boxLower cs us) : False := by
  have h := Rat.le_trans (boxLower_le_dot cs us xs hbox) hcombined
  exact (Rat.not_le.mpr hcert) h

def scaleVec (w : Rat) (cs : List Rat) := cs.map (w * ·)
def addVec : List Rat → List Rat → List Rat
  | [], bs => bs
  | as, [] => as
  | a::as,b::bs => (a+b)::addVec as bs

theorem dot_scale (w : Rat) (cs xs : List Rat) : dot (scaleVec w cs) xs = w*dot cs xs := by
  induction cs generalizing xs with
  | nil => simp [scaleVec,dot,Rat.mul_zero]
  | cons c cs ih =>
    cases xs with
    | nil => simp [scaleVec,dot,Rat.mul_zero]
    | cons x xs =>
      simp only [scaleVec,List.map_cons,dot]
      have h := ih xs
      unfold scaleVec at h
      rw [h]
      grind

theorem dot_add (as bs xs : List Rat) : dot (addVec as bs) xs = dot as xs + dot bs xs := by
  induction as generalizing bs xs with
  | nil => simp [addVec,dot,Rat.zero_add]
  | cons a as ih =>
    cases bs with
    | nil => simp [addVec,dot,Rat.add_zero]
    | cons b bs =>
      cases xs with
      | nil => simp [addVec,dot,Rat.zero_add]
      | cons x xs =>
        simp only [addVec,dot]
        rw [ih bs xs]
        grind

structure WeightedRow where
  cs : List Rat
  rhs : Rat
  weight : Rat
  equality : Bool

def rowOK (r : WeightedRow) (xs : List Rat) : Prop :=
  if r.equality then dot r.cs xs = r.rhs else 0 ≤ r.weight ∧ dot r.cs xs ≤ r.rhs

def combinedCs : List WeightedRow → List Rat
  | [] => []
  | r::rs => addVec (scaleVec r.weight r.cs) (combinedCs rs)
def combinedRhs : List WeightedRow → Rat
  | [] => 0
  | r::rs => r.weight*r.rhs + combinedRhs rs

theorem rowWeighted (r : WeightedRow) (xs : List Rat) (h : rowOK r xs) :
    r.weight*dot r.cs xs ≤ r.weight*r.rhs := by
  unfold rowOK at h
  split at h
  · exact weightedEq _ _ _ h
  · exact weightedIneq _ _ _ h.1 h.2

theorem combinedValid (rs : List WeightedRow) (xs : List Rat)
    (h : ∀ r ∈ rs, rowOK r xs) : dot (combinedCs rs) xs ≤ combinedRhs rs := by
  induction rs with
  | nil => simp [combinedCs,combinedRhs,dot]
  | cons r rs ih =>
    have hr := rowWeighted r xs (h r (by simp))
    have ht := ih (fun rr hm => h rr (by simp [hm]))
    simp only [combinedCs,combinedRhs,dot_add,dot_scale]
    grind

theorem certificateSound (rs : List WeightedRow) (us xs : List Rat)
    (hbox : inBox us xs) (hrows : ∀ r ∈ rs, rowOK r xs)
    (hcert : combinedRhs rs < boxLower (combinedCs rs) us) : False :=
  infeasibleFromCombination _ _ _ _ hbox (combinedValid rs xs hrows) hcert

/- Independent layer row construction. -/
inductive Key where
  | rho
  | r (t rank : Nat)
  | u (s : Nat)
  | z (s x y : Nat)
  | v (s x : Nat)
  | q (k : Nat)
  deriving BEq, Hashable, DecidableEq, Repr, Inhabited

structure Row where
  terms : List (Key × Rat)
  rhs : Rat := 0
  eq : Bool := false
  deriving Inhabited

def family (n : Nat) : List (Nat × Nat) :=
  [0,1,2].flatMap (fun t => ((List.range ((n+t)/2-1)).map (·+1)).filterMap
    (fun r => if 2*r+2-t≤n then some (t,r) else none))

def rows (n : Nat) : Array Row := Id.run do
  let N := ratN (2^n)
  let d := cR n 2
  let rr := family n
  let lo := max 2 (n/2-5)
  let hi := (n+1)/2+1
  let mut out : Array Row := #[]
  out := out.push ⟨rr.map (fun (t,r) => (Key.r t r,1)),1/3,false⟩
  for s in (List.range (hi-lo+1)).map (·+lo) do
    let h := s-2
    let k := s-1
    let l := n-s+1
    let U := Key.u s
    if s ≤ n-s && n-s ≤ hi then
      out := out.push ⟨[(U,1),(.u (n-s),1),(.rho,-1)],-cR n s/N,false⟩
    let Z := (List.range (l+1)).flatMap fun x =>
      (List.range (n-x+1)).filterMap fun y =>
        if x+y>0 && (h>0 || (x==1 && y==0)) then some (x,y,Key.z s x y) else none
    out := out.push ⟨Z.map (fun (_,_,z) => (z,(1 : Rat))) ++ [(U,(-1 : Rat))],0,false⟩
    let G := ratN n*cR (Int.ofNat n-1) h/N
    out := out.push ⟨Z.map (fun (x,_,z) => (z,ratN x)),G,true⟩
    out := out.push ⟨Z.map (fun (_,y,z) => (z,ratN y)),ratN n*cR (Int.ofNat n-1) (Int.ofNat h-1)/N,true⟩
    for i in [0,1,2] do
      let a := Z.map (fun (x,y,z) => (z,cR x (2-Int.ofNat i)*cR y i))
      let b := rr.map fun (t,r) =>
        let count := cR (2-Int.ofNat t) (Int.ofNat i-Int.ofNat t) *
          cR (Int.ofNat n-2-2*Int.ofNat r+Int.ofNat t) (Int.ofNat h-Int.ofNat r-Int.ofNat i+Int.ofNat t)
        (Key.r t r,-d*ratN (4^r)*count/N)
      out := out.push ⟨a++b,0,true⟩
    if s>lo then
      let mut growth : List (Key × Rat) := [(.u k,1),(U,-1)]
      let mut used : List (Key × Rat) := [(.q k,-G*ratN l)]
      for x in (List.range l).map (·+1) do
        let v := Key.v s x
        let a := Z.filterMap fun (i,y,z) =>
          if i==x then some (z,(Int.ofNat x+Int.ofNat h-Int.ofNat n+(if x+y>=2 then 1 else 0) : Rat)) else none
        out := out.push ⟨a++[(v,ratN n)],0,false⟩
        growth := growth++[(v,1)]
        used := used++[(v,ratN (n*x))]
      out := out.push ⟨growth,-cR (Int.ofNat n-1) h/N,false⟩
      out := out.push ⟨used,0,true⟩
  for k in (List.range (n/2-lo+1)).map (·+lo) do
    let edge := rr.filterMap fun (t,r) =>
      if t==0 then some (Key.r 0 r,-ratN (4^r)*cR (Int.ofNat n-2-2*Int.ofNat r) (Int.ofNat k-1-Int.ofNat r)/cR (Int.ofNat n-2) (Int.ofNat k-1)) else none
    out := out.push ⟨[(.q k,-1),(.q (n-k),-1)]++edge,-1,false⟩
  return out

-- All indices in the seven cases are less than 64.
def Key.code : Key → Nat
  | .rho => 0
  | .r t rank => 1*64^3+t*64+rank
  | .u s => 2*64^3+s
  | .z s x y => 3*64^3+s*64^2+x*64+y
  | .v s x => 4*64^3+s*64+x
  | .q k => 5*64^3+k

def radixLowerInt : Nat → List (Nat × Int) → Int
  | _, [] => 0
  | 0, terms => min 0 (((terms.map Prod.snd).foldl (·+·) 0) * (if terms.head!.1==0 then 3 else 4))
  | b+1, terms =>
      radixLowerInt b (terms.filter (fun t => !t.1.testBit b)) +
      radixLowerInt b (terms.filter (fun t => t.1.testBit b))

def denominator (n : Nat) : Nat :=
  let lo := max 2 (n/2-5)
  ((List.range (n/2-lo+1)).map (fun i => C (Int.ofNat n-2) (Int.ofNat (i+lo)-1))).foldl (·*·) (3*2^n)

def scaled (D : Nat) (r : Rat) : Int := r.num * Int.ofNat (D/r.den)

def replay (n : Nat) (dual : List (Nat × Int)) : Option Int := Id.run do
  let R := rows n
  let D := denominator n
  let mut terms : List (Nat × Int) := []
  let mut rhs : Int := 0
  let mut prev : Option Nat := none
  for (i,w) in dual do
    if i>=R.size || w==0 || (prev.isSome && prev.getD 0 >= i) then return none
    let row := R[i]!
    if !row.eq && w<0 then return none
    if D % row.rhs.den != 0 then return none
    prev := some i
    rhs := rhs+w*scaled D row.rhs
    for (v,c) in row.terms do
      if D % c.den != 0 || v.code >= 2^21 then return none
      if c != 0 then terms := (v.code,w*scaled D c)::terms
  let lower := radixLowerInt 21 terms
  return some (lower-4*rhs)

def dual27 : List (Nat × Int) :=
  [(0,153216),(85,100000),(86,100000),(87,-16996),(88,-24901),(89,1581),(90,2372),(91,3557),(111,96764),(112,-18971),(113,-19757),(114,2070),(115,2145),(116,2258),(134,1807),(135,-1205),(137,602),(145,226),(146,861),(147,1496),(148,2130),(149,2765),(150,7229),(151,4035),(152,4670),(153,5305),(154,96764),(155,-635),(156,1429),(157,-952),(159,476),(167,159),(168,794),(169,1429),(170,2063),(171,2698),(172,3333),(173,21429),(174,4603),(175,98571),(176,-635),(182,17269)]

def dual28 : List (Nat × Int) :=
  [(0,162315),(85,100000),(86,100000),(87,-18216),(88,-22322),(89,1835),(90,2260),(91,2826),(111,98266),(112,-17867),(113,-17867),(114,1787),(115,1787),(116,1787),(134,1734),(135,-1156),(137,578),(140,41),(145,206),(146,826),(147,1445),(148,2064),(149,4046),(150,3303),(151,13006),(152,4542),(153,5161),(154,98266),(155,-619),(161,9070)]

def dual29 : List (Nat × Int) :=
  [(0,156942),(88,100000),(89,100000),(90,-15452),(91,-24516),(92,1295),(93,2112),(94,3442),(115,96379),(116,-17524),(117,-17524),(118,1752),(119,1752),(120,1752),(139,1994),(140,-1329),(142,665),(150,237),(151,831),(152,1424),(153,2018),(154,2611),(155,3205),(156,3798),(157,4392),(158,4985),(159,5579),(160,96379),(161,-593),(162,1627),(163,-1084),(165,542),(173,169),(174,762),(175,1356),(176,1949),(177,3796),(178,3136),(179,3729),(180,4323),(181,4916),(182,98373),(183,-593),(189,18004)]

def dual30 : List (Nat × Int) :=
  [(0,154587),(88,100000),(89,109591),(90,-18987),(91,-22156),(92,1807),(93,2113),(94,2522),(115,89275),(116,-14879),(117,-14879),(118,1353),(119,1353),(120,1353),(137,9591),(139,1135),(140,-756),(142,378),(151,297),(152,810),(153,1324),(154,1837),(155,2350),(156,2863),(157,3377),(158,3890),(159,4403),(160,98865),(161,-513),(167,8341)]

def dual31 : List (Nat × Int) :=
  [(0,158131),(91,100000),(92,100000),(93,-15751),(94,-20752),(95,1349),(96,1803),(97,2410),(119,94446),(120,-15233),(121,-18045),(122,1339),(123,1600),(124,1911),(144,4456),(145,-2228),(147,743),(150,139),(156,431),(157,928),(158,1425),(159,1922),(160,2419),(161,6683),(162,3413),(163,3909),(164,49011),(165,4903),(166,94446),(167,-497),(168,1098),(169,-732),(171,366),(180,288),(181,785),(182,1281),(183,2050),(184,3295),(185,2772),(186,3269),(187,24163),(188,4263),(189,98902),(190,-497),(196,16689)]

def dual32 : List (Nat × Int) :=
  [(0,159218),(91,100000),(92,137347),(93,-22271),(94,-26038),(95,1968),(96,2320),(97,2734),(119,59569),(120,-9928),(121,-9928),(122,903),(123,903),(124,903),(142,37347),(144,3084),(145,-1542),(147,514),(156,184),(157,642),(158,1101),(159,1560),(160,2019),(161,2478),(162,2937),(163,3396),(164,33921),(165,4314),(166,96916),(167,-459),(173,8220)]

def dual33 : List (Nat × Int) :=
  [(0,165983),(94,100000),(95,100000),(96,-14530),(97,-21368),(98,1140),(99,1709),(100,2564),(123,97281),(124,-15967),(125,-16430),(126,1431),(127,1469),(128,1519),(149,1474),(150,-983),(152,491),(160,268),(161,348),(162,819),(163,1290),(164,1761),(165,2231),(166,4422),(167,3173),(168,3644),(169,4115),(170,44710),(171,5056),(172,97281),(173,-471),(174,1245),(175,-830),(177,415),(184,113),(186,303),(187,774),(188,1245),(189,1716),(190,2187),(191,2658),(192,3128),(193,3599),(194,4070),(195,4541),(196,98755),(197,-471),(203,17396)]

-- Native reduction is used only for the large layer arithmetic. The
-- core and central checks above use kernel reduction, and the general
-- inequality rule is a kernel proof. These native checks are not a full
-- formalization of the mathematics.
def layersPass : Bool :=
  [(27,dual27),(28,dual28),(29,dual29),(30,dual30),(31,dual31),(32,dual32),(33,dual33)].all
    (fun (n,d) => match replay n d with | some m => m>0 | none => false)

theorem layerCases : layersPass = true := by native_decide

#eval [(27,dual27),(28,dual28),(29,dual29),(30,dual30),(31,dual31),(32,dual32),(33,dual33)].map
  (fun (n,d) => (n,(replay n d).map (fun m => mkRat m (4*denominator n*100000))))

#print axioms core6
#print axioms centralCases
#print axioms largeThreshold
#print axioms certificateSound
#print axioms layerCases
end GenkinSecondGap
