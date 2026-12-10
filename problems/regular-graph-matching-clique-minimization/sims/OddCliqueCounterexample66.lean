import Std

namespace OddCliqueCounterexample66

def missing (u v : Nat) : Bool :=
  let a := min u v
  let b := max u v
  (a == 0 && (b == 1 || b == 2)) || (a == 3 && b == 4) || (a == 5 && b == 6)

def lobe (u v : Nat) : Bool := u != v && !missing u v
def clique (u v : Nat) : Bool := u != v

def graph (u v : Nat) : Bool :=
  if u == 0 then v != 0 && (v-1)%7 == 0
  else if v == 0 then (u-1)%7 == 0
  else (u-1)/7 == (v-1)/7 && lobe ((u-1)%7) ((v-1)%7)

-- Monomer weight 10, dimer weight 130; this is 10^n Z(13/10).
def weighted : Nat → (Nat → Nat → Bool) → List Nat → Nat
  | 0, _, vs => if vs.isEmpty then 1 else 0
  | _+1, _, [] => 1
  | f+1, adj, v::vs =>
    10 * weighted f adj vs +
      (vs.filter (adj v)).foldl (fun s u => s + 130 * weighted f adj (vs.filter (· != u))) 0

def A : Nat := weighted 7 lobe (List.range 7)
def B : Nat := weighted 6 lobe ((List.range 7).drop 1)
def K : Nat := weighted 6 clique (List.range 6)
def G : Nat := 10*A^5 + 5*130*B*A^4

theorem regular : (List.range 36).all (fun v => ((List.range 36).filter (graph v)).length == 5) = true := by decide
theorem symmetric : (List.range 36).all (fun v => (List.range 36).all (fun u => graph u v == graph v u)) = true := by decide
theorem loopless : (List.range 36).all (fun v => !graph v v) = true := by decide
theorem lobe_value : A = 2688260000 := by decide
theorem deleted_lobe_value : B = 97330000 := by decide
theorem clique_value : K = 129505000 := by decide
theorem strict_comparison : G < K^6 := by
  unfold G
  rw [lobe_value, deleted_lobe_value, clique_value]
  decide
theorem below_necklace_threshold : 9*13^3 < 1000 + 300*13 + 90*13^2 := by decide

#print axioms regular
#print axioms symmetric
#print axioms loopless
#print axioms lobe_value
#print axioms deleted_lobe_value
#print axioms clique_value
#print axioms strict_comparison
#print axioms below_necklace_threshold
end OddCliqueCounterexample66
