import Std

/- Exact scalar checks for the degree-seven regular local theorem.
   Graph, electrical and quotient-tree completeness arguments are in the manuscripts.
   All denominators are cleared; no native_decide. -/
namespace NBSeven47
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem hub : (7133687 : Int)+35*1210499=6*8250192 := by decide
-- A(s,k) multiplied by 57751344.
def A (s k : Int) : Int := (7133687+8250192)*s+7*1210499*(k-2)-57751344

theorem cap : A 9 1*179352=224317*57751344 := by decide
theorem capGap : (224317 : Int)*7*1255464-2*179352*1255464=1211515*179352*7 := by decide
theorem smallAllRoot : (1271 : Int)*57751344*10000 <= (10000*A 8 2-8*57751344)*1128 := by decide
theorem smallNine : (719 : Int)*57751344*10000 <= (10000*A 9 5-9*57751344)*448 := by decide

theorem tail (s k : Int) (hs : 3 <= s) (hk : 0 <= k)
    (h : (48 <= s ∧ 1 <= k) ∨ 12 <= k ∨ 49 <= s) :
    0 <= 372818666*s+1500271875*k-18011309750 := by omega

def cutDen (z x y : Int) : Int :=
  let a := 6-x
  let b := y
  let h := 7+z-2-2*x
  48*h-7*a*a-7*b*b-2*a*b

def cutNum (z x y : Int) : Int :=
  let a := 6-x
  let b := y
  let h := 7+z-2-2*x
  12*h-(a+b)*(a+b)

def cutBound (z : Nat) : Int × Int :=
  match z with
  | 2 => (7,13)
  | 3 => (3,8)
  | 4 => (35,113)
  | 5 => (3,11)
  | 6 => (35,137)
  | _ => (1,4)

def cutCheck : Bool :=
  (List.range 7).all fun z =>
    if z < 2 then true else
    (List.range z).all fun x =>
      (List.range (z-x)).all fun y =>
        let (p,q) := cutBound z
        decide (0 < cutDen z x y ∧ p*cutDen z x y <= q*cutNum z x y)

theorem contractedCutCertificate : cutCheck = true := by decide

-- All local weights scaled by 27147120.
def reserveStep (a : Nat) (z : Nat) (left : Nat) : Nat × Int :=
  let q := min left ((z-1)*a)
  let w : Int := match z with
    | 2 => 3915450
    | 3 => 1696695
    | 4 => 810810
    | 5 => 308490
    | _ => 0
  (left-q, (q : Int)*w)

def localCheck (t j a b c d : Nat) : Bool := Id.run do
  let r := a+b+c+d
  let u := 2*a+3*b+4*c+5*d
  if r == 0 || r > 10 || (t+j)%2 != u%2 then return true
  let lo0 : Int := max (max 2 ((t : Int)*(8-(t : Int))-(j : Int))) (r : Int)
  let lo1 := if r == 1 then max lo0 (u : Int) else lo0
  let lo2 := lo1 + (((u : Int)-lo1)%2)
  let lo : Int := if t == 1 then 7-(j : Int) else lo2
  if t == 1 && (lo < (r : Int) || (u : Int)-lo < 2*((r : Int)-1)) then return true
  if lo > min (u : Int) (7*(t : Int)-(j : Int)-2*((t : Int)-1)) then return true
  let left := (lo-(r : Int)).toNat
  let (l1,v1) := reserveStep d 5 left
  let (l2,v2) := reserveStep c 4 l1
  let (l3,v3) := reserveStep b 3 l2
  let (l4,v4) := reserveStep a 2 l3
  return decide (l4=0 ∧ 9049040*(a : Int)+5170880*(b : Int)+2262260*(c : Int)+1551264*(d : Int)-v1-v2-v3-v4 <= 2262260*(t : Int)+4524520*(j : Int)+10858848*((r : Int)-2))

def localCheckT (t : Nat) : Bool :=
 (List.range 5).all fun j =>
 (List.range 11).all fun a =>
 (List.range (11-a)).all fun b =>
 (List.range (11-a-b)).all fun c =>
 (List.range (11-a-b-c)).all fun d => localCheck t j a b c d

theorem localCertificate1 : localCheckT 1 = true := by decide
theorem localCertificate2 : localCheckT 2 = true := by decide
theorem localCertificate3 : localCheckT 3 = true := by decide
theorem localCertificate4 : localCheckT 4 = true := by decide
theorem localCertificate5 : localCheckT 5 = true := by decide
theorem localCertificate6 : localCheckT 6 = true := by decide
theorem localCertificate7 : localCheckT 7 = true := by decide
theorem localCertificate8 : localCheckT 8 = true := by decide

theorem localTail (t j r : Int) (ht : 1 <= t) (hj : 0 <= j) (hr : 1 <= r)
    (h : 9 <= t ∨ 5 <= j ∨ 11 <= r) :
    0 <= 5*t+10*j+4*r-48 := by omega

#print axioms hub
#print axioms cap
#print axioms capGap
#print axioms smallAllRoot
#print axioms smallNine
#print axioms tail
#print axioms contractedCutCertificate
#print axioms localCertificate1
#print axioms localCertificate2
#print axioms localCertificate3
#print axioms localCertificate4
#print axioms localCertificate5
#print axioms localCertificate6
#print axioms localCertificate7
#print axioms localCertificate8
#print axioms localTail
end NBSeven47
