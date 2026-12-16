import Std.Tactic

/- Arithmetic only, using the analytic horizontal-component equality theorem
   and the bonus-pair neighborhood argument in the accompanying note. -/
namespace CapThirteenCycleEquality65

theorem saturated_size (n m M B D : Int)
    (hn : n=3*m+1) (bound : 8*M+B+D<=8*(m+1))
    (hb : B>=0) (hd : D>=0) (col : 3*M>=n) :
    M=m+1 ∧ B=0 ∧ D=0 := by omega

theorem pair_small_neighborhood (n m u A : Int)
    (hn : n=3*m+1) (hu : u<=6) (col : 3*A>=n-u) :
    A+2>=m+1 := by omega

theorem bonus_residual_equality (n m u A : Int)
    (hn : n=3*m+1) (hu : u<=7) (col : 3*A>=n-u)
    (noLargeBonus : A+2<=m) : u=7 ∧ 3*A=n-u := by omega

theorem incompatible_triangle_layer (n m t : Int)
    (hn : n=3*m+1) (bothLayers : n=6*t) : False := by omega

theorem isolated_vertex_extension (n m u A : Int)
    (hn : n=3*m+1) (hu : u<=9) (col : 3*A>=n-u) :
    A+3>=m+1 := by omega

theorem ten_line_56_saturated (M B D : Int)
    (bound : 8*M+B+D<=128) (hb : B>=0) (hd : D>=0)
    (col : 3*M>=46) : M=16 ∧ B=0 ∧ D=0 := by omega

#print axioms saturated_size
#print axioms pair_small_neighborhood
#print axioms bonus_residual_equality
#print axioms incompatible_triangle_layer
#print axioms isolated_vertex_extension
#print axioms ten_line_56_saturated
end CapThirteenCycleEquality65
