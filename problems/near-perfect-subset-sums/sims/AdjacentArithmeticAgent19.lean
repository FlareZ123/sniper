import Std

namespace AdjacentArithmeticAgent19

-- A normalized C5 count profile has its two largest coordinates at 0 and 1.
def profiles : List (List Nat) :=
  (List.range 16).flatMap fun a =>
    (List.range (16-a)).flatMap fun b =>
      (List.range (16-a-b)).flatMap fun c =>
        (List.range (16-a-b-c)).filterMap fun d =>
          let e := 15-a-b-c-d
          if a >= b && b >= c && b >= d && b >= e then some [a,b,c,d,e] else none

-- Every normalized 5-tuple of total 15 occurs in the enumeration.
theorem profiles_complete (a b c d e : Nat) (hs : a+b+c+d+e=15)
    (hab : b <= a) (hbc : c <= b) (hbd : d <= b) (hbe : e <= b) :
    [a,b,c,d,e] ∈ profiles := by
  unfold profiles
  apply List.mem_flatMap.mpr
  refine ⟨a, List.mem_range.mpr (by omega), ?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨b, List.mem_range.mpr (by omega), ?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨c, List.mem_range.mpr (by omega), ?_⟩
  apply List.mem_filterMap.mpr
  refine ⟨d, List.mem_range.mpr (by omega), ?_⟩
  have he : 15-a-b-c-d=e := by omega
  simp [he, hab, hbc, hbd, hbe]

def mulLinear (p a : Nat) (cs : List Nat) : List Nat :=
  List.zipWith (fun x y => (x+a*y)%p) cs (0::cs)

def coeff (p w : Nat) (n : List Nat) : Nat :=
  let roots := (n.zipIdx).flatMap (fun (c,i) => List.replicate c (w^i%p))
  (roots.foldl (fun cs a => mulLinear p a cs) [1,0,0,0,0,0,0,0])[7]!

def possible (n : List Nat) : Bool :=
  coeff 11 3 n == 0 && coeff 11 9 n == 0 && coeff 31 2 n == 0 && coeff 31 4 n == 0

example : (3^5:Nat)%11 = 1 ∧ 3%11 ≠ 1 ∧ 9^5%11 = 1 ∧ 9%11 ≠ 1 ∧
          (2^5:Nat)%31 = 1 ∧ 2%31 ≠ 1 ∧ 4^5%31 = 1 ∧ 4%31 ≠ 1 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c5_profile_filter : profiles.filter possible = [[3,3,3,3,3]] := by decide

-- An explicit finite-list membership consequence of the exact census.
theorem c5_profile (n : List Nat) (h : n ∈ profiles) (hc : possible n = true) : n = [3,3,3,3,3] := by
  have hm : n ∈ profiles.filter possible := List.mem_filter.mpr ⟨h,hc⟩
  rw [c5_profile_filter] at hm
  simpa using hm

def choose (n k : Nat) : Nat :=
  (List.range k).foldl (fun a i => a*(n-i)/(i+1)) 1

def alternating (n top r step k p : Nat) : Int :=
  ((List.range (top+1)).foldl (fun a l =>
    a + (-1 : Int)^l * (Int.ofNat (choose n l)) * (Int.ofNat (r-step*l))^(k-1)) 0) % (Int.ofNat p)

example : (List.range 3).all (fun i => alternating 3 1 7 5 (i+1) 13 != 0) = true := by decide
example : (List.range 2).all (fun i => alternating 2 2 7 1 (i+3) 13 != 0) = true := by decide
example : (List.range 21).all (fun i => alternating 21 10 31 3 (i+1) 43 != 0) = true := by decide
example : (List.range 20).all (fun i => alternating 20 20 31 1 (i+21) 43 != 0) = true := by decide

example : choose 15 7 % 13 = 0 ∧ choose 15 7 % (13*13) ≠ 0 ∧ choose 15 7 % 5 = 0 := by decide
example : choose 63 31 % 43 = 0 ∧ choose 63 31 % (43*43) ≠ 0 ∧ choose 63 31 % 3 = 0 := by decide

-- Cross-multiplied analytic-cutoff constants; the cited analytic estimates
-- themselves are not formalized in this file.
example : (3:Nat)^2 * 16 > 2 * 4^2 * 4 := by decide
example : (120: Int)-1087+726 < -240 := by decide
example : 32 * 20 < 1024 := by decide
example : 5 * (400000-9) > 4*400000 := by decide

#print axioms profiles_complete
#print axioms c5_profile_filter
#print axioms c5_profile
end AdjacentArithmeticAgent19
