import Std

namespace CompleteSplit60
set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- The discriminants of the literal equitable 2x2 quotient matrices.
def deltaA (s t : Int) := (t-1)^2+4*s*t
def deltaS (s t : Int) := (s+t-2)^2+4*s*t
def deltaD (s t : Int) := (2*s-t-1)^2+4*s*t
def deltaQ (s t : Int) := (3*s-t-2)^2+4*s*t

theorem discriminants (s t : Int) :
    deltaA s t=(t+2*s-1)^2-4*s*(s-1) ∧
    deltaS s t=(t+3*s-2)^2-8*s*(s-1) ∧
    deltaD s t=(t+1)^2+4*s*(s-1) ∧
    deltaQ s t=(t-s+2)^2+8*s*(s-1) := by
  simp [deltaA,deltaS,deltaD,deltaQ]
  refine ⟨?_,?_,?_,?_⟩ <;> grind (splits := 0)

-- A difference of squares divisible by four forces matching parity.
theorem square_parity (x y C : Int) (h : x^2-y^2=4*C) : x%2=y%2 := by
  have h' : x*x-y*y=4*C := by grind
  have hm := congrArg (fun z : Int => z%2) h'
  rw [Int.sub_emod,Int.mul_emod x x 2,Int.mul_emod y y 2,Int.mul_emod 4 C 2] at hm
  have hx : x%2=0 ∨ x%2=1 := by omega
  have hy : y%2=0 ∨ y%2=1 := by omega
  rcases hx with hx|hx <;> rcases hy with hy|hy <;> simp [hx,hy] at hm ⊢

-- Exact positive divisor factorization of x^2-z^2=4C.
theorem minus_factor (x C : Int) (hx : 0<x) (hC : 0<C) :
    (∃ z : Int, 0≤z ∧ x^2-z^2=4*C) ↔
    ∃ u v : Int, 0<u ∧ u≤v ∧ u*v=C ∧ x=u+v := by
  constructor
  · rintro ⟨z,hz,h⟩
    have hp := square_parity x z C h
    have hprod : (x-z)*(x+z)=4*C := by grind
    have hlt : z<x := by
      apply Classical.byContradiction
      intro hn
      have hm := Int.mul_nonpos_of_nonpos_of_nonneg (a:=x-z) (b:=x+z) (by omega) (by omega)
      omega
    let u := (x-z)/2
    let v := (x+z)/2
    have hu : 2*u=x-z := by dsimp [u]; omega
    have hv : 2*v=x+z := by dsimp [v]; omega
    have huv : u*v=C := by grind (splits := 0)
    exact ⟨u,v,by omega,by omega,huv,by omega⟩
  · rintro ⟨u,v,hu,huv,hp,hx'⟩
    refine ⟨v-u,by omega,?_⟩
    grind (splits := 0)

-- Exact positive divisor factorization of z^2-x^2=4C, allowing signed x.
theorem plus_factor (x C : Int) (hC : 0<C) :
    (∃ z : Int, 0≤z ∧ z^2-x^2=4*C) ↔
    ∃ u v : Int, 0<u ∧ 0<v ∧ u*v=C ∧ x=v-u := by
  constructor
  · rintro ⟨z,hz,h⟩
    have hp := square_parity z x C h
    have hprod : (z-x)*(z+x)=4*C := by grind
    have hlt1 : x<z := by
      apply Classical.byContradiction
      intro hn
      have hm := Int.mul_nonpos_of_nonpos_of_nonneg (a:=z-x) (b:=z+x) (by omega) (by omega)
      omega
    have hlt2 : -z<x := by
      apply Classical.byContradiction
      intro hn
      have hm := Int.mul_nonpos_of_nonneg_of_nonpos (a:=z-x) (b:=z+x) (by omega) (by omega)
      omega
    let u := (z-x)/2
    let v := (z+x)/2
    have hu : 2*u=z-x := by dsimp [u]; omega
    have hv : 2*v=z+x := by dsimp [v]; omega
    have huv : u*v=C := by grind (splits := 0)
    exact ⟨u,v,by omega,by omega,huv,by omega⟩
  · rintro ⟨u,v,hu,hv,hp,hx'⟩
    refine ⟨u+v,by omega,?_⟩
    grind (splits := 0)

def square (d : Int) : Prop := ∃ z : Int, 0≤z ∧ z^2=d

theorem A_iff (s t : Int) (hs : 2≤s) (ht : 1≤t) :
    square (deltaA s t) ↔ ∃ u v : Int, 0<u ∧ u≤v ∧ u*v=s*(s-1) ∧ t=u+v-2*s+1 := by
  have hC : 0<s*(s-1) := Int.mul_pos (by omega) (by omega)
  have he := (discriminants s t).1
  have H := minus_factor (t+2*s-1) (s*(s-1)) (by omega) hC
  unfold square
  constructor
  · rintro ⟨z,hz,h⟩
    have h' : (t+2*s-1)^2-z^2=4*(s*(s-1)) := by grind
    rcases H.mp ⟨z,hz,h'⟩ with ⟨u,v,hu,huv,hp,hx⟩
    exact ⟨u,v,hu,huv,hp,by omega⟩
  · rintro ⟨u,v,hu,huv,hp,hx⟩
    rcases H.mpr ⟨u,v,hu,huv,hp,by omega⟩ with ⟨z,hz,h⟩
    exact ⟨z,hz,by grind⟩

theorem S_iff (s t : Int) (hs : 2≤s) (ht : 1≤t) :
    square (deltaS s t) ↔ ∃ u v : Int, 0<u ∧ u≤v ∧ u*v=2*s*(s-1) ∧ t=u+v-3*s+2 := by
  have hC : 0<2*s*(s-1) := Int.mul_pos (by omega) (by omega)
  have he := (discriminants s t).2.1
  have H := minus_factor (t+3*s-2) (2*s*(s-1)) (by omega) hC
  unfold square
  constructor
  · rintro ⟨z,hz,h⟩
    have h' : (t+3*s-2)^2-z^2=4*(2*s*(s-1)) := by grind
    rcases H.mp ⟨z,hz,h'⟩ with ⟨u,v,hu,huv,hp,hx⟩
    exact ⟨u,v,hu,huv,hp,by omega⟩
  · rintro ⟨u,v,hu,huv,hp,hx⟩
    rcases H.mpr ⟨u,v,hu,huv,hp,by omega⟩ with ⟨z,hz,h⟩
    exact ⟨z,hz,by grind⟩

theorem D_iff (s t : Int) (hs : 2≤s) (ht : 1≤t) :
    square (deltaD s t) ↔ ∃ u v : Int, 0<u ∧ u≤v ∧ u*v=s*(s-1) ∧ t=v-u-1 := by
  have hC : 0<s*(s-1) := Int.mul_pos (by omega) (by omega)
  have he := (discriminants s t).2.2.1
  have H := plus_factor (t+1) (s*(s-1)) hC
  unfold square
  constructor
  · rintro ⟨z,hz,h⟩
    have h' : z^2-(t+1)^2=4*(s*(s-1)) := by grind
    rcases H.mp ⟨z,hz,h'⟩ with ⟨u,v,hu,hv,hp,hx⟩
    exact ⟨u,v,hu,by omega,hp,by omega⟩
  · rintro ⟨u,v,hu,huv,hp,hx⟩
    rcases H.mpr ⟨u,v,hu,by omega,hp,by omega⟩ with ⟨z,hz,h⟩
    exact ⟨z,hz,by grind⟩

theorem Q_iff (s t : Int) (hs : 2≤s) (ht : 1≤t) :
    square (deltaQ s t) ↔ ∃ u v : Int, 0<u ∧ 0<v ∧ u*v=2*s*(s-1) ∧ t=v-u+s-2 := by
  have hC : 0<2*s*(s-1) := Int.mul_pos (by omega) (by omega)
  have he := (discriminants s t).2.2.2
  have H := plus_factor (t-s+2) (2*s*(s-1)) hC
  unfold square
  constructor
  · rintro ⟨z,hz,h⟩
    have h' : z^2-(t-s+2)^2=4*(2*s*(s-1)) := by grind
    rcases H.mp ⟨z,hz,h'⟩ with ⟨u,v,hu,hv,hp,hx⟩
    exact ⟨u,v,hu,hv,hp,by omega⟩
  · rintro ⟨u,v,hu,hv,hp,hx⟩
    rcases H.mpr ⟨u,v,hu,hv,hp,by omega⟩ with ⟨z,hz,h⟩
    exact ⟨z,hz,by grind⟩

-- Sharp upper bounds on all admissible second block sizes.
theorem factor_sum_bound (u v C : Int) (hu : 1≤u) (hv : 1≤v) (h : u*v=C) : u+v≤C+1 := by
  have H := Int.mul_nonneg (a:=u-1) (b:=v-1) (by omega) (by omega)
  grind

theorem factor_diff_bound (u v C : Int) (hu : 1≤u) (hv : 1≤v) (h : u*v=C) : v-u≤C-1 := by
  have H := Int.mul_nonneg (a:=u-1) (b:=v) (by omega) (by omega)
  grind

-- Two infinite three-matrix families, reduced to Pell equations.
theorem tripleASD (t z : Int) (h : (17*t-11)^2-17*z^2 = -32) :
    deltaA (2*t-1) t=(3*t-1)^2 ∧
    deltaS (2*t-1) t=z^2 ∧ deltaD (2*t-1) t=z^2 := by
  simp [deltaA,deltaS,deltaD]
  refine ⟨?_,?_,?_⟩ <;> grind (splits := 0)

theorem tripleADQ (k z : Int) (h : (33*k+10)^2-33*z^2 = -32) :
    deltaD (2*k+1) (3*k+1)=(5*k+2)^2 ∧
    deltaA (2*k+1) (3*k+1)=z^2 ∧ deltaQ (2*k+1) (3*k+1)=z^2 := by
  simp [deltaA,deltaD,deltaQ]
  refine ⟨?_,?_,?_⟩ <;> grind (splits := 0)

theorem pell17 (x z : Int) (h : x*x-17*z*z = -32) :
    (2177*x+8976*z)^2-17*(528*x+2177*z)^2 = -32 := by
  grind (splits := 0)

theorem pell33 (x z : Int) (h : x*x-33*z*z = -32) :
    (1057*x+6072*z)^2-33*(184*x+1057*z)^2 = -32 := by
  grind (splits := 0)

#print axioms discriminants
#print axioms square_parity
#print axioms minus_factor
#print axioms plus_factor
#print axioms A_iff
#print axioms S_iff
#print axioms D_iff
#print axioms Q_iff
#print axioms factor_sum_bound
#print axioms factor_diff_bound
#print axioms tripleASD
#print axioms tripleADQ
#print axioms pell17
#print axioms pell33
end CompleteSplit60
