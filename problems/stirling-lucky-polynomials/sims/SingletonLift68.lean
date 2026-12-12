import Std

namespace SingletonLift68

def step (q x : Nat) : Nat := q + x - 1

def walk (q : Nat) : List Nat → Nat
  | [] => q
  | x :: xs => walk (step q x) xs

def filled (q : Nat) : List Nat → Prop
  | [] => True
  | x :: xs => 1 ≤ q + x ∧ filled (step q x) xs

def raised (x : Nat) : Nat := if x = 1 then 2 else x

def oneCount : List Nat → Nat
  | [] => 0
  | x :: xs => (if x = 1 then 1 else 0) + oneCount xs

theorem raised_step (q k x : Nat) (h : 1 ≤ q+x) :
    step (q+k) (raised x) = step q x + k + (if x=1 then 1 else 0) := by
  by_cases hx : x=1 <;> simp [raised, hx, step] <;> omega

theorem raised_walk (xs : List Nat) (q k : Nat) (h : filled q xs) :
    walk (q+k) (xs.map raised) = walk q xs + k + oneCount xs := by
  induction xs generalizing q k with
  | nil => simp [walk, oneCount]
  | cons x xs ih =>
    simp only [filled] at h
    simp only [List.map_cons, walk, oneCount]
    rw [raised_step q k x h.1, Nat.add_assoc]
    rw [ih (step q x) (k + (if x=1 then 1 else 0)) h.2]
    omega

theorem raised_filled (xs : List Nat) (q k : Nat) (h : filled q xs) :
    filled (q+k) (xs.map raised) := by
  induction xs generalizing q k with
  | nil => simp [filled]
  | cons x xs ih =>
    simp only [filled] at h
    simp only [List.map_cons, filled]
    constructor
    · by_cases hx : x=1 <;> simp [raised,hx] <;> omega
    · rw [raised_step q k x h.1, Nat.add_assoc]
      exact ih (step q x) _ h.2

theorem occupied_total (xs : List Nat) (q : Nat) (h : filled q xs) :
    q+xs.sum=xs.length+walk q xs := by
  induction xs generalizing q with
  | nil => simp [walk]
  | cons x xs ih =>
    simp only [filled] at h
    simp only [List.sum_cons, List.length_cons, walk]
    have he := ih (step q x) h.2
    simp only [step] at he ⊢
    omega

theorem lift_carry (xs : List Nat) (h : filled 0 xs) :
    walk 0 (xs.map raised)=walk 0 xs+oneCount xs := by
  simpa using raised_walk xs 0 0 h

theorem lift_occupancy (xs : List Nat) (h : filled 0 xs) :
    (xs.map raised).sum-walk 0 (xs.map raised)=xs.sum-walk 0 xs := by
  have h1 := occupied_total xs 0 h
  have hf : filled 0 (xs.map raised) := by simpa using raised_filled xs 0 0 h
  have h2 := occupied_total (xs.map raised) 0 hf
  simp only [Nat.zero_add,List.length_map] at h1 h2
  omega

theorem every_prefix_move_external (r ext intr : Nat)
    (h : ext+intr=r) (hc : ext=r) : intr=0 := by omega

theorem prefix_open_carry (q : Nat) : step q 2=step q 1+1 := by
  simp [step]

theorem prefix_exception (q : Nat) : (1 < step q 2) ↔ (0 < step q 1) := by
  simp [step]

theorem pure_spine_index (p e t B : Nat) (h : p+e=2*t)
    (he : 2*B+1<=e) : t+B+1-e <= (p+1)/2 := by omega

#print axioms raised_step
#print axioms raised_walk
#print axioms raised_filled
#print axioms occupied_total
#print axioms lift_carry
#print axioms lift_occupancy
#print axioms every_prefix_move_external
#print axioms prefix_open_carry
#print axioms prefix_exception
#print axioms pure_spine_index
end SingletonLift68
