import Std

namespace TightClass67

/-- Integer-weight contiguous sums, with no bound on start. -/
def sumWin (f : Nat → Nat) (i : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumWin f i n + f (i+n)

def Period (f : Nat → Nat) (p : Nat) : Prop := ∀ i, f (i+p)=f i

theorem sumWin_add (f : Nat → Nat) (i a b : Nat) :
    sumWin f i (a+b)=sumWin f i a+sumWin f (i+a) b := by
  induction b with
  | zero => simp [sumWin]
  | succ b ih =>
    rw [Nat.add_succ, sumWin, ih, sumWin]
    rw [Nat.add_assoc i a b]
    omega

theorem slide (f : Nat → Nat) (i n : Nat) :
    sumWin f (i+1) n+f i=sumWin f i n+f (i+n) := by
  induction n with
  | zero => simp [sumWin]
  | succ n ih =>
    simp only [sumWin]
    rw [show i+1+n=i+(n+1) by omega]
    omega

theorem period_multiple (f : Nat → Nat) (p k : Nat) (hp : Period f p) :
    Period f (k*p) := by
  intro i
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_mul, ← Nat.add_assoc, hp, ih]

theorem period_shift (f : Nat → Nat) (p : Nat) (hp : Period f p) (i n : Nat) :
    sumWin f (i+p) n=sumWin f i n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumWin, ih]
    rw [show i+p+n=i+n+p by omega, hp]

theorem period_constant_window (f : Nat → Nat) (p : Nat) (hp : Period f p) (i : Nat) :
    sumWin f i p=sumWin f 0 p := by
  induction i with
  | zero => rfl
  | succ i ih =>
    have he := slide f i p
    rw [hp i, ih] at he
    omega

theorem periodic_window_multiple (f : Nat → Nat) (p k i : Nat) (hp : Period f p) :
    sumWin f i (k*p)=k*sumWin f 0 p := by
  induction k with
  | zero => simp [sumWin]
  | succ k ih =>
    rw [Nat.succ_mul, sumWin_add, ih, period_constant_window f p hp (i+k*p), Nat.succ_mul]

theorem period_mod (f : Nat → Nat) (p q : Nat) (hp : Period f p) (hq : Period f q) :
    Period f (p%q) := by
  intro i
  have he := period_multiple f q (p/q) hq (i+p%q)
  rw [Nat.add_assoc, Nat.mul_comm (p/q) q, Nat.mod_add_div, hp] at he
  exact he.symm

theorem period_gcd (f : Nat → Nat) (p q : Nat) (hp : Period f p) (hq : Period f q) :
    Period f (Nat.gcd p q) := by
  induction p using Nat.strongRecOn generalizing q with
  | ind p ih =>
    by_cases hz : p=0
    · subst p; simpa using hq
    · rw [Nat.gcd_rec]
      exact ih (q%p) (Nat.mod_lt _ (by omega)) p (period_mod f q p hq hp) hp

theorem sumWin_mono (f g : Nat → Nat) (i n : Nat) (hh : ∀ j, i≤j → j<i+n → f j≤g j) :
    sumWin f i n≤sumWin g i n := by
  induction n with
  | zero => simp [sumWin]
  | succ n ih =>
    simp only [sumWin]
    exact Nat.add_le_add (ih (fun j h1 h2 => hh j h1 (by omega))) (hh (i+n) (by omega) (by omega))

theorem sumWin_const (c i n : Nat) : sumWin (fun _ => c) i n=n*c := by
  induction n with
  | zero => simp [sumWin]
  | succ n ih => simp only [sumWin, ih, Nat.succ_mul]

theorem sumWin_add_fn (f g : Nat → Nat) (i n : Nat) :
    sumWin (fun j => f j+g j) i n=sumWin f i n+sumWin g i n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumWin, ih]; omega

theorem sumWin_shift_fn (f : Nat → Nat) (a i n : Nat) :
    sumWin (fun j => f (j+a)) i n=sumWin f (i+a) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumWin, ih]
    rw [show i+n+a=i+a+n by omega]

/-- Double-count all cyclic windows of a periodic function. -/
theorem sumWin_all (f : Nat → Nat) (p a : Nat) (hp : Period f p) :
    sumWin (fun i => sumWin f i a) 0 p=a*sumWin f 0 p := by
  induction a with
  | zero => simpa [sumWin] using sumWin_const 0 0 p
  | succ a ih =>
    have he : (fun i => sumWin f i (a+1))=(fun i => sumWin f i a+f (i+a)) := by rfl
    rw [he, sumWin_add_fn, ih, Nat.succ_mul]
    rw [sumWin_shift_fn f a 0 p, Nat.zero_add, period_constant_window f p hp a]


/-- If all coordinates exceed a common bound and their sum is tight, every
    coordinate is tight. -/
theorem all_equal_of_sum (f : Nat → Nat) (p c : Nat)
    (hl : ∀ i, i<p → c≤f i) (hs : sumWin f 0 p=p*c) :
    ∀ i, i<p → f i=c := by
  induction p with
  | zero => intro i hi; omega
  | succ p ih =>
    have hprefix : p*c≤sumWin f 0 p := by
      rw [← sumWin_const c 0 p]
      apply sumWin_mono
      intro j hj hj'; exact hl j (by omega)
    have hp := hl p (by omega)
    simp only [sumWin, Nat.zero_add, Nat.succ_mul] at hs
    have he : sumWin f 0 p=p*c := by omega
    have hend : f p=c := by omega
    intro i hi
    by_cases h : i=p
    · simpa [h] using hend
    · exact ih (fun j hj => hl j (by omega)) he i (by omega)

/-- The tight source-window inequality forces every window to be equal, and
    hence the sequence has the second period a. -/
theorem tight_forces_period (f : Nat → Nat) (p a J : Nat) (hp : Period f p)
    (hl : ∀ i, J≤sumWin f i a) (ht : a*sumWin f 0 p=p*J) (pos : 0<p) :
    Period f a := by
  have hs := sumWin_all f p a hp
  rw [ht] at hs
  have he := all_equal_of_sum (fun i => sumWin f i a) p J (fun i _ => hl i) hs
  have he' : ∀ i, sumWin f i a=J := by
    intro i
    have hmod := he (i%p) (Nat.mod_lt _ pos)
    have hshift := period_shift f ((i/p)*p) (period_multiple f p (i/p) hp) (i%p) a
    rw [Nat.mul_comm (i/p) p, Nat.mod_add_div] at hshift
    exact hshift.trans hmod
  intro i
  have h := slide f i a
  rw [he' (i+1), he' i] at h
  omega

theorem tight_forces_gcd (f : Nat → Nat) (p a J : Nat) (hp : Period f p)
    (hl : ∀ i, J≤sumWin f i a) (ht : a*sumWin f 0 p=p*J) (pos : 0<p) :
    Period f (Nat.gcd p a) :=
  period_gcd f p a hp (tight_forces_period f p a J hp hl ht pos)

/-- Upper bounds for one period of all starting windows bound their mean. -/
theorem period_mean_upper (f : Nat → Nat) (p b H : Nat) (hp : Period f p)
    (hu : ∀ i, i<p → sumWin f i b≤H) : b*sumWin f 0 p≤p*H := by
  rw [← sumWin_all f p b hp, ← sumWin_const H 0 p]
  apply sumWin_mono
  intro j hj hj'; exact hu j (by omega)

/-- The arithmetic phase test can be expressed on the smaller residue circle. -/
theorem phase_reduce (U k c j z : Nat) (hu : 0<U) :
    (U*j+z)%(U*k)<U*c ↔ (j+z/U)%k<c := by
  have he : (U*j+z)%(U*k)/U=(j+z/U)%k := by
    rw [Nat.mod_mul_right_div_self, Nat.mul_add_div hu]
  rw [← he, Nat.div_lt_iff_lt_mul hu, Nat.mul_comm c U]

def flag (k c j : Nat) : Nat := if j%k<c then 1 else 0

theorem flag_period (k c : Nat) : Period (flag k c) k := by
  intro i
  unfold flag
  rw [Nat.add_mod_right]

theorem flag_count (k c n : Nat) (hn : n≤k) :
    sumWin (flag k c) 0 n=min c n := by
  induction n with
  | zero => simp [sumWin]
  | succ n ih =>
    have hp : n<k := by omega
    simp only [sumWin, ih (by omega), flag, Nat.zero_add, Nat.mod_eq_of_lt hp]
    split <;> omega

theorem phase_count (U k c z : Nat) (hu : 0<U) (hc : c≤k) :
    sumWin (fun j => if (U*j+z)%(U*k)<U*c then 1 else 0) 0 k=c := by
  have he : (fun j => if (U*j+z)%(U*k)<U*c then 1 else 0)=(fun j => flag k c (j+z/U)) := by
    funext j
    unfold flag
    simp only [phase_reduce U k c j z hu]
  rw [he, sumWin_shift_fn, Nat.zero_add, period_constant_window (flag k c) k (flag_period k c),flag_count k c k (Nat.le_refl k),Nat.min_eq_left hc]

/-- If all windows of length b+1 are capped after reduction to period g,
    the mean cap holds over any number of copies of that period. -/
theorem repeat_mean_upper (f : Nat → Nat) (g copies b H : Nat) (hp : Period f g)
    (hu : ∀ i, i<g → sumWin f i (b+1)≤H) :
    (b+1)*sumWin f 0 (copies*g)≤(copies*g)*H := by
  rw [periodic_window_multiple f g copies 0 hp]
  have he := Nat.mul_le_mul_left copies (period_mean_upper f g (b+1) H hp hu)
  simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using he

#print axioms periodic_window_multiple
#print axioms period_gcd
#print axioms sumWin_all
#print axioms tight_forces_gcd
#print axioms period_mean_upper
#print axioms phase_count
#print axioms repeat_mean_upper

end TightClass67
