import Std

/- Local exact lemmas for the distance-escalation proof.
   No axioms beyond those of the ordinary Lean kernel are introduced. -/
namespace DistanceEscalation58

variable {V : Type}

-- A predecessor is a neighbor one unit closer to the chosen root.
def Pred (E : V → V → Prop) (d : V → Nat) (x p : V) : Prop :=
  E x p ∧ d p + 1 = d x

/-- Edge-root uniqueness joins the two vertex-root predecessor maps.
    The root distances differ by at most one at every vertex; across
    an incident edge the distance can decrease by at most one. -/
theorem adjacent_gate_agreement
    (E : V → V → Prop) (du dv : V → Nat) (x pu pv pe : V)
    (rootdiff : ∀ z, du z ≤ dv z + 1 ∧ dv z ≤ du z + 1)
    (nearU : ∀ z, E x z → du x ≤ du z + 1)
    (nearV : ∀ z, E x z → dv x ≤ dv z + 1)
    (hu : Pred E du x pu) (hv : Pred E dv x pv)
    (uniqU : ∀ z, Pred E du x z → z = pu)
    (uniqV : ∀ z, Pred E dv x z → z = pv)
    (uniqE : ∀ z, Pred E (fun w => min (du w) (dv w)) x z → z = pe) :
    pu = pv := by
  rcases hu with ⟨huE, huD⟩
  rcases hv with ⟨hvE, hvD⟩
  have hroot := rootdiff x
  have hpu := rootdiff pu
  have hpv := rootdiff pv
  have hnu := nearV pu huE
  have hnv := nearU pv hvE
  by_cases hlt : du x < dv x
  · apply uniqV pu
    exact ⟨huE, by omega⟩
  · by_cases hgt : dv x < du x
    · symm
      apply uniqU pv
      exact ⟨hvE, by omega⟩
    · have heq : du x = dv x := by omega
      have heU : Pred E (fun w => min (du w) (dv w)) x pu := by
        refine ⟨huE, ?_⟩
        dsimp
        rw [Nat.min_eq_left (by omega : du pu ≤ dv pu), Nat.min_eq_left (by omega : du x ≤ dv x)]
        exact huD
      have heV : Pred E (fun w => min (du w) (dv w)) x pv := by
        refine ⟨hvE, ?_⟩
        dsimp
        rw [Nat.min_eq_right (by omega : dv pv ≤ du pv), Nat.min_eq_right (by omega : dv x ≤ du x)]
        exact hvD
      exact (uniqE pu heU).trans (uniqE pv heV).symm

inductive Walk (E : V → V → Prop) : V → V → Nat → Prop where
  | nil (x : V) : Walk E x x 0
  | cons {x z y : V} {n : Nat} : E x z → Walk E z y n → Walk E x y (n+1)

/-- Any walk to the root has length at least its root-distance label. -/
theorem label_le_walk (E : V → V → Prop) (d : V → Nat)
    (lip : ∀ x z, E x z → d x ≤ d z + 1)
    {x y : V} {n : Nat} (h : Walk E x y n) (hy : d y = 0) : d x ≤ n := by
  induction h with
  | nil x => omega
  | @cons x z y n he hw ih =>
    have h1 := lip x z he
    have h2 := ih hy
    omega

/-- Deleting the unique predecessor strictly increases every surviving
    walk length to a root at positive distance. -/
theorem removed_gate_increases_walk
    (E : V → V → Prop) (S : V → Prop) (d : V → Nat)
    (lip : ∀ x z, E x z → d x ≤ d z + 1)
    {x y p : V} {n : Nat}
    (hy : d y = 0) (hpos : 0 < d x)
    (uniq : ∀ z, Pred E d x z → z = p) (hp : ¬ S p)
    (hw : Walk (fun u v => E u v ∧ S u ∧ S v) x y n) : d x < n := by
  cases hw with
  | nil x => omega
  | @cons x z y k he tail =>
    have h1 := lip x z he.1
    have h2 := label_le_walk (fun u v => E u v ∧ S u ∧ S v) d
      (fun a b hab => lip a b hab.1) tail hy
    by_cases hlt : d x < k+1
    · exact hlt
    · have hz : d z + 1 = d x := by omega
      have hzp := uniq z ⟨he.1, hz⟩
      exact False.elim (hp (hzp ▸ he.2.2))

/-- The nonnegative slack cannot decrease across an induced sphere
    descent, because every retained vertex loses at least one neighbor. -/
theorem slack_nondecreasing (j d d' : Nat)
    (hj : 0 < j) (hd : d ≤ j) (hloss : d' + 1 ≤ d) :
    j - d ≤ (j - 1) - d' := by omega

/-- An additional lost neighbor raises slack by at least one. -/
theorem extra_loss_raises_slack (j d d' : Nat)
    (hj : 0 < j) (hd : d ≤ j) (hloss : d' + 2 ≤ d) :
    (j - d) + 1 ≤ (j - 1) - d' := by omega

/-- Levels separated by at least three cannot share a neighbor,
    given unit-Lipschitz distance labels. -/
theorem separated_levels_disjoint (i j z : Nat)
    (hi1 : i ≤ z + 1) (hi2 : z ≤ i + 1)
    (hj1 : j ≤ z + 1) (hj2 : z ≤ j + 1) : j < i + 3 := by omega

end DistanceEscalation58

#print axioms DistanceEscalation58.adjacent_gate_agreement
#print axioms DistanceEscalation58.label_le_walk
#print axioms DistanceEscalation58.removed_gate_increases_walk
#print axioms DistanceEscalation58.slack_nondecreasing
#print axioms DistanceEscalation58.extra_loss_raises_slack
#print axioms DistanceEscalation58.separated_levels_disjoint
