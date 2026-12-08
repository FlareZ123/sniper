import Std

namespace CenteredScale
abbrev Atoms := List (Rat × Rat) -- (squared width, normalized coefficient)
def moment : Atoms → Nat → Rat
  | [], _ => 0
  | (a,w)::xs, k => w * a^k + moment xs k

def scale (c : Rat) (xs : Atoms) : Atoms := xs.map fun (a,w) => (a,c*w)
def stretch (q : Rat) (xs : Atoms) : Atoms := xs.map fun (a,w) => (q*a,w)

theorem moment_append (xs ys : Atoms) (k : Nat) :
    moment (xs ++ ys) k = moment xs k + moment ys k := by
  induction xs with
  | nil => simp [moment, Rat.zero_add]
  | cons h t ih =>
    rcases h with ⟨a,w⟩
    simp [moment, ih, Rat.add_assoc]

theorem moment_scale (c : Rat) (xs : Atoms) (k : Nat) :
    moment (scale c xs) k = c * moment xs k := by
  induction xs with
  | nil => simp [scale, moment, Rat.mul_zero]
  | cons h t ih =>
    rcases h with ⟨a,w⟩
    simp only [scale, List.map_cons, moment] at ih ⊢
    rw [ih]
    grind

private theorem rat_mul_pow (q a : Rat) (k : Nat) : (q*a)^k = q^k*a^k := by
  induction k with
  | zero => simp [Rat.pow_zero, Rat.mul_one]
  | succ k ih => rw [Rat.pow_succ, ih, Rat.pow_succ, Rat.pow_succ]; grind

theorem moment_stretch (q : Rat) (xs : Atoms) (k : Nat) :
    moment (stretch q xs) k = q^k * moment xs k := by
  induction xs with
  | nil => simp [stretch, moment, Rat.mul_zero]
  | cons h t ih =>
    rcases h with ⟨a,w⟩
    simp only [stretch, List.map_cons, moment] at ih ⊢
    rw [ih, rat_mul_pow]
    grind

def annihilate (q : Rat) (m : Nat) (xs : Atoms) : Atoms :=
  stretch q xs ++ scale (-(q^m)) xs

theorem moment_annihilate (q : Rat) (m k : Nat) (xs : Atoms) :
    moment (annihilate q m xs) k = (q^k - q^m) * moment xs k := by
  rw [annihilate, moment_append, moment_stretch, moment_scale]
  grind

def cluster (q : Rat) : Nat → Atoms
  | 0 => [(1,1)]
  | m+1 => annihilate q m (cluster q m)

theorem cluster_lower_zero (q : Rat) (m k : Nat) (h : k < m) :
    moment (cluster q m) k = 0 := by
  induction m with
  | zero => omega
  | succ m ih =>
    rw [cluster, moment_annihilate]
    by_cases he : k = m
    · subst k; grind
    · rw [ih (by omega)]; grind

private theorem pow_strict (q : Rat) (h : 1 < q) (i j : Nat) (hij : i < j) :
    q^i < q^j := by
  have hq : 0 < q := by grind
  induction j with
  | zero => omega
  | succ j ih =>
    have hp : 0 < q^j := Rat.pow_pos hq
    have hs : q^j < q^(j+1) := by
      rw [Rat.pow_succ]
      have ht := Rat.mul_pos hp (show 0 < q-1 by grind)
      grind
    by_cases he : i = j
    · subst i; exact hs
    · have hi := ih (by omega)
      grind

theorem cluster_upper_pos (q : Rat) (hq : 1 < q) (m k : Nat) (h : m ≤ k) :
    0 < moment (cluster q m) k := by
  induction m with
  | zero => simp [cluster, moment, Rat.add_zero]; exact Rat.pow_pos (by decide)
  | succ m ih =>
    rw [cluster, moment_annihilate]
    have hp := pow_strict q hq m k (by omega)
    exact Rat.mul_pos (by grind) (ih (by omega))

def reweight (A : Rat) (xs : Atoms) : Atoms :=
  xs.map fun (a,w) => (a, A*w/(A-a))


private theorem reweight_scalar (A a w : Rat) (h : A ≠ a) :
    A*(A*w/(A-a)) - (A*w/(A-a))*a = A*w := by
  have hn : A-a ≠ 0 := by grind
  have hcancel : (A*w/(A-a))*(A-a) = A*w := by
    exact Rat.div_mul_cancel hn
  grind

theorem reweight_recurrence (A : Rat) (xs : Atoms) (k : Nat)
    (h : ∀ aw ∈ xs, A ≠ aw.1) :
    A * moment (reweight A xs) k - moment (reweight A xs) (k+1) = A * moment xs k := by
  induction xs with
  | nil => simp [reweight, moment, Rat.mul_zero, Rat.sub_self]
  | cons hd tl ih =>
    rcases hd with ⟨a,w⟩
    have ht : ∀ aw ∈ tl, A ≠ aw.1 := by
      intro aw haw; exact h aw (List.mem_cons_of_mem _ haw)
    have ha : A ≠ a := h (a,w) (List.mem_cons_self)
    have hs := reweight_scalar A a w ha
    have hi := ih ht
    simp only [reweight, List.map_cons, moment, Rat.pow_succ] at hi ⊢
    grind

def completed (A : Rat) (xs : Atoms) : Atoms :=
  reweight A xs ++ [(A, -(moment (reweight A xs) 0))]

theorem complete_moments (A : Rat) (xs : Atoms) (m : Nat)
    (h : ∀ aw ∈ xs, A ≠ aw.1)
    (hz : ∀ k, k < m → moment xs k = 0) :
    ∀ k, k ≤ m → moment (completed A xs) k = 0 := by
  intro k hk
  have relation : ∀ j, j ≤ m → moment (reweight A xs) j =
      moment (reweight A xs) 0 * A^j := by
    intro j hj
    induction j with
    | zero => simp [Rat.pow_zero, Rat.mul_one]
    | succ j ih =>
      have hr := reweight_recurrence A xs j h
      rw [hz j (by omega)] at hr
      rw [Rat.pow_succ]
      have hi := ih (by omega)
      grind
  rw [completed, moment_append, relation k hk]
  simp only [moment]
  grind

#print axioms cluster_lower_zero
#print axioms cluster_upper_pos
#print axioms complete_moments
end CenteredScale
