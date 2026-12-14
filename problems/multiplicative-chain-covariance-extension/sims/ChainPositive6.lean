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
