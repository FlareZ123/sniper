import Std

namespace WidthDeficit

theorem wrappedDeficit (M W k s b d j : Nat) (hM : M>0) (hW : W>0)
    (hgap : d*M+k*s=b*W) (hjs : M≤j*s) :
    j*d+k<W*(j*b/M+1) := by
  have hdiv : M*(j*b/M)+(j*b)%M=j*b := Nat.div_add_mod (j*b) M
  have hrem := Nat.mod_lt (j*b) hM
  have hlt : j*b<M*(j*b/M+1) := by rw [Nat.mul_add,Nat.mul_one]; omega
  have hm := Nat.mul_lt_mul_of_pos_right hlt hW
  have he : (j*d)*M+k*(j*s)=(j*b)*W := by
    have hh := congrArg (fun x : Nat => j*x) hgap
    rw [Nat.mul_add] at hh
    simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hh
  have hkm := Nat.mul_le_mul_left k hjs
  have h1 : (j*d+k)*M≤(j*b)*W := by rw [Nat.add_mul]; omega
  have h2 : (j*d+k)*M<(W*(j*b/M+1))*M := by
    apply Nat.lt_of_le_of_lt h1
    simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hm
  exact Nat.lt_of_mul_lt_mul_right h2

theorem forwardBudget (M W k b d tau : Nat) (hw : W=M+k)
    (hd : d≤b) (h : b*tau<M) : d*tau+k<W := by
  have hh := Nat.mul_le_mul_right tau hd
  omega

theorem reverseBudget (M W k b d a tau : Nat) (hw : W+k=M)
    (hb : b=d+k*a) (ha : a≥1) (ht : tau≥2)
    (h : b*tau<M) : d*tau+k<W := by
  rw [hb,Nat.add_mul,Nat.mul_assoc] at h
  have hat : 2≤a*tau := by
    have hh := Nat.mul_le_mul_right tau ha
    simp at hh
    omega
  have h2 := Nat.mul_le_mul_left k hat
  omega

theorem roundBelowW (r W k : Nat) (h : r+k<W) :
    k*((r+k-1)/k)<W := by
  have hm := Nat.mul_div_le (r+k-1) k
  omega

theorem localAtomBudget (d j eps k W : Nat) (he : eps<k) (hk : k≤d)
    (hj : d*j+k<W) : d*j+eps<W ∧ d*j+eps<d*(j+1) := by
  rw [Nat.mul_add,Nat.mul_one]
  omega

theorem carriedGapBudget (d j tau eps W k : Nat)
    (hj : j≤tau) (he : eps<k) (ht : d*tau+k<W) (hw : 2*d<W) :
    d*(j+2)+eps<2*W ∧ (j<tau → d*(j+2)+eps<W+d) := by
  have hm := Nat.mul_le_mul_left d hj
  rw [Nat.mul_add]
  have heq : d*2=2*d := Nat.mul_comm _ _
  refine ⟨by omega,?_⟩
  intro hlt
  have hle : d*(j+1)≤d*tau := Nat.mul_le_mul_left d (by omega)
  rw [Nat.mul_add,Nat.mul_one] at hle
  omega

end WidthDeficit

#print axioms WidthDeficit.wrappedDeficit
#print axioms WidthDeficit.forwardBudget
#print axioms WidthDeficit.reverseBudget
#print axioms WidthDeficit.roundBelowW
#print axioms WidthDeficit.localAtomBudget
#print axioms WidthDeficit.carriedGapBudget
