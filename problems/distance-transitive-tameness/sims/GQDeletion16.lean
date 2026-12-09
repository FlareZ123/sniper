import Std

/-!
Scalar core for the distance-regular point-perp-deletion classification.
The geometric counting reductions are proved in the accompanying manuscript.
All variables are integers; the positivity hypotheses encode thick GQ parameters.
-/
namespace GQDeletion16

def z (q t : Int) : Int := t*(q*q-q+1)-q
def d (q t : Int) : Int := (q-1)*t+q
def b (q t : Int) : Int := (q-2)*t+q

theorem cancel_positive (a c : Int) (ha : a ≠ 0) (h : a*c=0) : c=0 :=
  (Int.mul_eq_zero.mp h).resolve_left ha

theorem d2_center_relation (q t f : Int) (ht : 2 ≤ t)
    (h1 : f*z q t=q*(t+1)*(t-1))
    (h2 : f*(f-1)*z q t=t*(t+1)*(t-1)) :
    q*(f-1)=t := by
  have he : (t+1)*(t-1)*(q*(f-1)-t)=0 := by
    calc
      _ = (f-1)*(q*(t+1)*(t-1))-t*(t+1)*(t-1) := by grind
      _ = (f-1)*(f*z q t)-f*(f-1)*z q t := by rw [← h1, ← h2]
      _ = 0 := by grind
  have hn : (t+1)*(t-1) ≠ 0 := by
    apply Int.mul_ne_zero <;> omega
  have hh := cancel_positive _ _ hn he
  omega

theorem d2_factor_identity (q t : Int) :
    (q+t)*z q t-q*q*(t+1)*(t-1)
      = -(q-1)*t*(t-q*q) := by
  unfold z
  grind

theorem d2_classification (q t f : Int) (hq : 2 ≤ q) (ht : 2 ≤ t)
    (h1 : f*z q t=q*(t+1)*(t-1))
    (h2 : f*(f-1)*z q t=t*(t+1)*(t-1)) :
    t=q*q := by
  have hrel := d2_center_relation q t f ht h1 h2
  have hqf : q*f=q+t := by
    calc
      _ = q*(f-1)+q := by grind
      _ = q+t := by rw [hrel]; omega
  have he : (q+t)*z q t-q*q*(t+1)*(t-1)=0 := by
    calc
      _ = q*(f*z q t)-q*(q*(t+1)*(t-1)) := by rw [← hqf]; grind
      _ = 0 := by rw [h1]; grind
  rw [d2_factor_identity] at he
  have hn : -(q-1)*t ≠ 0 := by
    apply Int.mul_ne_zero <;> omega
  have hh := cancel_positive _ _ hn he
  omega

theorem d3_center_relation (q t a s : Int) (hq : 2 ≤ q) (ht : 2 ≤ t)
    (h1 : a*(z q t-s)+(t+1)*s=q*(t+1)*(t-1))
    (h2 : a*(a-1)*(z q t-s)+(t+1)*t*s=t*(t+1)*(t-1)) :
    (q-1)*a=t-1 := by
  have hp : (a+t)*(a*(z q t-s)+(t+1)*s) -
      (a*(a-1)*(z q t-s)+(t+1)*t*s) =
      a*(t+1)*z q t := by grind
  rw [h1,h2] at hp
  have he : (t+1)*((q-1)*t*((q-1)*a-(t-1)))=0 := by
    calc
      _ = a*(t+1)*z q t -
        ((a+t)*(q*(t+1)*(t-1))-t*(t+1)*(t-1)) := by unfold z; grind
      _ = 0 := by rw [hp]; grind
  have hna : t+1 ≠ 0 := by omega
  have hnb : (q-1)*t ≠ 0 := by apply Int.mul_ne_zero <;> omega
  have h := cancel_positive _ _ hna he
  have h' := cancel_positive _ _ hnb h
  omega

theorem d3_square_identity (q t : Int) :
    b q t*z q t-(q-1)*(q-1)*t*d q t = -(q-t)*(q-t) := by
  unfold b z d
  grind

theorem d3_classification (q t a s : Int) (hq : 2 ≤ q) (ht : 2 ≤ t)
    (h1 : a*(z q t-s)+(t+1)*s=q*(t+1)*(t-1))
    (h2 : a*(a-1)*(z q t-s)+(t+1)*t*s=t*(t+1)*(t-1))
    (hcover : s*d q t=z q t)
    (hintersection : s*(t+1-a)=(q-1)*t) :
    t=q := by
  have hrel := d3_center_relation q t a s hq ht h1 h2
  have hb : (q-1)*(t+1-a)=b q t := by
    calc
      _ = (q-1)*(t+1)-(q-1)*a := by grind
      _ = b q t := by rw [hrel]; unfold b; grind
  have hs : s*b q t=(q-1)*(q-1)*t := by
    calc
      _ = (q-1)*(s*(t+1-a)) := by rw [← hb]; grind
      _ = _ := by rw [hintersection]; grind
  have he : b q t*z q t-(q-1)*(q-1)*t*d q t=0 := by
    calc
      _ = b q t*(s*d q t)-(s*b q t)*d q t := by rw [hcover,hs]
      _ = 0 := by grind
  rw [d3_square_identity] at he
  rcases Int.mul_eq_zero.mp he with h | h <;> omega

theorem d3_fiber_size (q s : Int) (hq : 2 ≤ q)
    (hcover : s*d q q=z q q) : s=q-1 := by
  have he : (s-(q-1))*(q*q)=0 := by
    calc
      _ = s*d q q-z q q := by unfold d z; grind
      _ = 0 := by rw [hcover]; grind
  have hn : q*q ≠ 0 := by apply Int.mul_ne_zero <;> omega
  have hh := (Int.mul_eq_zero.mp he).resolve_right hn
  omega

-- At t=q, removing the q-1 fiber-mates exhausts the second factorial moment.
theorem d3_residual_second_moment (q : Int) :
    (q+1)*q*(q-1)-(q-1)*(q+1)*q=0 := by grind

theorem d3_residual_first_moment (q : Int) :
    q*(q+1)*(q-1)-(q-1)*(q+1)=z q q-(q-1) := by
  unfold z
  grind

#print axioms d2_center_relation
#print axioms d2_factor_identity
#print axioms d2_classification
#print axioms d3_center_relation
#print axioms d3_square_identity
#print axioms d3_classification
#print axioms d3_fiber_size
#print axioms d3_residual_second_moment
#print axioms d3_residual_first_moment


/-- Any deficient Hall rectangle in the one-free-block pattern saturates
    its free total and its occupied total.  Here `s=q-1`, `t` is the
    occupied block count, `u` the free total and `v` the occupied total. -/
theorem one_free_hall_saturation (s t u v : Int) (ht : 2 ≤ t)
    (hbase : v ≤ t*(s-1)) (hcross : v ≤ t*(2*s-u))
    (hdefect : s+t*(s-1)+1 ≤ u+v) :
    u=s+1 ∧ v=t*(s-1) := by
  have hu : s+1 ≤ u := by omega
  have ht1 : 0 < t-1 := by omega
  have hz : (t-1)*(u-(s+1)) ≤ 0 := by
    have he : (t-1)*(u-(s+1)) =
      (s+t*(s-1)+1)-(u+t*(2*s-u)) := by grind
    rw [he]
    omega
  have hnot : ¬ s+1 < u := by
    intro hh
    have hp : 0 < u-(s+1) := by omega
    have := Int.mul_pos ht1 hp
    omega
  have heq : u=s+1 := by omega
  exact ⟨heq, by omega⟩

theorem one_free_hall_local (s a b x y : Int)
    (hab : a+b=s+1) (hxy : x+y=s-1)
    (hx : x ≤ s-b) (hy : y ≤ s-a) :
    x=a-1 ∧ y=b-1 := by omega

theorem one_free_hall_no_plus_small (q a b : Int)
    (hq : q ≤ 3) (hab : a+b=q) (ha : 2 ≤ a) (hb : 2 ≤ b) :
    False := by omega

/-- Cardinality comparison for a fiber whose vertices are pairwise distance 3. -/
theorem regular_point_parameter_bound (q t : Int) (hq : 2 ≤ q) (ht : 2 ≤ t)
    (h : t*d q t ≤ q*q*t) : t ≤ q := by
  by_cases hn : t ≤ q
  · exact hn
  · have hp : 0 < t-q := by omega
    have hq1 : 0 < q-1 := by omega
    have htp : 0 < t := by omega
    have hpos : 0 < t*((q-1)*(t-q)) := Int.mul_pos htp (Int.mul_pos hq1 hp)
    have he : t*((q-1)*(t-q)) = t*d q t-q*q*t := by unfold d; grind
    rw [he] at hpos
    omega

#print axioms one_free_hall_saturation
#print axioms one_free_hall_local
#print axioms one_free_hall_no_plus_small
#print axioms regular_point_parameter_bound

end GQDeletion16
