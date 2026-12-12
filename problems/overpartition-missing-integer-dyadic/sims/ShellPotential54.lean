import Std

namespace ShellPotential54

def hat (H q : Int) : Int :=
  2*max (q-H) 0 - 3*max (q-2*H) 0 + max (q-4*H) 0

theorem hat_regions (H q : Int) (hH : 0 < H) :
    hat H q = if q ≤ H then 0 else if q ≤ 2*H then 2*(q-H)
      else if q ≤ 4*H then 4*H-q else 0 := by
  simp [hat]
  omega

/-- Rounding identity at the scalar quotient/remainder level. -/
theorem rounding (r m : Int) (hm : 0 < m) (hr : 0 ≤ r ∧ r < m) :
    (2*r+m)/(2*m) = (2*r)/m := by
  by_cases h : 2*r < m
  · have h1 : (2*r)/m = 0 := Int.ediv_eq_zero_of_lt (by omega) h
    have h2 : (2*r+m)/(2*m) = 0 := Int.ediv_eq_zero_of_lt (by omega) (by omega)
    omega
  · have l1 : 1 ≤ (2*r)/m := (Int.le_ediv_iff_mul_le hm).2 (by omega)
    have u1 : (2*r)/m < 2 := (Int.ediv_lt_iff_lt_mul hm).2 (by omega)
    have hm2 : 0 < 2*m := by omega
    have l2 : 1 ≤ (2*r+m)/(2*m) := (Int.le_ediv_iff_mul_le hm2).2 (by omega)
    have u2 : (2*r+m)/(2*m) < 2 := (Int.ediv_lt_iff_lt_mul hm2).2 (by omega)
    omega

/-- Modular potential identity from the two parity branches and upper annulus. -/
theorem potential_algebra (low high a a2 b b2 c c1 rho1 rho2 d u : Int)
    (ha : low = a-a2+c1)
    (hb : high = 2*(b2-b-c))
    (hu : (u-(d+low+high+c+rho1-rho2))%4=0) :
    (u-(d+(a-2*b)-(a2-2*b2)+c1-c+rho1-rho2))%4=0 := by omega

def stride (f : Nat → Int) (n : Nat) : Nat → Int
  | 0 => 0
  | k+1 => f n + stride f (n+2) k

theorem telescope_step (u v p p1 a b p2 : Int)
    (h : (u-v-p+p1)%4=0) (h2 : (a-b-p1+p2)%4=0) :
    (u+a-(v+b)-p+p2)%4=0 := by omega

theorem telescope (U V P : Nat → Int) (N : Nat)
    (h : ∀ n ≥ N, (U n-V n-P n+P (n+2))%4=0)
    (n k : Nat) (hn : N ≤ n) :
    (stride U n k-stride V n k-P n+P (n+2*k))%4=0 := by
  induction k generalizing n with
  | zero => simp [stride]; omega
  | succ k ih =>
    have he := ih (n+2) (by omega)
    have hn' := h n hn
    have idx : n+2*(k+1)=n+2+2*k := by omega
    simp only [stride, idx]
    exact telescope_step _ _ _ _ _ _ _ hn' he

theorem derivative_step (a b c d : Int) (h : ((d-c)-(b-a))%2=0) :
    ((d-b)-(c-a))%2=0 := by omega

theorem derivative_const (G : Nat → Int) (N p : Nat)
    (h : ∀ n ≥ N, ((G (n+p+1)-G (n+p))-(G (n+1)-G n))%2=0)
    (n k : Nat) (hn : N ≤ n) :
    ((G (n+k+p)-G (n+k))-(G (n+p)-G n))%2=0 := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hs := derivative_step _ _ _ _ (h (n+k) (by omega))
    have eq1 : n+k+1+p = n+k+p+1 := by omega
    simp only [← Nat.add_assoc, eq1] at *
    -- Congruence transitivity on scalar differences.
    have trans (a b c : Int) (h1 : (a-b)%2=0) (h2 : (b-c)%2=0) : (a-c)%2=0 := by omega
    exact trans _ _ _ hs ih

theorem derivative_period (G : Nat → Int) (N p : Nat)
    (h : ∀ n ≥ N, ((G (n+p+1)-G (n+p))-(G (n+1)-G n))%2=0)
    (n : Nat) (hn : N ≤ n) : (G (n+p+p)-G n)%2=0 := by
  have hx := derivative_const G N p h n p hn
  have scalar (a b c : Int) (h : ((c-b)-(b-a))%2=0) : (c-a)%2=0 := by omega
  exact scalar _ _ _ hx

theorem derivative_step4 (a b c d : Int) (h : ((d-c)-(b-a))%4=0) :
    ((d-b)-(c-a))%4=0 := by omega

theorem derivative_const4 (G : Nat → Int) (N p : Nat)
    (h : ∀ n ≥ N, ((G (n+p+1)-G (n+p))-(G (n+1)-G n))%4=0)
    (n k : Nat) (hn : N ≤ n) :
    ((G (n+k+p)-G (n+k))-(G (n+p)-G n))%4=0 := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hs := derivative_step4 _ _ _ _ (h (n+k) (by omega))
    have eq1 : n+k+1+p = n+k+p+1 := by omega
    simp only [← Nat.add_assoc, eq1] at *
    -- Congruence transitivity on scalar differences.
    have trans (a b c : Int) (h1 : (a-b)%4=0) (h2 : (b-c)%4=0) : (a-c)%4=0 := by omega
    exact trans _ _ _ hs ih

theorem derivative_period4 (G : Nat → Int) (N p : Nat)
    (h : ∀ n ≥ N, ((G (n+p+1)-G (n+p))-(G (n+1)-G n))%4=0)
    (n : Nat) (hn : N ≤ n) : (G (n+p+p+p+p)-G n)%4=0 := by
  have h1 := derivative_const4 G N p h n p hn
  have h2 := derivative_const4 G N p h n (p+p) hn
  have h3 := derivative_const4 G N p h n (p+p+p) hn
  simp only [← Nat.add_assoc] at *
  have scalar (a b c d e : Int)
      (h1 : ((c-b)-(b-a))%4=0)
      (h2 : ((d-c)-(b-a))%4=0)
      (h3 : ((e-d)-(b-a))%4=0) : (e-a)%4=0 := by omega
  exact scalar _ _ _ _ _ h1 h2 h3

theorem anti_shift2 (M z : Int) (h : M%2=1) : (M+2*z)%2=1 := by omega

theorem anti_shift4 (M z : Int) (h : M%2=1) : (2*M+4*z)%4=2 := by omega

/-- In a finite type of size d, every d+1 consecutive states repeat. -/
theorem finite_repeat (d : Nat) (v : Nat → Fin d) (s : Nat) :
    ∃ a b, s ≤ a ∧ a < b ∧ b ≤ s+d ∧ v a = v b := by
  classical
  apply Classical.byContradiction
  intro hn
  let l := List.ofFn (fun i : Fin (d+1) => v (s+i.val))
  have hn' : l.Nodup := by
    apply List.nodup_iff_eq_of_getElem_eq.mpr
    intro i j hi hj he
    simp only [l, List.getElem_ofFn] at he
    have hi' : i < d+1 := by simpa [l] using hi
    have hj' : j < d+1 := by simpa [l] using hj
    apply Classical.byContradiction
    intro hne
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · exact hn ⟨s+i,s+j,by omega,by omega,by omega,he⟩
    · exact hn ⟨s+j,s+i,by omega,by omega,by omega,he.symm⟩
  have hsub : l ⊆ List.finRange d := fun _ _ => List.mem_finRange _
  have hc := List.Nodup.length_le_of_subset hn' hsub
  simp [l] at hc
  omega

/-- Deterministic backwards evolution propagates repeats towards the past. -/
theorem back_repeat (d : Nat) (v : Nat → Fin d) (f : Fin d → Fin d)
    (h : ∀ s, f (v (s+1))=v s) (a b t : Nat)
    (he : v (a+t)=v (b+t)) : v a=v b := by
  induction t with
  | zero => simpa using he
  | succ t ih =>
    have h' := congrArg f he
    rw [show a+(t+1)=a+t+1 by omega, show b+(t+1)=b+t+1 by omega,h,h] at h'
    exact ih h'

/-- A finite family of failures has a uniform finite witness bound. -/
theorem finite_bad_bound (P : Nat → Nat → Prop) (d : Nat)
    (h : ∀ p, 1 ≤ p → p ≤ d → ∃ s, ¬ P p s) :
    ∃ L, ∀ p, 1 ≤ p → p ≤ d → ∃ s, s ≤ L ∧ ¬ P p s := by
  induction d with
  | zero => exact ⟨0,fun _ hp h0 => by omega⟩
  | succ d ih =>
    obtain ⟨L,hL⟩ := ih (fun p hp hpd => h p hp (by omega))
    obtain ⟨s,hs⟩ := h (d+1) (by omega) (by omega)
    refine ⟨max L s, ?_⟩
    intro p hp hpd
    by_cases h1 : p ≤ d
    · obtain ⟨i,hi,hi'⟩ := hL p hp h1
      exact ⟨i,by omega,hi'⟩
    · have hp' : p=d+1 := by omega
      subst p
      exact ⟨s,by omega,hs⟩

/-- Every infinite path in a finite deterministic backwards graph is periodic.
This is the discrete core of the rational anti-periodic coding argument. -/
theorem finite_back_periodic (d : Nat) (v : Nat → Fin d) (f : Fin d → Fin d)
    (h : ∀ s, f (v (s+1))=v s) :
    ∃ p, 1 ≤ p ∧ p ≤ d ∧ ∀ s, v (s+p)=v s := by
  classical
  apply Classical.byContradiction
  intro hn
  have bad : ∀ p, 1 ≤ p → p ≤ d → ∃ s, ¬ v (s+p)=v s := by
    intro p hp hpd
    apply Classical.byContradiction
    intro h0
    apply hn
    refine ⟨p,hp,hpd,?_⟩
    intro s
    apply Classical.byContradiction
    intro he
    exact h0 ⟨s,he⟩
  obtain ⟨L,hL⟩ := finite_bad_bound (fun p s => v (s+p)=v s) d bad
  obtain ⟨a,b,ha,hab,hb,he⟩ := finite_repeat d v L
  let p := b-a
  have hp : 1 ≤ p := by omega
  have hpd : p ≤ d := by omega
  obtain ⟨s,hs,hne⟩ := hL p hp hpd
  have h1 : s+(a-s)=a := by omega
  have h2 : (s+p)+(a-s)=b := by omega
  have he' : v ((s+p)+(a-s))=v (s+(a-s)) := by rw [h1,h2]; exact he.symm
  exact hne (back_repeat d v f h (s+p) s (a-s) he')

#print axioms hat_regions
#print axioms rounding
#print axioms potential_algebra
#print axioms telescope
#print axioms derivative_period
#print axioms derivative_period4
#print axioms anti_shift2
#print axioms anti_shift4
#print axioms finite_repeat
#print axioms finite_back_periodic

end ShellPotential54
