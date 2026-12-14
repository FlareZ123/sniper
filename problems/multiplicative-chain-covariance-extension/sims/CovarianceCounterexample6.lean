import Std

set_option linter.unusedSectionVars false

/-!
Positivity on every finite strict divisibility chain for the doubled kernel
with value 2 at equal arguments, value 1 when the quotient is 4 or 6,
and value 0 otherwise.  There is no bound on chain length or its entries.

The scalar assumptions describe an arbitrary linearly ordered commutative ring.
No numerical enumeration or `native_decide` is used.
-/

namespace ChainPositive6

variable {R : Type} [Lean.Grind.CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R]

def sum {A : Type} (l : List A) (f : A → R) : R :=
  match l with
  | [] => 0
  | a :: t => f a + sum t f

theorem sum_congr {A : Type} (l : List A) (f g : A → R)
    (h : ∀ a ∈ l, f a = g a) : sum l f = sum l g := by
  induction l with
  | nil => rfl
  | cons a t ih =>
      simp only [sum]
      rw [h a (by simp), ih (by intro b hb; exact h b (by simp [hb]))]

theorem sum_zero {A : Type} (l : List A) : sum l (fun _ => (0 : R)) = 0 := by
  induction l with
  | nil => rfl
  | cons a t ih => simp only [sum, ih]; grind

theorem sum_add {A : Type} (l : List A) (f g : A → R) :
    sum l (fun a => f a + g a) = sum l f + sum l g := by
  induction l with
  | nil => simp only [sum]; grind
  | cons a t ih => simp only [sum, ih]; grind

theorem sum_scale {A : Type} (l : List A) (k : R) (f : A → R) :
    sum l (fun a => k * f a) = k * sum l f := by
  induction l with
  | nil => simp only [sum]; grind
  | cons a t ih => simp only [sum, ih]; grind

theorem sum_mono {A : Type} (l : List A) (f g : A → R)
    (h : ∀ a ∈ l, f a ≤ g a) : sum l f ≤ sum l g := by
  induction l with
  | nil => simp only [sum]; grind
  | cons a t ih =>
      have ha := h a (by simp)
      have ht := ih (by intro b hb; exact h b (by simp [hb]))
      simp only [sum]
      grind

theorem sum_nonneg {A : Type} (l : List A) (f : A → R)
    (h : ∀ a ∈ l, 0 ≤ f a) : 0 ≤ sum l f := by
  have hm := sum_mono l (fun _ => (0 : R)) f h
  rw [sum_zero] at hm
  exact hm

theorem sum_swap {A B : Type} (l : List A) (m : List B) (f : A → B → R) :
    sum l (fun a => sum m (f a)) = sum m (fun b => sum l (fun a => f a b)) := by
  induction l with
  | nil => simp only [sum]; exact (sum_zero m).symm
  | cons a t ih =>
      simp only [sum]
      rw [sum_add, ih]

theorem square_nonneg (x : R) : 0 ≤ x*x := by
  rcases Std.le_total (a := 0) (b := x) with hx | hx
  · exact Lean.Grind.OrderedRing.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have hh := Lean.Grind.OrderedRing.mul_nonneg hn hn
    grind

theorem sum_indicator_le {A : Type} (l : List A) (p : A → Prop)
    [DecidablePred p] (u : R) (hu : 0 ≤ u) (hn : l.Nodup)
    (uniq : ∀ a ∈ l, ∀ b ∈ l, p a → p b → a = b) :
    sum l (fun a => if p a then u else 0) ≤ u := by
  induction l with
  | nil => simpa [sum] using hu
  | cons a t ih =>
      have hnd := List.nodup_cons.mp hn
      by_cases ha : p a
      · have ht : sum t (fun b => if p b then u else 0) = 0 := by
          calc
            _ = sum t (fun _ => (0 : R)) := by
              apply sum_congr
              intro b hb
              have hnb : ¬ p b := by
                intro hp
                have hab := uniq a (by simp) b (by simp [hb]) ha hp
                exact hnd.1 (hab ▸ hb)
              simp [hnb]
            _ = 0 := sum_zero t
        simp only [sum, ite_eq_left ha, ht]
        grind
      · have htt := ih hnd.2 (by
          intro b hb c hc hpb hpc
          exact uniq b (by simp [hb]) c (by simp [hc]) hpb hpc)
        simp only [sum, ite_eq_right ha]
        grind

theorem sum_point {A : Type} [DecidableEq A] (l : List A) (hn : l.Nodup)
    (a : A) (u : R) (ha : a ∈ l) :
    sum l (fun b => if a = b then u else 0) = u := by
  induction l with
  | nil => simp at ha
  | cons c t ih =>
      have hnd := List.nodup_cons.mp hn
      by_cases hac : a = c
      · subst c
        have ht : sum t (fun b => if a = b then u else 0) = 0 := by
          calc
            _ = sum t (fun _ => (0 : R)) := by
              apply sum_congr
              intro b hb
              have hne : a ≠ b := by
                intro heq
                exact hnd.1 (heq ▸ hb)
              simp only [hne, ↓reduceIte]
            _ = 0 := sum_zero t
        simp only [sum, ↓reduceIte, ht]
        grind
      · have hat : a ∈ t := by simpa only [List.mem_cons, hac, false_or] using ha
        have ht := ih hnd.2 hat
        simp only [sum, hac, ↓reduceIte, ht]
        grind

def Edge (a b : Nat) : Prop := b = a*4 ∨ b = a*6
instance (a b : Nat) : Decidable (Edge a b) := inferInstanceAs (Decidable (_ ∨ _))

def StrictDivisibilityChain (l : List Nat) : Prop :=
  (∀ a ∈ l, 0 < a) ∧ l.Pairwise (fun a b => a < b ∧ a ∣ b)

theorem chain_nodup (l : List Nat) (hc : StrictDivisibilityChain l) : l.Nodup := by
  exact hc.2.imp (fun h => Nat.ne_of_lt h.1)

theorem chain_comparable (l : List Nat) (hc : StrictDivisibilityChain l)
    {a b : Nat} (ha : a ∈ l) (hb : b ∈ l) : a ∣ b ∨ b ∣ a := by
  induction l with
  | nil => simp at ha
  | cons c t ih =>
      have hp := List.pairwise_cons.mp hc.2
      have hct : StrictDivisibilityChain t := ⟨by
        intro x hx
        exact hc.1 x (by simp [hx]), hp.2⟩
      simp only [List.mem_cons] at ha hb
      rcases ha with rfl | ha
      · rcases hb with rfl | hb
        · exact Or.inl (Nat.dvd_refl _)
        · exact Or.inl (hp.1 _ hb).2
      · rcases hb with rfl | hb
        · exact Or.inr (hp.1 _ ha).2
        · exact ih hct ha hb

theorem outgoing_unique {a b c : Nat} (ha : 0 < a)
    (hcomp : b ∣ c ∨ c ∣ b) (hb : Edge a b) (hc : Edge a c) : b = c := by
  rcases hb with hb | hb <;> rcases hc with hc | hc
  · omega
  · subst b; subst c
    rcases hcomp with h | h
    · have h' := Nat.dvd_of_mul_dvd_mul_left ha h
      have : ¬ (4 ∣ 6) := by decide
      contradiction
    · have h' := Nat.dvd_of_mul_dvd_mul_left ha h
      have : ¬ (6 ∣ 4) := by decide
      contradiction
  · subst b; subst c
    rcases hcomp with h | h
    · have h' := Nat.dvd_of_mul_dvd_mul_left ha h
      have : ¬ (6 ∣ 4) := by decide
      contradiction
    · have h' := Nat.dvd_of_mul_dvd_mul_left ha h
      have : ¬ (4 ∣ 6) := by decide
      contradiction
  · omega

theorem incoming_unique_of_dvd {a b c : Nat} (hb : 0 < b)
    (hbc : b ∣ c) (hba : Edge b a) (hca : Edge c a) : b = c := by
  rcases hbc with ⟨k, rfl⟩
  rcases hba with hba | hba <;> rcases hca with hca | hca
  all_goals
    have heq := hba.symm.trans hca
    rw [Nat.mul_assoc] at heq
    have hk := Nat.eq_of_mul_eq_mul_left hb heq
    have hk1 : k = 1 := by omega
    simp [hk1]

theorem incoming_unique {a b c : Nat} (hb : 0 < b) (hc : 0 < c)
    (hcomp : b ∣ c ∨ c ∣ b) (hba : Edge b a) (hca : Edge c a) : b = c := by
  rcases hcomp with h | h
  · exact incoming_unique_of_dvd hb h hba hca
  · exact (incoming_unique_of_dvd hc h hca hba).symm

theorem outgoing_square_bound (l : List Nat) (hc : StrictDivisibilityChain l)
    (x : Nat → R) :
    sum l (fun a => sum l (fun b => if Edge a b then x a*x a else 0))
      ≤ sum l (fun a => x a*x a) := by
  apply sum_mono
  intro a ha
  apply sum_indicator_le l (Edge a) (x a*x a) (square_nonneg _) (chain_nodup l hc)
  intro b hb c hcm heb hec
  exact outgoing_unique (hc.1 a ha) (chain_comparable l hc hb hcm) heb hec

theorem incoming_square_bound (l : List Nat) (hc : StrictDivisibilityChain l)
    (x : Nat → R) :
    sum l (fun a => sum l (fun b => if Edge a b then x b*x b else 0))
      ≤ sum l (fun a => x a*x a) := by
  rw [sum_swap]
  apply sum_mono
  intro a ha
  apply sum_indicator_le l (fun b => Edge b a) (x a*x a) (square_nonneg _)
    (chain_nodup l hc)
  intro b hb c hcm heb hec
  exact incoming_unique (hc.1 b hb) (hc.1 c hcm)
    (chain_comparable l hc hb hcm) heb hec

theorem edge_square_decomposition (l : List Nat) (x : Nat → R) :
    sum l (fun a => sum l (fun b => if Edge a b then (x a+x b)*(x a+x b) else 0))
      = sum l (fun a => sum l (fun b => if Edge a b then x a*x a else 0))
        + sum l (fun a => sum l (fun b => if Edge a b then x b*x b else 0))
        + 2 * sum l (fun a => sum l (fun b => if Edge a b then x a*x b else 0)) := by
  calc
    _ = sum l (fun a => sum l (fun b =>
        (if Edge a b then x a*x a else 0)
        + (if Edge a b then x b*x b else 0)
        + 2 * (if Edge a b then x a*x b else 0))) := by
      apply sum_congr
      intro a ha
      apply sum_congr
      intro b hb
      by_cases h : Edge a b <;> simp only [h, ↓reduceIte] <;> grind
    _ = _ := by simp only [sum_add, sum_scale]

def directedQuadratic (l : List Nat) (x : Nat → R) : R :=
  2 * sum l (fun a => x a*x a)
    + 2 * sum l (fun a => sum l (fun b => if Edge a b then x a*x b else 0))

theorem directedQuadratic_nonneg (l : List Nat) (hc : StrictDivisibilityChain l)
    (x : Nat → R) : 0 ≤ directedQuadratic l x := by
  have ho := outgoing_square_bound l hc x
  have hi := incoming_square_bound l hc x
  have hs : 0 ≤ sum l (fun a => sum l (fun b =>
      if Edge a b then (x a+x b)*(x a+x b) else 0)) := by
    apply sum_nonneg
    intro a ha
    apply sum_nonneg
    intro b hb
    by_cases h : Edge a b
    · simpa only [h, ↓reduceIte] using square_nonneg (x a+x b)
    · simp only [h, ↓reduceIte]; grind
  rw [edge_square_decomposition] at hs
  unfold directedQuadratic
  grind

/- The actual symmetric Gram kernel, not an assumed graph surrogate. -/
def doubledKernel (a b : Nat) : R :=
  if a = b then 2 else if Edge a b ∨ Edge b a then 1 else 0

def gramQuadratic (l : List Nat) (x : Nat → R) : R :=
  sum l (fun a => sum l (fun b => doubledKernel a b * x a * x b))

theorem kernel_summand (a b : Nat) (ha : 0 < a) (x : Nat → R) :
    doubledKernel a b * x a * x b
      = (if a = b then 2*(x a*x a) else 0)
        + (if Edge a b then x a*x b else 0)
        + (if Edge b a then x a*x b else 0) := by
  by_cases hab : a = b
  · subst b
    have he : ¬ Edge a a := by unfold Edge; omega
    simp only [doubledKernel, he, ↓reduceIte]
    grind
  · by_cases he : Edge a b
    · have hne : ¬ Edge b a := by
        intro he'
        unfold Edge at he he'
        omega
      simp only [doubledKernel, hab, he, hne, ↓reduceIte]
      grind
    · by_cases he' : Edge b a <;>
        simp only [doubledKernel, hab, he, he', ↓reduceIte] <;> grind

theorem diagonal_sum (l : List Nat) (hn : l.Nodup) (x : Nat → R) :
    sum l (fun a => sum l (fun b => if a = b then 2*(x a*x a) else 0))
      = 2 * sum l (fun a => x a*x a) := by
  calc
    _ = sum l (fun a => 2*(x a*x a)) := by
      apply sum_congr
      intro a ha
      exact sum_point l hn a (2*(x a*x a)) ha
    _ = _ := sum_scale l 2 _

theorem reverse_sum (l : List Nat) (x : Nat → R) :
    sum l (fun a => sum l (fun b => if Edge b a then x a*x b else 0))
      = sum l (fun a => sum l (fun b => if Edge a b then x a*x b else 0)) := by
  rw [sum_swap]
  apply sum_congr
  intro a ha
  apply sum_congr
  intro b hb
  by_cases h : Edge a b <;> simp only [h, ↓reduceIte] <;> grind

theorem gram_eq_directed (l : List Nat) (hc : StrictDivisibilityChain l)
    (x : Nat → R) : gramQuadratic l x = directedQuadratic l x := by
  calc
    _ = sum l (fun a => sum l (fun b =>
        (if a = b then 2*(x a*x a) else 0)
        + (if Edge a b then x a*x b else 0)
        + (if Edge b a then x a*x b else 0))) := by
      unfold gramQuadratic
      apply sum_congr
      intro a ha
      apply sum_congr
      intro b hb
      exact kernel_summand a b (hc.1 a ha) x
    _ = _ := by
      simp only [sum_add, diagonal_sum l (chain_nodup l hc), reverse_sum]
      unfold directedQuadratic
      grind

/-- Every finite strict chain of ordinary positive integers under divisibility
    has a positive semidefinite Gram matrix for the doubled {4,6} kernel. -/
theorem all_chain_positive (l : List Nat) (hc : StrictDivisibilityChain l)
    (x : Nat → R) : 0 ≤ gramQuadratic l x := by
  rw [gram_eq_directed l hc]
  exact directedQuadratic_nonneg l hc x

theorem doubledKernel_nonnegative (a b : Nat) : 0 ≤ (doubledKernel a b : R) := by
  have ho : (0 : R) ≤ 1 := Lean.Grind.OrderedRing.zero_le_one
  unfold doubledKernel
  split <;> first | grind | (split <;> grind)

/- Exact unit-diagonal formulation.  The equation `2 * half = 1` is the
   abstract-ring statement that `half` is the ordinary scalar one half. -/
def normalizedKernel (half : R) (a b : Nat) : R :=
  if a = b then 1 else if Edge a b ∨ Edge b a then half else 0

def normalizedGram (half : R) (l : List Nat) (x : Nat → R) : R :=
  sum l (fun a => sum l (fun b => normalizedKernel half a b * x a * x b))

theorem half_nonnegative (half : R) (hhalf : 2*half = 1) : 0 ≤ half := by
  have ho : (0 : R) < 1 := Lean.Grind.OrderedRing.zero_lt_one
  grind

theorem normalizedKernel_eq_scale (half : R) (hhalf : 2*half = 1) (a b : Nat) :
    normalizedKernel half a b = half * (doubledKernel a b : R) := by
  unfold normalizedKernel doubledKernel
  by_cases hab : a = b <;> by_cases he : Edge a b ∨ Edge b a <;>
    simp only [hab, he, ↓reduceIte] <;> grind

theorem normalizedGram_eq_scale (half : R) (hhalf : 2*half = 1)
    (l : List Nat) (x : Nat → R) :
    normalizedGram half l x = half * gramQuadratic l x := by
  calc
    _ = sum l (fun a => sum l (fun b => half * (doubledKernel a b * x a * x b))) := by
      unfold normalizedGram
      apply sum_congr
      intro a ha
      apply sum_congr
      intro b hb
      rw [normalizedKernel_eq_scale half hhalf]
      grind
    _ = _ := by simp only [sum_scale, gramQuadratic]

theorem normalized_all_chain_positive (half : R) (hhalf : 2*half = 1)
    (l : List Nat) (hc : StrictDivisibilityChain l) (x : Nat → R) :
    0 ≤ normalizedGram half l x := by
  rw [normalizedGram_eq_scale half hhalf]
  exact Lean.Grind.OrderedRing.mul_nonneg (half_nonnegative half hhalf)
    (all_chain_positive l hc x)

def covariance (half : R) (n : Nat) : R :=
  if n = 1 then 1 else if n = 4 ∨ n = 6 then half else 0

theorem covariance_one (half : R) : covariance half 1 = 1 := by
  simp [covariance]

theorem covariance_four (half : R) : covariance half 4 = half := by
  simp [covariance]

theorem covariance_six (half : R) : covariance half 6 = half := by
  simp [covariance]

theorem covariance_elsewhere (half : R) (n : Nat)
    (h1 : n ≠ 1) (h4 : n ≠ 4) (h6 : n ≠ 6) : covariance half n = 0 := by
  simp [covariance, h1, h4, h6]

theorem covariance_nonnegative (half : R) (hhalf : 2*half = 1) (n : Nat) :
    0 ≤ covariance half n := by
  have hh := half_nonnegative half hhalf
  have ho : (0 : R) ≤ 1 := Lean.Grind.OrderedRing.zero_le_one
  unfold covariance
  split <;> first | grind | (split <;> grind)

theorem edge_iff_quotient {a b : Nat} (ha : 0 < a) (hab : a ∣ b) :
    Edge a b ↔ b/a = 4 ∨ b/a = 6 := by
  constructor
  · intro h
    rcases h with h | h
    · rw [h, Nat.mul_div_cancel_left _ ha]; exact Or.inl rfl
    · rw [h, Nat.mul_div_cancel_left _ ha]; exact Or.inr rfl
  · intro h
    rcases h with h | h
    · exact Or.inl (Nat.eq_mul_of_div_eq_right hab h)
    · exact Or.inr (Nat.eq_mul_of_div_eq_right hab h)

theorem equal_iff_quotient_one {a b : Nat} (ha : 0 < a) (hab : a ∣ b) :
    a = b ↔ b/a = 1 := by
  constructor
  · intro h; rw [← h]; exact Nat.div_self ha
  · intro h
    have he := Nat.eq_mul_of_div_eq_right hab h
    omega

theorem normalizedKernel_eq_quotient (half : R) {a b : Nat}
    (ha : 0 < a) (hab : a ∣ b) (hab_le : a ≤ b) :
    normalizedKernel half a b = covariance half (b/a) := by
  have hback : ¬ Edge b a := by unfold Edge; omega
  have hsame := equal_iff_quotient_one ha hab
  have hedge := edge_iff_quotient ha hab
  simp only [normalizedKernel, covariance, hsame, hback, or_false, hedge]

def sourceKernel (half : R) (a b : Nat) : R :=
  covariance half (max a b / min a b)

theorem normalizedKernel_symmetric (half : R) (a b : Nat) :
    normalizedKernel half a b = normalizedKernel half b a := by
  unfold normalizedKernel
  grind

theorem normalizedKernel_eq_source (half : R) {a b : Nat}
    (ha : 0 < a) (hb : 0 < b) (hcomp : a ∣ b ∨ b ∣ a) :
    normalizedKernel half a b = sourceKernel half a b := by
  by_cases hle : a ≤ b
  · have hab : a ∣ b := by
      rcases hcomp with h | h
      · exact h
      · have hba := Nat.le_of_dvd ha h
        have he : a = b := by omega
        simp [he]
    simpa only [sourceKernel, Nat.max_eq_right hle, Nat.min_eq_left hle] using
      normalizedKernel_eq_quotient half ha hab hle
  · have hle' : b ≤ a := by omega
    have hba : b ∣ a := by
      rcases hcomp with h | h
      · have hab := Nat.le_of_dvd hb h
        omega
      · exact h
    rw [normalizedKernel_symmetric]
    simpa only [sourceKernel, Nat.max_eq_left hle', Nat.min_eq_right hle'] using
      normalizedKernel_eq_quotient half hb hba hle'

/-- Source-faithful normalized form: `c(1)=1`, `c(4)=c(6)=1/2`, and all
    other coefficients vanish.  The source matrix entry is literally
    `c(max a b / min a b)`, with natural division exact on a divisibility chain. -/
theorem source_all_chain_positive (half : R) (hhalf : 2*half = 1)
    (l : List Nat) (hc : StrictDivisibilityChain l) (x : Nat → R) :
    0 ≤ sum l (fun a => sum l (fun b => sourceKernel half a b * x a * x b)) := by
  have he : sum l (fun a => sum l (fun b => sourceKernel half a b * x a * x b))
      = normalizedGram half l x := by
    unfold normalizedGram
    apply sum_congr
    intro a ha
    apply sum_congr
    intro b hb
    rw [← normalizedKernel_eq_source half (hc.1 a ha) (hc.1 b hb)
      (chain_comparable l hc ha hb)]
  rw [he]
  exact normalized_all_chain_positive half hhalf l hc x

#print all_chain_positive
#print axioms all_chain_positive
#print source_all_chain_positive
#print axioms source_all_chain_positive

end ChainPositive6

/-!
The strict-chain development above is copied verbatim from the frozen
Agent 6 file ChainPositive6.lean (Git blob a0adf796662e31a6c4fc8636894994b5fb475e0d).
The following extension treats independent coefficients attached to every
occurrence, including repeated natural-number labels.
-/

namespace ChainAll6

open ChainPositive6

variable {R : Type} [Lean.Grind.CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R]

/- A distinct finite set of keys need not itself be sorted. -/
def DivisibilityKeys (l : List Nat) : Prop :=
  l.Nodup ∧ (∀ a ∈ l, 0 < a) ∧
    (∀ a ∈ l, ∀ b ∈ l, a ∣ b ∨ b ∣ a)

theorem directed_positive_keys (l : List Nat) (hc : DivisibilityKeys l)
    (x : Nat → R) : 0 ≤ directedQuadratic l x := by
  have ho : sum l (fun a => sum l (fun b => if Edge a b then x a*x a else 0))
      ≤ sum l (fun a => x a*x a) := by
    apply sum_mono
    intro a ha
    apply sum_indicator_le l (Edge a) (x a*x a) (square_nonneg _) hc.1
    intro b hb c hcm heb hec
    exact outgoing_unique (hc.2.1 a ha) (hc.2.2 b hb c hcm) heb hec
  have hi : sum l (fun a => sum l (fun b => if Edge a b then x b*x b else 0))
      ≤ sum l (fun a => x a*x a) := by
    rw [sum_swap]
    apply sum_mono
    intro a ha
    apply sum_indicator_le l (fun b => Edge b a) (x a*x a) (square_nonneg _) hc.1
    intro b hb c hcm heb hec
    exact incoming_unique (hc.2.1 b hb) (hc.2.1 c hcm) (hc.2.2 b hb c hcm) heb hec
  have hs : 0 ≤ sum l (fun a => sum l (fun b =>
      if Edge a b then (x a+x b)*(x a+x b) else 0)) := by
    apply sum_nonneg
    intro a ha
    apply sum_nonneg
    intro b hb
    by_cases h : Edge a b
    · simpa only [h, ↓reduceIte] using square_nonneg (x a+x b)
    · simp only [h, ↓reduceIte]; grind
  rw [edge_square_decomposition] at hs
  unfold directedQuadratic
  grind

theorem gram_eq_directed_keys (l : List Nat) (hc : DivisibilityKeys l)
    (x : Nat → R) : gramQuadratic l x = directedQuadratic l x := by
  calc
    _ = sum l (fun a => sum l (fun b =>
        (if a = b then 2*(x a*x a) else 0)
        + (if Edge a b then x a*x b else 0)
        + (if Edge b a then x a*x b else 0))) := by
      unfold gramQuadratic
      apply sum_congr
      intro a ha
      apply sum_congr
      intro b hb
      exact kernel_summand a b (hc.2.1 a ha) x
    _ = _ := by
      simp only [sum_add, diagonal_sum l hc.1, reverse_sum]
      unfold directedQuadratic
      grind

theorem source_distinct_keys_positive (half : R) (hhalf : 2*half = 1)
    (l : List Nat) (hc : DivisibilityKeys l) (x : Nat → R) :
    0 ≤ sum l (fun a => sum l (fun b => sourceKernel half a b * x a * x b)) := by
  have hg : 0 ≤ gramQuadratic l x := by
    rw [gram_eq_directed_keys l hc]
    exact directed_positive_keys l hc x
  have hn : 0 ≤ normalizedGram half l x := by
    rw [normalizedGram_eq_scale half hhalf]
    exact Lean.Grind.OrderedRing.mul_nonneg (half_nonnegative half hhalf) hg
  have he : sum l (fun a => sum l (fun b => sourceKernel half a b * x a * x b))
      = normalizedGram half l x := by
    unfold normalizedGram
    apply sum_congr
    intro a ha
    apply sum_congr
    intro b hb
    rw [← normalizedKernel_eq_source half (hc.2.1 a ha) (hc.2.1 b hb)
      (hc.2.2 a ha b hb)]
  rw [he]
  exact hn

/- Explicit finite duplicate removal; every coefficient occurrence is kept
   separately until the exact grouping identity below has been proved. -/
def distinct : List Nat → List Nat
  | [] => []
  | a :: t => if a ∈ distinct t then distinct t else a :: distinct t

theorem mem_distinct (l : List Nat) (a : Nat) : a ∈ distinct l ↔ a ∈ l := by
  induction l generalizing a with
  | nil => simp [distinct]
  | cons b t ih =>
      simp only [distinct]
      by_cases hb : b ∈ distinct t
      · simp only [hb, ↓reduceIte, ih, List.mem_cons]
        have hbt : b ∈ t := (ih b).mp hb
        grind
      · simp only [hb, ↓reduceIte, List.mem_cons, ih]

theorem distinct_nodup (l : List Nat) : (distinct l).Nodup := by
  induction l with
  | nil => simp [distinct]
  | cons a t ih =>
      simp only [distinct]
      by_cases ha : a ∈ distinct t
      · simpa only [ha, ↓reduceIte] using ih
      · simp only [ha, ↓reduceIte]
        exact List.nodup_cons.mpr ⟨ha, ih⟩

def aggregate (l : List (Nat × R)) (a : Nat) : R :=
  sum l (fun p => if p.1 = a then p.2 else 0)

def evalCoefficients (l : List (Nat × R)) (f : Nat → R) : R :=
  sum l (fun p => p.2 * f p.1)

theorem eval_group (l : List (Nat × R)) (keys : List Nat) (hn : keys.Nodup)
    (cover : ∀ p ∈ l, p.1 ∈ keys) (f : Nat → R) :
    evalCoefficients l f = sum keys (fun a => aggregate l a * f a) := by
  calc
    _ = sum l (fun p => sum keys (fun a => if p.1 = a then p.2 * f p.1 else 0)) := by
      unfold evalCoefficients
      apply sum_congr
      intro p hp
      exact (sum_point keys hn p.1 (p.2 * f p.1) (cover p hp)).symm
    _ = sum keys (fun a => sum l (fun p => if p.1 = a then p.2 * f p.1 else 0)) :=
      sum_swap l keys _
    _ = _ := by
      apply sum_congr
      intro a ha
      calc
        _ = sum l (fun p => f a * (if p.1 = a then p.2 else 0)) := by
          apply sum_congr
          intro p hp
          by_cases h : p.1 = a
          · simp only [h, ↓reduceIte]; grind
          · simp only [h, ↓reduceIte]; grind
        _ = f a * aggregate l a := sum_scale l (f a) _
        _ = _ := by grind

def occurrenceGram (K : Nat → Nat → R) (l : List (Nat × R)) : R :=
  sum l (fun p => sum l (fun q => K p.1 q.1 * p.2 * q.2))

theorem occurrenceGram_eq_evals (K : Nat → Nat → R) (l : List (Nat × R)) :
    occurrenceGram K l = evalCoefficients l (fun a => evalCoefficients l (K a)) := by
  unfold occurrenceGram evalCoefficients
  apply sum_congr
  intro p hp
  calc
    _ = sum l (fun q => p.2 * (q.2 * K p.1 q.1)) := by
      apply sum_congr
      intro q hq
      grind
    _ = _ := sum_scale l p.2 _

theorem occurrenceGram_group (K : Nat → Nat → R) (l : List (Nat × R))
    (keys : List Nat) (hn : keys.Nodup) (cover : ∀ p ∈ l, p.1 ∈ keys) :
    occurrenceGram K l
      = sum keys (fun a => sum keys (fun b => K a b * aggregate l a * aggregate l b)) := by
  rw [occurrenceGram_eq_evals, eval_group l keys hn cover]
  calc
    _ = sum keys (fun a => aggregate l a * sum keys (fun b => aggregate l b * K a b)) := by
      apply sum_congr
      intro a ha
      rw [eval_group l keys hn cover]
    _ = _ := by
      apply sum_congr
      intro a ha
      rw [← sum_scale]
      apply sum_congr
      intro b hb
      grind

def OccurrenceFamily (l : List (Nat × R)) : Prop :=
  (∀ p ∈ l, 0 < p.1) ∧
    (∀ p ∈ l, ∀ q ∈ l, p.1 ∣ q.1 ∨ q.1 ∣ p.1)

def coefficientKeys (l : List (Nat × R)) : List Nat :=
  distinct (l.map Prod.fst)

theorem mem_coefficientKeys (l : List (Nat × R)) (a : Nat) :
    a ∈ coefficientKeys l ↔ ∃ p ∈ l, p.1 = a := by
  simp only [coefficientKeys, mem_distinct, List.mem_map]

theorem coefficientKeys_cover (l : List (Nat × R)) (p : Nat × R) (hp : p ∈ l) :
    p.1 ∈ coefficientKeys l := by
  exact (mem_coefficientKeys l p.1).mpr ⟨p, hp, rfl⟩

theorem coefficientKeys_valid (l : List (Nat × R)) (hc : OccurrenceFamily l) :
    DivisibilityKeys (coefficientKeys l) := by
  constructor
  · exact distinct_nodup _
  constructor
  · intro a ha
    rcases (mem_coefficientKeys l a).mp ha with ⟨p, hp, rfl⟩
    exact hc.1 p hp
  · intro a ha b hb
    rcases (mem_coefficientKeys l a).mp ha with ⟨p, hp, rfl⟩
    rcases (mem_coefficientKeys l b).mp hb with ⟨q, hq, rfl⟩
    exact hc.2 p hp q hq

/-- Labels may repeat, in any order, and each occurrence carries its own
    unrestricted scalar coefficient.  Only positivity and divisibility
    comparability of labels are assumed. -/
theorem all_occurrences_positive (half : R) (hhalf : 2*half = 1)
    (l : List (Nat × R)) (hc : OccurrenceFamily l) :
    0 ≤ occurrenceGram (sourceKernel half) l := by
  have hv := coefficientKeys_valid l hc
  rw [occurrenceGram_group (sourceKernel half) l (coefficientKeys l) hv.1
    (coefficientKeys_cover l)]
  exact source_distinct_keys_positive half hhalf (coefficientKeys l) hv (aggregate l)

theorem pairwise_divisibility_comparable (l : List (Nat × R))
    (hdiv : l.Pairwise (fun p q => p.1 ∣ q.1))
    {p q : Nat × R} (hp : p ∈ l) (hq : q ∈ l) : p.1 ∣ q.1 ∨ q.1 ∣ p.1 := by
  induction l with
  | nil => simp at hp
  | cons r t ih =>
      have hpt := List.pairwise_cons.mp hdiv
      simp only [List.mem_cons] at hp hq
      rcases hp with rfl | hp
      · rcases hq with rfl | hq
        · exact Or.inl (Nat.dvd_refl _)
        · exact Or.inl (hpt.1 q hq)
      · rcases hq with rfl | hq
        · exact Or.inr (hpt.1 p hp)
        · exact ih hpt.2 hp hq

/-- Non-strict chain version, with coefficients attached to occurrences. -/
theorem nonstrict_chain_positive (half : R) (hhalf : 2*half = 1)
    (l : List (Nat × R)) (hpos : ∀ p ∈ l, 0 < p.1)
    (hdiv : l.Pairwise (fun p q => p.1 ∣ q.1)) :
    0 ≤ occurrenceGram (sourceKernel half) l := by
  apply all_occurrences_positive half hhalf l
  exact ⟨hpos, fun _ hp _ hq => pairwise_divisibility_comparable l hdiv hp hq⟩

theorem sum_map {A B : Type} (l : List A) (f : A → B) (g : B → R) :
    sum (l.map f) g = sum l (fun a => g (f a)) := by
  induction l with
  | nil => rfl
  | cons a t ih => simp only [List.map_cons, sum, ih]

def positionGram (half : R) {n : Nat} (a : Fin n → Nat) (x : Fin n → R) : R :=
  sum (List.finRange n) (fun i => sum (List.finRange n)
    (fun j => sourceKernel half (a i) (a j) * x i * x j))

theorem ordered_position_entry (half : R) {n : Nat} (a : Fin n → Nat)
    (hpos : ∀ i, 0 < a i) (hdiv : ∀ i j, i ≤ j → a i ∣ a j)
    (i j : Fin n) (hij : i ≤ j) :
    sourceKernel half (a i) (a j) = covariance half (a j / a i) := by
  have hle : a i ≤ a j := Nat.le_of_dvd (hpos j) (hdiv i j hij)
  simp only [sourceKernel, Nat.max_eq_right hle, Nat.min_eq_left hle]

/-- Fully indexed source statement.  There is no distinctness assumption on
    `a`, and `x` is an arbitrary scalar vector with one coordinate per position.
    The quotient in the matrix entry is exact by ordinary divisibility. -/
theorem finite_chain_positive (half : R) (hhalf : 2*half = 1)
    (n : Nat) (a : Fin n → Nat) (x : Fin n → R)
    (hpos : ∀ i, 0 < a i)
    (hdiv : ∀ i j, i ≤ j → a i ∣ a j) :
    0 ≤ positionGram half a x := by
  let l := (List.finRange n).map (fun i => (a i, x i))
  have hf : OccurrenceFamily l := by
    constructor
    · intro p hp
      rcases List.mem_map.mp hp with ⟨i, hi, rfl⟩
      exact hpos i
    · intro p hp q hq
      rcases List.mem_map.mp hp with ⟨i, hi, rfl⟩
      rcases List.mem_map.mp hq with ⟨j, hj, rfl⟩
      rcases Fin.le_total i j with hij | hji
      · exact Or.inl (hdiv i j hij)
      · exact Or.inr (hdiv j i hji)
  have hg := all_occurrences_positive half hhalf l hf
  simpa only [l, occurrenceGram, positionGram, sum_map] using hg

#print finite_chain_positive
#print axioms finite_chain_positive
#print axioms all_occurrences_positive

end ChainAll6

/-! The finite noncompletion certificate below is copied from the frozen
Agent 6 CovarianceFull6.lean; only its redundant initial import is omitted. -/

set_option linter.unusedSectionVars false

namespace CovarianceFull6

open Lean.Grind

variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

local instance : IntCast R := Ring.intCast

example (x y : R) (hx : 0 ≤ x) (hy : 0 ≤ y) : 0 ≤ x+y := by grind
example (x y : R) (h : x+y = -1) (hx : 0 ≤ x) (hy : 0 ≤ y) : False := by grind

def index : Fin 12 → Nat := fun i =>
  [2,3,12,18,72,108,432,648,2592,3888,15552,23328][i.val]!

def av : Fin 12 → Int := fun i =>
  [-2,2,1,-5,1,6,-4,-5,5,2,-3,0][i.val]!

def bv : Fin 12 → Int := fun i =>
  [-2,-2,5,1,-6,1,5,-4,-2,5,0,-3][i.val]!

def doubled (q : Nat) : Int :=
  if q = 1 then 2 else if q = 4 ∨ q = 6 then 1 else 0

def sum {α : Type u} [OfNat α 0] [Add α] (n : Nat) (f : Fin n → α) : α :=
  match n with
  | 0 => 0
  | n+1 => f 0 + sum n (fun i => f i.succ)

def quadratic {α : Type u} [OfNat α 0] [Add α] [Mul α]
    {n : Nat} (K : Fin n → Fin n → α) (v : Fin n → α) : α :=
  sum n fun i => sum n fun j => v i * v j * K i j

def IsPSD (K : Fin 12 → Fin 12 → R) : Prop :=
  ∀ v, 0 ≤ quadratic K v

def Prescribed (K : Fin 12 → Fin 12 → R) : Prop :=
  ∀ i j, index i ∣ index j → 2 * K i j = Int.cast (doubled (index j / index i))

theorem index_positive : ∀ i, 0 < index i := by decide

theorem cancel_incomparable : ∀ i j,
    ¬ index i ∣ index j → ¬ index j ∣ index i →
    av i * av j + bv i * bv j = 0 := by decide

def pairValue (i j : Fin 12) : Int :=
  if index i ∣ index j then
    (av i*av j+bv i*bv j)*doubled (index j/index i)
  else if index j ∣ index i then
    (av i*av j+bv i*bv j)*doubled (index i/index j)
  else 0

set_option maxRecDepth 10000 in
theorem certificate_value : sum 12 (fun i => sum 12 (fun j => pairValue i j)) = -2 := by decide

theorem sum_congr {n : Nat} (f g : Fin n → R) (h : ∀ i, f i = g i) :
    sum n f = sum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sum]
    rw [h 0, ih _ _ (fun i => h i.succ)]

theorem sum_add {n : Nat} (f g : Fin n → R) :
    sum n (fun i => f i + g i) = sum n f + sum n g := by
  induction n with
  | zero => simp [sum]; grind
  | succ n ih =>
    simp only [sum]
    rw [ih]
    grind

theorem sum_mul {n : Nat} (a : R) (f : Fin n → R) :
    sum n (fun i => a * f i) = a * sum n f := by
  induction n with
  | zero => simp [sum]; grind
  | succ n ih =>
    simp only [sum]
    rw [ih]
    grind

theorem cast_sum {n : Nat} (f : Fin n → Int) :
    sum n (fun i => (Int.cast (f i) : R)) = Int.cast (sum n f) := by
  induction n with
  | zero => simp [sum]; grind
  | succ n ih =>
    simp only [sum]
    rw [ih]
    grind

theorem pair_transfer (K : Fin 12 → Fin 12 → R)
    (hs : ∀ i j, K i j = K j i) (hp : Prescribed K) (i j : Fin 12) :
    2 * ((Int.cast (av i)*Int.cast (av j) +
      Int.cast (bv i)*Int.cast (bv j)) * K i j) = Int.cast (pairValue i j) := by
  unfold pairValue
  split
  next h =>
    have hv := hp i j h
    grind
  next h =>
    split
    next h' =>
      have hv := hp j i h'
      have hs' := hs i j
      grind
    next h' =>
      have hz := cancel_incomparable i j h h'
      have hc := congrArg (fun z : Int => (Int.cast z : R)) hz
      grind

theorem combined_identity (K : Fin 12 → Fin 12 → R)
    (hs : ∀ i j, K i j = K j i) (hp : Prescribed K) :
    2 * (quadratic K (fun i => Int.cast (av i)) +
      quadratic K (fun i => Int.cast (bv i))) = -2 := by
  calc
    _ = sum 12 (fun i => sum 12 (fun j =>
        2 * (Int.cast (av i)*Int.cast (av j)*K i j +
          Int.cast (bv i)*Int.cast (bv j)*K i j))) := by
      simp only [quadratic, sum_add, sum_mul]
    _ = sum 12 (fun i => sum 12 (fun j =>
        2 * ((Int.cast (av i)*Int.cast (av j) +
          Int.cast (bv i)*Int.cast (bv j))*K i j))) := by
      apply sum_congr
      intro i
      apply sum_congr
      intro j
      grind
    _ = sum 12 (fun i => sum 12 (fun j => (Int.cast (pairValue i j) : R))) := by
      apply sum_congr
      intro i
      apply sum_congr
      intro j
      exact pair_transfer K hs hp i j
    _ = Int.cast (sum 12 (fun i => sum 12 (fun j => pairValue i j))) := by
      simp only [cast_sum]
    _ = -2 := by
      rw [certificate_value]
      grind

theorem no_psd_completion (K : Fin 12 → Fin 12 → R)
    (hs : ∀ i j, K i j = K j i) (hp : Prescribed K) : ¬ IsPSD K := by
  intro hpsd
  have ha := hpsd (fun i => Int.cast (av i))
  have hb := hpsd (fun i => Int.cast (bv i))
  have hc := combined_identity K hs hp
  grind

def PositiveKernelPSD (K : Nat → Nat → R) : Prop :=
  ∀ n (s : Fin n → Nat), (∀ i, 0 < s i) →
    ∀ v, 0 ≤ quadratic (fun i j => K (s i) (s j)) v

def SourcePrescribed (K : Nat → Nat → R) : Prop :=
  ∀ m n, 0 < m → 0 < n → m ∣ n →
    2 * K m n = Int.cast (doubled (n / m))

/-- No covariance kernel on all positive integers can have the source data
    c(1)=1, c(4)=c(6)=1/2, c(q)=0 otherwise.  The scalar is arbitrary:
    in particular the statement specializes to the ordered field of reals.
    Every PSD and divisibility hypothesis is explicit; no spectral assumption
    or numerical computation is used. -/
theorem no_positive_integer_kernel (K : Nat → Nat → R)
    (hs : ∀ m n, 0 < m → 0 < n → K m n = K n m)
    (hp : SourcePrescribed K) : ¬ PositiveKernelPSD K := by
  intro hpsd
  apply no_psd_completion (fun i j => K (index i) (index j))
  · intro i j
    exact hs _ _ (index_positive i) (index_positive j)
  · intro i j hij
    exact hp _ _ (index_positive i) (index_positive j) hij
  · exact hpsd 12 index index_positive

#print no_psd_completion
#print axioms no_psd_completion
#print axioms certificate_value
#print axioms cancel_incomparable
#print no_positive_integer_kernel
#print axioms no_positive_integer_kernel

end CovarianceFull6

namespace CovarianceCounterexample6

variable {R : Type} [Lean.Grind.CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R]

local instance : IntCast R := Lean.Grind.Ring.intCast

/- Both parts now use exactly the same finite quadratic-form convention. -/
theorem finite_sum_eq {n : Nat} (f : Fin n → R) :
    ChainPositive6.sum (List.finRange n) f = CovarianceFull6.sum n f := by
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [List.finRange_succ]
      simp only [ChainPositive6.sum, ChainAll6.sum_map, CovarianceFull6.sum]
      rw [ih]

theorem positionGram_eq_quadratic (half : R) {n : Nat}
    (a : Fin n → Nat) (x : Fin n → R) :
    ChainAll6.positionGram half a x =
      CovarianceFull6.quadratic
        (fun i j => ChainPositive6.sourceKernel half (a i) (a j)) x := by
  unfold ChainAll6.positionGram
  simp only [finite_sum_eq]
  unfold CovarianceFull6.quadratic
  apply CovarianceFull6.sum_congr
  intro i
  apply CovarianceFull6.sum_congr
  intro j
  grind

def ChainPositive (c : Nat → R) : Prop :=
  ∀ (n : Nat) (a : Fin n → Nat) (x : Fin n → R),
    (∀ i, 0 < a i) →
    (∀ i j, i ≤ j → a i ∣ a j) →
    0 ≤ CovarianceFull6.quadratic
      (fun i j => c (max (a i) (a j) / min (a i) (a j))) x

/-- Literal covariance prescription: no scaling and no auxiliary sequence
    occurs in this definition. -/
def LiteralPrescribed (c : Nat → R) (K : Nat → Nat → R) : Prop :=
  ∀ m n, 0 < m → 0 < n → m ∣ n → K m n = c (n/m)

def HasSymmetricPSDCompletion (c : Nat → R) : Prop :=
  ∃ K : Nat → Nat → R,
    (∀ m n, 0 < m → 0 < n → K m n = K n m) ∧
    LiteralPrescribed c K ∧ CovarianceFull6.PositiveKernelPSD K

theorem covariance_doubled (half : R) (hhalf : 2*half = 1) (q : Nat) :
    2 * ChainPositive6.covariance half q =
      (Int.cast (CovarianceFull6.doubled q) : R) := by
  unfold ChainPositive6.covariance CovarianceFull6.doubled
  by_cases h1 : q = 1 <;> by_cases he : q = 4 ∨ q = 6 <;>
    simp only [h1, he, ↓reduceIte] <;> grind

theorem literal_prescription_implies_doubled (half : R) (hhalf : 2*half = 1)
    (K : Nat → Nat → R) (hp : LiteralPrescribed (ChainPositive6.covariance half) K) :
    CovarianceFull6.SourcePrescribed K := by
  intro m n hm hn hd
  rw [hp m n hm hn hd]
  exact covariance_doubled half hhalf (n/m)

theorem covariance_chain_positive (half : R) (hhalf : 2*half = 1) :
    ChainPositive (ChainPositive6.covariance half) := by
  intro n a x hpos hdiv
  have hg := ChainAll6.finite_chain_positive half hhalf n a x hpos hdiv
  simpa only [positionGram_eq_quadratic, ChainPositive6.sourceKernel] using hg

theorem covariance_no_global_completion (half : R) (hhalf : 2*half = 1) :
    ¬ HasSymmetricPSDCompletion (ChainPositive6.covariance half) := by
  intro h
  rcases h with ⟨K, hs, hp, hpsd⟩
  exact CovarianceFull6.no_positive_integer_kernel K hs
    (literal_prescription_implies_doubled half hhalf K hp) hpsd

/-- One explicit nonnegative sequence passes every finite chain test, even
    with repeated integer labels and independent coefficients at each position,
    but has no symmetric PSD covariance kernel on all positive integers. -/
theorem explicit_counterexample (half : R) (hhalf : 2*half = 1) :
    let c := ChainPositive6.covariance half
    c 1 = 1 ∧ c 4 = half ∧ c 6 = half ∧
      (∀ q, q ≠ 1 → q ≠ 4 → q ≠ 6 → c q = 0) ∧
      (∀ q, 0 ≤ c q) ∧ ChainPositive c ∧ ¬ HasSymmetricPSDCompletion c := by
  refine ⟨ChainPositive6.covariance_one half,
    ChainPositive6.covariance_four half, ChainPositive6.covariance_six half,
    ChainPositive6.covariance_elsewhere half,
    ChainPositive6.covariance_nonnegative half hhalf,
    covariance_chain_positive half hhalf, covariance_no_global_completion half hhalf⟩

/-- Complete original counterexample, stated existentially with one and the
    same `c` in its value specification, chain positivity and noncompletion. -/
theorem original_counterexample (half : R) (hhalf : 2*half = 1) :
    ∃ c : Nat → R,
      c 1 = 1 ∧ c 4 = half ∧ c 6 = half ∧
      (∀ q, q ≠ 1 → q ≠ 4 → q ≠ 6 → c q = 0) ∧
      (∀ q, 0 ≤ c q) ∧ ChainPositive c ∧ ¬ HasSymmetricPSDCompletion c := by
  exact ⟨ChainPositive6.covariance half, explicit_counterexample half hhalf⟩

#print original_counterexample
#print axioms original_counterexample
#print axioms literal_prescription_implies_doubled
#print axioms covariance_chain_positive
#print axioms covariance_no_global_completion

end CovarianceCounterexample6
