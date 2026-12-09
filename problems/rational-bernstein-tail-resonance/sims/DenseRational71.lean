import Std

/-! Finite algebra supporting the common-width Fourier recurrence and
multipole degree budget. No analytic estimates are formalized. -/
namespace DenseRational71

abbrev Atom := Rat × Rat

def moments (xs : List Atom) (k : Nat) : Rat :=
  (xs.map (fun a => a.1 * a.2 ^ k)).sum

def diff (r : Rat) (f : Nat → Rat) : Nat → Rat :=
  fun k => f (k+1) - r * f k

def step (r : Rat) (xs : List Atom) : List Atom :=
  xs.map (fun a => (a.1 * (a.2-r), a.2))

theorem diff_moments (r : Rat) (xs : List Atom) (k : Nat) :
    diff r (moments xs) k = moments (step r xs) k := by
  induction xs with
  | nil => simp [diff, moments, step, Rat.sub_self]
  | cons a xs ih =>
    obtain ⟨c,z⟩ := a
    simp only [diff, moments, step, List.map_cons, List.sum_cons] at ih ⊢
    rw [Rat.pow_succ]
    grind

def annihilate (rs : List Rat) (f : Nat → Rat) : Nat → Rat :=
  match rs with
  | [] => f
  | r :: ts => annihilate ts (diff r f)

def factor (rs : List Rat) (z : Rat) : Rat :=
  match rs with
  | [] => 1
  | r :: ts => (z-r) * factor ts z

theorem factor_zero (rs : List Rat) (z : Rat) (h : z ∈ rs) :
    factor rs z = 0 := by
  induction rs with
  | nil => simp at h
  | cons r rs ih =>
    simp only [List.mem_cons] at h
    rcases h with heq | hm
    · subst r
      simp [factor, Rat.sub_self]
    · simp [factor, ih hm]

def weighted (rs : List Rat) (xs : List Atom) : List Atom :=
  xs.map (fun a => (a.1 * factor rs a.2, a.2))

theorem annihilate_moments (rs : List Rat) (xs : List Atom) (k : Nat) :
    annihilate rs (moments xs) k = moments (weighted rs xs) k := by
  induction rs generalizing xs with
  | nil => simp [annihilate, weighted, factor]
  | cons r rs ih =>
    have heq : diff r (moments xs) = moments (step r xs) := by
      funext j
      exact diff_moments r xs j
    rw [annihilate, heq, ih]
    simp only [weighted, step, List.map_map, factor]
    congr 2
    funext a
    rcases a with ⟨c,z⟩
    simp [Rat.mul_assoc]

theorem annihilate_all (rs : List Rat) (xs : List Atom)
    (h : ∀ a ∈ xs, a.2 ∈ rs) (k : Nat) :
    annihilate rs (moments xs) k = 0 := by
  rw [annihilate_moments]
  induction xs with
  | nil => simp [moments, weighted]
  | cons a xs ih =>
    have ha := factor_zero rs a.2 (h a (by simp))
    have ht : ∀ a ∈ xs, a.2 ∈ rs := by
      intro b hb
      exact h b (by simp [hb])
    simp [moments, weighted, ha] at ih ⊢
    simpa only [Rat.zero_add] using ih (fun a b hab => ht (a,b) hab)

/-! A term with h factors contributing total t-degree k has z-degree
2h-k; clearing the common power up to L adds 2(L-h). -/
theorem multipole_degree (h k L : Nat) (hh : h ≤ L)
    (hk : k ≤ 2*h) : (2*h-k)+2*(L-h) = 2*L-k := by omega

theorem multipole_degree_bound (h k L : Nat) (hh : h ≤ L)
    (hk : k ≤ 2*h) : (2*h-k)+2*(L-h) ≤ 2*L := by omega

#print axioms diff_moments
#print axioms factor_zero
#print axioms annihilate_moments
#print axioms annihilate_all
#print axioms multipole_degree
#print axioms multipole_degree_bound
end DenseRational71
