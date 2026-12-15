import Std

namespace TriangleCone13

theorem factor_residues : ∀ a b : Fin 8, a*b=7 → a+b=0 := by decide

theorem trace_choice (t w : Int) (ht : t%2=1) (hw : w%2=1) :
    ((t+w)%4=0 ∧ (-t+w)%4≠0) ∨
    ((-t+w)%4=0 ∧ (t+w)%4≠0) := by omega

theorem inverse_norm (a b u : Int) :
    (2*b+a)^2+(4*u-(2*b-a))*(4*u+(2*b-a))=8*(2*u^2+a*b) := by grind

theorem crossing_start (a b u M : Int) (ha : 0<a) (h : 2*u^2+a*b=M) :
    a^2+4*u^2<2*M ↔ a<2*b := by
  have h' : 2*M-(a^2+4*u^2)=a*(2*b-a) := by grind
  constructor
  · intro hs
    have hp : 0<a*(2*b-a) := by omega
    have hb : 0<2*b-a := by
      by_cases hn : 0<2*b-a
      · exact hn
      · have hn' := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt ha) (by omega : 2*b-a ≤ 0)
        omega
    omega
  · intro hb
    have hp : 0<a*(2*b-a) := Int.mul_pos ha (by omega)
    omega

theorem crossing_end (a b u M : Int) (ha : 0<a) (h : 2*u^2+a*b=M) :
    (a+2*u)^2<2*M ↔ a+4*u<2*b := by
  have h' : 2*M-(a+2*u)^2=a*(2*b-a-4*u) := by grind
  constructor
  · intro hs
    have hp : 0<a*(2*b-a-4*u) := by omega
    have hb : 0<2*b-a-4*u := by
      by_cases hn : 0<2*b-a-4*u
      · exact hn
      · have hn' := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt ha) (by omega : 2*b-a-4*u ≤ 0)
        omega
    omega
  · intro hb
    have hp : 0<a*(2*b-a-4*u) := Int.mul_pos ha (by omega)
    omega

theorem crossing_pos_neg (a b u : Int) (ha : a%2=1) :
    ((a<2*b ∧ ¬a+4*u<2*b) ∨ (¬a<2*b ∧ a+4*u<2*b)) ↔
    ((0<2*b-a ∧ 2*b-a<4*u) ∨ (4*u<2*b-a ∧ 2*b-a<0)) := by omega

theorem triangle_norm (a b u : Int) :
    (a+2*u)^2+a*(2*b-a-4*u)=2*(2*u^2+a*b) := by grind

theorem triangle_inverse (a v d : Int) (ha : a%2=1) (hv : v%2=1) (hd : d%2=1) :
    let u := (v-a)/2
    let b := (d+a+4*u)/2
    v=a+2*u ∧ d=2*b-a-4*u := by omega

theorem triangle_positivity (a b u : Int) (_ha : 0<a) (hu : 0<u) :
    a+4*u<2*b ↔ 0<2*b-a-4*u ∧ a<a+2*u := by omega

theorem set_count_elimination (S H P C D X : Int)
    (hH : H=D+2*P) (hX : X=H+2*S-2*(D+P+C)) :
    2*X=4*S-2*D-4*C := by omega

theorem dyadic_mod8 (S C Snext : Int) (hS : S%2=0)
    (hNext : Snext=4*S-2-4*C) : Snext%8=6-4*(C%2) := by omega

theorem norm_root_identity (x y R u : Int) :
    x*(R*x-2*u*y)+2*y*(u*x-R*y)=R*(x^2-2*y^2) := by grind

theorem norm_cutoff (x y : Int) (_hx : 0<x) (hy : -x<2*y ∧ 2*y<x) :
    x^2<2*(x^2-2*y^2) := by
  have h1 : 0<x-2*y := by omega
  have h2 : 0<x+2*y := by omega
  have h3 := Int.mul_pos h1 h2
  have h4 : (x-2*y)*(x+2*y)=2*(x^2-2*y^2)-x^2 := by grind
  omega

#print axioms factor_residues
#print axioms trace_choice
#print axioms inverse_norm
#print axioms crossing_start
#print axioms crossing_end
#print axioms crossing_pos_neg
#print axioms triangle_norm
#print axioms triangle_inverse
#print axioms triangle_positivity
#print axioms set_count_elimination
#print axioms dyadic_mod8
#print axioms norm_root_identity
#print axioms norm_cutoff

end TriangleCone13
