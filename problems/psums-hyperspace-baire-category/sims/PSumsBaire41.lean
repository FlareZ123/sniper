import Std

namespace PSumsBaire41

/-- Prefix sums of a finite sequence of nonnegative weights. -/
def prefixPoints : List Rat → List Rat
  | [] => [0]
  | w :: ws => 0 :: (prefixPoints ws).map (fun x => w + x)

/-- The finite interval-net lemma uses actual prefix sums, not arbitrary grid points. -/
theorem prefixNet (ws : List Rat) (δ x : Rat)
    (hδ : 0 ≤ δ) (hw : ∀ w ∈ ws, 0 ≤ w ∧ w ≤ δ)
    (hx : 0 ≤ x) (hW : x ≤ ws.sum) :
    ∃ p ∈ prefixPoints ws, p ≤ x ∧ x - p ≤ δ := by
  induction ws generalizing x with
  | nil =>
    simp at hW
    refine ⟨0, by simp [prefixPoints], hx, ?_⟩
    grind
  | cons w ws ih =>
    have hhead := hw w (by simp)
    have htail : ∀ a ∈ ws, 0 ≤ a ∧ a ≤ δ := by
      intro a ha
      exact hw a (by simp [ha])
    by_cases h : x ≤ w
    · refine ⟨0, by simp [prefixPoints], hx, ?_⟩
      grind
    · have hsum : x - w ≤ ws.sum := by
        simp [List.sum_cons] at hW
        grind
      obtain ⟨p, hp, hpx, hgap⟩ := ih (x - w) htail (by grind) hsum
      refine ⟨w + p, ?_, ?_, ?_⟩
      · simp [prefixPoints]
        exact Or.inr ⟨p, hp, rfl⟩
      · grind
      · grind

/-- A finite sequence of binary choices, with no restriction on the other alphabet digits. -/
def binarySums : List Rat → List Rat
  | [] => [0]
  | w :: ws => binarySums ws ++ (binarySums ws).map (fun x => w + x)

theorem zeroBinary (ws : List Rat) : 0 ∈ binarySums ws := by
  induction ws with
  | nil => simp [binarySums]
  | cons w ws ih => simp [binarySums, ih]

theorem prefixBinary (ws : List Rat) (p : Rat) (hp : p ∈ prefixPoints ws) :
    p ∈ binarySums ws := by
  induction ws generalizing p with
  | nil => simpa [prefixPoints, binarySums] using hp
  | cons w ws ih =>
    simp only [prefixPoints, List.mem_cons, List.mem_map] at hp
    rcases hp with rfl | ⟨z, hz, rfl⟩
    · exact zeroBinary (w :: ws)
    · simp [binarySums]
      exact Or.inr ⟨z, ih z hz, rfl⟩

/-- The finite binary-choice sum set is a delta-net of its convex hull. -/
theorem binaryNet (ws : List Rat) (δ x : Rat)
    (hδ : 0 ≤ δ) (hw : ∀ w ∈ ws, 0 ≤ w ∧ w ≤ δ)
    (hx : 0 ≤ x) (hW : x ≤ ws.sum) :
    ∃ p ∈ binarySums ws, p ≤ x ∧ x - p ≤ δ := by
  obtain ⟨p, hp, hpx, hgap⟩ := prefixNet ws δ x hδ hw hx hW
  exact ⟨p, prefixBinary ws p hp, hpx, hgap⟩

/-- A list of actual digit sets, represented by predicates, with weighted choices. -/
def ChoiceSum : List (Rat × (Rat → Prop)) → Rat → Prop
  | [], s => s = 0
  | (w, D) :: rest, s => ∃ d r : Rat, D d ∧ ChoiceSum rest r ∧ s = w * d + r

theorem binaryChoices (ws : List Rat) (ds : List (Rat → Prop))
    (hlen : ws.length = ds.length) (hend : ∀ D ∈ ds, D 0 ∧ D 1)
    (p : Rat) (hp : p ∈ binarySums ws) : ChoiceSum (ws.zip ds) p := by
  induction ws generalizing ds p with
  | nil =>
    cases ds with
    | nil => simpa [binarySums, ChoiceSum] using hp
    | cons D ds => simp at hlen
  | cons w ws ih =>
    cases ds with
    | nil => simp at hlen
    | cons D ds =>
      have ht : ws.length = ds.length := by simpa using hlen
      have hd := hend D (by simp)
      have hds : ∀ F ∈ ds, F 0 ∧ F 1 := by
        intro F hF
        exact hend F (by simp [hF])
      simp only [binarySums, List.mem_append, List.mem_map] at hp
      rcases hp with hp | ⟨z, hz, rfl⟩
      · refine ⟨0, p, hd.1, ih ds ht hds p hp, ?_⟩
        grind
      · refine ⟨1, z, hd.2, ih ds ht hds z hz, ?_⟩
        grind

/-- Uniform finite net for varying alphabets, provided every alphabet contains both endpoints. -/
theorem varyingAlphabetNet (ws : List Rat) (ds : List (Rat → Prop)) (δ x : Rat)
    (hlen : ws.length = ds.length) (hend : ∀ D ∈ ds, D 0 ∧ D 1)
    (hδ : 0 ≤ δ) (hw : ∀ w ∈ ws, 0 ≤ w ∧ w ≤ δ)
    (hx : 0 ≤ x) (hW : x ≤ ws.sum) :
    ∃ p, ChoiceSum (ws.zip ds) p ∧ p ≤ x ∧ x - p ≤ δ := by
  obtain ⟨p, hp, hpx, hgap⟩ := binaryNet ws δ x hδ hw hx hW
  exact ⟨p, binaryChoices ws ds hlen hend p hp, hpx, hgap⟩

#print axioms prefixNet
#print axioms zeroBinary
#print axioms prefixBinary
#print axioms binaryNet
#print axioms binaryChoices
#print axioms varyingAlphabetNet

end PSumsBaire41
