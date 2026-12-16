import Std

namespace AffineDenominator26

-- Integer algebra behind the affine denominator norm. No analytic bound or
-- claim that the full scalar theorem is formalized here.

def powPair (A B C : Int) : Nat → Int × Int
  | 0 => (1, 0)
  | n+1 => let (x,y) := powPair A B C n; (A*x+C*B*y, B*x+A*y)

theorem affine_identity (p a b v M n : Int)
  (hM : M=a+b) (hp : p=1+M*n) (hv : v=1+a*n) :
  a*p+b=M*v ∧ p-v=b*n ∧ a*p=a+M*(v-1) := by grind

theorem affine_norm (p a b : Int) :
  (a*p+2*b)^2-4*b*(a*p+b)=(a*p)^2 := by grind

theorem scaled_scalar_norm (M U V E C m p : Int)
  (hC : C=M^2*E) (h : U^2-E*V^2= -p^2*m^2*(E-1)) :
  (M*U)^2-C*V^2= -p^2*m^2*(C-M^2) := by
  have hh := congrArg (fun x : Int => M^2*x) h
  grind

theorem branch_product (X B V A C : Int) :
  (X*B-V*A)*(X*B+V*A)=(X^2-C*V^2)*B^2-V^2*(A^2-C*B^2) := by grind

theorem first_power_mod (A B C S M : Int) (hA : M ∣ A-S) (hC : M ∣ C) (r : Nat) :
  M ∣ (powPair A B C r).1 - S^r := by
  induction r with
  | zero => simp [powPair]
  | succ r ih =>
    rcases hA with ⟨x,hx⟩
    rcases hC with ⟨z,hz⟩
    rcases ih with ⟨y,hy⟩
    refine ⟨x*(powPair A B C r).1+S*y+z*B*(powPair A B C r).2, ?_⟩
    simp only [powPair, Int.pow_succ]
    grind

theorem power_one_mod (p M : Int) (hp : M ∣ p-1) (r : Nat) : M ∣ p^r-1 := by
  induction r with
  | zero => simp
  | succ r ih =>
    rcases hp with ⟨x,hx⟩
    rcases ih with ⟨y,hy⟩
    refine ⟨x*p^r+y, ?_⟩
    rw [Int.pow_succ]
    grind

theorem denominator_congruence (M D U B V A Y P S : Int)
  (hp : M ∣ P-1) (hv : M ∣ V-(4-3*D)) (ha : M ∣ A-S)
  (hy : Y*P=M*U*B-V*A) : M ∣ Y+(4-3*D)*S := by
  rcases hp with ⟨x,hx⟩
  rcases hv with ⟨v,hv'⟩
  rcases ha with ⟨a,ha'⟩
  refine ⟨U*B-(4-3*D)*a-v*A-Y*x, ?_⟩
  grind

theorem denominator_base (p a b g s h M n : Int)
  (ha : a=g*s) (hh : g*h=2) (hm : M=a+b) (hp : p=1+M*n) :
  s*p+h*b+s=M*(s*n+h) := by
  have h1 := congrArg (fun x : Int => h*x) ha
  grind

theorem complement_divisor_relation (D a B c K Q : Int)
  (hm : c*K=a+D^2*B) (hq : c*Q=(D-1)*(D-2)) :
  D^2*(K-Q*B)=(3*D-2)*K+a*Q := by
  have h1 := congrArg (fun x : Int => Q*x) hm
  have h2 := congrArg (fun x : Int => K*x) hq
  grind

theorem complement_K_bound (D a B K Q : Int)
  (h : D^2*(K-Q*B)=(3*D-2)*K+a*Q)
  (hd : D>=3) (ha : 1<=a ∧ a<=2) (hb : B>=1) (hk : K>=1) (hq : Q>=1) : D<3*K := by
  have hD : 0<D^2 := Int.pow_pos (by omega)
  have hR : 0<(3*D-2)*K+a*Q := by
    have h1 := Int.mul_pos (show 0<3*D-2 by omega) (show 0<K by omega)
    have h2 := Int.mul_pos (show 0<a by omega) (show 0<Q by omega)
    omega
  have hs : K-Q*B>=1 := by
    by_cases hn : K-Q*B>=1
    · exact hn
    · have h0 := Int.mul_nonpos_of_nonneg_of_nonpos (show 0<=D^2 by omega) (show K-Q*B<=0 by omega)
      omega
  have hqb : Q*B>=Q := by
    have h1 := Int.mul_nonneg (show 0<=Q by omega) (show 0<=B-1 by omega)
    grind
  have hqk : Q<K := by omega
  have hle : D^2<=D^2*(K-Q*B) := by
    have h1 := Int.mul_nonneg (show 0<=D^2 by omega) (show 0<=K-Q*B-1 by omega)
    grind
  have haq : a*Q<2*K := by
    have h1 := Int.mul_nonneg (show 0<=2-a by omega) (show 0<=Q by omega)
    grind
  have hf : D^2<3*D*K := by grind
  by_cases hn : D<3*K
  · exact hn
  · have h1 := Int.mul_nonneg (show 0<=D by omega) (show 0<=D-3*K by omega)
    grind

theorem complement_inverse (D : Int) :
  (D-1)*(D-2)*(3*D+2)-4=D^2*(3*D-7) := by grind

theorem complement_j_divisibility (D a Q s K : Int)
  (h : D^2*s=(3*D-2)*K+a*Q) :
  3*D-2 ∣ 9*a*Q-4*s := by
  refine ⟨(3*D+2)*s-9*K, ?_⟩
  have hh := congrArg (fun x : Int => 9*x) h
  grind

theorem complement_j_shape (D a B Q s K j : Int)
  (hs : s=K-Q*B) (h : D^2*s=(3*D-2)*K+a*Q)
  (hj : 9*a*Q-4*s=(3*D-2)*j) (hd : 3*D-2 ≠ 0) :
  9*K=s*(3*D+2)-j ∧ (3*D-2)*(a*s-B*j)=a*(5*s+j)+4*B*s := by
  have hh := congrArg (fun x : Int => 9*x) h
  have h0 : (3*D-2)*(9*K-s*(3*D+2)+j)=0 := by grind
  have hk := (Int.mul_eq_zero.mp h0).resolve_left hd
  have h1 : 9*a*K=9*a*s+B*(9*a*Q) := by grind
  constructor <;> grind

#print axioms affine_identity
#print axioms affine_norm
#print axioms scaled_scalar_norm
#print axioms branch_product
#print axioms first_power_mod
#print axioms power_one_mod
#print axioms denominator_congruence
#print axioms denominator_base
#print axioms complement_divisor_relation
#print axioms complement_K_bound
#print axioms complement_inverse
#print axioms complement_j_divisibility
#print axioms complement_j_shape
end AffineDenominator26
