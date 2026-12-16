import Std

namespace FourGirth101

-- The unordered pair of successor colours, with endpoint loops.
def pair (c u v : Fin 4) : Prop :=
  match c.val with
  | 0 => (u.val = 0 ∧ v.val = 1) ∨ (u.val = 1 ∧ v.val = 0)
  | 1 => (u.val = 0 ∧ v.val = 2) ∨ (u.val = 2 ∧ v.val = 0)
  | 2 => (u.val = 1 ∧ v.val = 3) ∨ (u.val = 3 ∧ v.val = 1)
  | _ => (u.val = 2 ∧ v.val = 3) ∨ (u.val = 3 ∧ v.val = 2)

instance (c u v : Fin 4) : Decidable (pair c u v) := by
  unfold pair
  split <;> infer_instance

def adjacent (c u : Fin 4) : Prop := ∃ v : Fin 4, pair c u v

instance (c u : Fin 4) : Decidable (adjacent c u) :=
  inferInstanceAs (Decidable (∃ v : Fin 4, pair c u v))

-- Common-neighbour uniqueness makes the abelian factorisation exact.
theorem common_neighbour : ∀ c u v z : Fin 4,
    pair c u v → adjacent u z → adjacent v z → z = c := by decide +kernel

theorem pair_symmetric : ∀ c u v : Fin 4, pair c u v → pair c v u := by decide +kernel
theorem pair_unique_next : ∀ c u v w : Fin 4,
    pair c u v → pair c u w → v = w := by decide +kernel

theorem commute_invariance {X : Type} (a b : X → X) (c : X → Fin 4)
    (commute : ∀ x, a (b x) = b (a x))
    (h : ∀ x, pair (c x) (c (a x)) (c (b x))) :
    ∀ x, c (a (b x)) = c x := by
  intro x
  apply common_neighbour (c x) (c (a x)) (c (b x)) _ (h x)
  · refine ⟨c (a (a x)), ?_⟩
    rw [commute x]
    exact pair_symmetric _ _ _ (h (a x))
  · exact ⟨c (b (b x)), h (b x)⟩

-- A periodic walk on the path is forced by its first directed edge.
def wave (n : Nat) : Fin 4 :=
  match n % 8 with
  | 0 => 0 | 1 => 0 | 2 => 1 | 3 => 2
  | 4 => 3 | 5 => 3 | 6 => 2 | _ => 1

theorem wave_local_fin : ∀ i : Fin 8,
    pair (wave (i.val+1)) (wave i.val) (wave (i.val+2)) := by decide +kernel

theorem wave_periodic (n : Nat) : wave (n+8) = wave n := by
  unfold wave
  congr 1 <;> omega

theorem wave_mod (n : Nat) : wave n = wave (n%8) := by
  unfold wave
  rw [Nat.mod_mod]

theorem wave_local (n : Nat) : pair (wave (n+1)) (wave n) (wave (n+2)) := by
  have h := wave_local_fin ⟨n%8, Nat.mod_lt n (by decide)⟩
  simp only [wave] at h ⊢
  have h1 : (n % 8 + 1) % 8 = (n+1)%8 := by omega
  have h2 : (n % 8 + 2) % 8 = (n+2)%8 := by omega
  rwa [h1,h2,Nat.mod_mod] at h

theorem forced_walk (c : Nat → Fin 4) (h0 : c 0 = 0) (h1 : c 1 = 0)
    (h : ∀ n, pair (c (n+1)) (c n) (c (n+2))) :
    ∀ n, c n = wave n := by
  have hh : ∀ n, c n = wave n ∧ c (n+1) = wave (n+1) := by
    intro n
    induction n with
    | zero => exact ⟨h0,h1⟩
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      have hn := h n
      rw [ih.1, ih.2] at hn
      exact pair_unique_next _ _ _ _ hn (wave_local n)
  exact fun n => (hh n).1

-- The only possible middle-edge jumps at the four-level saturation.
theorem range_at_most_four (M : Int) (hM : 3 ≤ M)
    (hl : -1 ≤ 2*1 - 0 - (M-1))
    (hu : 2*1 - 0 - (M-1) ≤ 1) : M = 3 ∨ M = 4 := by omega
theorem saturation_four (d g s0 s1 s2 s3 r : Nat)
    (h0 : g ≤ s0) (h1 : g ≤ s1) (h2 : g ≤ s2) (h3 : g ≤ s3)
    (hs : d = s0+s1+s2+s3+r) (hd : d=4*g) :
    s0=g ∧ s1=g ∧ s2=g ∧ s3=g ∧ r=0 := by omega
theorem saturated_cut (g s w : Nat) (hg : g ≤ w) (hw : w ≤ s) (hs : s=g) : w=g := by omega

-- Local ternarity for each permitted amplitude: the four-level profile
-- is (0,1,M-1,M), with M either 3 or 4.
def amplitude (M : Int) (c : Fin 4) : Int :=
  match c.val with | 0 => 0 | 1 => 1 | 2 => M-1 | _ => M

theorem ternary_amplitude : ∀ c u v : Fin 4,
    pair c u v →
      (-1 ≤ 2*amplitude 3 c-amplitude 3 u-amplitude 3 v ∧
        2*amplitude 3 c-amplitude 3 u-amplitude 3 v ≤ 1) ∧
      (-1 ≤ 2*amplitude 4 c-amplitude 4 u-amplitude 4 v ∧
        2*amplitude 4 c-amplitude 4 u-amplitude 4 v ≤ 1) := by decide +kernel

#print axioms common_neighbour
#print axioms pair_symmetric
#print axioms pair_unique_next
#print axioms commute_invariance
#print axioms wave_local_fin
#print axioms wave_periodic
#print axioms wave_mod
#print axioms wave_local
#print axioms forced_walk
#print axioms range_at_most_four
#print axioms saturation_four
#print axioms saturated_cut
#print axioms ternary_amplitude
end FourGirth101
