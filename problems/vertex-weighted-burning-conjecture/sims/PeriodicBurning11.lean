import Std

namespace PeriodicBurning11

def run (F : Nat → Nat → Nat) (xs : List Nat) (p : Nat) : Nat :=
  xs.foldl (fun x r => F r x) p

def bitonic : List Nat → List (List Nat)
  | [] => [[]]
  | r :: rs => (bitonic rs).flatMap fun ys => [r :: ys, ys ++ [r]]

def best (F : Nat → Nat → Nat) : List Nat → Nat → Nat
  | [] => id
  | r :: rs => fun p => max (best F rs (F r p)) (F r (best F rs p))

@[simp] theorem run_cons (F : Nat → Nat → Nat) (r : Nat) (rs : List Nat) (p : Nat) :
    run F (r :: rs) p = run F rs (F r p) := rfl

@[simp] theorem run_snoc (F : Nat → Nat → Nat) (r : Nat) (rs : List Nat) (p : Nat) :
    run F (rs ++ [r]) p = F r (run F rs p) := by
  simp [run, List.foldl_append]

theorem best_upper (F : Nat → Nat → Nat)
    (mono : ∀ r a b, a ≤ b → F r a ≤ F r b) (xs : List Nat) :
    ∀ p ys, ys ∈ bitonic xs → run F ys p ≤ best F xs p := by
  induction xs with
  | nil =>
    intro p ys h
    simp [bitonic] at h
    subst ys
    simp [run,best]
  | cons r rs ih =>
    intro p ys h
    simp only [bitonic, List.mem_flatMap, List.mem_cons, List.not_mem_nil, or_false] at h
    obtain ⟨zs, hz, eq | eq⟩ := h
    · subst ys
      simp only [run_cons,best]
      exact Nat.le_trans (ih _ _ hz) (Nat.le_max_left _ _)
    · subst ys
      simp only [run_snoc,best]
      exact Nat.le_trans (mono r _ _ (ih _ _ hz)) (Nat.le_max_right _ _)

theorem best_attained (F : Nat → Nat → Nat) (xs : List Nat) :
    ∀ p, ∃ ys, ys ∈ bitonic xs ∧ run F ys p = best F xs p := by
  induction xs with
  | nil => intro p; exact ⟨[], by simp [bitonic], rfl⟩
  | cons r rs ih =>
    intro p
    by_cases h : F r (best F rs p) ≤ best F rs (F r p)
    · obtain ⟨ys,hy,hr⟩ := ih (F r p)
      refine ⟨r::ys, ?_, ?_⟩
      · simp only [bitonic,List.mem_flatMap]; exact ⟨ys,hy,by simp⟩
      · rw [run_cons,hr]; simp [best,Nat.max_eq_left h]
    · obtain ⟨ys,hy,hr⟩ := ih p
      refine ⟨ys++[r], ?_, ?_⟩
      · simp only [bitonic,List.mem_flatMap]; exact ⟨ys,hy,by simp⟩
      · rw [run_snoc,hr]; simp [best,Nat.max_eq_right (Nat.le_of_not_ge h)]

theorem run_period (F : Nat → Nat → Nat) (m : Nat)
    (per : ∀ r p k, F r (p+k*m) = F r p+k*m) (xs : List Nat) :
    ∀ p k, run F xs (p+k*m) = run F xs p+k*m := by
  induction xs with
  | nil => simp [run]
  | cons r rs ih => intro p k; simp only [run_cons]; rw [per,ih]

theorem run_shift (F : Nat → Nat → Nat) (m P q : Nat)
    (per : ∀ r p k, F r (p+k*m) = F r p+k*m)
    (shift : ∀ r p, F (r+q*P) p = F r p+(2*q)*m) (xs : List Nat) :
    ∀ p, run F (xs.map (·+q*P)) p = run F xs p+(2*q*xs.length)*m := by
  induction xs with
  | nil => simp [run]
  | cons r rs ih =>
    intro p
    simp only [List.map_cons, run_cons, List.length_cons]
    rw [shift,ih,run_period F m per rs]
    rw [Nat.mul_succ,Nat.add_mul]
    omega

theorem mass_shift (t : Nat → Nat) (m P p k : Nat)
    (per : ∀ p k, t (p+k*m) = t p+k*P) (S : Nat)
    (h : t p ≥ S) : t (p+k*m) ≥ S+k*P := by
  rw [per]; omega

theorem block_square (P q s : Nat) :
    (q*P)^2 + s^2 + 2*(q*P)*s = (q*P+s)^2 := by
  rw [Nat.pow_succ, Nat.pow_one, Nat.pow_succ, Nat.pow_one, Nat.pow_succ, Nat.pow_one]
  rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
  have he : s * (q * P) = (q * P) * s := Nat.mul_comm _ _
  have hd : 2 * (q * P) * s = (q * P) * s + (q * P) * s := by
    rw [show (2 : Nat) = 1+1 by decide,Nat.add_mul,Nat.one_mul,Nat.add_mul]
  omega

#print axioms best_upper
#print axioms best_attained
#print axioms run_period
#print axioms run_shift
#print axioms mass_shift
#print axioms block_square
end PeriodicBurning11
