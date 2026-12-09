import Std

/- Independent finite model of GF(16), with coefficient order 1,a,a^2,a^3.
   Reduction polynomial is a^4+a+1.  No Mathlib or native_decide. -/
namespace SingletonTwoSlices83
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev F := Fin 16

def encF (n : Nat) : F := Fin.ofNat 16 n

def xt (a : Nat) : Nat := (2*a % 16) ^^^ (if a >= 8 then 3 else 0)
def mulN (a b : Nat) : Nat :=
  (if b.testBit 0 then a else 0) ^^^
  (if b.testBit 1 then xt a else 0) ^^^
  (if b.testBit 2 then xt (xt a) else 0) ^^^
  (if b.testBit 3 then xt (xt (xt a)) else 0)
def addF (a b : F) : F := encF (a.val ^^^ b.val)
def mulF (a b : F) : F := encF (mulN a.val b.val)
def invF (a : F) : F :=
  ((List.finRange 16).find? fun b => mulF a b == 1).getD 0

local infixl:65 " +f " => addF
local infixl:70 " *f " => mulF

theorem fieldAdd : (∀ a b : F, a +f b = b +f a) ∧
    (∀ a b c : F, (a +f b) +f c = a +f (b +f c)) ∧
    (∀ a : F, a +f 0 = a ∧ a +f a = 0) := by decide +kernel

theorem fieldMul : (∀ a b : F, a *f b = b *f a) ∧
    (∀ a b c : F, (a *f b) *f c = a *f (b *f c)) ∧
    (∀ a : F, a *f 1 = a ∧ a *f 0 = 0) := by decide +kernel

theorem fieldDistrib : ∀ a b c : F, a *f (b +f c) = (a *f b) +f (a *f c) := by decide +kernel

theorem fieldInv : ∀ a : F, a ≠ 0 → a *f invF a = 1 := by decide +kernel


def U : List Nat := [1, 2, 4, 8, 16, 192]
def B : List Nat := [23, 242, 155, 87, 25, 198]
def D : List Nat := [1, 16, 49, 209, 97, 145, 33, 161, 241, 177, 113, 129, 81, 225, 33, 17]
def OM : List Nat := [26959946660873538059280334323183841250429478006438217036643870703615, 58916414368174388287159143894326669525708211469837256548343833657493908718145, 2883560408339145636612733360836859237522922695516618279351065509517827936265, 15438945231642159390646411565876611815704845176358680984322950008397695619345, 5433391204567648809355890107452341574361895542978052174516881129003223616515, 46136966533426330182061916408430858695425214398030573082591016620046844035225, 29630301899103679931683874865078891687239491951288833957648197522322602099265, 23067956652788114380757088475771143504446410280967732671748092169645472088115, 14958252379163283200450495510875059334275003895327320014749254880796320338465, 180222541592179808644918794474904545045658753716503253294728241556274675865, 86928896616176091619792718007888455246181905334119128791457764197129980480515, 67846930118346233456220108013373648379625661651424317810226451602552819548265, 18163638198702968598872644492255810538588883427039855971861720248869844435265, 2270467773761309981682484606661626021132623557542156608845142761531371029765, 29630301899103679931683874865078891687239491951288833957648197522322602099265, 59833009489587875450863548725117280050187071178689985019649375576464049705505]
def RM : List (List Nat) := [[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 14, 15], [1, 2, 3, 4, 5, 7, 8, 10, 11, 12, 13, 14], [1, 3, 4, 6, 8, 9, 10, 11, 12, 13, 14, 15], [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15], [1, 2, 3, 4, 5, 7, 8, 10, 11, 12, 13, 14], [1, 3, 4, 5, 6, 7, 9, 11, 12, 13, 14, 15], [2, 3, 4, 5, 8, 9, 14, 15], [1, 2, 3, 5, 6, 7, 8, 9, 11, 12, 13, 15], [1, 2, 3, 4, 5, 7, 9, 10, 11, 12, 13, 15], [1, 2, 3, 5, 6, 7, 8, 9, 11, 12, 13, 15], [1, 2, 5, 6, 8, 9, 10, 11, 12, 13, 14, 15], [1, 2, 3, 4, 6, 7, 8, 9, 10, 12, 13, 15], [1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 15], [1, 2, 3, 4, 5, 7, 8, 10, 11, 12, 13, 14], [2, 3, 4, 5, 8, 9, 14, 15], [1, 2, 3, 4, 6, 7, 8, 10, 11, 13, 14, 15]]
def HM (t : Nat) : Nat := if t == 6 || t == 14 then 18128303005054741527149989732645490949717410111202537378022257313268256281640 else 0
def sm (t v : Nat) : Nat := mulN t (v%16) + 16 * mulN t (v/16)
def span : List Nat → List Nat
| [] => [0]
| b::bs => let s := span bs; s ++ s.map (fun x => x ^^^ b)
def orbit (t : Nat) : List Nat := span ((U.zip B).map (fun (u,b) => u ^^^ sm t b))
def mask (xs : List Nat) : Nat := xs.foldl (fun a x => a ||| (1 <<< x)) 0
def rep (d b : Nat) : Nat := if d%16==0 then b else 16*b
def line2 (d b : Nat) : List Nat := (List.range 16).map (fun t => rep d b ^^^ sm t d)
def reps (t : Nat) : List Nat := (List.range 16).filter (fun b => mask (line2 D[t]! b) &&& OM[t]! == 0)
def horizontal (t : Nat) : List Nat := (RM[t]!).flatMap (line2 D[t]!)
def holes (t : Nat) : List Nat := (List.range 256).filter (fun x => (HM t).testBit x)
def bits (m : Nat) : List Nat := (List.range 256).filter (fun x => m.testBit x)
def radix : Nat → List Nat → List Nat
| 0, xs => xs
| i+1, xs => let ys := radix i xs; ys.filter (fun x => !x.testBit i) ++ ys.filter (fun x => x.testBit i)
theorem orbitCheck : ∀ t : F, mask (orbit t.val) = OM[t.val]! ∧ radix 8 (orbit t.val) = bits OM[t.val]! := by decide +kernel
theorem repsCheck : ∀ t : F, reps t.val = RM[t.val]! := by decide +kernel
theorem sliceCheck : ∀ t : F, radix 8 (bits OM[t.val]! ++ horizontal t.val ++ holes t.val) = List.range 256 := by decide +kernel
theorem counts : RM.map List.length = [12,12,12,12,12,12,8,12,12,12,12,12,12,12,8,12] ∧ (List.range 16).map (fun t => (holes t).length) = [0,0,0,0,0,0,64,0,0,0,0,0,0,0,64,0] := by decide +kernel

def trace (x : Nat) : Nat := let x2 := mulN x x; let x4 := mulN x2 x2; x ^^^ x2 ^^^ x4 ^^^ mulN x4 x4
def char (a x : Nat) : Nat := trace (mulN (a%16) (x%16) ^^^ mulN (a/16) (x/16))
theorem traceNormal : ∀ x : Fin 256, (HM 6).testBit x.val = (char 126 x.val == 0 && char 134 x.val == 1) := by decide +kernel
theorem sameSlices : OM[6]! = OM[14]! ∧ HM 6 = HM 14 := by decide +kernel
def dirs : List Nat := (List.range 16).map (fun b => 1+16*b) ++ [16]
def noHoleLine (t : Nat) : Bool := dirs.all (fun d => (List.range 16).all (fun b => mask (line2 d b) &&& HM t != mask (line2 d b)))
theorem noHole : noHoleLine 6 = true ∧ noHoleLine 14 = true := by decide +kernel
theorem axes : 2 ∈ RM[0]! ∧ 1 ∈ RM[1]! ∧ D[0]! = 1 ∧ D[1]! = 16 := by decide +kernel
#print axioms fieldAdd
#print axioms fieldMul
#print axioms fieldDistrib
#print axioms fieldInv
#print axioms orbitCheck
#print axioms repsCheck
#print axioms sliceCheck
#print axioms counts
#print axioms traceNormal
#print axioms sameSlices
#print axioms noHole
#print axioms axes
end SingletonTwoSlices83
