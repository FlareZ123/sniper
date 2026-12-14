import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option warningAsError true
namespace MedialStableCap41
def choose2 (x : Nat) : Nat := x*(x-1)/2
def balance (x q : Nat) : Nat := q*choose2 (x/q)+(x%q)*(x/q)
def gridWeight (s t : Nat) : Nat :=
  ((List.range (2*s-1)).foldl (fun (st : Nat × Nat) d =>
    let c := min st.1 (min (d+1) (2*s-1-d))
    (st.1-c, st.2+d*c)) (t,0)).2
def gridLower (s q : Nat) : Nat :=
  let t := s*s/q
  let r := s*s%q
  ((q-r)*gridWeight s t+r*gridWeight s (t+1)+1)/2
def lhs (m b k : Nat) : Nat :=
  let p := m-b
  let u := m+1-k
  let q := p/b
  let r := p%b
  gridLower u p+(b-r)*balance u q+r*balance u (q+1)
def rhs (m b k : Nat) : Nat := b*choose2 (m+1-k)
theorem maximalANDExcluded : ∀ m b : Fin 31, ∀ k : Fin 2,
    2 ≤ m.val → 1 ≤ b.val → 2*b.val ≤ m.val →
    rhs m.val b.val k.val < lhs m.val b.val k.val := by decide
#print axioms maximalANDExcluded
end MedialStableCap41
