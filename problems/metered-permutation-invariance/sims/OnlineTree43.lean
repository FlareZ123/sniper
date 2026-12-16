import Std

/-- The arithmetic retention fact: a park at step k belongs to the queue at step n
    precisely at a late index k-(n-t), if n-t <= k < n. -/
theorem late_index (n t k : Nat) (h : t < n) (hk : k < n) (hl : n-t <= k) :
    k+t >= n ∧ k-(n-t) < t ∧ n-t+(k-(n-t))=k := by omega

theorem dense_released_below_threshold (n t j : Nat) (h : n-t <= t) :
    j < t+j-(n-t)+1 := by omega

theorem dense_last_high_retained (n t : Nat) (h : n-t <= t) (ht : 0<t) (hn : t<n) :
    n-1 <= (t-1)+t := by omega

theorem sparse_interval_fits (n t i : Nat) (h : 2*t<n) (hi : i<t) :
    i+t+1 <= n-t+i ∧ n-t+i < n := by omega

/-- Full meter-two queues on four reversed sites. -/
def queues4 : List (Nat × Nat) := (List.range 4).flatMap fun a =>
  ((List.range 4).filter (· != a)).map fun b => (a,b)

def parks4 (q : Nat × Nat) (p : Nat) : Option Nat :=
  ((List.range 4).reverse.find? fun x => x <= p && x != q.1 && x != q.2)

def viable4 (h phase : Nat) (q : Nat × Nat) : Bool :=
  match h with
  | 0 => true
  | h+1 =>
    let good := (List.range 4).filter fun p =>
      match parks4 q p with
      | none => false
      | some x => viable4 h ((phase+1)%4) (q.2,x)
    good.length >= 4-phase

/-- Exact literal-letter tree embedding recurrence gives no possible target. -/
theorem no_adjacent4_at_six : queues4.all (fun q => !(viable4 6 0 q)) = true := by decide

theorem adjacent4_at_five : queues4.filter (viable4 5 0) = [(1,2),(3,2)] := by decide

#print axioms late_index
#print axioms dense_released_below_threshold
#print axioms dense_last_high_retained
#print axioms sparse_interval_fits
#print axioms no_adjacent4_at_six
#print axioms adjacent4_at_five
