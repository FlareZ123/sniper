import Std

def triples : List (Fin 5 × Fin 5 × Fin 5) :=
  (List.finRange 5).flatMap fun z =>
    (List.finRange 5).flatMap fun r =>
      (List.finRange 5).map fun rho => (z,r,rho)

def admissible (t : Fin 5 × Fin 5 × Fin 5) : Bool :=
  let (z,r,rho) := t
  z != 0 && z != 1 && r != 0 && rho != 0 &&
    (r*r + (1-rho)*z*r - rho*z*z*z == 0)

def goodTriples := triples.filter admissible

theorem exact_invariants : goodTriples =
    [(2,2,4),(2,4,4),(3,3,3),(3,4,2),(4,2,1),(4,3,1)] := by decide

def matrices : List (Fin 5 × Fin 5 × Fin 5) :=
  (List.finRange 5).flatMap fun a =>
    (List.finRange 5).flatMap fun c =>
      (List.finRange 5).map fun d => (a,c,d)

def matrixGood (t : Fin 5 × Fin 5 × Fin 5) : Bool :=
  let (a,c,d) := t
  let h := a*a*a + 1 - c*c*c - d*d*d
  let u := a-c*d*d
  let v := a*a-c*c*d
  a != 0 && c != 0 && d != 0 && a*d != c && u != 0 && v != 0 &&
    h*u*v == u*u*u+v*v*v

theorem exact_base_matrices : matrices.filter matrixGood =
  [(2,1,2),(2,2,3),(3,1,3),(3,4,1),(4,3,1),(4,4,2)] := by decide

theorem exact_rank_counts : ((goodTriples.filter fun t => t.2.2 == 4).length,
    (goodTriples.filter fun t => t.2.2 == 1).length,
    (goodTriples.filter fun t => t.2.2 != 4 && t.2.2 != 1).length) = (2,2,2) := by decide
#print axioms exact_invariants
#print axioms exact_base_matrices
#print axioms exact_rank_counts
