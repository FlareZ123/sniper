import Std
namespace Q12A20Low

def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range (min k (n-k))).foldl (fun c i => c*(n-i)/(i+1)) 1

def strip (q x fuel : Nat) : Nat :=
  match fuel with
  | 0 => x
  | f+1 => let g:=Nat.gcd q x; if g==1 then x else strip q (x/g) f

def fullPass (m : Nat) : Bool :=
  let N:=choose m 3
  let q:=m/4
  let t:=m%4
  (t+1)*N <= 4*(N/strip q N N.log2)*choose m t

def fifthPass (m : Nat) : Bool :=
  let N:=choose m 3
  let w:=5
  let K:=(choose m w+N-1)/N
  let b:=K*w/m
  let u:=K*w%m
  K*(w*w-m)<=4*m && (m>=12 || K<=2) &&
    m*b*(b-1)+2*b*u<=K*(K-1)

theorem m8to15 : ((List.range 8).map (·+8)).all (fun m => !(fullPass m && fifthPass m)) = true := by decide +kernel

def subsetsOf (k : Nat) (xs : List Nat) : List (List Nat) :=
  match xs with
  | [] => if k==0 then [[]] else []
  | x::rest => if k==0 then [[]] else
    subsetsOf k rest ++ (subsetsOf (k-1) rest).map (x::·)

def sumProfile (modulus k : Nat) (xs : List Nat) : List Nat :=
  let sums := (subsetsOf k xs).map (fun s => s.sum%modulus)
  (List.range modulus).map (fun y => (sums.filter (·==y)).length)

theorem example2 : sumProfile 6 2 [0,1,2,4] = List.replicate 6 1 := by decide +kernel
theorem example3 : sumProfile 20 3 [0,1,2,4,7,13] = List.replicate 20 1 := by decide +kernel
theorem constants : (18^2>3*18*5+2*5^2) ∧ (18^2<13*5^2) := by decide

#print axioms m8to15
#print axioms example2
#print axioms example3
#print axioms constants
end Q12A20Low
