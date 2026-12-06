import Std

/-! Rational cores for the NSD moment endpoint and separator gluing.
The real conic compression, positivity of Hessians, vector-space dimension
and conic separation arguments are supplied in the written proof. -/
namespace LocalSexticTreeAgent22

def sumR : List Rat → Rat
  | [] => 0
  | x :: xs => x + sumR xs

theorem sumR_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ sumR xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    exact Rat.add_nonneg (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem sumR_nonneg_zero (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x)
    (hz : sumR xs ≤ 0) : ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := fun y hy => h y (by simp [hy])
    have hs := sumR_nonneg xs ht
    simp only [sumR] at hz
    have hx0 : x = 0 := by grind
    have hz' : sumR xs ≤ 0 := by grind
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with he | he
    · simpa [he] using hx0
    · exact ih ht hz' y he

theorem sumR_nonpos (xs : List Rat) (h : ∀ x ∈ xs, x ≤ 0) : sumR xs ≤ 0 := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ 0 := fun y hy => h y (by simp [hy])
    have hs := ih ht
    simp only [sumR]
    grind

-- The endpoint N=16: each quadratic is NSD, and the sum of its sampled
-- values is zero. No equality assumption for the initial quadratic is needed.
theorem nsd_trace_zero (xs : List Rat) (h : ∀ x ∈ xs, x ≤ 0)
    (hz : 0 ≤ sumR xs) : ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ 0 := fun y hy => h y (by simp [hy])
    have hs := sumR_nonpos xs ht
    simp only [sumR] at hz
    have hx0 : x = 0 := by grind
    have hz' : 0 ≤ sumR xs := by grind
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with he | he
    · simpa [he] using hx0
    · exact ih ht hz' y he

theorem small_atom_vanish (N S T B : Rat) (hN : N < 16) (hS : 0 ≤ S)
    (hT : 0 ≤ T) (hB : B ≤ 0)
    (identity : 30*B = 2*(16-N)*S+T) : S=0 ∧ T=0 := by
  have ha : 0 < 2*(16-N) := by grind
  have hprod := Rat.mul_nonneg (Rat.le_of_lt ha) hS
  have hzero : T=0 := by grind
  have hpzero : 2*(16-N)*S=0 := by grind
  have hsz : S=0 := by
    rcases Rat.mul_eq_zero.mp hpzero with h | h
    · grind
    · exact h
  exact ⟨hsz,hzero⟩

theorem endpoint_vanish (T B : Rat) (hT : 0 ≤ T) (hB : B ≤ 0)
    (identity : 30*B = T) : T=0 ∧ B=0 := by grind

theorem endpoint_axis_value (a total : Rat)
    (h : 360*a + 24*(15*a-2*(total-a))=0) : 16*a=total := by grind

-- An arbitrary common separator (including one-dimensional ones) has a
-- cone of invariant quadratic functions of dimension one. In that case
-- its possible loads have the PSD/NSD sign dichotomy used below.
variable {X : Type}

def PSD (f : X → Rat) : Prop := ∀ x, 0 ≤ f x
def NSD (f : X → Rat) : Prop := ∀ x, f x ≤ 0
def ZeroF (f : X → Rat) : Prop := ∀ x, f x=0

def sumAt (fs : List (X → Rat)) (x : X) : Rat := sumR (fs.map fun f => f x)

theorem sumAt_psd (fs : List (X → Rat)) (h : ∀ f ∈ fs, PSD f) :
    ∀ x, 0 ≤ sumAt fs x := by
  intro x
  apply sumR_nonneg
  intro z hz
  rcases List.mem_map.mp hz with ⟨f,hf,he⟩
  rw [← he]
  exact h f hf x

-- One upward induction step, with arbitrarily many child loads.
theorem upward (B C E : X → Rat) (children : List (X → Rat))
    (loc : NSD B → ZeroF B) (hC : PSD C)
    (hch : ∀ f ∈ children, PSD f)
    (dichotomy : PSD E ∨ NSD E)
    (balance : ∀ x, E x = B x+C x+sumAt children x) : PSD E := by
  rcases dichotomy with h | h
  · exact h
  · have hb : NSD B := by
      intro x
      have hx := h x
      have hc := hC x
      have hs := sumAt_psd children hch x
      have he := balance x
      grind
    have hz := loc hb
    intro x
    have hc := hC x
    have hs := sumAt_psd children hch x
    have he := balance x
    have hz' := hz x
    grind

-- The downward step: a zero load forces every nonnegative child load
-- and correction to vanish, as well as the local dual quadratic itself.
theorem downward (B C E : X → Rat) (children : List (X → Rat))
    (loc : NSD B → ZeroF B) (hC : PSD C)
    (hch : ∀ f ∈ children, PSD f) (hE : ZeroF E)
    (balance : ∀ x, E x = B x+C x+sumAt children x) :
    ZeroF B ∧ ZeroF C ∧ (∀ f ∈ children, ZeroF f) := by
  have hb : NSD B := by
    intro x
    have hx := hE x
    have hc := hC x
    have hs := sumAt_psd children hch x
    have he := balance x
    grind
  have hz := loc hb
  refine ⟨hz,?_,?_⟩
  · intro x
    have hc := hC x
    have hs := sumAt_psd children hch x
    have he := balance x
    have hx := hE x
    have hb' := hz x
    grind
  · intro f hf x
    have hc := hC x
    have he := balance x
    have hx := hE x
    have hb' := hz x
    have hs : sumAt children x ≤ 0 := by grind
    have hn : ∀ z ∈ children.map (fun g => g x), 0 ≤ z := by
      intro z hz'
      rcases List.mem_map.mp hz' with ⟨g,hg,hge⟩
      rw [← hge]
      exact hch g hg x
    exact sumR_nonneg_zero _ hn hs (f x) (List.mem_map.mpr ⟨f,hf,rfl⟩)

-- A scalar load is always in one of the two sign cones.
theorem scalar_dichotomy (H : X → Rat) (hH : PSD H) (c : Rat) :
    PSD (fun x => c*H x) ∨ NSD (fun x => c*H x) := by
  by_cases h : 0 ≤ c
  · exact Or.inl (fun x => Rat.mul_nonneg h (hH x))
  · right
    intro x
    have hc : 0 ≤ -c := by grind
    have hh := Rat.mul_nonneg hc (hH x)
    grind

-- Exact block completion when the leaf is one-dimensional and its pivot
-- is positive; the analytic argument uses the identical bilinear expansion
-- in arbitrary block dimensions, with a range-space solution.
theorem scalar_completion (A p s a rest : Rat) :
    A*a^2+2*A*p*a*s+rest = A*(a+p*s)^2+(rest-A*p^2*s^2) := by grind

theorem scalar_remainder_psd (A p s rest : Rat)
    (h : ∀ a : Rat, 0 ≤ A*a^2+2*A*p*a*s+rest) :
    0 ≤ rest-A*p^2*s^2 := by
  have hh := h (-p*s)
  grind

#print axioms sumR_nonneg_zero
#print axioms nsd_trace_zero
#print axioms small_atom_vanish
#print axioms endpoint_vanish
#print axioms endpoint_axis_value
#print axioms upward
#print axioms downward
#print axioms scalar_dichotomy
#print axioms scalar_completion
#print axioms scalar_remainder_psd
end LocalSexticTreeAgent22
