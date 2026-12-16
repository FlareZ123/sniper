import Std

set_option warningAsError true
set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace Leak93

-- A squarefree monomial is represented by its subset of {0,...,7}.
def edgeCoeff (m : Nat) (e : Nat × Nat) : Int :=
  match m.testBit e.1, m.testBit e.2 with
  | true, false => 1
  | false, true => -1
  | _, _ => 0

def coeff (m : Nat) (es : List (Nat × Nat)) : Int :=
  (es.map (edgeCoeff m)).prod

def lhs : List (Nat × Nat) := [(0,1),(2,4),(3,5),(6,7)]
def rhs : List (Int × List (Nat × Nat)) :=
  [(-1,[(0,3),(1,7),(2,4),(5,6)]),
   (1,[(0,2),(1,4),(3,6),(5,7)]),
   (-1,[(0,2),(1,5),(3,6),(4,7)]),
   (1,[(0,4),(1,7),(2,5),(3,6)]),
   (-1,[(0,7),(1,6),(2,4),(3,5)])]

def forbidden : List (Nat × Nat) :=
  [(0,1),(1,2),(2,3),(3,4),(4,5),(0,5),(0,6),(2,6),(4,6)]

def goodPerfect (es : List (Nat × Nat)) : Bool :=
  let vs := es.flatMap fun e => [e.1,e.2]
  es.length == 4 && (List.range 8).all (fun v => vs.count v == 1) &&
  es.all (fun e => e.1 < e.2 && !forbidden.contains e)

theorem five_term_coefficients : ∀ m : Fin 256,
    coeff m.val lhs = (rhs.map fun p => p.1 * coeff m.val p.2).sum := by
  decide

theorem good_terms : rhs.all (fun p => goodPerfect p.2) = true := by
  decide

theorem regular_count (K d Q r : Nat) (hK : K = Q+3)
    (hr : 2*d = K+1+r) (h : 3*d < 2*K) : 3*r < Q := by
  omega

theorem biclique_count (K d t r a b : Nat) (hr : 2*d = K+1+r)
    (ht : t ≤ r) (hs : a+b+t = K+1) (ha : a ≤ d) (hb : b ≤ d) :
    2*K+2 ≤ a+b+2*d ∧ 2*K+2 ≤ a+3*d ∧ 2*K+2 ≤ b+3*d := by
  omega

#print axioms five_term_coefficients
#print axioms good_terms
#print axioms regular_count
#print axioms biclique_count
end Leak93
