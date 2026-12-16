import Std

namespace ExactTwelve

set_option maxRecDepth 20000
set_option maxHeartbeats 0

/-- Integer binomial coefficient, including zero when k>n. -/
def ch (n k : Nat) : Nat :=
  ((List.range k).foldl (fun a i => a * (n-i)) 1) /
    ((List.range k).foldl (fun a i => a * (i+1)) 1)

/-- The factorial-scaled coefficients of exp(84z)(1-z)^42. -/
def lower : List Int :=
  (List.range' 1 11).foldl
    (fun a n => a ++ [((42+n : Nat) : Int) * a[n]! - 84*(n:Int)*a[n-1]!]) [1,42]

theorem lower_positive : lower.all (fun a => decide (a > 0)) = true := by decide

/-- Clear all denominators in the exact high-layer bound at k=11. -/
def hd : Nat := (List.range' 7 5).foldl (fun a d => a * ch (2*d) (2*d-12)) 1

def pack (m : Nat) : Bool :=
  if m < 44 then true else
  let C := ch m 11
  let H := hd
  let S := (List.range' 7 5).foldl
    (fun a d => a + (H / ch (2*d) (2*d-12)) * 4^d * ch m (2*d-12) * ch (m-2*d) (11-d)) 0
  decide (m*H*C ≤ 44*H*C + m*S + m*H*(ch 52 11)^2)

/-- 12! times the order-two Krawtchouk coefficient, by the differential recurrence. -/
def parityCoeff (m b : Nat) : Int :=
  let t := (m:Int)-2*(b:Int)
  ((List.range' 1 11).foldl (fun (u,v) k => (v,t*v-(k:Int)*((m:Int)-(k:Int)+1)*u)) (1,t)).2

def parity (m : Nat) : Bool :=
  ch m 12 % 2 == 1 || (List.range (m/2+1)).any (fun b => parityCoeff m b == 0)

/-- Remove all prime factors at most twelve; 12 iterations suffice below 1767. -/
def rough (m : Nat) : Nat :=
  ([2,3,5,7,11] : List Nat).foldl (fun a p =>
    (List.range 12).foldl (fun b _ => if b%p==0 then b/p else b) a) m

def smoothGate (m : Nat) : Bool :=
  let h := rough m
  h == 1 || (decide (m/h > 6) && (List.range' 1 11).all (fun j => rough (m-j) == 1))

def sizes : List Nat := [24,28,30,44,45,49,60,63,77,108,110,125,126,140,175,189,220,252,270,300,350,396,462]

theorem packing_468 : pack 468 = false := by decide

theorem size_sieve : ((List.range' 24 444).filter (fun m => smoothGate m && parity m)) = sizes := by native_decide

/-- The paper proves monotonicity of the normalized high-layer bound, so
    `m < 468` follows analytically from `packing_468`. -/
theorem allowed_size (m : Nat) (lo : 24 ≤ m) (hi : m < 468)
    (h2 : parity m = true) (hs : smoothGate m = true) : m ∈ sizes := by
  have hm : m ∈ List.range' 24 444 := by
    apply List.mem_range'.2
    exact ⟨m-24, by omega, by omega⟩
  have hf : m ∈ (List.range' 24 444).filter (fun m => smoothGate m && parity m) := by
    exact List.mem_filter.mpr ⟨hm, by simp [h2,hs]⟩
  simpa only [size_sieve] using hf

#print axioms lower_positive
#print axioms packing_468
#print axioms size_sieve
#print axioms allowed_size
end ExactTwelve
