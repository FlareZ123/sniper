import Lean

namespace ExponentFour21

def f (n : Nat) := n*n+n+1

-- Increment ratio bounds, all proved over natural numbers.
theorem f_mono_step (n : Nat) : f n ≤ f (n+1) := by
  simp [f, Nat.mul_add, Nat.add_mul]
  omega

theorem f_mono {n m : Nat} (h : n ≤ m) : f n ≤ f m := by
  induction m with
  | zero =>
    have : n = 0 := by omega
    subst n
    exact Nat.le_refl _
  | succ m ih =>
    by_cases hn : n ≤ m
    · exact Nat.le_trans (ih hn) (f_mono_step m)
    · have : n = m+1 := by omega
      subst n
      exact Nat.le_refl _

theorem ratio_step (a k : Nat) : f (a+k+1) * f a ≤ f (a+k) * f (a+1) := by
  -- Exact difference: 2*k*(a*a+a*k+2*a+k).
  have he : f (a+k+1)*f a + 2*k*(a*a+a*k+2*a+k) = f (a+k)*f (a+1) := by
    grind [f]
  omega

theorem lift_ratio {a k c : Nat} (h : f (a+k) ≤ c*f a) : f (a+1+k) ≤ c*f (a+1) := by
  have h1 := ratio_step a k
  have h2 := Nat.mul_le_mul_right (f (a+1)) h
  have h3 : f (a+1+k) * f a ≤ (c*f (a+1))*f a := by
    calc
      f (a+1+k)*f a = f (a+k+1)*f a := by rw [show a+1+k=a+k+1 by omega]
      _ ≤ f (a+k)*f (a+1) := h1
      _ ≤ (c*f a)*f (a+1) := h2
      _ = (c*f (a+1))*f a := by ac_rfl
  exact Nat.le_of_mul_le_mul_right h3 (by simp [f])

theorem lift_ratio_all {a k c : Nat} (h : f (a+k) ≤ c*f a) (n : Nat) : f (a+n+k) ≤ c*f (a+n) := by
  induction n with
  | zero => simpa using h
  | succ n ih =>
    simpa [Nat.add_assoc] using (lift_ratio (a:=a+n) (k:=k) (c:=c) ih)

theorem f_double_step {n : Nat} (hn : 2 ≤ n) : f (n+1) ≤ 2*f n := by
  obtain ⟨m, hm⟩ : ∃ m, n=m+2 := ⟨n-2, by omega⟩
  subst n
  simp [f, Nat.mul_add, Nat.add_mul]
  omega

theorem f_double_two_step {n : Nat} (hn : 5 ≤ n) : f (n+2) ≤ 2*f n := by
  obtain ⟨m, hm⟩ : ∃ m, n=m+5 := ⟨n-5, by omega⟩
  subst n
  simp [f, Nat.mul_add, Nat.add_mul]
  omega

theorem f_three_halves_step {n : Nat} (hn : 4 ≤ n) : 2*f (n+1) ≤ 3*f n := by
  obtain ⟨m, hm⟩ : ∃ m, n=m+4 := ⟨n-4, by omega⟩
  subst n
  simp [f, Nat.mul_add, Nat.add_mul]
  omega

-- For at least three retained pairs, the projection factor alone suffices.
theorem anchor_three (t : Nat) (ht : 1 ≤ t) : f (2*t+2) ≤ 2^t*f 3 := by
  induction t with
  | zero => omega
  | succ t ih =>
    by_cases ht1 : t ≤ 1
    · have : t = 0 ∨ t = 1 := by omega
      rcases this with h|h <;> subst t <;> decide
    · have hpos : 1 ≤ t := by omega
      have h := ih hpos
      have hstep := f_double_two_step (n:=2*t+2) (by omega)
      calc
        f (2*(t+1)+2) = f ((2*t+2)+2) := by rw [show 2*(t+1)+2=(2*t+2)+2 by omega]
        _ ≤ 2*f (2*t+2) := hstep
        _ ≤ 2*(2^t*f 3) := Nat.mul_le_mul_left 2 h
        _ = 2^(t+1)*f 3 := by rw [Nat.pow_succ]; ac_rfl

theorem retained_ge_three {a k t : Nat} (ha : 3 ≤ a) (ht : 1 ≤ t) (hk : k+1 ≤ 2*t) : f (a+k) ≤ 2^t*f a := by
  have h := anchor_three t ht
  have h3 : f (3+k) ≤ 2^t*f 3 := Nat.le_trans (f_mono (by omega)) h
  have hn := lift_ratio_all h3 (a-3)
  simpa [show 3+(a-3)=a by omega] using hn

-- A factor 3^j*2^(t-j) grows by at least the required factor for
-- each additional outside pair once the total pair count is at least four.
theorem add_outside_pair {a t j : Nat} (hj : j+1 ≤ t) (hx : 4 ≤ a+t+j)
    (h : f (a+t+j) ≤ (3^j*2^(t-j))*f a) :
    f (a+t+(j+1)) ≤ (3^(j+1)*2^(t-(j+1)))*f a := by
  have hstep := f_three_halves_step hx
  have hmul := Nat.mul_le_mul_left 3 h
  have hpow : 2^(t-j) = 2^(t-(j+1))*2 := by rw [show t-j=t-(j+1)+1 by omega, Nat.pow_succ]
  have heq : 3*((3^j*2^(t-j))*f a) = 2*((3^(j+1)*2^(t-(j+1)))*f a) := by rw [hpow,Nat.pow_succ]; ac_rfl
  have hle : 2*f (a+t+(j+1)) ≤ 2*((3^(j+1)*2^(t-(j+1)))*f a) := by
    rw [show a+t+(j+1)=a+t+j+1 by omega]
    exact Nat.le_trans hstep (heq ▸ hmul)
  omega

-- For the retained one-pair case and the empty retained set, the
-- extra doubling direction shifts the exponent j by one.
theorem add_outside_extra {a t j : Nat} (hj : j+2 ≤ t) (hx : 4 ≤ a+t+j)
    (h : f (a+t+j) ≤ (3^(j+1)*2^(t-(j+1)))*f a) :
    f (a+t+(j+1)) ≤ (3^(j+2)*2^(t-(j+2)))*f a := by
  have hstep := f_three_halves_step hx
  have hmul := Nat.mul_le_mul_left 3 h
  have hpow : 2^(t-(j+1)) = 2^(t-(j+2))*2 := by rw [show t-(j+1)=t-(j+2)+1 by omega, Nat.pow_succ]
  have heq : 3*((3^(j+1)*2^(t-(j+1)))*f a) = 2*((3^(j+2)*2^(t-(j+2)))*f a) := by rw [hpow,show j+2=(j+1)+1 by omega, Nat.pow_succ (3) (j+1)]; ac_rfl
  have hle : 2*f (a+t+(j+1)) ≤ 2*((3^(j+2)*2^(t-(j+2)))*f a) := by
    rw [show a+t+(j+1)=a+t+j+1 by omega]
    exact Nat.le_trans hstep (heq ▸ hmul)
  omega

theorem anchor_one (t : Nat) (ht : 1 ≤ t) : f (1+t) ≤ (3*2^(t-1))*f 1 := by
  induction t with
  | zero => omega
  | succ t ih =>
    by_cases hz : t=0
    · subst t; decide
    · have hpos : 1 ≤ t := by omega
      have h := ih hpos
      have hstep := f_double_step (n:=1+t) (by omega)
      calc
        f (1+(t+1)) = f ((1+t)+1) := by rw [Nat.add_assoc]
        _ ≤ 2*f (1+t) := hstep
        _ ≤ 2*((3*2^(t-1))*f 1) := Nat.mul_le_mul_left 2 h
        _ = (3*2^(t+1-1))*f 1 := by
          rw [show t+1-1=t-1+1 by omega, Nat.pow_succ]; ac_rfl

theorem anchor_two (t : Nat) (ht : 1 ≤ t) : f (2+t) ≤ 2^t*f 2 := by
  induction t with
  | zero => omega
  | succ t ih =>
    by_cases hz : t=0
    · subst t; decide
    · have hpos : 1 ≤ t := by omega
      have h := ih hpos
      have hstep := f_double_step (n:=2+t) (by omega)
      calc
        f (2+(t+1)) = f ((2+t)+1) := by rw [Nat.add_assoc]
        _ ≤ 2*f (2+t) := hstep
        _ ≤ 2*(2^t*f 2) := Nat.mul_le_mul_left 2 h
        _ = 2^(t+1)*f 2 := by rw [Nat.pow_succ]; ac_rfl

theorem anchor_zero (t : Nat) (ht : 4 ≤ t) : f t ≤ (3*2^(t-1))*f 0 := by
  induction t with
  | zero => omega
  | succ t ih =>
    by_cases hz : t=3
    · subst t; decide
    · have hpos : 4 ≤ t := by omega
      have h := ih hpos
      have hstep := f_double_step (n:=t) (by omega)
      calc
        f (t+1) ≤ 2*f t := hstep
        _ ≤ 2*((3*2^(t-1))*f 0) := Nat.mul_le_mul_left 2 h
        _ = (3*2^(t+1-1))*f 0 := by
          rw [show t+1-1=t-1+1 by omega, Nat.pow_succ]; ac_rfl

theorem one_cut (t j : Nat) (ht : 1 ≤ t) (hj : j<t) :
    f (1+t+j) ≤ (3^(j+1)*2^(t-(j+1)))*f 1 := by
  induction j with
  | zero => simpa using anchor_one t ht
  | succ j ih =>
    by_cases hs : t ≤ 2
    · have he : t=2 := by omega
      have je : j=0 := by omega
      subst t; subst j; decide
    · exact add_outside_extra (a:=1) (t:=t) (j:=j) (by omega) (by omega) (ih (by omega))

theorem two_cut (t j : Nat) (ht : 1 ≤ t) (hj : j<t) :
    f (2+t+j) ≤ (3^j*2^(t-j))*f 2 := by
  induction j with
  | zero => simpa using anchor_two t ht
  | succ j ih =>
    exact add_outside_pair (a:=2) (t:=t) (j:=j) (by omega) (by omega) (ih (by omega))

theorem zero_cut (t j : Nat) (ht : 4 ≤ t) (hj : j<t) :
    f (t+j) ≤ (3^(j+1)*2^(t-(j+1)))*f 0 := by
  induction j with
  | zero => simpa using anchor_zero t ht
  | succ j ih =>
    simpa using add_outside_extra (a:=0) (t:=t) (j:=j) (by omega) (by omega) (by simpa using ih (by omega))

-- Monotonicity in the number of independent doubles, without division.
def fiberFactor (t s : Nat) := 3^s*2^(t-s)

theorem factor_step (t s : Nat) (h : s<t) : fiberFactor t s ≤ fiberFactor t (s+1) := by
  unfold fiberFactor
  rw [show t-s=t-(s+1)+1 by omega, Nat.pow_succ, Nat.pow_succ]
  -- Avoid rewriting the wrong power: normalize products with the common factor.
  have hle := Nat.mul_le_mul_left (3^s*2^(t-(s+1))) (show 2≤3 by decide)
  simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hle

theorem factor_mono (t s u : Nat) (h : s≤u) (hu : u≤t) : fiberFactor t s ≤ fiberFactor t u := by
  induction u with
  | zero => have he : s=0 := by omega
            subst s; exact Nat.le_refl _
  | succ u ih =>
    by_cases he : s=u+1
    · subst s; exact Nat.le_refl _
    · exact Nat.le_trans (ih (by omega) (by omega)) (factor_step t u (by omega))

-- All nonempty cuts in the matroid-union proof, including a=1,2.
theorem nonempty_cut (a t k s : Nat) (ha : 1≤a) (ht : 1≤t)
    (hk1 : t≤k) (hk2 : k<2*t) (hs : s≤t)
    (hdef : k+2≤t+s+a) : f (a+k) ≤ fiberFactor t s * f a := by
  let j := k-t
  have hj : j<t := by unfold j; omega
  have he : t+j=k := by unfold j; omega
  by_cases h1 : a=1
  · subst a
    have hb := one_cut t j ht hj
    have hf := factor_mono t (j+1) s (by unfold j; omega) hs
    have hx := Nat.mul_le_mul_right (f 1) hf
    rw [← he]
    rw [← Nat.add_assoc]
    exact Nat.le_trans hb hx
  · by_cases h2 : a=2
    · subst a
      have hb := two_cut t j ht hj
      have hf := factor_mono t j s (by unfold j; omega) hs
      have hx := Nat.mul_le_mul_right (f 2) hf
      rw [← he, ← Nat.add_assoc]
      exact Nat.le_trans hb hx
    · have hb := retained_ge_three (a:=a) (k:=k) (t:=t) (by omega) ht (by omega)
      have hf := factor_mono t 0 s (Nat.zero_le _) hs
      have hx := Nat.mul_le_mul_right (f a) hf
      simp [fiberFactor] at hx
      exact Nat.le_trans hb hx

-- Empty retained cut when rank(Q) >= 4.
theorem empty_cut_large (t k s : Nat) (ht : 4≤t) (hk1 : t≤k)
    (hk2 : k<2*t) (hs : s≤t) (hdef : k<t+s) : f k ≤ fiberFactor t s := by
  let j := k-t
  have hj : j<t := by unfold j; omega
  have he : t+j=k := by unfold j; omega
  have hb := zero_cut t j ht hj
  have hf := factor_mono t (j+1) s (by unfold j; omega) hs
  rw [← he]
  simp [f] at hb ⊢
  exact Nat.le_trans hb hf

-- The enhanced basis lower bound handles the small-dimensional cases,
-- except b=d+1=3 or b=d+2=5 with maximal doubling rank.
def basisBound (d r : Nat) := (2^(d-r+2)-1)*3^(r-1)

theorem small_rank_finish (t k s : Nat) (ht : 1≤t) (ht3 : t≤3)
    (hk1 : t≤k) (hk2 : k<t+s) (hs : s≤t)
    (hneq1 : ¬ (t=2 ∧ k=3)) (hneq2 : ¬ (t=3 ∧ k=5)) :
    f k ≤ basisBound t s := by
  have ht_cases : t=1 ∨ t=2 ∨ t=3 := by omega
  have hk_cases : k=1 ∨ k=2 ∨ k=3 ∨ k=4 ∨ k=5 := by omega
  have hs_cases : s=1 ∨ s=2 ∨ s=3 := by omega
  rcases ht_cases with h|h|h <;> subst t <;>
    rcases hk_cases with h|h|h|h|h <;> subst k <;>
    rcases hs_cases with h|h|h <;> subst s <;> first | decide | omega

theorem box_finish (t : Nat) (ht : t=2 ∨ t=3) :
    f (2*t-1) ≤ 2*3^t-4*3^(t-2) := by
  rcases ht with h|h <;> subst t <;> decide

#print axioms ratio_step
#print axioms retained_ge_three
#print axioms one_cut
#print axioms two_cut
#print axioms zero_cut
#print axioms factor_mono
#print axioms nonempty_cut
#print axioms empty_cut_large
#print axioms small_rank_finish
#print axioms box_finish

end ExponentFour21
