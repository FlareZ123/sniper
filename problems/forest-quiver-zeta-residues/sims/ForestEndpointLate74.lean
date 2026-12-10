import Std

namespace ForestEndpointLate74

-- The exact correction window needs only these scalar margins.
theorem common_margins (a b u v H S B1 B E M c g : Nat)
    (hH : H=u+v) (hS : S=a+b) (hu : u<b) (hv : b+v<B1)
    (hB : B1<=B) (hT : B+B1<=S+E) (hE : E<=H)
    (hM : M=S+B+c) (hc : 0<c) (hg : g<=u) :
    H<B1 ∧ H<S ∧ H<M-S+a ∧ H<M-(b+v) ∧ H<M-(a+u) := by omega

theorem deep_margins (a b u v H S B1 B E M c g : Nat)
    (hH : H=u+v) (hS : S=a+b) (hu : u<b) (hv : b+v<B1)
    (hB : B1<=B) (hT : B+2*B1<=S+E) (hE : E<=H)
    (hM : M=S+B+c) (hc : 0<c) (hg : g<=u) :
    H<B1 ∧ B+H<S ∧ H<a ∧ B+H<M-S+a ∧
      B+H<2*(M-(a+u)) ∧ S<M-(b+v) := by omega
theorem mass_bound (Q H B1 B S E M c : Nat)
    (hB1 : H<B1) (hB : B1<=B) (hT : Q*B1<=S+E)
    (hE : E<=H) (hM : M=S+B+c) (hc : 0<c) : Q*H<M := by
  have h := Nat.mul_le_mul_left Q (show H<=B1 by omega)
  omega

theorem count_hull (Q k f I : Nat) (hQ : 3<=Q) (hk : 2<=k)
    (hprod : Q*(k-1)<f) (hI : I<=(Q+2)*k+Q+3) : I<=4*f := by
  have hQprod := Nat.mul_le_mul_left Q (show 1<=k-1 by omega)
  have hQf : Q<f := by omega
  have hkEq : k=(k-1)+1 := by omega
  have hQk : Q*k=Q*(k-1)+Q := by
    calc
      Q*k=Q*((k-1)+1) := congrArg (fun x => Q*x) hkEq
      _ = Q*(k-1)+Q := by simp [Nat.mul_add]
  rw [Nat.add_mul, hQk] at hI
  by_cases hk2 : k=2
  · omega
  · have hk3 : 3<=k := by omega
    have hQp := Nat.mul_le_mul_right (k-2) hQ
    have hQk2 : Q*(k-1)=Q*(k-2)+Q := by
      calc
        Q*(k-1)=Q*((k-2)+1) := congrArg (fun x => Q*x) (by omega)
        _ = Q*(k-2)+Q := by simp [Nat.mul_add]
    have hsum : Q+k<f := by omega
    omega

theorem visible (H d B1 B E g : Nat) (hd : d+g<=H)
    (hB1 : H<B1) (hB : B1<=B) (hg : 0<g) :
    H+d<=B+H+g ∧ H+d<2*B1+E := by omega

theorem all_even_q_bound (Q f B1 w H M : Nat)
    (hB1 : H<B1) (hw : w<B1) (hM : M=f*(B1+w))
    (hQ : (Q+1)*B1<M+H) : Q<2*f := by
  have hp := Nat.mul_le_mul_left f (show w<=B1 by omega)
  rw [Nat.mul_add] at hM
  rw [Nat.add_mul] at hQ
  have hlt : Q*B1<(2*f)*B1 := by
    rw [Nat.mul_assoc]
    omega
  exact Nat.lt_of_mul_lt_mul_right hlt

theorem odd_equality_mass (Q f r g B1 w B T S M c : Nat)
    (hf : 2<=f) (hg : 0<g) (hQ : Q+1=2*f) (hr : r=2*f)
    (hB1 : r*g<B1) (hw : w+g=r*g) (hB : B+2*g=B1+r*g)
    (hT : Q*B1<=T) (hS : T=S+r*g) (hMass : M=S+B+c)
    (hM : M=f*(B1+w)) : False := by
  have hQb : Q*B1+B1=2*f*B1 := by
    calc
      Q*B1+B1=(Q+1)*B1 := by simp [Nat.add_mul]
      _=2*f*B1 := by rw [hQ]
  have hmlo : 2*f*B1<=M+2*g := by omega
  have hg2 := Nat.mul_le_mul_right g hf
  have hfpos : 0<f := by omega
  have hfw : f*w+f*g=f*(r*g) := by
    calc
      f*w+f*g=f*(w+g) := by rw [Nat.mul_add]
      _=f*(r*g) := by rw [hw]
  have hhi := Nat.mul_lt_mul_of_pos_left hB1 hfpos
  rw [Nat.mul_add] at hM
  have hMul : 2*f*B1=2*(f*B1) := by simp [Nat.mul_assoc]
  omega

-- Parity-guaranteed events spaced 2*g necessarily meet this terminal window.
theorem terminal_visibility (w g E s : Nat) (hg : 0<g) (hE : E<=w+g)
    (hs : s=E ∨ s=E+g) (hnot : w<s) : s<=w+2*g := by omega
theorem terminal_next (w g s : Nat) (hs : s<=w) (hstep : w<s+2*g) :
    s+2*g<=w+2*g := by omega

#print axioms common_margins
#print axioms deep_margins
#print axioms mass_bound
#print axioms count_hull
#print axioms visible
#print axioms all_even_q_bound
#print axioms odd_equality_mass
#print axioms terminal_visibility
#print axioms terminal_next
end ForestEndpointLate74
