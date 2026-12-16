import Std

/-!
Agent 6: exact eleven-variable obstruction at the analytic upper bracket endpoint.

This new witness independently verifies infeasibility at tau_H = 4980344814/10^10.
It does not prove the analytic characterization of the optimal threshold.

The eleven indices retain Agent 41's frozen geometry (original manuscript
Git blob dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff). The NEW integer vectors
come from reviews/covariance/eleven_bracket_certificate6.json, SHA256
b0afd615d6d80576f27ef2a994c68803630e615ad3f018e8d0e943dbc0d7408d.
Their cancellations and scalar certificate are independently kernel checked.
The proof architecture is adapted from Agent 6 CovarianceElevenRay6.lean,
Git blob e99030532b69cca747f9246139cdf0709ca8af4f.

This file proves an eleven-variable obstruction and an exact symbolic ray
upper bound. It does NOT formalize the separate exhaustive lower bound
through ten variables or the analytic optimal threshold for this shape.
-/

set_option linter.unusedSectionVars false

namespace CovarianceElevenUpperEndpoint6

open Lean.Grind

variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

local instance : IntCast R := Ring.intCast

def index : Fin 11 → Nat := fun i =>
  [3,18,72,108,432,648,2592,3888,15552,93312,559872][i.val]!

def av : Fin 11 → Int := fun i =>
  [-3776310413213798346806186019698452669325732800,7582433803374021417402947192183998386040879280,-5724209473483868893046615059428298337951506332,-5724209039550696816669432362021645752062736896,10612980261219898966497314813274410947612421875,0,-9861265802482958314085237951197310173781250000,3806997989765222528139669435020313169406250000,4499367539162328715027175669956477387500000000,-2979988588284518976069523684288245750000000000,1484135863103692281659788990864395000000000000][i.val]!

def bv : Fin 11 → Int := fun i =>
  [-1910881319636745588673841849767507320657630400,3836848544428518116205635082559494962267821040,3518787092755743789003050548807775253256487424,-9311893771537312207342102299021569659468192428,0,10740719241294762344228476074818335653100234375,-6127138203389412135215535571598179597873437500,-6127137635940015454382225308748836486875000000,9107045250228117030373574049007664800218750000,-6031712386786502131915494381213110869375000000,3003998305345833302919905458533397287500000000][i.val]!

def doubled (q : Nat) : Int :=
  if q = 1 then 2 else if q = 4 ∨ q = 6 then 1 else 0

def sum {α : Type u} [OfNat α 0] [Add α] (n : Nat) (f : Fin n → α) : α :=
  match n with
  | 0 => 0
  | n+1 => f 0 + sum n (fun i => f i.succ)

def quadratic {α : Type u} [OfNat α 0] [Add α] [Mul α]
    {n : Nat} (K : Fin n → Fin n → α) (v : Fin n → α) : α :=
  sum n fun i => sum n fun j => v i * v j * K i j

def IsPSD (K : Fin 11 → Fin 11 → R) : Prop :=
  ∀ v, 0 ≤ quadratic K v

def Prescribed (K : Fin 11 → Fin 11 → R) : Prop :=
  ∀ i j, index i ∣ index j → 2 * K i j = Int.cast (doubled (index j / index i))

theorem index_positive : ∀ i, 0 < index i := by decide

theorem index_strictly_increasing : ∀ i j, i < j → index i < index j := by decide

theorem unordered_incomparable_exact : ∀ i j,
    (i < j ∧ ¬ index i ∣ index j ∧ ¬ index j ∣ index i) ↔
      (i.val = 2 ∧ j.val = 3) ∨ (i.val = 4 ∧ j.val = 5) ∨
        (i.val = 6 ∧ j.val = 7) := by decide

theorem cancel_incomparable : ∀ i j,
    ¬ index i ∣ index j → ¬ index j ∣ index i →
    av i * av j + bv i * bv j = 0 := by decide

def pairValue (i j : Fin 11) : Int :=
  if index i ∣ index j then
    (av i*av j+bv i*bv j)*doubled (index j/index i)
  else if index j ∣ index i then
    (av i*av j+bv i*bv j)*doubled (index i/index j)
  else 0

set_option maxRecDepth 10000 in
theorem certificate_value : sum 11 (fun i => sum 11 (fun j => pairValue i j)) = -6545308298809929035881321426307119400435799813892128684214027537886569394517446505954062500 := by decide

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

theorem pair_transfer (K : Fin 11 → Fin 11 → R)
    (hs : ∀ i j, K i j = K j i) (hp : Prescribed K) (i j : Fin 11) :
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

theorem combined_identity (K : Fin 11 → Fin 11 → R)
    (hs : ∀ i j, K i j = K j i) (hp : Prescribed K) :
    2 * (quadratic K (fun i => Int.cast (av i)) +
      quadratic K (fun i => Int.cast (bv i))) = -6545308298809929035881321426307119400435799813892128684214027537886569394517446505954062500 := by
  calc
    _ = sum 11 (fun i => sum 11 (fun j =>
        2 * (Int.cast (av i)*Int.cast (av j)*K i j +
          Int.cast (bv i)*Int.cast (bv j)*K i j))) := by
      simp only [quadratic, sum_add, sum_mul]
    _ = sum 11 (fun i => sum 11 (fun j =>
        2 * ((Int.cast (av i)*Int.cast (av j) +
          Int.cast (bv i)*Int.cast (bv j))*K i j))) := by
      apply sum_congr
      intro i
      apply sum_congr
      intro j
      grind
    _ = sum 11 (fun i => sum 11 (fun j => (Int.cast (pairValue i j) : R))) := by
      apply sum_congr
      intro i
      apply sum_congr
      intro j
      exact pair_transfer K hs hp i j
    _ = Int.cast (sum 11 (fun i => sum 11 (fun j => pairValue i j))) := by
      simp only [cast_sum]
    _ = -6545308298809929035881321426307119400435799813892128684214027537886569394517446505954062500 := by
      rw [certificate_value]
      grind

theorem no_psd_completion (K : Fin 11 → Fin 11 → R)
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
    or floating-point computation is used. -/
theorem no_positive_integer_kernel (K : Nat → Nat → R)
    (hs : ∀ m n, 0 < m → 0 < n → K m n = K n m)
    (hp : SourcePrescribed K) : ¬ PositiveKernelPSD K := by
  intro hpsd
  apply no_psd_completion (fun i j => K (index i) (index j))
  · intro i j
    exact hs _ _ (index_positive i) (index_positive j)
  · intro i j hij
    exact hp _ _ (index_positive i) (index_positive j) hij
  · exact hpsd 11 index index_positive

/- Literal normalized source data; the bridge below checks the scaling used
   by the finite integer certificate rather than assuming it. -/
def covariance (half : R) (q : Nat) : R :=
  if q = 1 then 1 else if q = 4 ∨ q = 6 then half else 0

theorem covariance_one (half : R) : covariance half 1 = 1 := by
  simp [covariance]

theorem covariance_four (half : R) : covariance half 4 = half := by
  simp [covariance]

theorem covariance_six (half : R) : covariance half 6 = half := by
  simp [covariance]

theorem covariance_elsewhere (half : R) (q : Nat)
    (h1 : q ≠ 1) (h4 : q ≠ 4) (h6 : q ≠ 6) : covariance half q = 0 := by
  simp [covariance, h1, h4, h6]

theorem covariance_nonnegative (half : R) (hhalf : 2*half = 1) (q : Nat) :
    0 ≤ covariance half q := by
  have ho : (0 : R) < 1 := OrderedRing.zero_lt_one
  have hh : 0 ≤ half := by grind
  unfold covariance
  by_cases h1 : q = 1 <;> by_cases he : q = 4 ∨ q = 6 <;>
    simp only [h1, he, ↓reduceIte] <;> grind

theorem covariance_doubled (half : R) (hhalf : 2*half = 1) (q : Nat) :
    2 * covariance half q = (Int.cast (doubled q) : R) := by
  unfold covariance doubled
  by_cases h1 : q = 1 <;> by_cases he : q = 4 ∨ q = 6 <;>
    simp only [h1, he, ↓reduceIte] <;> grind

def LiteralPrescribed (half : R) (K : Fin 11 → Fin 11 → R) : Prop :=
  ∀ i j, index i ∣ index j → K i j = covariance half (index j / index i)

theorem literal_prescription_implies_doubled (half : R) (hhalf : 2*half = 1)
    (K : Fin 11 → Fin 11 → R) (hp : LiteralPrescribed half K) : Prescribed K := by
  intro i j hij
  rw [hp i j hij]
  exact covariance_doubled half hhalf _

theorem literal_variance_sum (half : R) (hhalf : 2*half = 1)
    (K : Fin 11 → Fin 11 → R) (hs : ∀ i j, K i j = K j i)
    (hp : LiteralPrescribed half K) :
    quadratic K (fun i => Int.cast (av i)) +
      quadratic K (fun i => Int.cast (bv i)) = -3272654149404964517940660713153559700217899906946064342107013768943284697258723252977031250 := by
  have hh := combined_identity K hs (literal_prescription_implies_doubled half hhalf K hp)
  grind

/-- Source-faithful eleven-variable obstruction, with all three free
    incomparable pairs quantified inside the arbitrary matrix `K`. -/
theorem eleven_variable_obstruction (half : R) (hhalf : 2*half = 1)
    (K : Fin 11 → Fin 11 → R) (hs : ∀ i j, K i j = K j i)
    (hp : LiteralPrescribed half K) : ¬ IsPSD K := by
  exact no_psd_completion K hs (literal_prescription_implies_doubled half hhalf K hp)

def LiteralSourcePrescribed (half : R) (K : Nat → Nat → R) : Prop :=
  ∀ m n, 0 < m → 0 < n → m ∣ n → K m n = covariance half (n/m)

theorem literal_source_implies_doubled (half : R) (hhalf : 2*half = 1)
    (K : Nat → Nat → R) (hp : LiteralSourcePrescribed half K) : SourcePrescribed K := by
  intro m n hm hn hd
  rw [hp m n hm hn hd]
  exact covariance_doubled half hhalf _

theorem no_literal_positive_integer_kernel (half : R) (hhalf : 2*half = 1)
    (K : Nat → Nat → R)
    (hs : ∀ m n, 0 < m → 0 < n → K m n = K n m)
    (hp : LiteralSourcePrescribed half K) : ¬ PositiveKernelPSD K := by
  exact no_positive_integer_kernel K hs (literal_source_implies_doubled half hhalf K hp)

theorem no_literal_completion (half : R) (hhalf : 2*half = 1) :
    ¬ ∃ K : Nat → Nat → R,
      (∀ m n, 0 < m → 0 < n → K m n = K n m) ∧
      LiteralSourcePrescribed half K ∧ PositiveKernelPSD K := by
  intro h
  rcases h with ⟨K, hs, hp, hpsd⟩
  exact no_literal_positive_integer_kernel half hhalf K hs hp hpsd

#print no_psd_completion
#print axioms no_psd_completion
#print axioms certificate_value
#print axioms cancel_incomparable
#print no_positive_integer_kernel
#print axioms no_positive_integer_kernel
#print eleven_variable_obstruction
#print literal_variance_sum
#print no_literal_completion
#print axioms unordered_incomparable_exact
#print axioms literal_prescription_implies_doubled
#print axioms eleven_variable_obstruction
#print axioms literal_variance_sum
#print axioms no_literal_completion

end CovarianceElevenUpperEndpoint6

/-! Symbolic-ray extension. The same exact new vectors are used above and below;
no coefficient parameter is approximated or sampled.
The separate exhaustive lower bound through order ten is not formalized here. -/

namespace CovarianceElevenUpperEndpointRay6

open Lean.Grind CovarianceElevenUpperEndpoint6

variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

local instance : IntCast R := Ring.intCast

def pairConstant (i j : Fin 11) : Int :=
  if index i ∣ index j then
    if index j / index i = 1 then av i*av j+bv i*bv j else 0
  else if index j ∣ index i then
    if index i / index j = 1 then av i*av j+bv i*bv j else 0
  else 0

set_option maxRecDepth 10000 in
theorem pair_constant_sum :
    sum 11 (fun i => sum 11 (fun j => pairConstant i j)) = 829244036095358808471688069873186666558292853576505600604341907760560855893465431248078906250 := by decide

theorem sum_sub {n : Nat} (f g : Fin n → R) :
    sum n (fun i => f i - g i) = sum n f - sum n g := by
  induction n with
  | zero => simp only [sum]; grind
  | succ n ih => simp only [sum, ih]; grind

/-- Exact symbolic entry identity.  The integer `pairValue` is the exact
    doubled certificate, while `pairConstant` extracts its diagonal part. -/
theorem pair_transfer_ray (τ : R) (K : Fin 11 → Fin 11 → R)
    (hs : ∀ i j, K i j = K j i) (hp : LiteralPrescribed τ K) (i j : Fin 11) :
    (Int.cast (av i)*Int.cast (av j) + Int.cast (bv i)*Int.cast (bv j)) * K i j
      = Int.cast (pairConstant i j)
        + τ * (Int.cast (pairValue i j) - 2*Int.cast (pairConstant i j)) := by
  by_cases hd : index i ∣ index j
  · simp only [pairConstant, pairValue, hd, ↓reduceIte]
    rw [hp i j hd]
    unfold covariance doubled
    by_cases h1 : index j / index i = 1 <;>
      by_cases he : index j / index i = 4 ∨ index j / index i = 6 <;>
      simp only [h1, he, ↓reduceIte] <;> grind
  · by_cases hd' : index j ∣ index i
    · simp only [pairConstant, pairValue, hd, hd', ↓reduceIte]
      rw [hs i j, hp j i hd']
      unfold covariance doubled
      by_cases h1 : index i / index j = 1 <;>
        by_cases he : index i / index j = 4 ∨ index i / index j = 6 <;>
        simp only [h1, he, ↓reduceIte] <;> grind
    · simp only [pairConstant, pairValue, hd, hd', ↓reduceIte]
      have hz := cancel_incomparable i j hd hd'
      have hc := congrArg (fun z : Int => (Int.cast z : R)) hz
      grind

/-- For arbitrary scalar τ, the same two integer vectors have this exact
    affine sum of quadratic forms. No bounded parameter range is assumed. -/
theorem literal_ray_variance_sum (τ : R) (K : Fin 11 → Fin 11 → R)
    (hs : ∀ i j, K i j = K j i) (hp : LiteralPrescribed τ K) :
    quadratic K (fun i => Int.cast (av i)) +
      quadratic K (fun i => Int.cast (bv i)) = 829244036095358808471688069873186666558292853576505600604341907760560855893465431248078906250 - 1665033380489527545979257461172680452517021506966903329892897843059008281181448309002111875000*τ := by
  calc
    _ = sum 11 (fun i => sum 11 (fun j =>
        (Int.cast (av i)*Int.cast (av j) + Int.cast (bv i)*Int.cast (bv j))*K i j)) := by
      have he :
          sum 11 (fun i => sum 11 (fun j =>
            (Int.cast (av i)*Int.cast (av j) + Int.cast (bv i)*Int.cast (bv j))*K i j))
          = sum 11 (fun i => sum 11 (fun j =>
            Int.cast (av i)*Int.cast (av j)*K i j +
              Int.cast (bv i)*Int.cast (bv j)*K i j)) := by
        apply sum_congr
        intro i
        apply sum_congr
        intro j
        grind
      rw [he]
      simp only [sum_add, quadratic]
    _ = sum 11 (fun i => sum 11 (fun j =>
        Int.cast (pairConstant i j)
          + τ * (Int.cast (pairValue i j) - 2*Int.cast (pairConstant i j)))) := by
      apply sum_congr
      intro i
      apply sum_congr
      intro j
      exact pair_transfer_ray τ K hs hp i j
    _ = (Int.cast (sum 11 (fun i => sum 11 (fun j => pairConstant i j))) : R)
        + τ * (Int.cast (sum 11 (fun i => sum 11 (fun j => pairValue i j)))
          - 2*Int.cast (sum 11 (fun i => sum 11 (fun j => pairConstant i j)))) := by
      simp only [sum_add, sum_mul, sum_sub, cast_sum]
    _ = 829244036095358808471688069873186666558292853576505600604341907760560855893465431248078906250 - 1665033380489527545979257461172680452517021506966903329892897843059008281181448309002111875000*τ := by
      rw [pair_constant_sum, certificate_value]
      grind

/-- Exact ray obstruction: `45932812428553057508836812407262699201851877415656425006351249862316*τ > 22876124415154910747339701131966825382483925152832265671764429956705`, without division or floating point. -/
theorem eleven_variable_ray_obstruction (τ : R) (hτ : 22876124415154910747339701131966825382483925152832265671764429956705 < 45932812428553057508836812407262699201851877415656425006351249862316*τ)
    (K : Fin 11 → Fin 11 → R) (hs : ∀ i j, K i j = K j i)
    (hp : LiteralPrescribed τ K) : ¬ IsPSD K := by
  intro hpsd
  have ha := hpsd (fun i => Int.cast (av i))
  have hb := hpsd (fun i => Int.cast (bv i))
  have hc := literal_ray_variance_sum τ K hs hp
  grind

theorem no_positive_integer_kernel_on_ray (τ : R) (hτ : 22876124415154910747339701131966825382483925152832265671764429956705 < 45932812428553057508836812407262699201851877415656425006351249862316*τ)
    (K : Nat → Nat → R)
    (hs : ∀ m n, 0 < m → 0 < n → K m n = K n m)
    (hp : LiteralSourcePrescribed τ K) : ¬ PositiveKernelPSD K := by
  intro hpsd
  apply eleven_variable_ray_obstruction τ hτ (fun i j => K (index i) (index j))
  · intro i j
    exact hs _ _ (index_positive i) (index_positive j)
  · intro i j hij
    exact hp _ _ (index_positive i) (index_positive j) hij
  · exact hpsd 11 index index_positive

theorem no_completion_on_ray (τ : R) (hτ : 22876124415154910747339701131966825382483925152832265671764429956705 < 45932812428553057508836812407262699201851877415656425006351249862316*τ) :
    ¬ ∃ K : Nat → Nat → R,
      (∀ m n, 0 < m → 0 < n → K m n = K n m) ∧
      LiteralSourcePrescribed τ K ∧ PositiveKernelPSD K := by
  intro h
  rcases h with ⟨K, hs, hp, hpsd⟩
  exact no_positive_integer_kernel_on_ray τ hτ K hs hp hpsd

#print literal_ray_variance_sum
#print eleven_variable_ray_obstruction
#print no_completion_on_ray
#print axioms pair_constant_sum
#print axioms literal_ray_variance_sum
#print axioms eleven_variable_ray_obstruction
#print axioms no_completion_on_ray


/-- The upper bracket endpoint is strictly obstructed by the exact integer witness.
    The rational is specified by multiplication so the theorem applies to any
    ordered commutative ring admitting this element, including the real field. -/
theorem upper_bracket_endpoint_no_completion (τ : R)
    (hτ : 10000000000*τ = 4980344814) :
    ¬ ∃ K : Nat → Nat → R,
      (∀ m n, 0 < m → 0 < n → K m n = K n m) ∧
      LiteralSourcePrescribed τ K ∧ PositiveKernelPSD K := by
  apply no_completion_on_ray τ
  grind

#print axioms upper_bracket_endpoint_no_completion

end CovarianceElevenUpperEndpointRay6
