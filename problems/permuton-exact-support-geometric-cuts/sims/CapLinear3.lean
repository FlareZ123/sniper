import Std

namespace CapLinear3

-- Algebraic core in nonnegative integer units. The continuum argument
-- uses the same identities with densities and positive linear operators.
theorem cap_shift (a c z : Nat) (hc : c <= a) :
    min a (c + z) - c = min (a-c) z := by omega

theorem cap_active (a z : Nat) (h : z <= a) : min a z = z := by omega

theorem cap_zero (z : Nat) : min 0 z = 0 := by omega

theorem cap_positive_iff (a z : Nat) : 0 < min a z ↔ 0 < a ∧ 0 < z := by omega

theorem gap_linear (a z delta : Nat) (hgap : a = 0 ∨ delta <= a)
    (hz : z <= delta) : min a z = if a = 0 then 0 else z := by
  split <;> omega

def capped (gap : Nat → Nat) (T : (Nat → Nat) → Nat → Nat) (e : Nat → Nat) : Nat → Nat :=
  fun j => min (gap j) (T e j)

def killed (gap : Nat → Nat) (T : (Nat → Nat) → Nat → Nat) (e : Nat → Nat) : Nat → Nat :=
  fun j => if gap j = 0 then 0 else T e j

theorem eventual_one_step (gap : Nat → Nat) (T : (Nat → Nat) → Nat → Nat)
    (e : Nat → Nat) (delta : Nat)
    (hg : ∀ j, gap j = 0 ∨ delta <= gap j)
    (hz : ∀ j, T e j <= delta) : capped gap T e = killed gap T e := by
  funext j
  exact gap_linear (gap j) (T e j) delta (hg j) (hz j)

def iter (f : (Nat → Nat) → Nat → Nat) : Nat → (Nat → Nat) → Nat → Nat
  | 0, e => e
  | n+1, e => f (iter f n e)

theorem eventual_iterate (gap : Nat → Nat) (T : (Nat → Nat) → Nat → Nat)
    (e : Nat → Nat) (delta : Nat)
    (hg : ∀ j, gap j = 0 ∨ delta <= gap j)
    (hz : ∀ n j, T (iter (capped gap T) n e) j <= delta) :
    ∀ n, iter (capped gap T) n e = iter (killed gap T) n e := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
    calc
      iter (capped gap T) (n+1) e = capped gap T (iter (capped gap T) n e) := rfl
      _ = killed gap T (iter (capped gap T) n e) := eventual_one_step gap T _ delta hg (hz n)
      _ = iter (killed gap T) (n+1) e := by rw [ih]; rfl

-- Exact support of the capped recursion: for nonnegative weights no
-- cancellation is possible, and clipping changes no positive support.
theorem positive_weight (a b : Nat) : 0 < a*b ↔ 0 < a ∧ 0 < b := by
  constructor
  · intro h
    constructor
    · by_cases ha : a = 0
      · simp [ha] at h
      · omega
    · by_cases hb : b = 0
      · simp [hb] at h
      · omega
  · rintro ⟨ha,hb⟩
    exact Nat.mul_pos ha hb

theorem positive_sum (xs : List Nat) : 0 < xs.sum ↔ ∃ x ∈ xs, 0 < x := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.sum_cons]
    constructor
    · intro h
      by_cases ha : 0 < a
      · exact ⟨a, List.mem_cons_self, ha⟩
      · have ht : 0 < xs.sum := by omega
        obtain ⟨x,hx,hp⟩ := ih.mp ht
        exact ⟨x,List.mem_cons_of_mem _ hx,hp⟩
    · rintro ⟨x,hx,hp⟩
      rcases List.mem_cons.mp hx with heq | hm
      · subst x; omega
      · have ht := ih.mpr ⟨x,hm,hp⟩
        omega

-- Finite graph support recurrences in the mass variables.
theorem positive_transport (gap : Nat) (edges : List (Nat × Nat)) :
    0 < min gap (edges.map (fun p => p.1*p.2)).sum ↔
    0 < gap ∧ ∃ p ∈ edges, 0 < p.1 ∧ 0 < p.2 := by
  rw [cap_positive_iff, positive_sum]
  simp only [List.mem_map]
  constructor
  · rintro ⟨hg,x,⟨p,hp,rfl⟩,hx⟩
    exact ⟨hg,p,hp,(positive_weight _ _).mp hx⟩
  · rintro ⟨hg,p,hp,ha,hb⟩
    exact ⟨hg,p.1*p.2,⟨p,hp,rfl⟩,(positive_weight _ _).mpr ⟨ha,hb⟩⟩

#print axioms cap_shift
#print axioms cap_active
#print axioms cap_zero
#print axioms cap_positive_iff
#print axioms gap_linear
#print axioms eventual_one_step
#print axioms eventual_iterate
#print axioms positive_weight
#print axioms positive_sum
#print axioms positive_transport

end CapLinear3
