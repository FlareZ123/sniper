import Lean

abbrev F5 := Fin 5
abbrev V5 := F5 × F5

def det (u v : V5) : F5 := u.1 * v.2 - u.2 * v.1

def pairDeterminants : List F5 :=
  [ det (1,0) (0,1), det (1,0) (1,1), det (1,0) (1,2),
    det (1,0) (1,3), det (1,0) (1,4), det (0,1) (1,1),
    det (0,1) (1,2), det (0,1) (1,3), det (0,1) (1,4),
    det (1,1) (1,2), det (1,1) (1,3), det (1,1) (1,4),
    det (1,2) (1,3), det (1,2) (1,4), det (1,3) (1,4) ]

def allPairDeterminantsNonzero : Bool :=
  pairDeterminants.all fun d => decide (d ≠ 0)

theorem six_projective_directions_pairwise_independent :
    allPairDeterminantsNonzero = true := by
  decide
