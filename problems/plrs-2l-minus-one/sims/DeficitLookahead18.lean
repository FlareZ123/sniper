import Std

namespace DeficitLookahead18

-- Every factor index in a convolution before s+k is strictly below s.
theorem window_indices (k s a b n : Nat) (ha : k ≤ a) (hb : k ≤ b)
    (hn : n < s+k) (hab : a+b=n) : a<s ∧ b<s := by omega

theorem mandatory_jump (v u qprev q : Int) (hu : 0 ≤ u)
    (h : q-qprev=v-u) : q-qprev ≤ v := by omega

theorem mandatory_predecessor (v prev : Nat) (h : v ≤ 1+2*prev) : v/2 ≤ prev := by omega

-- With j residues each <=w, and a shift strictly smaller than j,
-- a positive multiple of d is impossible when j*(w+1)<=d.
theorem no_small_residue_carry (d j w r t : Nat)
    (hbound : j*(w+1) ≤ d) (hr : r ≤ j*w) (ht : t < j)
    (hdiv : d ∣ r+t) : r=0 ∧ t=0 := by
  have hlt : r+t < d := by
    rw [Nat.mul_succ] at hbound
    omega
  by_cases hz : r+t=0
  · omega
  · have hpos : 0 < r+t := by omega
    have hle := Nat.le_of_dvd hpos hdiv
    omega

-- At n<=h*k, powers of order h or more cannot have a positive shift.
theorem boundary_power (n h k a t : Nat) (ha : h*k ≤ a)
    (hn : n ≤ h*k) (he : a+t=n) : t=0 ∧ a=h*k := by omega

-- Distinct-slot capacity: fixed sums cover at most best of k+1 slots;
-- each additional pair covers at most one.  The census uses this gate.
theorem tail_capacity (E fixed best k : Nat) (hfixed : fixed ≤ E*(E-1))
    (hcover : k+1 ≤ best + (E*(E-1)-fixed)) :
    k+1+fixed ≤ E*(E-1)+best := by omega

-- Exact sorted multiset identities for nonnegative periodic numerators.
def mergeFuel : Nat → List Nat → List Nat → List Nat
  | 0, xs, ys => xs ++ ys
  | _+1, [], ys => ys
  | _+1, xs, [] => xs
  | n+1, x::xs, y::ys =>
      if x <= y then x :: mergeFuel n xs (y::ys)
      else y :: mergeFuel n (x::xs) ys

def mergePairs : List (List Nat) → List (List Nat)
  | [] => []
  | [xs] => [xs]
  | xs::ys::zs => mergeFuel (xs.length + ys.length) xs ys :: mergePairs zs

def mergeRounds : Nat → List (List Nat) → List Nat
  | 0, xs => xs.flatten
  | _+1, [] => []
  | _+1, [xs] => xs
  | n+1, xs => mergeRounds n (mergePairs xs)

def sortSmall (xs : List Nat) : List Nat :=
  mergeRounds xs.length (xs.map (fun x => [x]))

def cert (L p : Nat) (v w : List Nat) : Bool :=
  let vw := v.flatMap (fun i => w.map (i + ·))
  v.all (· < L) && w.all (· < p) &&
  (sortSmall (w ++ vw ++ v.map (p + ·)) ==
    sortSmall (w.map (L + ·) ++ vw.map (1 + ·) ++ v))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass13_L29 : cert 29 84
  [4,5,6,8,9,10,14,18,19,20,22,23,24]
  [4,5,6,11,16,17,18,23,29,30,32,39,41,42,44,51,53,54,60,65,66,67,72,77,78,79] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass13_L169 : cert 169 168
  [12,24,36,48,60,72,84,96,108,120,132,144,156]
  [12,25,38,51,64,77,90,103,116,129,142,155] = true := by decide

#print axioms window_indices
#print axioms mandatory_jump
#print axioms mandatory_predecessor
#print axioms no_small_residue_carry
#print axioms boundary_power
#print axioms tail_capacity
#print axioms mass13_L29
#print axioms mass13_L169
end DeficitLookahead18
