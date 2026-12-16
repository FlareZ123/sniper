import Std

namespace ForestEndpointSupport74

-- The Q=2 margin is weaker by at most g; each nonzero paired weight
-- or competitor has order at least g, restoring the common B+H window.
theorem common_window_margins (a b u v g B1 B S M c H : Nat)
    (hS : S = a+b) (hM : M = S+B+c) (hc : 0 < c)
    (hH : H=u+v) (hu : u<b) (hb : b+v<B1)
    (hg1 : g<=u) (hg2 : g<=v) (hg : 0<g)
    (hB : B1<=B) (hT : B+B1<=S+g) :
    H<B1 ∧ H<a ∧ H<S ∧ B+H<S+g ∧ B+H<M-S+a ∧
    B+H<2*(M-(a+u)) ∧ S<M-(b+v) ∧ B+H<M+b := by omega

-- Carry bound valid at arbitrary depth. P can be p^r, and no induction
-- on the number of exponents depends on the extension degree.
theorem bounded_carry (p P c incoming outgoing : Nat)
    (hp : 2<=p) (hP : 0<P) (hc : c<=(p-1)*P)
    (hi : incoming<P) (he : c+incoming=p*outgoing) : outgoing<P := by
  have hpp : (p-1)*P+P=p*P := by
    calc
      (p-1)*P+P = (p-1+1)*P := by simp [Nat.add_mul]
      _ = p*P := by congr 1; omega
  have hlt : p*outgoing < p*P := by omega
  exact Nat.lt_of_mul_lt_mul_left hlt

-- Standard geometric-digit upper bound without field machinery.
theorem digit_bound_step (p P z c : Nat)
    (hp : 2<=p) (hP : 0<P) (hz : z<P) (hc : c<p) :
    p*z+c<p*P := by
  have hz1 : z+1<=P := by omega
  have hm := Nat.mul_le_mul_left p hz1
  rw [Nat.mul_add,Nat.mul_one] at hm
  omega

-- All possible active leading digits before H+r*d fit in the linear
-- (single inner cut) region and within the common transfer window.
theorem visible_linear_window (H d r B1 B g : Nat)
    (hB1 : H<B1) (hB : B1<=B) (hr : r*d<=H) :
    H+r*d<=B+H ∧ H+r*d<2*B1+g := by omega

-- Counting two residue supports: one deleted positive gap g can add at
-- most one to the total; all remaining classes are among Q active classes
-- together with the residue of zero.
theorem support_count (d L R Q u v : Nat)
    (hL : d*L<=(Q+1)*(u+d)+d)
    (hR : d*R<=(Q+1)*(v+d)) :
    d*(L+R+Q)<=(Q+1)*(u+v)+(3*Q+3)*d := by
  rw [Nat.mul_add,Nat.mul_add]
  rw [Nat.mul_add] at hL hR
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.one_mul] at hL hR ⊢
  rw [Nat.mul_comm d Q]
  omega

-- Real mass budget converted to a strict inequality on integer counts.
-- In particular, even one missing outer-gap coefficient does not affect
-- the hull contradiction.
theorem mass_hull (d f Q g H I : Nat)
    (hd : 0<d) (hQ : 2<=Q) (hg : 0<g)
    (hH : d+g<=H) (hmass : (Q+1)*H<f*d+g)
    (hcount : d*I<=(Q+1)*H+(3*Q+3)*d) :
    Q+1<f ∧ I<4*f := by
  have hm := Nat.mul_le_mul_left (Q+1) hH
  rw [Nat.mul_add] at hm
  have hgg : g<=(Q+1)*g := by
    have hh := Nat.mul_le_mul_right g (show 1<=Q+1 by omega)
    simpa using hh
  have hqd : (Q+1)*d < f*d := by omega
  have hqf := Nat.lt_of_mul_lt_mul_right hqd
  have hgg2 : 2*g<=(Q+1)*g := Nat.mul_le_mul_right g (by omega)
  have hplus : (Q+1)*d+g<f*d := by omega
  have hcount2 : d*I< f*d+g+(3*Q+3)*d := by omega
  have hh : f*d+g+(3*Q+3)*d < (2*f+2*Q+2)*d := by
    have h1 : (3*Q+3)*d=3*(Q*d)+3*d := by
      rw [Nat.add_mul,Nat.mul_assoc]
    have h2 : (2*f+2*Q+2)*d=2*(f*d)+2*(Q*d)+2*d := by
      rw [Nat.add_mul,Nat.add_mul,Nat.mul_assoc,Nat.mul_assoc]
    rw [h1,h2]
    rw [Nat.add_mul,Nat.one_mul] at hplus
    omega
  have hI : I<2*f+2*Q+2 := by
    have hlt := Nat.lt_trans hcount2 hh
    rw [Nat.mul_comm d I] at hlt
    exact Nat.lt_of_mul_lt_mul_right hlt
  exact ⟨hqf,by omega⟩

-- Basic mass estimate from the ordered cuts and positive center.
theorem mass_from_cuts (Q H B1 B S g c f d : Nat)
    (hB1 : H<B1) (hB : B1<=B) (hT : Q*B1<=S+g)
    (hc : 0<c) (hM : f*d=S+B+c) :
    (Q+1)*H<f*d+g := by
  have hq := Nat.mul_le_mul_left Q (show H<=B1 by omega)
  rw [Nat.add_mul,Nat.one_mul]
  omega

#print axioms common_window_margins
#print axioms bounded_carry
#print axioms digit_bound_step
#print axioms visible_linear_window
#print axioms support_count
#print axioms mass_hull
#print axioms mass_from_cuts

end ForestEndpointSupport74
