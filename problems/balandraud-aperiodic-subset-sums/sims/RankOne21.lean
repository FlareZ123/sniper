import Lean
namespace RankOne21
-- The exact cardinality expression is used only when 2*d>=u.
def z (p d u : Nat) := 2^(p+d+1)-2^(2*d-u)

theorem z_step (p d u : Nat) (hd : d<u) (h2 : u≤2*d) : z p d u ≤ z p (d+1) u := by
  have h1 : 2*d-u+2 = 2*(d+1)-u := by omega
  have h3 : 2*d-u+2 ≤ p+d+1 := by omega
  have h4 : 2^(2*d-u+2) ≤ 2^(p+d+1) := Nat.pow_le_pow_right (by decide) h3
  rw [Nat.pow_add] at h4
  have he : 2^(p+(d+1)+1) = 2^(p+d+1)*2 := by rw [show p+(d+1)+1=p+d+1+1 by omega, Nat.pow_succ]
  have he2 : 2^(2*(d+1)-u) = 2^(2*d-u)*4 := by rw [← h1, Nat.pow_add]
  unfold z
  rw [he, he2]
  simp at h4
  omega

theorem z_mono (p u d n : Nat) (h2 : u≤2*d) (hn : d+n≤u) : z p d u ≤ z p (d+n) u := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hb := ih (by omega)
    have hs := z_step p (d+n) u (by omega) (by omega)
    exact Nat.le_trans hb (by simpa [Nat.add_assoc] using hs)

theorem even_bound (b : Nat) : b*b+b+1 ≤ 2^(b+1)-1 := by
  induction b with
  | zero => decide
  | succ b ih =>
    have he : (b+1)*(b+1)+(b+1)+1 = b*b+3*b+3 := by grind
    have hp : 2^(b+1+1)=2^(b+1)*2 := by rw [Nat.pow_succ]
    rw [he, hp]
    have hsq : 0 ≤ b*b := Nat.zero_le _
    have hn : b≤b*b := by
      by_cases hz : b=0
      · subst b; decide
      · calc b = b*1 := by simp
             _ ≤ b*b := Nat.mul_le_mul_left b (by omega)
    omega

theorem odd_bound (b : Nat) : (b+1)*(b+1)+1 ≤ 2^(b+2)-2 := by
  have he := even_bound (b+1)
  rw [show b+1+1=b+2 by omega] at he
  have h : (b+1)*(b+1)+1 +1 ≤ (b+1)*(b+1)+(b+1)+1 := by omega
  have hpos : 2 ≤ 2^(b+2) := Nat.le_trans (show 2≤2^1 by decide) (Nat.pow_le_pow_right (by decide) (by omega))
  omega

theorem rank_one_even (p a d : Nat) (hd : a≤d) (hu : d≤2*a) :
    (p+a)*(p+a)+(p+a)+1 ≤ z p d (2*a) := by
  have h := z_mono p (2*a) a (d-a) (by omega) (by omega)
  rw [show a+(d-a)=d by omega] at h
  have h0 : z p a (2*a) = 2^(p+a+1)-1 := by simp [z]
  rw [h0] at h
  exact Nat.le_trans (even_bound (p+a)) h

theorem rank_one_odd (p a d : Nat) (hd : a+1≤d) (hu : d≤2*a+1) :
    (p+a+1)*(p+a+1)+1 ≤ z p d (2*a+1) := by
  have h := z_mono p (2*a+1) (a+1) (d-(a+1)) (by omega) (by omega)
  rw [show a+1+(d-(a+1))=d by omega] at h
  have h0 : z p (a+1) (2*a+1) = 2^(p+a+2)-2 := by
    simp [z,show 2*(a+1)-(2*a+1)=1 by omega,show p+(a+1)+1=p+a+2 by omega]
  rw [h0] at h
  exact Nat.le_trans (odd_bound (p+a)) h

theorem rank_one_finish (p u d : Nat) (h2 : u≤2*d) (hu : d≤u) :
    (2*p+u)*(2*p+u+2)+4 ≤ 4*z p d u := by
  have he : u=2*(u/2) ∨ u=2*(u/2)+1 := by omega
  rcases he with h|h
  · have hb := rank_one_even p (u/2) d (by omega) (by omega)
    have hx : (2*p+u)*(2*p+u+2)+4 = 4*((p+u/2)*(p+u/2)+(p+u/2)+1) := by
      let a := u/2
      have hh : u=2*a := h
      change (2*p+u)*(2*p+u+2)+4 = 4*((p+a)*(p+a)+(p+a)+1)
      rw [hh]
      grind
    rw [hx]
    rw [← h] at hb
    exact Nat.mul_le_mul_left 4 hb
  · have hb := rank_one_odd p (u/2) d (by omega) (by omega)
    have hx : (2*p+u)*(2*p+u+2)+4 ≤ 4*((p+u/2+1)*(p+u/2+1)+1) := by
      let a := u/2
      have hh : u=2*a+1 := h
      change (2*p+u)*(2*p+u+2)+4 ≤ 4*((p+a+1)*(p+a+1)+1)
      rw [hh]
      grind
    rw [← h] at hb
    exact Nat.le_trans hx (Nat.mul_le_mul_left 4 hb)

#print axioms z_step
#print axioms z_mono
#print axioms even_bound
#print axioms odd_bound
#print axioms rank_one_finish
end RankOne21
