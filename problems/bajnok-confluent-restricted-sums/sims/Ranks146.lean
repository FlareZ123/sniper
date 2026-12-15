import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Ranks146

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose (k : Nat) : List Nat → List (List Nat)
  | [] => if k=0 then [[]] else []
  | x::xs => if k=0 then [[]] else (choose (k-1) xs).map (x::·) ++ choose k xs

def insertions (x : Nat) : List Nat → List (List Nat × Int)
  | [] => [([x],1)]
  | y::ys => (x::y::ys,1) :: (insertions x ys).map (fun (zs,s) => (y::zs,-s))

def perms : List Nat → List (List Nat × Int)
  | [] => [([],1)]
  | x::xs => (perms xs).flatMap (fun (ys,s) =>
      (insertions x ys).map (fun (zs,t) => (zs,s*t)))

def multinomial (r : Nat) (ds : List Int) : Int :=
  if ds.all (fun a => a >= 0) && ds.sum == (r : Int) then
    Int.ofNat (fact r / (ds.map (fun x => fact x.toNat)).prod)
  else 0

-- Coefficient of the ascending target monomial in the alternant times T^r.
def path (r : Nat) (s t : List Nat) : Int :=
  ((perms s).map (fun (xs,sgn) =>
    sgn * multinomial r (List.zipWith (fun (y x : Nat) => Int.ofNat y-Int.ofNat x) t xs))).sum

def P (m h j : Nat) (t : List Nat) : Int :=
  let d := h*(m-h)
  let s := List.range h
  ((choose h (List.range m)).map (fun u =>
    if u.contains (m-1) && !(u.contains (m-j)) then
      let i := u.sum-s.sum
      let v := (u.filter (fun x => x < m-j)) ++ [m-j] ++ (u.filter (fun x => m-j < x && x < m-1))
      let cnt := (v.filter (fun x => x > m-j)).length
      let sign : Int := if cnt%2=0 then 1 else -1
      path i s u * sign * path (d-i) v t
    else 0)).sum

def Q (m h j : Nat) (t : List Nat) : Int := path (h*(m-h)+1-j) (List.range h) t

def values (m h j : Nat) (ss : List (List Nat)) : List (Int × Int) :=
  ss.map (fun t => (P m h j t, Q m h j t))

def det (a b : Int × Int) : Int := a.1*b.2-a.2*b.1

def minorGcd (xs : List (Int × Int)) : Nat :=
  (xs.flatMap (fun a => xs.map (fun b => (det a b).natAbs))).foldl Nat.gcd 0

theorem rank736 : minorGcd (values 7 3 6 [[0,4,6],[1,3,6]]) = 26754 := by decide

theorem rank838 : minorGcd (values 8 3 8 [[0,4,7],[0,5,6],[1,3,7]]) = 3264 := by decide

theorem rank938 : minorGcd (values 9 3 8 [[0,6,8],[1,5,8],[1,6,7],[2,4,8],[3,5,6]]) = 191862 := by decide

theorem rank846 : minorGcd (values 8 4 6 [[0,4,6,7],[1,3,6,7],[1,4,5,7]]) = 565488 := by decide

theorem rank848 : minorGcd (values 8 4 8 [[0,2,6,7],[0,3,5,7],[0,4,5,6],[1,2,5,7]]) = 14688 := by decide

-- Explicit prime factors of the witness gcds; only 17 exceeds its threshold.
theorem factors : 26754 = 2*3*7^3*13 ∧ 3264 = 2^6*3*17 ∧
  191862 = 2*3^3*11*17*19 ∧ 565488 = 2^4*3^3*7*11*17 ∧
  14688 = 2^5*3^3*17 := by decide

end Ranks146

#print axioms Ranks146.rank736
#print axioms Ranks146.rank838
#print axioms Ranks146.rank938
#print axioms Ranks146.rank846
#print axioms Ranks146.rank848

#print axioms Ranks146.factors
