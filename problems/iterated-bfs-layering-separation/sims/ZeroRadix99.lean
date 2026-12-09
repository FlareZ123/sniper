import Std

namespace ZeroRadix99

-- Increasing-place radix expansion, retaining zero increments.
def ages (B : Nat) : Nat → Nat → Nat → List Nat
  | _, 0, _ => []
  | j, p+1, s => ((s % B) * B^j) :: ages B (j+1) p (s/B)

theorem ages_length (B j p s : Nat) : (ages B j p s).length = p := by
  induction p generalizing j s with
  | zero => rfl
  | succ p ih => simp [ages, ih]

theorem ages_sum (B j p s : Nat) (hB : 0 < B) (hs : s < B^p) :
    (ages B j p s).sum = s * B^j := by
  induction p generalizing j s with
  | zero =>
    have hz : s = 0 := by simpa using hs
    simp [ages, hz]
  | succ p ih =>
    have hdiv : s/B < B^p := (Nat.div_lt_iff_lt_mul hB).2 (by simpa [Nat.pow_succ] using hs)
    rw [ages, List.sum_cons, ih (j+1) (s/B) hdiv]
    rw [Nat.pow_succ, Nat.mul_left_comm (s/B) (B^j) B]
    -- (s%B)*B^j + B^j*(s/B*B)
    calc
      _ = (s%B)*B^j + ((s/B)*B)*B^j := by ac_rfl
      _ = ((s%B) + (s/B)*B)*B^j := (Nat.add_mul ..).symm
      _ = s*B^j := by rw [Nat.mul_comm (s/B) B, Nat.mod_add_div]

theorem top_digit_cap (B p s q : Nat) (hB : 0 < B) (hs : s < q * B^p) :
    s / B^p < q := (Nat.div_lt_iff_lt_mul (Nat.pow_pos hB)).2 hs

theorem ordinary_digit_cap (B s : Nat) (hB : 0 < B) : s%B < B := Nat.mod_lt _ hB

theorem rotated_sum (xs ys : List Nat) : (xs ++ ys).sum = (ys ++ xs).sum := by
  simp [List.sum_append, Nat.add_comm]

theorem rotated_length (xs ys : List Nat) : (xs ++ ys).length = (ys ++ xs).length := by
  simp [Nat.add_comm]

-- Reversed phases along an oriented path, leaving its final seam unused.
def prevPhase (p j : Nat) := (j+p-1)%p

theorem prevPhase_lt (p j : Nat) (hp : 0 < p) : prevPhase p j < p :=
  Nat.mod_lt _ hp

theorem prevPhase_next (p j : Nat) (hp : 0 < p) (hj : j < p) :
    (prevPhase p j + 1)%p = j := by
  unfold prevPhase
  rw [Nat.mod_add_mod]
  have he : j+p-1+1 = j+p := by omega
  rw [he, Nat.add_mod_right, Nat.mod_eq_of_lt hj]

def backPhase (p top : Nat) : Nat → Nat
  | 0 => top
  | i+1 => prevPhase p (backPhase p top i)

theorem backPhase_lt (p top i : Nat) (hp : 0 < p) (ht : top < p) :
    backPhase p top i < p := by
  cases i with
  | zero => exact ht
  | succ i => exact prevPhase_lt p _ hp

theorem backPhase_next (p top i : Nat) (hp : 0 < p) (ht : top < p) :
    (backPhase p top (i+1)+1)%p = backPhase p top i :=
  prevPhase_next p _ hp (backPhase_lt p top i hp ht)

-- Abstract exact age-following lemma, allowing zero-age edges.
inductive Walk {V : Type} (adj : V → V → Prop) : V → V → Nat → Prop
  | nil (v : V) : Walk adj v v 0
  | cons {v u w : V} {d : Nat} : adj v u → Walk adj u w d → Walk adj v w (d+1)

inductive Good (next : Nat → Nat) (allowed : Nat → Nat → Prop) : Nat → List Nat → Prop
  | nil (j : Nat) : Good next allowed j []
  | cons {j a : Nat} {xs : List Nat} :
      (a = 0 ∨ allowed j a) → Good next allowed (next j) xs → Good next allowed j (a::xs)

theorem age_follow {V : Type} (adj : V → V → Prop) (birth phase : V → Nat)
    (next : Nat → Nat) (allowed : Nat → Nat → Prop) (T : Nat)
    (advance : ∀ v a, (a=0 ∨ allowed (phase v) a) → birth v + a ≤ T →
      ∃ u, adj v u ∧ birth u = birth v + a ∧ phase u = next (phase v))
    (xs : List Nat) (v : V) (t : Nat) (hg : Good next allowed (phase v) xs)
    (ht : t = birth v + xs.sum) (hp : 0 < xs.sum) (hT : t ≤ T) :
    ∃ u d, Walk adj v u d ∧ d < xs.length ∧ birth u < t ∧ allowed (phase u) (t-birth u) := by
  induction xs generalizing v with
  | nil => simp at hp
  | cons a xs ih =>
    cases hg with
    | cons ha hs =>
      rw [List.sum_cons] at ht hp
      by_cases hzero : xs.sum = 0
      · have ha' : allowed (phase v) a := by cases ha with | inl h => omega | inr h => exact h
        refine ⟨v, 0, Walk.nil v, by simp, by omega, ?_⟩
        have : t-birth v = a := by omega
        rwa [this]
      · obtain ⟨u, hadj, hb, hj⟩ := advance v a ha (by omega)
        have hgood : Good next allowed (phase u) xs := by simpa [hj] using hs
        obtain ⟨w,d,hw,hd,hbt,hal⟩ := ih u hgood (by omega) (by omega)
        exact ⟨w,d+1,Walk.cons hadj hw,by simp; omega,hbt,hal⟩

theorem degree_budget (a d q n : Nat) (h : d+q ≤ a) (hn : n≤q) : d+n≤a := by omega

theorem subdivided_radius (p d : Nat) (hd : d < p) : 2*d+1 < 2*p := by omega

#print axioms ages_length
#print axioms ages_sum
#print axioms top_digit_cap
#print axioms ordinary_digit_cap
#print axioms rotated_sum
#print axioms rotated_length
#print axioms prevPhase_lt
#print axioms prevPhase_next
#print axioms backPhase_lt
#print axioms backPhase_next
#print axioms age_follow
#print axioms degree_budget
#print axioms subdivided_radius

end ZeroRadix99
