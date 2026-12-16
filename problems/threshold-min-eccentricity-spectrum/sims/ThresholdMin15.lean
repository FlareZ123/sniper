import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace ThresholdMin15

-- A=a-1, and B=b(4c+t), L=(t-2)c-t, S=A+c.
def s (A c : Int) := A+c
def B (b c t : Int) := b*(4*c+t)
def L (c t : Int) := (t-2)*c-t

def det3 (a b c d e f g h i : Int) := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

-- Literal 4x4 quotient determinant by expansion in the first row.
def det4 (A b c t x : Int) : Int :=
  (x-2*A)*det3 x (-2*c) (-t) (-2*b) (x-2*(c-1)) (-t) (-b) (-c) (x-t+1) +
  (-2*c)*det3 0 x (-t) (-2*(A+1)) (-2*b) (-t) (-(A+1)) (-b) (x-t+1) -
  (-t)*det3 0 x (-2*c) (-2*(A+1)) (-2*b) (x-2*(c-1)) (-(A+1)) (-b) (-c)

def quartic (A b c t x : Int) : Int :=
  x^4+(3-2*s A c-t)*x^3+((t-6)*s A c-B b c t-3*t+2)*x^2+
  2*(A*B b c t+b*L c t+(t-2)*s A c-t)*x-4*A*b*L c t

theorem quartic_det (A b c t x : Int) : det4 A b c t x=quartic A b c t x := by
  unfold det4 det3 quartic s B L
  grind

def cubic (u c t x : Int) := x^3-(2*c+t-3)*x^2+((t-2)*c-2*t+2-u*(4*c+t))*x+2*u*L c t

theorem cubic_det (u c t x : Int) :
  det3 x (-2*c) (-t) (-2*u) (x-2*(c-1)) (-t) (-u) (-c) (x-t+1)=cubic u c t x := by
  unfold det3 cubic L; grind

theorem singleton_merge (b c t x : Int) : quartic 0 b c t x=x*cubic (b+1) c t x := by
  unfold quartic cubic s B L; grind

-- Vieta inverse for the four nontrivial eigenvalues, with auxiliary C.
-- The condition on A reduces to a quadratic, not an unrestricted quartic search.
theorem inverse_coefficients (A b c t e1 e2 e3 e4 C : Int) (hA : 0<A) :
  (e1=2*s A c+t-3 ∧ e2=(t-6)*s A c-B b c t-3*t+2 ∧
   e3= -2*(A*B b c t+b*L c t+(t-2)*s A c-t) ∧ e4= -4*A*b*L c t ∧
   2*C= -e3-2*(t-2)*s A c+2*t) ↔
  (e1=2*s A c+t-3 ∧ e2=(t-6)*s A c-B b c t-3*t+2 ∧
   4*B b c t*A*A-4*C*A-e4=0 ∧ e4= -4*A*b*L c t ∧
   2*C= -e3-2*(t-2)*s A c+2*t) := by
  constructor
  · rintro ⟨h1,h2,h3,h4,h5⟩
    refine ⟨h1,h2,?_,h4,h5⟩
    grind
  · rintro ⟨h1,h2,h3,h4,h5⟩
    have he : A*(4*C)=A*(4*(A*B b c t+b*L c t)) := by grind
    have he' := Int.eq_of_mul_eq_mul_left (by omega : A≠0) he
    refine ⟨h1,h2,?_,h4,h5⟩
    grind

theorem integral_quartic_factor (A b c t e1 e2 e3 e4 q u v w : Int)
  (h1 : e1= -q+u+v+w) (h2 : e2= -q*u-q*v-q*w+u*v+u*w+v*w)
  (h3 : e3= -q*u*v-q*u*w-q*v*w+u*v*w) (h4 : e4= -q*u*v*w)
  (h5 : e1=2*s A c+t-3) (h6 : e2=(t-6)*s A c-B b c t-3*t+2)
  (h7 : e3= -2*(A*B b c t+b*L c t+(t-2)*s A c-t)) (h8 : e4= -4*A*b*L c t) (x : Int) :
  quartic A b c t x=(x+q)*(x-u)*(x-v)*(x-w) := by
  unfold quartic; grind

theorem L_nonneg_quartic (A b c t e4 : Int) (hA : 0<A) (hb : 0<b)
  (he : e4= -4*A*b*L c t) (h4 : e4≤0) : 0≤L c t := by
  apply Classical.byContradiction
  intro hn
  have hneg : L c t<0 := by omega
  have hpos : 0<4*A*b := Int.mul_pos (Int.mul_pos (by decide) hA) hb
  have h := Int.mul_neg_of_pos_of_neg hpos hneg
  grind

theorem L_nonneg_cubic (u c t e3 : Int) (hu : 0<u)
  (he : -e3=2*u*L c t) (h3 : e3≤0) : 0≤L c t := by
  apply Classical.byContradiction
  intro hn
  have hneg : L c t<0 := by omega
  have hpos : 0<2*u := Int.mul_pos (by decide) hu
  have h := Int.mul_neg_of_pos_of_neg hpos hneg
  grind

theorem L_bound (c t : Int) (hc : 0<c) (ht : 0<t) (h : 0≤L c t) :
  2≤c ∧ 3≤t ∧ 2≤(c-1)*(t-2) := by
  have ht3 : 3≤t := by
    apply Classical.byContradiction
    intro hn
    have hneg : (t-2)*c≤0 := Int.mul_nonpos_of_nonpos_of_nonneg (by omega) (by omega)
    unfold L at h
    omega
  have hc2 : 2≤c := by
    apply Classical.byContradiction
    intro hn
    have h1 : c=1 := by omega
    unfold L at h
    rw [h1] at h
    omega
  have he : (c-1)*(t-2)=L c t+2 := by unfold L; grind
  exact ⟨hc2,ht3,by omega⟩

-- The exact zero condition for a canonical connected H final clique run.
theorem zero_exception (k t : Int) (hk : 0<k) (ht : 0<t) :
  (t-2)*k=t ↔ (k=3 ∧ t=3) ∨ (k=2 ∧ t=4) := by
  constructor
  · intro h
    have hb := L_bound k t hk ht (by unfold L; omega)
    have he : (t-2)*(k-1)=2 := by grind
    have ht4 : t≤4 := by
      apply Classical.byContradiction
      intro hn
      have hp : 0≤(t-2)*(k-2) := Int.mul_nonneg (by omega) (by omega)
      grind
    have htcases : t=3 ∨ t=4 := by omega
    rcases htcases with h3|h4
    · left; rw [h3] at h; omega
    · right; rw [h4] at h; omega
  · rintro (⟨rfl,rfl⟩|⟨rfl,rfl⟩) <;> decide

-- Infinite integral standard-min family with c=2,t=4, roots 0,A,2A+8,-A-3.
theorem family_factor (A b x : Int) (hb : 12*b=(A+2)*(A+5)) :
  quartic A b 2 4 x=x*(x-A)*(x-2*A-8)*(x+A+3) := by
  unfold quartic s B L; grind

theorem family_one (k x : Int) :
  quartic (12*k+7) ((12*k+9)*(k+1)) 2 4 x=
    x*(x-(12*k+7))*(x-2*(12*k+7)-8)*(x+(12*k+7)+3) :=
  family_factor _ _ _ (by grind)

theorem family_two (k x : Int) :
  quartic (12*k+10) ((12*k+15)*(k+1)) 2 4 x=
    x*(x-(12*k+10))*(x-2*(12*k+10)-8)*(x+(12*k+10)+3) :=
  family_factor _ _ _ (by grind)

theorem family_positive (k : Int) (hk : 0≤k) :
  0<12*k+7 ∧ 0<12*k+10 ∧ 0<(12*k+9)*(k+1) ∧ 0<(12*k+15)*(k+1) := by
  exact ⟨by omega,by omega,Int.mul_pos (by omega) (by omega),Int.mul_pos (by omega) (by omega)⟩

theorem example_min (x : Int) : quartic 6 3 2 4 x=x*(x-4)*(x-19)*(x+6) := by
  unfold quartic s B L; grind

-- Exact edge counts multiplied by 2. H=K_c join (K_a union I_b).
def edges3 (a b c : Int) := (a+c)*(a+c-1)+2*b*c
-- H=K_c join I_u.
def edges2 (u c : Int) := c*(c-1)+2*u*c

theorem recover_three_runs (a b c a' b' c' : Int) (hb : 0<b)
  (hn : a+b+c=a'+b'+c') (hclique : a+c=a'+c') (he : edges3 a b c=edges3 a' b' c') :
  a=a' ∧ b=b' ∧ c=c' := by
  have hbb : b=b' := by omega
  have he' : b*c=b*c' := by
    unfold edges3 at he
    rw [← hbb,← hclique] at he
    grind
  have hcc := Int.eq_of_mul_eq_mul_left (by omega : b≠0) he'
  exact ⟨by omega,hbb,hcc⟩

theorem recover_two_runs (u c u' c' : Int) (hn : u+c=u'+c') (hc : c=c') : u=u' ∧ c=c' := ⟨by omega,hc⟩

theorem distinguish_two_three (a b c u d : Int) (ha : 1<a) (hb : 0<b)
  (hn : a+b+c=u+d) (hneg : a+c-2=d-1) : edges3 a b c<edges2 u d := by
  have he : d=a+c-1 := by omega
  have hu : u=b+1 := by omega
  have hpos : 0<2*b*(a-1) := Int.mul_pos (Int.mul_pos (by decide) hb) (by omega)
  have h : edges2 u d-edges3 a b c=2*b*(a-1) := by
    rw [he,hu]; unfold edges2 edges3; grind
  omega

-- Integer-scaled reduced recurrence at x=-1/2 (lambda=-1).
def Opp (P V : Int) : Prop := (0<P ∧ V<0) ∨ (P<0 ∧ 0<V)
def DState (P V : Int) : Prop := (0<V ∧ P< -2*V) ∨ (V<0 ∧ -2*V<P)
def IState (P V : Int) : Prop := (0<P ∧ V< -2*P) ∨ (P<0 ∧ -2*P<V)

theorem first_I_half (k : Int) (hk : 2≤k) : IState (-1) (-1+2*k) := by
  right; omega

theorem first_D_half (k : Int) (hk : 2≤k) : DState (1-2*k) 1 := by
  left; omega

theorem D_to_I_half (P V k : Int) (hk : 0<k) (h : DState P V) : IState (-P) (-V+2*k*P) := by
  rcases h with ⟨hv,hp⟩|⟨hv,hp⟩
  · left
    have he : 0≤(k-1)*(-P) := Int.mul_nonneg (by omega) (by omega)
    grind
  · right
    have he : 0≤(k-1)*P := Int.mul_nonneg (by omega) (by omega)
    grind

theorem I_to_D_half (P V k : Int) (hk : 0<k) (h : IState P V) : DState (P-2*k*V) V := by
  rcases h with ⟨hp,hv⟩|⟨hp,hv⟩
  · right
    have he : 0≤(k-1)*(-V) := Int.mul_nonneg (by omega) (by omega)
    grind
  · left
    have he : 0≤(k-1)*V := Int.mul_nonneg (by omega) (by omega)
    grind

theorem terminal_half (P V t : Int) (ht : 0<t) (h : DState P V) : -t*(P+V)≠0 := by
  have hn : P+V≠0 := by rcases h with h|h <;> omega
  intro hzero
  rcases Int.mul_eq_zero.mp hzero with hzero|hzero <;> omega

-- Reduced recurrence at x=-1 (lambda=-2).
theorem first_I_minus_one (k : Int) (hk : 2≤k) : Opp (-1) (k-1) := by right; omega

theorem first_D_minus_one (k : Int) (hk : 2≤k) : -k≠0 := by omega

theorem D_to_I_minus_one (P k : Int) (hp : P≠0) (hk : 0<k) : Opp (-P) (k*P) := by
  have h : P<0 ∨ 0<P := by omega
  rcases h with h|h
  · left; exact ⟨by omega,Int.mul_neg_of_pos_of_neg hk h⟩
  · right; exact ⟨by omega,Int.mul_pos hk h⟩

theorem I_to_D_minus_one (P V k : Int) (hk : 0<k) (h : Opp P V) : -k*V≠0 := by
  intro he
  rcases Int.mul_eq_zero.mp he with he|he
  · omega
  · rcases h with h|h <;> omega

theorem terminal_minus_one (P t : Int) (ht : 0<t) (hp : P≠0) : -(t+2)*P≠0 := by
  intro he; rcases Int.mul_eq_zero.mp he with he|he <;> omega

#print axioms quartic_det
#print axioms cubic_det
#print axioms singleton_merge
#print axioms inverse_coefficients
#print axioms integral_quartic_factor
#print axioms L_nonneg_quartic
#print axioms L_nonneg_cubic
#print axioms L_bound
#print axioms zero_exception
#print axioms family_factor
#print axioms family_one
#print axioms family_two
#print axioms family_positive
#print axioms example_min
#print axioms recover_three_runs
#print axioms recover_two_runs
#print axioms distinguish_two_three
#print axioms first_I_half
#print axioms first_D_half
#print axioms D_to_I_half
#print axioms I_to_D_half
#print axioms terminal_half
#print axioms first_I_minus_one
#print axioms first_D_minus_one
#print axioms D_to_I_minus_one
#print axioms I_to_D_minus_one
#print axioms terminal_minus_one
end ThresholdMin15
