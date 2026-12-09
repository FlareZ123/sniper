import Std

/- Exact integer evaluation of the two-time reliability polynomial for
   three hubs; the supplied coefficients come from the separate subset
   enumeration. The probability/graph interpretation is analytic. -/
namespace MSTHub10
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def A : List Nat := [1,12,63,190,351,384,215,78,18,2,0,0,0]
def B : List Nat := [1,12,63,190,339,336,203,78,18,2,0,0,0]
def J : List (List Nat) := [
  [1,12,63,190,339,336,203,78,18,2],
  [12,126,570,1356,1680,1218,546,144,18],
  [60,540,1908,3096,2790,1500,462,66],
  [160,1104,2568,3040,2040,756,126],
  [204,840,1440,1284,600,120],
  [48,168,228,144,36],
  [4,12,12,4]]

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1,k+1 => choose n k + choose n (k+1)

def sign (k : Nat) : Int := if k%2=0 then 1 else -1

def D : Nat := 74894918740764044779771200
def D2 : Nat := 20456359911700736891590809201792310920000

def margTerms : List (Int × Nat) :=
  (List.range 13).flatMap fun i => (List.range (i+1)).flatMap fun a =>
    let t := 14*(12-i+a)
    let c := 19 * sign a * (choose i a : Int)
    [(c * (B[i]! : Int),19+t),
     (c * ((A[i]! : Int)-(B[i]! : Int)),38+t)]

def jointTerms : List (Int × Nat) :=
  (List.range J.length).flatMap fun i =>
    (List.range (J[i]!.length)).flatMap fun h =>
      (List.range (i+1)).flatMap fun a => (List.range (h+1)).map fun b =>
        (2*19*19*sign (a+b)*(J[i]![h]! : Int)*(choose i a : Int)*(choose h b : Int),
          (19+14*(b+12-i-h))*(38+14*(a+12-i)))

def eval (d : Nat) (ts : List (Int × Nat)) : Int :=
  (ts.map fun (c,k) => c * (d/k : Nat)).foldl (· + ·) 0

theorem denominator_marg : margTerms.all (fun (_,k) => k>0 && D%k==0)=true := by decide
theorem denominator_joint : jointTerms.all (fun (_,k) => k>0 && D2%k==0)=true := by decide

theorem marginal : eval D margTerms * 29867838307429119800 =
  (D : Int) * 14951814413584682681 := by decide

theorem joint : eval D2 jointTerms * 25052560349424550820403900 =
  (D2 : Int) * 6309332451397408083225571 := by decide

theorem ratio :
  (6309332451397408083225571 : Nat) * 29867838307429119800^2 *
  1857812362257163449664457753546770203 =
  25052560349424550820403900 * 14951814413584682681^2 *
  1867037026465744317935350405730658800 := by decide

theorem improves : (1867037026465744317935350405730658800 : Nat) * 13872419 >
  1857812362257163449664457753546770203 * 13938405 := by decide

theorem lower_decimal : (1867037026465744317935350405730658800 : Nat) * 1000000 >
  1857812362257163449664457753546770203 * 1004965 := by decide

#print axioms denominator_marg
#print axioms denominator_joint
#print axioms marginal
#print axioms joint
#print axioms ratio
#print axioms improves
#print axioms lower_decimal
end MSTHub10
