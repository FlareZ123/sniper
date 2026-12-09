import SmallShoreGame84

namespace SmallCoverGame84
open ManyHub84 SmallShoreGame84

/-- R contains the weights of already processed internal hub neighbors;
A is the outward avoidance list (finalized hubs and reserved initial sums). -/
def CoreLegal (k B s b : Nat) (A P R : List Nat) : Prop :=
  Legal k B s b A P ∧ B+b ∉ R

/-- The extra inward constraints fit the same finite-avoidance lemma. -/
theorem core_greedy (k B s : Nat) (A P Q R : List Nat) (hc : Cover B P Q)
    (h : A.length+Q.length+R.length+1 < k) : ∃ b, CoreLegal k B s b A P R := by
  let F := A ++ targetForbidden B s Q R
  have hF : F.length < k := by
    simp [F,targetForbidden]
    omega
  rcases choose_interval (s+1) k F hF with ⟨T,hlo,hhi,hT⟩
  have ha : T ∉ A := by intro hm; exact hT (by simp [F,hm])
  have hf : T ∉ targetForbidden B s Q R := by intro hm; exact hT (by simp [F,hm])
  exact ⟨T-s,target_legal k B s T A P Q R hc (by omega) (by omega) ha hf⟩

/-- Common outward targets with both internal-neighbor and persistent
second-preload inward avoidance. -/
theorem core_pair (k B s t lo len : Nat) (A P Q D R : List Nat)
    (hc : Cover B P Q) (ht : B ≠ t)
    (hlo : s < lo ∧ t < lo)
    (hhi : lo+len ≤ s+k+1 ∧ lo+len ≤ t+k+1)
    (hcount : A.length+2+2*Q.length+2*D.length+2*R.length < len) :
    ∃ T, lo ≤ T ∧ T < lo+len ∧
      CoreLegal k B s (T-s) A P R ∧ B+(T-s) ∉ D ∧
      CoreLegal k B t (T-t) A (T::P) R ∧ B+(T-t) ∉ D := by
  have hc' : A.length+2+2*Q.length+2*(D++R).length < len := by
    simp; omega
  rcases simultaneous_pair k B s t lo len A P Q (D++R) hc ht hlo hhi hc' with
    ⟨T,hlo',hhi',h₁,hDR₁,h₂,hDR₂⟩
  simp only [List.mem_append,not_or] at hDR₁ hDR₂
  exact ⟨T,hlo',hhi',⟨h₁,hDR₁.2⟩,hDR₁.1,⟨h₂,hDR₂.2⟩,hDR₂.1⟩

/-- Reserving 2m savings suffices for later arbitrary moves. -/
theorem core_savings (n m a h q r : Nat) (ha : a < m) (hh : h < m)
    (hr : 0 < r) (hs : q+r+2*m ≤ n) : q+a+h+1 < n := by omega

/-- Width floor(n/18) covers all positive preloads using ≤21m bins. -/
theorem core_width (n m j : Nat) (hm : 2 ≤ m) (hn : 52*m ≤ n)
    (hj : j < m) : 0 < n/18 ∧ j*n ≤ (21*m)*(n/18) := by
  have hw : 0 < n/18 := by omega
  refine ⟨hw,?_⟩
  by_cases hs : n < 108
  · have h22 : n ≤ 22*(n/18) := by omega
    calc
      j*n ≤ j*(22*(n/18)) := Nat.mul_le_mul_left j h22
      _ = (22*j)*(n/18) := by simp [Nat.mul_comm,Nat.mul_left_comm]
      _ ≤ (21*m)*(n/18) := Nat.mul_le_mul_right _ (by omega)
  · have h21 : n ≤ 21*(n/18) := by omega
    calc
      j*n ≤ j*(21*(n/18)) := Nat.mul_le_mul_left j h21
      _ = (21*j)*(n/18) := by simp [Nat.mul_comm,Nat.mul_left_comm]
      _ ≤ (21*m)*(n/18) := Nat.mul_le_mul_right _ (by omega)

/-- Discard at most one column per bin; 29m positives supply 4m pairs. -/
theorem core_enough_pairs (p m bins pairs leftover : Nat)
    (hp : 29*m ≤ p) (hb : bins ≤ 21*m)
    (hl : leftover ≤ bins) (hc : p = 2*pairs+leftover) : 4*m ≤ pairs := by omega

theorem core_pair_budget (m n a i j h q d w : Nat)
    (hm : 2 ≤ m) (hn : 52*m ≤ n) (ha : a < 4*m) (hi : i ≤ 2*m)
    (hj : j < m) (hh : h < m) (hq : q ≤ a+i) (hd : d ≤ 4*m) (hw : w ≤ n/18) :
    j+2+2*q+2*d+2*h < n/2+2-w := by omega

theorem core_pairs_force (m successes attempts inward : Nat)
    (h : attempts=4*m) (hcover : attempts ≤ successes+inward) (hs : successes<2*m) :
    2*m+1 ≤ inward := by omega

/-- High zero tags remain available with the additional core constraints. -/
theorem core_high_zero (n B : Nat) (A P Q R : List Nat)
    (hc : Cover B P Q) (hcount : A.length+Q.length+R.length+1 < n-n/3) :
    ∃ b, n/3 < b ∧ CoreLegal n B 0 b A P R := by
  let F := A ++ targetForbidden B 0 Q R
  have hF : F.length < n-n/3 := by
    simp [F,targetForbidden]; omega
  rcases choose_interval (n/3+1) (n-n/3) F hF with ⟨b,hlo,hhi,hb⟩
  have ha : b ∉ A := by intro h; exact hb (by simp [F,h])
  have hf : b ∉ targetForbidden B 0 Q R := by intro h; exact hb (by simp [F,h])
  exact ⟨b,by omega,target_legal n B 0 b A P Q R hc (by omega) (by omega) ha hf⟩

theorem core_repeat_zero (n B b : Nat) (A P R : List Nat)
    (hB : 0 < B) (h : CoreLegal n B 0 b A P R) : CoreLegal n B 0 b A (b::P) R := by
  exact ⟨repeat_zero_tag n B b A P hB h.1,h.2⟩

theorem core_zero_budget (n m j a h p dangerous q0 extra : Nat)
    (hn : 52*m ≤ n) (hj : j < m) (ha : a < m) (hh : h < m) (hp : p < 29*m)
    (hd : dangerous ≤ 3*j) (hq : q0 ≤ p+dangerous) (he : extra ≤ 3) :
    a+h+q0+extra+1 < n-n/3 := by omega

theorem core_large_zero_budget (n m j a h q0 extra : Nat)
    (hn : 52*m ≤ n) (hj : j < m) (ha : a < m) (hh : h < m)
    (hq : q0 ≤ 6*m+3*j) (he : extra ≤ 3) :
    a+h+q0+extra+1 < n-n/3 := by omega

theorem core_small_tail (n m a h p done remaining q : Nat)
    (hn : 52*m ≤ n) (ha : a < m) (hh : h < m) (hp : p < 29*m)
    (hpart : done+remaining = p) (hq : q ≤ done+3) :
    q+remaining+a+h+1 ≤ n := by omega

/-- For general covers the total degree gives room for the low internal
neighbor tags. For joins in the small-positive zero case hlow is zero. -/
theorem free_zero_budget (n d done q hlow free : Nat)
    (hd : d+hlow ≤ n) (hq : q ≤ done) (hf : done+free ≤ d) :
    q+hlow+free ≤ n := by omega

theorem join_low_impossible (n m p z : Nat) (hm : 1 ≤ m)
    (hn : 52*m ≤ n) (hp : p < 29*m) (hz : z ≤ 3) : p+z < n := by omega

#print axioms core_greedy
#print axioms core_pair
#print axioms core_savings
#print axioms core_width
#print axioms core_enough_pairs
#print axioms core_pair_budget
#print axioms core_pairs_force
#print axioms core_high_zero
#print axioms core_repeat_zero
#print axioms core_zero_budget
#print axioms core_large_zero_budget
#print axioms core_small_tail
#print axioms free_zero_budget
#print axioms join_low_impossible

end SmallCoverGame84
