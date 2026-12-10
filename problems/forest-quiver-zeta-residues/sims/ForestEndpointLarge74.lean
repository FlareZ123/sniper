import Std

namespace ForestEndpointLarge74

-- All corrections except the right negative-moment term start after H;
-- its weighted order is also beyond H, even when S is smaller than H.
theorem geometry (a b u v w g H B1 B S M c C D : Nat)
    (hu : u<b) (hv : b+v<B1) (hB : B1<=B)
    (hH : H=u+v) (hw : H=w+g) (hg : g<=u)
    (hS : S=a+b) (hs : w<S) (hM : M=S+B+c) (hc : 0<c)
    (hC : C=M-b) (hD : D=M-B+b) :
    H<B1 ∧ H<C ∧ H<D ∧ w<C-v ∧ H<S+g ∧ H<M-(a+u) := by omega

theorem weighted_second (C H w g eta vj ord : Nat)
    (hH : H=w+g) (hC : H<C) (hw : 2*eta<=w)
    (hv : vj<=w) (ho : 2*vj<=ord+g) :
    H+2*eta<2*(C-vj)+ord := by omega

theorem weighted_first (C H w g eta vj ord : Nat)
    (hH : H=w+g) (hC : H<C) (hw : eta<=w)
    (hv : vj<=w) (ho : 2*vj<=ord+g) :
    H+eta<2*(C-vj)+ord := by omega

theorem first_correction_excluded (C H eta b u v B1 B a c : Nat)
    (hH : H=u+v) (hC : C=B+c+a) (hCeq : C=H+eta)
    (hb : u+eta<=b) (hB1 : b+v<B1) (hB : B1<=B) : False := by omega

theorem second_correction_excluded (C H eta b u v B1 B S E T M c : Nat)
    (hH : H=u+v) (hE : E=H+eta) (hC : C=M-b) (hM : M=S+B+c)
    (hCeq : C=H+2*eta) (hb : u+eta<=b) (hB1 : b+v<B1)
    (hB : B1<=B) (hT : B1+B<=T) (hS : T=S+E)
    (hv : eta<=v) : False := by omega

theorem positive_correction_excluded (D H eta b u v Bk B S E T M c w : Nat)
    (hH : H=u+v) (hw : H=w+eta) (hE : E=H+eta)
    (hM : M=S+B+c) (hD : D=M-Bk+b) (hDeq : D+eta=H+2*eta)
    (hB : Bk<=B) (hBk : b+v+eta<=Bk) (hT : Bk+b+v<T)
    (hS : T=S+E) (hb : u<b) (hu : eta<=u) : False := by omega

theorem aligned_mass (Q h f H d B1 B S E T M c : Nat)
    (hd : 0<d) (hH : H=h*d) (hE : E=H+d) (hB1 : H<B1)
    (hB : B1<=B) (hT : Q*B1<=T) (hS : T=S+E)
    (hM : M=S+B+c) (hf : M=f*d) : Q*h<=f := by
  have hq := Nat.mul_le_mul_left Q (show H<=B1 by omega)
  have hQH : Q*H<M+d := by omega
  rw [hH, ← Nat.mul_assoc, hf] at hQH
  have heq : f*d+d=(f+1)*d := by simp [Nat.add_mul]
  rw [heq] at hQH
  have hh := Nat.lt_of_mul_lt_mul_right hQH
  omega

theorem aligned_hull (Q h f r I : Nat) (hQ : 2<=Q) (hh : 2<=h)
    (hr : r<=h) (hI : I=r+Q+2) (hf : Q*h<=f) : I<=4*f := by
  have hq := Nat.mul_le_mul_right h (show 2<=Q by omega)
  have hhp := Nat.mul_le_mul_left Q (show 2<=h by omega)
  have hsum : h+Q<=f := by omega
  omega

#print axioms geometry
#print axioms weighted_second
#print axioms weighted_first
#print axioms first_correction_excluded
#print axioms second_correction_excluded
#print axioms positive_correction_excluded
#print axioms aligned_mass
#print axioms aligned_hull
end ForestEndpointLarge74
