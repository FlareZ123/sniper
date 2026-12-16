import Std
namespace Q12A20Cutoff

def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range (min k (n-k))).foldl (fun c i => c*(n-i)/(i+1)) 1

def positiveLoop (R n fuel : Nat) (a b : Int) : Bool :=
  match fuel with
  | 0 => true
  | f+1 =>
    let c := ((R+n-1):Nat)*b - (2*R*(n-1):Nat)*a
    c > 0 && positiveLoop R (n+1) f b c

def positive (r R : Nat) : Bool := R>0 && positiveLoop R 2 (r-1) 1 R

def findPos (r lo hi fuel : Nat) : Nat :=
  match fuel with
  | 0 => hi
  | f+1 =>
    if hi <= lo+1 then hi else
    let mid := (lo+hi)/2
    if positive r mid then findPos r lo mid f else findPos r mid hi f

def cutoffTest (r : Nat) : Bool :=
  let R := findPos r 0 (6*r) 16
  let u := r-1
  let M := 71*r
  let N := choose M u
  positive r R &&
    (M >= R*R+3 || 2*N > 5*(choose (R+u-1) u)^2 ||
      2*N*4^(2*u)*1000^(2*R) > 5*37^(2*u)*1071^(2*R))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finiteCutoff : (List.range 499).all (fun i => cutoffTest (i+2)) = true := by native_decide

theorem tailConstants : 4*8^4 > 23*5*3^4 := by decide
theorem expConstants : (17*271829 < 37*5*100000/4) ∧
  (271829^5*12^12*1000^12 < 100000^5*17^12*1071^12) := by decide
theorem phaseLambda : (583-300)^2 > 8*100^2 := by decide

#print axioms finiteCutoff
#print axioms tailConstants
#print axioms expConstants
#print axioms phaseLambda
end Q12A20Cutoff
