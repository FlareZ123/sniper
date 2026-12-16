import Std
namespace OneNonroot79

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

theorem fac_pred (n : Nat) (hn : 1 ≤ n) : fac n = n*fac (n-1) := by
  cases n with
  | zero => omega
  | succ n => simp [fac]

-- Moving a unit from a smaller positive group to a larger one increases
-- the product of factorials.
theorem transfer (a b : Nat) (hab : a ≤ b) :
    fac (a+1)*fac b ≤ fac a*fac (b+1) := by
  have h := Nat.mul_le_mul_right (fac a*fac b) (show a+1 ≤ b+1 by omega)
  simp only [fac]
  simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h

theorem transfer_many (k d b : Nat) (h : k+d ≤ b) :
    fac (k+d)*fac b ≤ fac k*fac (b+d) := by
  induction d generalizing b with
  | zero => simp
  | succ d ih =>
    have ht := transfer (k+d) b (by omega)
    have hi := ih (b+1) (by omega)
    have hs : b+1+d=b+(d+1) := by omega
    rw [hs] at hi
    exact Nat.le_trans ht hi

theorem group_bound (a b k : Nat) (ha : k ≤ a) (hb : k ≤ b) :
    fac a*fac b ≤ fac k*fac (a+b-k) := by
  by_cases hab : a ≤ b
  · have hh := transfer_many k (a-k) b (by omega)
    have h1 : k+(a-k)=a := by omega
    have h2 : b+(a-k)=a+b-k := by omega
    rwa [h1,h2] at hh
  · have hh := transfer_many k (b-k) a (by omega)
    have h1 : k+(b-k)=b := by omega
    have h2 : a+(b-k)=a+b-k := by omega
    rw [h1,h2] at hh
    simpa only [Nat.mul_comm] using hh

theorem factorial_two_group (t K : Nat) (ht : 13 ≤ t) (hk : 2 ≤ K) (hk' : K ≤ t-3) :
    2*(K+1)*(fac K*fac (t-K)) ≤ fac (t-1) := by
  by_cases hK : K=2
  · subst K
    have h1 : t-1=(t-2)+1 := by omega
    have hm := Nat.mul_le_mul_right (fac (t-2)) (show 12 ≤ t-1 by omega)
    have hf : fac (t-1)=(t-1)*fac (t-2) := by
      have h := fac_pred (t-1) (by omega)
      have hs : t-1-1=t-2 := by omega
      rwa [hs] at h
    rw [hf]
    have hfac : fac 2=2 := rfl
    rw [hfac]
    simpa only [← Nat.mul_assoc] using hm
  · have hg := group_bound K (t-K) 3 (by omega) (by omega)
    have hs : K+(t-K)-3=t-3 := by omega
    rw [hs] at hg
    have hm := Nat.mul_le_mul_left (2*(K+1)) hg
    have hscalar : 2*(K+1)*6 ≤ (t-1)*(t-2) := by
      by_cases hT : t=13
      · subst t
        omega
      · have hb : 12 ≤ t-2 := by omega
        have ha : K+1 ≤ t-1 := by omega
        have hprod := Nat.mul_le_mul ha hb
        simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hprod
    have hmul := Nat.mul_le_mul_right (fac (t-3)) hscalar
    have hstep1 : t-1=(t-2)+1 := by omega
    have hstep2 : t-2=(t-3)+1 := by omega
    have hf : fac (t-1)=(t-1)*(t-2)*fac (t-3) := by
      calc
        fac (t-1) = (t-1)*fac (t-2) := by
          have h := fac_pred (t-1) (by omega)
          have hs : t-1-1=t-2 := by omega
          rwa [hs] at h
        _ = (t-1)*((t-2)*fac (t-3)) := by
          congr 1
          have h := fac_pred (t-2) (by omega)
          have hs : t-2-1=t-3 := by omega
          rwa [hs] at h
        _ = _ := by ac_rfl
    rw [hf]
    have hfac : fac 3=6 := rfl
    rw [hfac] at hm
    exact Nat.le_trans hm (by simpa only [Nat.mul_assoc] using hmul)

theorem factorial_capped_group (t a : Nat) (ht : 13 ≤ t) (ha : 4 ≤ a) (hb : a ≤ t-4) :
    2*(t-1)*(fac a*fac (t-a)) ≤ fac (t-1) := by
  have hg := group_bound a (t-a) 4 ha (by omega)
  have hs : a+(t-a)-4=t-4 := by omega
  rw [hs] at hg
  have hm := Nat.mul_le_mul_left (2*(t-1)) hg
  have hscalar : 2*(t-1)*24 ≤ (t-1)*(t-2)*(t-3) := by
    have hab := Nat.mul_le_mul (show 8 ≤ t-2 by omega) (show 6 ≤ t-3 by omega)
    have hmul := Nat.mul_le_mul_left (t-1) hab
    simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hmul
  have hmul := Nat.mul_le_mul_right (fac (t-4)) hscalar
  have hstep1 : t-1=(t-2)+1 := by omega
  have hstep2 : t-2=(t-3)+1 := by omega
  have hstep3 : t-3=(t-4)+1 := by omega
  have hf : fac (t-1)=(t-1)*(t-2)*(t-3)*fac (t-4) := by
    calc
      fac (t-1) = (t-1)*fac (t-2) := by
        have h := fac_pred (t-1) (by omega)
        have hs : t-1-1=t-2 := by omega
        rwa [hs] at h
      _ = (t-1)*((t-2)*fac (t-3)) := by
        congr 1
        have h := fac_pred (t-2) (by omega)
        have hs : t-2-1=t-3 := by omega
        rwa [hs] at h
      _ = (t-1)*((t-2)*((t-3)*fac (t-4))) := by
        congr 2
        have h := fac_pred (t-3) (by omega)
        have hs : t-3-1=t-4 := by omega
        rwa [hs] at h
      _ = _ := by ac_rfl
  rw [hf]
  have hfac : fac 4=24 := rfl
  rw [hfac] at hm
  exact Nat.le_trans hm (by simpa only [Nat.mul_assoc] using hmul)

theorem old_nonleaf_budget (base oldSpecial newSpecial newParent M K : Nat)
    (hOld : oldSpecial ≤ newSpecial)
    (hM : M=base+oldSpecial+1) (hK : K=base+newSpecial+newParent) : M ≤ K+1 := by omega

theorem large_carry_factorial_index (t e : Nat) (he : 3 ≤ e) (ht : e ≤ t) :
    t+2-e ≤ t-e/2 := by omega

theorem half_cap (t : Nat) (ht : 13 ≤ t) :
    4 ≤ t/2+1 ∧ t/2+1 ≤ t-4 := by omega

#print axioms transfer
#print axioms transfer_many
#print axioms group_bound
#print axioms factorial_two_group
#print axioms factorial_capped_group
#print axioms old_nonleaf_budget
#print axioms large_carry_factorial_index
#print axioms half_cap
end OneNonroot79
