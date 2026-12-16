import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace ThresholdFixedB4

def gap (s u v b c : Int) : Prop :=
  0 < s ∧ 0 < u ∧ 0 < v ∧ 0 < b ∧ 0 < c ∧
  c*s*(s+1) = u*v*(2*s+u+v+c+1) ∧
  u*b*c = s*(s+1)*(u+c)

def a0 (s : Int) := s*(s+1)
def T (s u v : Int) := 2*s+u+v+1

theorem gap_denominator (s u v b c : Int) (h : gap s u v b c) : 0 < a0 s-u*v := by
  obtain ⟨hs,hu,hv,hb,hc,h1,h2⟩ := h
  have hp := Int.mul_pos (Int.mul_pos hu hv) (show 0<T s u v by unfold T; omega)
  have he : c*(a0 s-u*v)=u*v*T s u v := by unfold a0 T; grind
  exact Int.pos_of_mul_pos_right (he ▸ hp) hc

theorem v_lt_b (s u v b c : Int) (h : gap s u v b c) : v < b := by
  have hd := gap_denominator s u v b c h
  obtain ⟨hs,hu,hv,hb,hc,h1,h2⟩ := h
  have hpos : 0<c*(a0 s-u*v)+u*a0 s := Int.add_pos
    (Int.mul_pos hc hd) (Int.mul_pos hu (Int.mul_pos hs (by omega)))
  have he : u*c*(b-v) = c*(a0 s-u*v)+u*a0 s := by unfold a0; grind
  have hh := Int.pos_of_mul_pos_right (he.symm ▸ hpos) (Int.mul_pos hu hc)
  omega

-- Eliminate c without division, then cancel its positive value.
theorem eliminated (s u v b c : Int) (h : gap s u v b c) :
  b*v*u*T s u v = s*(s+1)*(s+v)*(s+v+1) := by
  obtain ⟨hs,hu,hv,hb,hc,h1,h2⟩ := h
  have hA : c*(a0 s-u*v)=u*v*T s u v := by unfold a0 T; grind
  have hB : c*(b*u-a0 s)=u*a0 s := by
    calc
      _ = u*b*c-c*a0 s := by grind only
      _ = _ := by rw [h2]; unfold a0; grind only
  have he : (b*u-a0 s)*(u*v*T s u v)=(a0 s-u*v)*(u*a0 s) := by
    rw [← hA, ← hB]; ac_rfl
  have hid : (b*u-a0 s)*(u*v*T s u v)-(a0 s-u*v)*(u*a0 s) =
      u*(b*v*u*T s u v-s*(s+1)*(s+v)*(s+v+1)) := by
    simp only [a0,T]; grind only
  rw [he,Int.sub_self] at hid
  exact Int.sub_eq_zero.mp ((Int.mul_eq_zero.mp hid.symm).resolve_left (by omega))

def X (s v : Int) := 2*s+v+1
def Y (s u v : Int) := 2*u+X s v
def quartic (b v x : Int) := (x*x-(v+1)*(v+1))*(x*x-(v-1)*(v-1))+4*b*v*x*x

theorem quartic_identity (s u v b : Int) :
  4*b*v*Y s u v*Y s u v-quartic b v (X s v)=
  16*(b*v*u*T s u v-s*(s+1)*(s+v)*(s+v+1)) := by
  simp only [X,Y,quartic,T]; grind only

theorem quartic_necessary (s u v b c : Int) (h : gap s u v b c) :
  (2*b*v*Y s u v)*(2*b*v*Y s u v)=b*v*quartic b v (X s v) := by
  have he := eliminated s u v b c h
  have hq := quartic_identity s u v b
  rw [he, Int.sub_self, Int.mul_zero] at hq
  have heq := Int.sub_eq_zero.mp hq
  calc
    _ = b*v*(4*b*v*Y s u v*Y s u v) := by grind only
    _ = _ := by rw [heq]

theorem quartic_coeffs (b v x : Int) :
  quartic b v x=x*x*x*x+(4*b*v-2*(v*v+1))*x*x+(v*v-1)*(v*v-1) := by
  unfold quartic; grind

theorem quartic_disc (b v : Int) :
  (4*b*v-2*(v*v+1))*(4*b*v-2*(v*v+1))-4*(v*v-1)*(v*v-1)=16*v*(b-v)*(b*v-1) := by grind

theorem quartic_nondegenerate (b v : Int) (hv : 2≤v) (hb : v<b) :
  0<(v*v-1)*(v*v-1) ∧
  0<(4*b*v-2*(v*v+1))*(4*b*v-2*(v*v+1))-4*(v*v-1)*(v*v-1) := by
  have hvv : 0<v*v-1 := by
    have h := Int.mul_pos (show 0<v-1 by omega) (show 0<v+1 by omega)
    grind
  have hbv : 0<b*v-1 := by
    have h := Int.mul_pos (show 0<b-1 by omega) (show 0<v by omega)
    grind
  rw [quartic_disc]
  exact ⟨Int.mul_pos hvv hvv,Int.mul_pos (Int.mul_pos (Int.mul_pos (by decide) (by omega)) (by omega)) hbv⟩

-- v=1 degenerates to a Pell equation after setting k=s+1.
theorem pell_necessary (s u b c : Int) (h : gap s u 1 b c) :
  b*(u+s+1)*(u+s+1)=(s+1)*(s+1)*((s+1)*(s+1)+b-1) := by
  have h1 := eliminated s u 1 b c h
  unfold T at h1
  grind

-- The Pell family uses k^2-b*q^2=1-b, c(b-1)=k(k+q).
-- The source gap parameters are s=k-1, u=k(q-1), v=1.
theorem pell_gap (b k q c : Int) (hb : 1<b) (hkq : q<k) (hq : 1<q)
  (hn : k*k-b*q*q=1-b) (hc : c*(b-1)=k*(k+q)) :
  gap (k-1) (k*(q-1)) 1 b c := by
  have hk : 0<k := by omega
  have hcpos : 0<c := Int.pos_of_mul_pos_left (hc.symm ▸ Int.mul_pos hk (show 0<k+q by omega)) (by omega)
  have hu : 0<k*(q-1) := Int.mul_pos hk (by omega)
  have eq1 : (b-1)*(c*(k-1)*((k-1)+1) - k*(q-1)*1*(2*(k-1)+k*(q-1)+1+c+1))=0 := by grind
  have eq2 : (b-1)*(k*(q-1)*b*c-(k-1)*((k-1)+1)*(k*(q-1)+c))=0 := by grind
  have hne : b-1≠0 := by omega
  have hg1 := (Int.mul_eq_zero.mp eq1).resolve_left hne
  have hg2 := (Int.mul_eq_zero.mp eq2).resolve_left hne
  exact ⟨by omega,hu,by decide,by omega,hcpos,by omega,by omega⟩

theorem pell_step (b k q p r : Int) (h1 : k*k-b*q*q=1-b) (h2 : p*p-b*r*r=1) :
  (p*k+b*r*q)*(p*k+b*r*q)-b*(r*k+p*q)*(r*k+p*q)=1-b := by grind

theorem pell_congruence (b k q P R : Int) :
  ((1+(b-1)*P)*k+b*((b-1)*R)*q)-k=(b-1)*(P*k+b*R*q) ∧
  (((b-1)*R)*k+(1+(b-1)*P)*q)-q=(b-1)*(R*k+P*q) := by
  constructor <;> grind only

#print axioms gap_denominator
#print axioms v_lt_b
#print axioms eliminated
#print axioms quartic_identity
#print axioms quartic_necessary
#print axioms quartic_coeffs
#print axioms quartic_disc
#print axioms quartic_nondegenerate
#print axioms pell_necessary
#print axioms pell_gap
#print axioms pell_step
#print axioms pell_congruence
end ThresholdFixedB4
