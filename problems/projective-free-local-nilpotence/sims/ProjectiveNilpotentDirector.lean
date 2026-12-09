import Std

/- The finite-map and rank-gap core of the Director's P7 proof.
   No algebraic freeness or nilpotence is hidden in these statements:
   those bridges are proved in the accompanying manuscript. -/
namespace ProjectiveNilpotentDirector

variable {X : Type}

def it (f : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => f (it f n x)

theorem it_add (f : X → X) (m n : Nat) (x : X) :
    it f (m+n) x = it f n (it f m x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change f (it f (m+n) x) = f (it f n (it f m x))
    rw [ih]

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fac n

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos n) ih

theorem le_fac (n : Nat) : n ≤ fac n := by
  cases n with
  | zero => exact Nat.zero_le _
  | succ n =>
    change n+1 ≤ (n+1)*fac n
    calc n+1 = (n+1)*1 := by simp
         _ ≤ (n+1)*fac n := Nat.mul_le_mul_left _ (fac_pos n)

theorem dvd_fac (p n : Nat) (hp : 0 < p) (hpn : p ≤ n) : p ∣ fac n := by
  induction n with
  | zero => omega
  | succ n ih =>
    change p ∣ (n+1) * fac n
    by_cases h : p = n+1
    · subst p; exact Nat.dvd_mul_right _ _
    · have h' : p ≤ n := by omega
      have hd := ih h'
      obtain ⟨k, hk⟩ := hd
      refine ⟨(n+1)*k, ?_⟩
      rw [hk]
      ac_rfl

theorem repeat_of_cover (xs : List X) (s : Nat → X) (N : Nat)
    (hN : xs.length = N) (cover : ∀ i, i ≤ N → s i ∈ xs) :
    ∃ i j : Nat, i < j ∧ j ≤ N ∧ s i = s j := by
  classical
  let ys := (List.range (N+1)).map s
  have hy : ys.length = N+1 := by simp [ys]
  have hs : ys ⊆ xs := by
    intro a ha
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp ha
    exact cover i (by have := List.mem_range.mp hi; omega)
  apply Classical.byContradiction
  intro hn
  have nd : ys.Nodup := by
    rw [List.nodup_iff_eq_of_getElem_eq]
    intro i j hi hj he
    have he' : s i = s j := by simpa [ys] using he
    apply Classical.byContradiction
    intro hne
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · exact hn ⟨i,j,hlt,by omega,he'⟩
    · exact hn ⟨j,i,hgt,by omega,he'.symm⟩
  have := nd.length_le_of_subset hs
  omega

theorem period_from_repeat (f : X → X) (x : X) (i p : Nat)
    (h : it f (i+p) x = it f i x) (t : Nat) (ht : i ≤ t) :
    it f (t+p) x = it f t x := by
  obtain ⟨r, hr⟩ := Nat.exists_eq_add_of_le ht
  subst t
  calc it f (i+r+p) x = it f r (it f (i+p) x) := by
         rw [show i+r+p = (i+p)+r by omega, it_add]
       _ = it f r (it f i x) := by rw [h]
       _ = it f (i+r) x := (it_add f i r x).symm

theorem period_multiple (f : X → X) (x : X) (i p : Nat)
    (h : it f (i+p) x = it f i x) (t : Nat) (ht : i ≤ t) (k : Nat) :
    it f (t+p*k) x = it f t x := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.mul_succ, ← Nat.add_assoc]
    rw [period_from_repeat f x i p h (t+p*k) (by omega), ih]

theorem finite_idempotent_power (xs : List X) (cover : ∀ x : X, x ∈ xs)
    (f : X → X) : ∃ e : Nat, 0 < e ∧ ∀ x, it f e (it f e x) = it f e x := by
  refine ⟨fac xs.length, fac_pos _, ?_⟩
  intro x
  obtain ⟨i,j,hij,hj,he⟩ := repeat_of_cover xs (fun n => it f n x) xs.length rfl (fun n _ => cover _)
  let p := j-i
  have hp : 0 < p := by dsimp [p]; omega
  have hpn : p ≤ xs.length := by dsimp [p]; omega
  have hperiod : it f (i+p) x = it f i x := by
    rw [show i+p = j by dsimp [p]; omega]; exact he.symm
  obtain ⟨k,hk⟩ := dvd_fac p xs.length hp hpn
  have hi : i ≤ fac xs.length := by have := le_fac xs.length; omega
  rw [← it_add]
  calc it f (fac xs.length+fac xs.length) x = it f (fac xs.length+p*k) x := by rw [← hk]
       _ = it f (fac xs.length) x := period_multiple f x i p hperiod _ hi k

theorem dim_mono (d : Nat → Nat) (hd : ∀ n, d n < d (n+1)) (a b : Nat)
    (hab : a ≤ b) : d a ≤ d b := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hab
  subst b
  clear hab
  induction k with
  | zero => simp
  | succ k ih => exact Nat.le_trans ih (Nat.le_of_lt (hd (a+k)))

theorem no_intermediate_rank (d : Nat → Nat) (hd : ∀ n, d n < d (n+1))
    (m s : Nat) (hl : d m < s) (hu : s < d (m+1)) : ∀ r, d r ≠ s := by
  intro r he
  by_cases h : r ≤ m
  · have := dim_mono d hd r m h; omega
  · have := dim_mono d hd (m+1) r (by omega); omega

#print axioms repeat_of_cover
#print axioms finite_idempotent_power
#print axioms no_intermediate_rank
end ProjectiveNilpotentDirector
