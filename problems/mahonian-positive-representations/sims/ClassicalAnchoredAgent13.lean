import Std

/-! Arithmetic core of the anchored classical Mahonian classification.
Analytic variance/CLT, pattern semantics, and reduction to these identities
are proved in classical-anchored-mahonian-agent13.md. -/
namespace ClassicalAnchoredAgent13

theorem sign_of_sq (x : Int) (h : x*x=1) : x=1 ∨ x= -1 := by
  have hn : x.natAbs*x.natAbs=1 := by rw [← Int.natAbs_mul,h]; decide
  have he := Nat.eq_one_of_mul_eq_one_right hn
  simpa using (Int.natAbs_eq_iff).mp he

-- At a simplex vertex the normalized variance equation is a²=1;
-- at an edge midpoint it is a²+b²+6c²=8.
theorem midpoint_sign (a b c : Int) (ha : a*a=1) (hb : b*b=1)
    (h : a*a+b*b+6*(c*c)=8) : c=1 ∨ c= -1 := by
  apply sign_of_sq
  omega

-- A three-cycle (in either direction) violates the equal-mass triple equation.
theorem no_three_cycle (u v w : Int) (hu : u=1 ∨ u= -1)
    (hv : v=1 ∨ v= -1) (hw : w=1 ∨ w= -1)
    (h : 3+3*((u+w)*(u+w)+(-u+v)*(-u+v)+(-w-v)*(-w-v))=27) :
    ¬ (u=v ∧ w= -u) := by
  rintro ⟨rfl, rfl⟩
  rcases hu with h1|h1 <;> subst u <;> omega

-- Every orientation with no cyclic triangle is a strict total order.
theorem tournament_transitive {α : Type} (R : α → α → Prop)
    (_irr : ∀ a, ¬ R a a)
    (total : ∀ a b, a≠b → R a b ∨ R b a)
    (asym : ∀ a b, R a b → ¬ R b a)
    (acyc3 : ∀ a b c, R a b → R b c → ¬ R c a) :
    ∀ a b c, R a b → R b c → R a c := by
  intro a b c hab hbc
  have hne : a ≠ c := by
    intro h; subst c; exact asym a b hab hbc
  rcases total a c hne with hac|hca
  · exact hac
  · exact False.elim (acyc3 a b c hab hbc hca)

-- A sign-valued additive rectangle cannot vary in both directions.
theorem additive_sign_rectangle (a b c d : Int)
    (ha : a=1 ∨ a= -1) (hb : b=1 ∨ b= -1)
    (hc : c=1 ∨ c= -1) (hd : d=1 ∨ d= -1)
    (h : a+d=b+c) (hne : a≠b) : c=a ∧ d=b := by
  omega

theorem additive_sign_matrix {α β : Type} (L : α → Int) (R : β → Int) (c : Int)
    (h : ∀ i j, c+L i+R j=1 ∨ c+L i+R j= -1) :
    (∀ i i', L i=L i') ∨ (∀ j j', R j=R j') := by
  classical
  by_cases hL : ∀ i i', L i=L i'
  · exact Or.inl hL
  · right
    obtain ⟨i, hi⟩ := Classical.not_forall.mp hL
    obtain ⟨i', hne⟩ := Classical.not_forall.mp hi
    intro j j'
    have hne' : c+L i+R j ≠ c+L i'+R j := by omega
    have H := additive_sign_rectangle (c+L i+R j) (c+L i'+R j)
      (c+L i+R j') (c+L i'+R j') (h i j) (h i' j) (h i j') (h i' j') (by omega) hne'
    omega

-- Compositions l+m+h=T with shifts m+2h and 1+m+2h
-- fill the rectangle i<=T,j<=T+1, on its two triangular sides.
theorem distinct_forward_zero (T l m h : Nat) (hs : l+m+h=T) :
    h+m≤T ∧ h≤T+1 ∧ h≤h+m ∧ (h+m)+h=m+2*h := by omega

theorem distinct_inverse_zero (T i j : Nat) (hi : i≤T) (hj : j≤i) :
    (T-i)+(i-j)+j=T ∧ j+(i-j)=i ∧ (i-j)+2*j=i+j := by omega

theorem distinct_forward_one (T l m h : Nat) (hs : l+m+h=T) :
    h≤T ∧ h+m+1≤T+1 ∧ h<h+m+1 ∧ h+(h+m+1)=1+m+2*h := by omega

theorem distinct_inverse_one (T i j : Nat) (_hi : i≤T) (hj : j≤T+1) (hij : i<j) :
    (T+1-j)+(j-i-1)+i=T ∧ i+(j-i-1)+1=j ∧ 1+(j-i-1)+2*i=i+j := by omega

-- Repeated slope shifts m+h and 1+2l+m+h partition by i+j<=T.
theorem repeat_forward_zero (T l m h : Nat) (hs : l+m+h=T) :
    m≤T ∧ h≤T+1 ∧ m+h≤T := by omega

theorem repeat_inverse_zero (T i j : Nat) (hs : i+j≤T) :
    (T-i-j)+i+j=T := by omega

theorem repeat_forward_one (T l m h : Nat) (hs : l+m+h=T) :
    T-m≤T ∧ T+1-h≤T+1 ∧ T<(T-m)+(T+1-h) ∧
    (T-m)+(T+1-h)=1+2*l+m+h := by omega

theorem repeat_inverse_one (T i j : Nat) (hi : i≤T) (hj : j≤T+1) (hs : T<i+j) :
    (i+j-T-1)+(T-i)+(T+1-j)=T ∧
    T-(T-i)=i ∧ T+1-(T+1-j)=j ∧
    1+2*(i+j-T-1)+(T-i)+(T+1-j)=i+j := by omega

-- In the nonconstant one-anchor case, the two vectors of forced
-- endpoint-pair slopes have weights one and two, in either order.
def bit (b : Bool) : Nat := if b then 1 else 0
theorem forced_slopes (below between above : Bool) :
    let r₀ := bit (!between)+bit (!below)+bit below
    let r₁ := bit (!above)+bit above+bit between
    (r₀=1 ∧ r₁=2) ∨ (r₀=2 ∧ r₁=1) := by
  cases below <;> cases between <;> cases above <;> decide

end ClassicalAnchoredAgent13

#print axioms ClassicalAnchoredAgent13.sign_of_sq
#print axioms ClassicalAnchoredAgent13.midpoint_sign
#print axioms ClassicalAnchoredAgent13.no_three_cycle
#print axioms ClassicalAnchoredAgent13.tournament_transitive
#print axioms ClassicalAnchoredAgent13.additive_sign_matrix
#print axioms ClassicalAnchoredAgent13.distinct_inverse_one
#print axioms ClassicalAnchoredAgent13.repeat_inverse_one
#print axioms ClassicalAnchoredAgent13.forced_slopes
