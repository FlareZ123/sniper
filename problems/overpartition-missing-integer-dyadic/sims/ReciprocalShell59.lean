import Std
namespace ReciprocalShell59

-- The actual complementary divisor inequality after cancelling X-w>0.
theorem reciprocal_cutoff (X w A B k : Int) (hX : w < X)
    (hA : 0 < A) (hk : 0 < k)
    (h : X^2-w^2=k^2*A*B) : B+w<X ↔ X+w<k^2*A := by
  have hpos : 0 < k^2*A := Int.mul_pos (by have := Int.mul_pos hk hk; grind) hA
  have hx : 0 < X-w := by omega
  have he : (X-w)*(X+w)=k^2*A*B := by grind
  constructor
  · intro hb
    have hb' : B < X-w := by omega
    have hh := Int.mul_lt_mul_of_pos_left hb' hpos
    have hh' : (X-w)*(X+w)<(X-w)*(k^2*A) := by grind
    exact Int.lt_of_mul_lt_mul_left hh' (by omega)
  · intro hb
    have hh := Int.mul_lt_mul_of_pos_left hb hx
    have hh' : (k^2*A)*B<(k^2*A)*(X-w) := by grind
    have hB := Int.lt_of_mul_lt_mul_left hh' (by omega : 0 ≤ k^2*A)
    omega

-- Exact reflection of the unique partially inactive interval.
theorem reflect_interval (K A X p : Int) :
    K*A-X<p ∧ p<X ↔ K*A-X<K*A-p ∧ K*A-p<X := by omega

theorem reflect_involution (K A p : Int) : K*A-(K*A-p)=p := by omega

theorem reflect_root (K A p N : Int) (h : A ∣ p^2-N) : A ∣ (K*A-p)^2-N := by
  rcases h with ⟨q,hq⟩
  refine ⟨q+K*K*A-2*K*p, ?_⟩
  grind

theorem reflect_odd (K A p k : Int) (hk : K=2*k) (hp : p%2=1) :
    (K*A-p)%2=1 := by
  have h : K*A=2*(k*A) := by grind
  omega

theorem midpoint_not_root (K A p N k : Int) (hk : K=2*k)
    (hfix : K*A-p=p) (hn : ¬ A ∣ N) : ¬ A ∣ p^2-N := by
  intro h
  have he : p=k*A := by grind
  rcases h with ⟨q,hq⟩
  apply hn
  refine ⟨k*k*A-q, ?_⟩
  grind

-- On the square ray equality would force an odd integer to be even.
theorem square_no_equality (K A e p j : Int) (hK : 0<K) (hk : K=2*j)
    (he : e%2=0) (hp : p%2=1) : K*(e+p)≠K*K*A := by
  intro h
  have h' : K*(e+p)=K*(K*A) := by grind
  have heq : e+p=K*A := by
    exact Int.eq_of_mul_eq_mul_left (by omega : K ≠ 0) h'
  have heven : K*A=2*(j*A) := by grind
  omega

-- The two residue classes are exchanged by the reciprocal divisor involution.
theorem exchange_one (A B : Int) (ha : A%8=1) (hab : (A*B)%8=7) : B%8=7 := by
  rw [Int.mul_emod,ha] at hab
  omega

theorem exchange_seven (A B : Int) (ha : A%8=7) (hab : (A*B)%8=7) : B%8=1 := by
  rw [Int.mul_emod,ha] at hab
  omega

-- The reflected partial layer has even cardinality for any nonunit root set.
theorem partial_even (P R q t : Int) (hR : R=2*t) : (2*P-q*R)%2=0 := by
  have h : 2*P-q*R=2*(P-q*t) := by grind
  omega

-- Exact adjacent alternating pairs, before any reduction modulo four.
theorem pair_even (fm fn fe ff q R : Int) :
    (fm-fe)-(fn+ff-2*fe-q*R)=fm-fn+fe-ff+q*R := by grind

theorem pair_odd (fm fn fe fp q R : Int) :
    (fm+fe-2*fp-q*R)-(fn-fe)=fm-fn+2*(fe-fp)-q*R := by grind

-- Exact residue transfer from total reciprocal class populations.
theorem residue_transfer (K D1 D7 C1 C7 delta : Int)
    (h1 : C1=K-D7+delta) (h7 : C7=K+1-D1-delta) :
    C1+C7=2*K+1-D1-D7 := by omega

theorem nonsquare_original_parity (m K D7 U B d0 d1 : Int)
    (hk : K%2=(m-1)%2) (hu : U%2=(1+d0+d1)%2)
    (hb : B+U=K-D7+1) : B%2=(m+1+d0+d1+D7)%2 := by omega

theorem nonsquare_companion_parity (m K D1 G E A : Int)
    (hk : K%2=(m-1)%2) (hge : (G+E)%2=1)
    (ha : A+G+E=K-D1) : A%2=(m+D1)%2 := by omega

theorem full_top_cancellation (W digit F B A D1 D7 : Int)
    (hW : W%2=(digit+F+B+A)%2) (hB : B%2=(digit+F+D7)%2)
    (hA : A%2=D1%2) : W%2=(D1+D7)%2 := by omega

#print axioms reciprocal_cutoff
#print axioms reflect_interval
#print axioms reflect_involution
#print axioms reflect_root
#print axioms reflect_odd
#print axioms midpoint_not_root
#print axioms square_no_equality
#print axioms exchange_one
#print axioms exchange_seven
#print axioms partial_even
#print axioms pair_even
#print axioms pair_odd
#print axioms residue_transfer
#print axioms nonsquare_original_parity
#print axioms nonsquare_companion_parity
#print axioms full_top_cancellation
end ReciprocalShell59
