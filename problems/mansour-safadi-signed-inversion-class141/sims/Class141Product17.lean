import Std
namespace Class141Product17

-- The strict descending list contains the unbarred absolute values.
-- At each step there are n-u admissible slots, then one fewer free slot.
def ways (n : Nat) : List Nat → Nat
  | [] => 1
  | u::us => (n-u) * ways (n-1) us

-- Sum over every single-deletion sublist. For descending distinct inputs,
-- these are precisely the subsets obtained by deleting one value.
def deletes : List Nat → List (List Nat)
  | [] => []
  | u::us => us :: (deletes us).map (fun v => u::v)

def delSum (n : Nat) (s : List Nat) : Nat :=
  ((deletes s).map (ways n)).sum

theorem sum_mul_map (a : Nat) (xs : List Nat) : (xs.map (fun x => a*x)).sum = a*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih,Nat.mul_add]

theorem del_cons (n u : Nat) (us : List Nat) :
    delSum n (u::us) = ways n us + (n-u)*delSum (n-1) us := by
  simp only [delSum,deletes,List.map_cons,List.sum_cons,List.map_map,Function.comp_def,ways]
  congr 1
  have h := sum_mul_map (n-u) ((deletes us).map (ways (n-1)))
  simpa only [List.map_map,Function.comp_def] using h

-- All-length exact recurrence for the product formula. Subtractions are
-- natural subtraction; the strict order and bound ensure intended factors.
theorem ways_recurrence (s : List Nat) (n : Nat)
    (h : List.Pairwise (fun a b : Nat => b < a) s)
    (hb : ∀ a ∈ s, a ≤ n) :
    ways (n+1) s = ways n s + delSum n s := by
  induction s generalizing n with
  | nil => simp [ways,delSum,deletes]
  | cons u us ih =>
    have hu := hb u (by simp)
    have htail := List.pairwise_cons.mp h
    cases n with
    | zero =>
      have he : u=0 := by omega
      have hz : us=[] := by
        cases us with
        | nil => rfl
        | cons a t =>
          have hh := htail.1 a (by simp)
          omega
      simp [he,hz,ways,delSum,deletes]
    | succ n =>
      have ht : ∀ a ∈ us, a ≤ n := by
        intro a ha
        have hh := htail.1 a ha
        omega
      have hr := ih n htail.2 ht
      rw [del_cons]
      simp only [ways,Nat.add_sub_cancel] 
      have eq : n+1+1-u = (n+1-u)+1 := by omega
      rw [eq,Nat.add_mul,Nat.one_mul,hr,Nat.mul_add]
      omega

#print axioms ways_recurrence
#print axioms del_cons
end Class141Product17
