import Std
namespace MultiHubSubcritical64

-- The exact pair count as a quadratic in a bounded deficit.
def pair2 (d a : Int) := (d-a)*(d-a-1)
theorem pair_expansion (d a : Int) :
    pair2 d a=d*(d-1)-2*d*a+a*(a+1) := by unfold pair2; grind

theorem pair_relative (d a b c e : Int) (h : a+b=c+e) :
    pair2 d a+pair2 d b-pair2 d c-pair2 d e = a*a+b*b-c*c-e*e := by
  have h1 : 0 = d*(a+b-c-e) := by rw [show a+b-c-e=0 by omega]; simp
  unfold pair2
  grind

-- Two variables: once sums agree, the first-order deviation cancels.
theorem product_expand (C u v : Int) : (C+u)*(C+v)=C*C+C*(u+v)+u*v := by grind

theorem product_relative (C u v u' v' : Int) :
    (C+u)*(C+v)-(C+u')*(C+v') = C*(u+v-u'-v')+u*v-u'*v' := by grind

-- The exact first-coefficient gap decomposition with min positive deficit.
theorem gap_decomp (d a squares T P amin : Int) :
    T+(d-2)*(squares-a+P-(d-2)) =
      T+(d-2)*(squares-a-(amin-1))+(d-2)*(P-(d-1-amin)) := by grind

theorem nonbalanced_gap (t amin : Int) (ht : 2<=t) (ha : amin<=t) :
    1<=t*(t-1)-(amin-1) := by
  have h : 0<=(t-2)*t := Int.mul_nonneg (by omega) (by omega)
  grind

theorem marked_gap (d q p mu P amin : Int) (hd : 2*(q*q)+2<=d)
    (hq : 2<=q) (hp : 1<=p) (hmu : mu=p+1)
    (hm : mu<=q-1) (ha : 1<=amin) (hP : mu*(d-q)<=P) :
    p*d<=2*(P-(d-1-amin)) := by
  have h1 : 0<=(q-mu)*q := Int.mul_nonneg (by omega) (by omega)
  have hq2 : 0<=q*q := Int.mul_nonneg (by omega) (by omega)
  have hd0 : 0<=d := by omega
  have h2 : 0<=(p-1)*d := Int.mul_nonneg (by omega) hd0
  have h3 : (q-mu)*q=q*q-mu*q := by grind
  have h4 : (p-1)*d=p*d-d := by grind
  have he : mu*(d-q)=p*d+d-mu*q := by rw [hmu]; grind
  rw [h3] at h1
  rw [h4] at h2
  rw [he] at hP
  omega

-- The marked witness bound has precisely the factor d^2 in each next order.
theorem marked_factor (d U p : Int) :
    (U+1)*d*d*d+p*d*d*d*d = d*d*(d*(U+1)+p*d*d) := by grind

-- Subtracting collisions with one distinguished variable: on distinct
-- remaining variables the first can coincide with at most one of them.
theorem distinct_collision {a b c : Nat} (h : Not (b=c)) : ¬(a=b ∧ a=c) := by omega

theorem marked_first_dominates (Q e g : Int) (_hQ : 0<Q) (_hg : 0<g)
    (he : e<g*Q) : 0<g*Q-e := by omega

#print axioms pair_expansion
#print axioms pair_relative
#print axioms product_expand
#print axioms product_relative
#print axioms gap_decomp
#print axioms nonbalanced_gap
#print axioms marked_gap
#print axioms marked_factor
#print axioms distinct_collision
#print axioms marked_first_dominates
end MultiHubSubcritical64
