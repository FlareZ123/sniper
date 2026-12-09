import Std

namespace QuadReview88

-- Literal nonnegative counts of the three generators xy, yz, zu.
def pathMem (k X Y Z U : Int) : Prop :=
  ∃ a b c : Int, 0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧ a+b+c=k ∧
    a≤X ∧ a+b≤Y ∧ b+c≤Z ∧ c≤U

theorem path_exact (k X Y Z U : Int)
    (hk : 0 ≤ k) (hX : 0 ≤ X) (hY : 0 ≤ Y) (hZ : 0 ≤ Z) (hU : 0 ≤ U) :
    pathMem k X Y Z U ↔ k≤X+Z ∧ k≤Y+U ∧ k≤Y+Z := by
  constructor
  · rintro ⟨a,b,c,ha,hb,hc,hs,h1,h2,h3,h4⟩
    omega
  · rintro ⟨h1,h2,h3⟩
    refine ⟨max 0 (k-Z), k-max 0 (k-Z)-max 0 (k-Y), max 0 (k-Y), ?_⟩
    omega

-- Counts of xy,yz,zx, exactly k factors.
def triMem (k X Y Z : Int) : Prop :=
  ∃ a b c : Int, 0≤a ∧ 0≤b ∧ 0≤c ∧ a+b+c=k ∧
    a+c≤X ∧ a+b≤Y ∧ b+c≤Z

theorem triangle_exact (k X Y Z : Int)
    (hk : 0 ≤ k) (hX : 0 ≤ X) (hY : 0 ≤ Y) (hZ : 0 ≤ Z) :
    triMem k X Y Z ↔ 2*k ≤ min X k + min Y k + min Z k := by
  constructor
  · rintro ⟨a,b,c,ha,hb,hc,hs,h1,h2,h3⟩
    omega
  · intro h
    let x := min X k
    let y := min Y k
    let z := 2*k-x-y
    have hbounds : 0≤x ∧ x≤k ∧ 0≤y ∧ y≤k ∧ 0≤z ∧ z≤k ∧ z≤Z := by
      dsimp [x,y,z]
      omega
    refine ⟨k-z,k-x,k-y,?_⟩
    dsimp [x,y,z]
    omega

theorem triangle_socle (k : Int) (hk : 2 ≤ k) :
    ¬triMem k (k-1) (k-1) 1 ∧ triMem k k (k-1) 1 ∧
    triMem k (k-1) k 1 ∧ triMem k (k-1) (k-1) 2 := by
  rw [triangle_exact k (k-1) (k-1) 1 (by omega) (by omega) (by omega) (by omega)]
  rw [triangle_exact k k (k-1) 1 (by omega) (by omega) (by omega) (by omega)]
  rw [triangle_exact k (k-1) k 1 (by omega) (by omega) (by omega) (by omega)]
  rw [triangle_exact k (k-1) (k-1) 2 (by omega) (by omega) (by omega) (by omega)]
  omega

theorem triangle_no_socle_one (X Y Z : Int) (hX : 0≤X) (hY : 0≤Y) (hZ : 0≤Z)
    (hx : triMem 1 (X+1) Y Z) (hy : triMem 1 X (Y+1) Z)
    (hz : triMem 1 X Y (Z+1)) : triMem 1 X Y Z := by
  rw [triangle_exact 1 (X+1) Y Z (by omega) (by omega) hY hZ] at hx
  rw [triangle_exact 1 X (Y+1) Z (by omega) hX (by omega) hZ] at hy
  rw [triangle_exact 1 X Y (Z+1) (by omega) hX hY (by omega)] at hz
  rw [triangle_exact 1 X Y Z (by omega) hX hY hZ]
  omega

-- Padding: use N=nD, old ideal power regularity bounded by iN.
theorem padding_reg_dominance (M N i Ri R1 : Int)
    (hN : 0≤N) (hM : 2*N<M) (hi : 2≤i) (hRi : Ri≤i*N) (hR1 : 0≤R1) :
    Ri-M*i < R1-M := by
  have hpos : 0 < M-2*N := by omega
  have hprod : 0 < (i-1)*(M-2*N) := Int.mul_pos (by omega) hpos
  have hmul : 0 ≤ (i-2)*N := Int.mul_nonneg (by omega) hN
  have hiden : (i-1)*(M-2*N)+(i-2)*N = M*i-M-i*N := by grind
  omega

-- The degree lower bound holds for every possible t-slice of a witness.
theorem padding_v_offset (M A k i f j : Int)
    (hM : A<M) (hi : i≤k) (hf : i*A-1≤f)
    (hj : j=M*(k-i+1)-1) :
    k*A+M-2 ≤ f+j := by
  have hp : 0≤(k-i)*(M-A) := Int.mul_nonneg (by omega) (by omega)
  have he : (k-i)*(M-A) = M*(k-i+1)-M-k*A+i*A := by grind
  omega

-- If consecutive exponent generators are s<t in a binary degree E staircase,
-- their socle corner (t-1,E-s-1) has degree E+(t-s)-2.
def mem (E : Int) (A : Int → Prop) (x y : Int) : Prop :=
  ∃ u, A u ∧ u≤x ∧ E-u≤y

def gap (A : Int → Prop) (s t : Int) : Prop :=
  A s ∧ A t ∧ s<t ∧ ∀ u, s<u → u<t → ¬ A u

theorem corner_socle (E s t : Int) (A : Int → Prop) (h : gap A s t) :
    ¬mem E A (t-1) (E-s-1) ∧ mem E A t (E-s-1) ∧
    mem E A (t-1) (E-s) := by
  rcases h with ⟨hs,ht,hst,hgap⟩
  refine ⟨?_,⟨t,ht,by omega,by omega⟩,⟨s,hs,by omega,by omega⟩⟩
  rintro ⟨u,hu,hx,hy⟩
  exact hgap u (by omega) (by omega) hu

theorem socle_corner (E x y : Int) (A : Int → Prop)
    (h0 : ¬mem E A x y) (hx : mem E A (x+1) y) (hy : mem E A x (y+1)) :
    gap A (E-y-1) (x+1) := by
  rcases hx with ⟨t,ht,htx,hty⟩
  rcases hy with ⟨s,hs,hsx,hsy⟩
  have htEq : t=x+1 := by
    by_cases h : t=x+1
    · exact h
    · exact False.elim (h0 ⟨t,ht,by omega,hty⟩)
  have hsEq : s=E-y-1 := by
    by_cases h : s=E-y-1
    · exact h
    · exact False.elim (h0 ⟨s,hs,hsx,by omega⟩)
  subst s
  subst t
  refine ⟨hs,ht,by omega,?_⟩
  intro u hu1 hu2 hAu
  exact h0 ⟨u,hAu,by omega,by omega⟩

-- Artinian V: parity excludes distance 1 before v, and distance 2 is present.
def vExp (v k x : Int) : Prop := ∃ q b : Int,
  0≤q ∧ 0≤b ∧ q+b≤k ∧ x=q*(2*v+1)+2*b

theorem v_early_no_adjacent (v k x y : Int) (hv : 1≤v) (hk : 1≤k) (hkv : k<v)
    (hx : vExp v k x) (hy : vExp v k y) (hxy : x<y) : 2≤y-x := by
  rcases hx with ⟨q,b,hq,hb,hqb,hx⟩
  rcases hy with ⟨r,c,hr,hc,hrc,hy⟩
  by_cases he : q=r
  · subst r
    omega
  · by_cases hqr : q<r
    · have hprod : 0≤(r-q-1)*(2*v+1) := Int.mul_nonneg (by omega) (by omega)
      have heq : (r-q-1)*(2*v+1)=r*(2*v+1)-q*(2*v+1)-(2*v+1) := by grind
      omega
    · have hprod : 0≤(q-r-1)*(2*v+1) := Int.mul_nonneg (by omega) (by omega)
      have heq : (q-r-1)*(2*v+1)=q*(2*v+1)-r*(2*v+1)-(2*v+1) := by grind
      omega

theorem v_late_adjacent (v k : Int) (hv : 1≤v) (hk : v≤k) :
    gap (vExp v k) (2*v) (2*v+1) := by
  refine ⟨⟨0,v,by omega,by omega,by omega,by simp⟩,
          ⟨1,0,by omega,by omega,by omega,by simp⟩,by omega,?_⟩
  omega

#print axioms path_exact
#print axioms triangle_exact
#print axioms triangle_socle
#print axioms triangle_no_socle_one
#print axioms padding_reg_dominance
#print axioms padding_v_offset
#print axioms corner_socle
#print axioms socle_corner
#print axioms v_early_no_adjacent
#print axioms v_late_adjacent
end QuadReview88
