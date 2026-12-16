import Lean

/-! Independent support lemmas for the Odake proof review and sharp cH degree
    refinement. This is not a formalization of the special functions, Casoratians,
    rational difference operator algebra, or analytic contour shift. -/
namespace OdakeAgent126

-- A finite-cut valuation equality, not just an enumeration of small seed sets.
theorem cut_exponent (M m h : Int) :
    m + max 0 (M - m - 1 - h) - (M - 1 - h) =
      max 0 (m - (M - 1 - h)) := by omega

theorem replacement_lower_bound (m u u' : Int) (h : u' <= u) :
    max 0 (m-u) <= max 0 (m-u') := by omega

-- Exact summation by parts on an arbitrary list of row terms. Reversing the
-- rows turns this suffix formula into the prefix formula used in the proof.
def rowSum : List (Rat × Rat) → Rat
  | [] => 0
  | (_, a) :: xs => a + rowSum xs

def weighted : List (Rat × Rat) → Rat
  | [] => 0
  | (z, a) :: xs => z * a + weighted xs

def cuts (prev : Rat) : List (Rat × Rat) → Rat
  | [] => 0
  | (z, a) :: xs => (z - prev) * rowSum ((z,a)::xs) + cuts z xs

theorem summation_by_parts (prev : Rat) (rows : List (Rat × Rat)) :
    weighted rows = prev * rowSum rows + cuts prev rows := by
  induction rows generalizing prev with
  | nil => simp [weighted, rowSum, cuts]; grind
  | cons p xs ih =>
    obtain ⟨z,a⟩ := p
    simp only [weighted,rowSum,cuts]
    rw [ih z]
    grind

-- The cH energies and the two spectral shift factors.
def E (b n : Rat) : Rat := n*(n+b-1)
def virtual (s t d : Rat) : Rat := (d+1-s)*(d+t)

theorem factor_virtual_energy (s t n d : Rat) :
    E (s+t) n - virtual s t d = (n+s-d-1)*(n+t+d) := by
  unfold E virtual
  grind

theorem paired_energy_sum (b n k : Rat) :
    (E b (n+k)-E b n)+(E b (n-k)-E b n)=2*k*k := by
  unfold E
  grind

theorem paired_energy_product (b n k : Rat) :
    (E b (n+k)-E b n)*(E b (n-k)-E b n)=
      k*k*(k*k-4*E b n-(b-1)*(b-1)) := by
  unfold E
  grind

-- Products over all spectral shifts: the identity of the closure action
-- with its diagonal term is genuinely quantified over every list of roots.
def spectralProduct (roots : List Rat) (z : Rat) : Rat :=
  match roots with
  | [] => 1
  | a :: xs => (z-a) * spectralProduct xs z

theorem spectralProduct_zero (roots : List Rat) (z : Rat) (h : z ∈ roots) :
    spectralProduct roots z = 0 := by
  induction roots with
  | nil => simp at h
  | cons a xs ih =>
    simp only [List.mem_cons] at h
    rcases h with rfl | h
    · simp [spectralProduct]; grind
    · simp [spectralProduct, ih h]

def spectralAction (roots : List Rat) : List (Rat × Rat) → Rat
  | [] => 0
  | (z,c) :: xs => c * spectralProduct roots z + spectralAction roots xs

def diagonalWeight : List (Rat × Rat) → Rat
  | [] => 0
  | (z,c) :: xs => (if z=0 then c else 0) + diagonalWeight xs

theorem closure_action (roots : List Rat) (terms : List (Rat × Rat))
    (h : ∀ p ∈ terms, p.1 = 0 ∨ p.1 ∈ roots) :
    spectralAction roots terms = diagonalWeight terms * spectralProduct roots 0 := by
  induction terms with
  | nil => simp [spectralAction,diagonalWeight]
  | cons p xs ih =>
    obtain ⟨z,c⟩ := p
    have hx : ∀ p ∈ xs, p.1 = 0 ∨ p.1 ∈ roots := by
      intro p hp
      exact h p (List.mem_cons_of_mem _ hp)
    have hp := h (z,c) (List.mem_cons_self)
    simp only [spectralAction,diagonalWeight, ih hx]
    by_cases hz : z=0
    · subst z
      grind
    · have hroot := hp.resolve_left hz
      rw [spectralProduct_zero roots z hroot, ite_eq_right hz]
      grind

-- The high-order perturbation argument uses these unbounded degree budgets.
theorem closure_budget (L i j : Int) (h : 2*j <= 2*L-i) :
    L+i+2*j <= 3*L := by omega

theorem perturbed_closure_budget (L i j : Int) (h : 2*j <= 2*L-i) :
    L+i+2*j-2 <= 3*L-2 := by omega

theorem top_exponent_survives (L d : Int) (h : d = (3*L)/2) :
    3*L-2 < 2*d := by omega

theorem lower_degree_of_difference (L d : Int) (h : 2*d <= 3*L-2) :
    d < (3*L)/2 := by omega

-- Coefficientwise O(1) perturbation of a degree-two Hamiltonian.
-- The abstract filtration assumptions are exactly the estimates on differences
-- and commutators stated in the accompanying proof. No claims about Lean
-- having formalized the rational-operator filtration itself.
structure Filtered (A : Type) where
  within : A → Int → Prop
  comm : A → A → A
  diff : A → A → A
  mono : ∀ a i j, i ≤ j → within a i → within a j
  commBound : ∀ a b i j, within a i → within b j → within (comm a b) (i+j-1)
  commDiffBound : ∀ a a' b b' i j k,
    within a i → within a' i → within b j → within b' j →
    within (diff a a') (i-k) → within (diff b b') (j-k) →
    within (diff (comm a b) (comm a' b')) (i+j-1-k)
  selfDiff : ∀ a i, within (diff a a) i

def iterAd {A : Type} (F : Filtered A) (H X : A) : Nat → A
  | 0 => X
  | n+1 => F.comm H (iterAd F H X n)

theorem iterAd_bound {A : Type} (F : Filtered A) (H X : A)
    (L : Int) (hH : F.within H 2) (hX : F.within X L) (n : Nat) :
    F.within (iterAd F H X n) (L+n) := by
  induction n with
  | zero => simpa [iterAd] using hX
  | succ n ih =>
    simp only [iterAd]
    have hb := F.commBound H (iterAd F H X n) 2 (L+n) hH ih
    exact F.mono _ _ _ (by omega) hb

theorem iterAd_difference {A : Type} (F : Filtered A) (H H' X : A)
    (L : Int) (hH : F.within H 2) (hH' : F.within H' 2)
    (hX : F.within X L) (hd : F.within (F.diff H H') 0) (n : Nat) :
    F.within (F.diff (iterAd F H X n) (iterAd F H' X n)) (L+n-2) := by
  induction n with
  | zero => simpa [iterAd] using F.selfDiff X (L-2)
  | succ n ih =>
    simp only [iterAd]
    have hh := F.commDiffBound H H' (iterAd F H X n) (iterAd F H' X n)
      2 (L+n) 2 hH hH' (iterAd_bound F H X L hH hX n)
      (iterAd_bound F H' X L hH' hX n) (by simpa using hd) ih
    exact F.mono _ _ _ (by omega) hh

#print axioms cut_exponent
#print axioms replacement_lower_bound
#print axioms summation_by_parts
#print axioms factor_virtual_energy
#print axioms paired_energy_sum
#print axioms paired_energy_product
#print axioms spectralProduct_zero
#print axioms closure_action
#print axioms closure_budget
#print axioms perturbed_closure_budget
#print axioms top_exponent_survives
#print axioms lower_degree_of_difference
#print axioms iterAd_bound
#print axioms iterAd_difference
end OdakeAgent126
