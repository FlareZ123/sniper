import Std

set_option maxHeartbeats 0
set_option exponentiation.threshold 2000
set_option maxRecDepth 100000

namespace CPDBGrowth147

-- Gaussian integer numerator A_n=25^n P_n((7+24i)/25).
def ZI := Int × Int

def zmul (a b : ZI) : ZI := (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1)
def zsub (a b : ZI) : ZI := (a.1-b.1,a.2-b.2)
def zscale (k : Int) (a : ZI) : ZI := (k*a.1,k*a.2)

def next (prev : List ZI) : ZI :=
  ([2,3,6,7,8,11,12] : List Nat).foldl (fun v l =>
    zsub v (zscale (2*25^l) (prev[l-1]?.getD (0,0))))
    (zmul (7,24) (prev.headD (0,0)))

def hist : Nat → List ZI
  | 0 => [(1,0)]
  | n+1 => let old := hist n; (next old :: old).take 12

def numerator (n : Nat) : ZI := (hist n).headD (0,0)

def normSq (a : ZI) : Nat := (a.1*a.1+a.2*a.2).toNat

theorem unit_phase : (7:Nat)^2+24^2=25^2 := by decide

theorem lower_block_500 : 4^500 * normSq (numerator 500) > 107^1000 := by decide

-- Final exact rational inequality conditional on the finite suffix census.
theorem upper_rate_2209 :
  121*1209*(2209:Nat)^8 > (68448*1209+336*100)*1000^8 := by decide

-- Independent kernel-checked Toeplitz witness heights for the new orders.
def polynomials (lengths : List Nat) : Nat → List (List Int)
  | 0 => [[1]]
  | n+1 =>
    let prev := polynomials lengths n
    let p := (List.range (n+2)).map (fun k =>
      (if k == 0 then 0 else (prev.headD [])[k-1]?.getD 0) -
      (lengths.filter (fun l => l <= n+1)).foldl (fun s l =>
        s + 2 * ((prev[l-1]?.getD [])[k]?.getD 0)) 0)
    p :: prev

def height (lengths : List Nat) (n : Nat) : Nat :=
  ((polynomials lengths n).headD []).foldl (fun m a => max m a.natAbs) 0

theorem new_witness_heights :
  height [2,3,6,7] 13 = 4440 ∧
  height [2,3,6,7,11] 14 = 8168 ∧
  height [2,3,6,7,11] 15 = 18210 ∧
  height [2,3,6,7,11] 16 = 36300 ∧
  height [2,3,6,7,11] 17 = 66542 ∧
  height [2,3,7,8,11,12] 18 = 156580 ∧
  height [2,3,7,8,11,12] 19 = 333156 := by decide

#print axioms unit_phase
#print axioms lower_block_500
#print axioms upper_rate_2209
#print axioms new_witness_heights

end CPDBGrowth147
