import Std

namespace PolyhedralDouble69

/-- The product of restricted branch monomials of bidegree (6,12) with
    canonical monomials of bidegree (1,4) spans precisely all allowed monomials
    of bidegree (7,16), i.e. those outside the length-five jet scheme. -/
def allowed (i j : Nat) : Prop := 1 <= i ∨ 5 <= j

theorem jet_monomial_split (i j : Nat) (hi : i <= 7) (hj : j <= 16)
    (ha : allowed i j) :
    ∃ i1 j1 i2 j2 : Nat,
      i1 <= 6 ∧ j1 <= 12 ∧ allowed i1 j1 ∧
      i2 <= 1 ∧ j2 <= 4 ∧ i1+i2=i ∧ j1+j2=j := by
  refine ⟨min i 6,min j 12,i-min i 6,j-min j 12,?_,?_,?_,?_,?_,?_,?_⟩
  · omega
  · omega
  · unfold allowed at *
    omega
  · omega
  · omega
  · omega
  · omega

theorem jet_monomial_product (i1 j1 i2 j2 : Nat)
    (hi1 : i1 <= 6) (hj1 : j1 <= 12) (ha : allowed i1 j1)
    (hi2 : i2 <= 1) (hj2 : j2 <= 4) :
    i1+i2 <= 7 ∧ j1+j2 <= 16 ∧ allowed (i1+i2) (j1+j2) := by
  unfold allowed at *
  omega

/-- Multiplicities and all rational cone coefficients are scaled by two.
    `groupMax` handles any number of blowup centers in one opposite fiber. -/
def groupMax : List Nat → Nat
  | [] => 0
  | m::ms => max m (groupMax ms)

def mu (a : Nat) (ms : List Nat) : Nat := groupMax ms - a

theorem groupMax_mem_le (ms : List Nat) (m : Nat) (hm : m ∈ ms) :
    m <= groupMax ms := by
  induction ms with
  | nil => simp at hm
  | cons q qs ih =>
    simp only [List.mem_cons] at hm
    rcases hm with he | ht
    · subst q; simp only [groupMax]; omega
    · have h := ih ht
      simp only [groupMax]
      omega

theorem groupMax_upper (ms : List Nat) (b : Nat) (h : ∀ m ∈ ms, m <= b) :
    groupMax ms <= b := by
  induction ms with
  | nil => simp [groupMax]
  | cons q qs ih =>
    have hq := h q (by simp)
    have ht := ih (by intro m hm; exact h m (List.mem_cons_of_mem _ hm))
    simp only [groupMax]
    omega

theorem groupMax_sum (ms : List Nat) : groupMax ms <= ms.sum := by
  induction ms with
  | nil => simp [groupMax]
  | cons q qs ih => simp only [groupMax,List.sum_cons]; omega

theorem group_mu_bound (a : Nat) (ms : List Nat) (h : ∀ m ∈ ms, m <= 2*a) :
    2*mu a ms <= ms.sum := by
  have hmax := groupMax_upper ms (2*a) h
  have hsum := groupMax_sum ms
  unfold mu
  omega

theorem group_mu_covers (a : Nat) (ms : List Nat) (m : Nat) (hm : m ∈ ms) :
    m <= a+mu a ms := by
  have h := groupMax_mem_le ms m hm
  unfold mu
  omega

theorem sum_mu_bound (a : Nat) (groups : List (List Nat))
    (h : ∀ ms ∈ groups, ∀ m ∈ ms, m <= 2*a) :
    2*(groups.map (mu a)).sum <= (groups.map List.sum).sum := by
  induction groups with
  | nil => simp
  | cons ms gs ih =>
    have h1 := group_mu_bound a ms (h ms (by simp))
    have h2 := ih (by intro ns hn; exact h ns (List.mem_cons_of_mem _ hn))
    simp only [List.map_cons,List.sum_cons]
    omega

/-- Exact nonnegative scaled coefficient decomposition for all groups. The
    coefficient of C is a; the coefficient of W_j is mu a group_j; the
    remaining V coefficient is b-sum mu; each E_i coefficient is a+mu-m_i.
    Both fiber-class and every exceptional-class equations are asserted. -/
theorem cone_coefficients (a b : Nat) (groups : List (List Nat))
    (h : ∀ ms ∈ groups, ∀ m ∈ ms, m <= 2*a)
    (hs : (groups.map List.sum).sum <= 2*b) :
    ∃ v : Nat, (groups.map (mu a)).sum + v = b ∧
      ∀ ms ∈ groups, ∀ m ∈ ms,
        ∃ e : Nat, a + mu a ms = m+e := by
  have hh := sum_mu_bound a groups h
  refine ⟨b-(groups.map (mu a)).sum,by omega,?_⟩
  intro ms _ m hm
  have hc := group_mu_covers a ms m hm
  exact ⟨a+mu a ms-m,by omega⟩

/-- Six times the cusp gluing determinant. Multiplication by six removes all
    factorial denominators. These are polynomial identities in arbitrary
    integers (and therefore identical polynomial identities over C). -/
def det6 (a b c d : Int) : Int := a*(6*d+6*a*c+3*a*a)-(6*b+a*a*a)

theorem det6_identity (a b c d : Int) :
    det6 a b c d = 2*a*a*a+6*c*a*a+6*d*a-6*b := by
  unfold det6
  grind

/-- Scale beta by six: beta6 = 6 beta. The translated cubic has
    beta6 = 4 c^3 - 6 d c + (6d-6c^2)m + 2n.
    The determinant vanishes iff n=m^3. -/
def beta6 (c d m n : Int) : Int := 4*c*c*c-6*d*c+(6*d-6*c*c)*m+2*n

def shifted_det6 (c d m n : Int) : Int :=
  let a := m-c
  2*a*a*a+6*c*a*a+6*d*a-beta6 c d m n

theorem shifted_det6_identity (c d m n : Int) :
    shifted_det6 c d m n = 2*(m*m*m-n) := by
  unfold shifted_det6 beta6
  grind

theorem shifted_det6_iff (c d m n : Int) : shifted_det6 c d m n = 0 ↔ n=m*m*m := by
  rw [shifted_det6_identity]
  omega

/-- Literal two-row gluing equations over exact rationals. The first row
    contains a fixed 1, so a singular matrix has precisely one free coordinate. -/
def cubic (c d a : Rat) : Rat := a*a*a/3+c*a*a+d*a

def cuspKernel (a b c d u v : Rat) : Prop :=
    a*u+v=0 ∧ (b+a*a*a/6)*u+(d+a*c+a*a/2)*v=0

theorem cusp_kernel_equiv (a b c d u v : Rat) :
    cuspKernel a b c d u v ↔ v= -a*u ∧ (cubic c d a-b)*u=0 := by
  unfold cuspKernel cubic
  constructor
  · intro ⟨h1,h2⟩
    have hv : v= -a*u := by grind
    refine ⟨hv,?_⟩
    rw [hv] at h2
    grind
  · intro ⟨hv,hd⟩
    rw [hv]
    constructor <;> grind

theorem translated_cubic_rat (c d m n : Rat) :
    cubic c d (m-c) - (cubic c d (-c)+(d-c*c)*m+n/3) = (m*m*m-n)/3 := by
  unfold cubic
  grind

def translatedKernel (c d m n u v : Rat) : Prop :=
    cuspKernel (m-c) (cubic c d (-c)+(d-c*c)*m+n/3) c d u v

theorem translated_kernel_equiv (c d m n u v : Rat) :
    translatedKernel c d m n u v ↔ v= -(m-c)*u ∧ (m*m*m-n)*u=0 := by
  unfold translatedKernel
  rw [cusp_kernel_equiv,translated_cubic_rat]
  constructor <;> intro ⟨hv,h⟩ <;> exact ⟨hv,by grind⟩

theorem translated_off_graph (c d m n u v : Rat) (hn : n ≠ m*m*m)
    (h : translatedKernel c d m n u v) : u=0 ∧ v=0 := by
  obtain ⟨hv,hd⟩ := (translated_kernel_equiv c d m n u v).mp h
  have hu : u=0 := (Rat.mul_eq_zero.mp hd).resolve_left (by grind)
  exact ⟨hu,by rw [hu] at hv; grind⟩

theorem translated_on_graph (c d m u v : Rat) :
    translatedKernel c d m (m*m*m) u v ↔ v= -(m-c)*u := by
  rw [translated_kernel_equiv]
  constructor
  · exact And.left
  · intro hv; exact ⟨hv,by grind⟩

theorem translated_nonzero_witness (c d m : Rat) :
    translatedKernel c d m (m*m*m) 1 (-(m-c)) := by
  rw [translated_on_graph]
  grind

/-- Literal coefficient sequence of sum x^(m^3+m). -/
def exponent (m : Nat) : Nat := m*m*m+m

theorem exponent_gap (m : Nat) :
    exponent (m+1) = exponent m + (3*m*m+3*m+2) := by
  unfold exponent
  grind

theorem exponent_step (m : Nat) : exponent m < exponent (m+1) := by
  rw [exponent_gap]
  omega

theorem exponent_le (m n : Nat) (h : m <= n) : exponent m <= exponent n := by
  induction n with
  | zero =>
    have hm : m=0 := by omega
    subst m
    exact Nat.le_refl _
  | succ n ih =>
    by_cases hmn : m <= n
    · have he := ih hmn
      have hs := exponent_step n
      omega
    · have he : m=n+1 := by omega
      simp [he]

theorem exponent_strict (m n : Nat) (h : m < n) : exponent m < exponent n := by
  have hs := exponent_step m
  have hle := exponent_le (m+1) n (by omega)
  omega

def support (k : Nat) : Prop := ∃ m : Nat, k=exponent m

theorem exponent_gap_no_support (m k : Nat) (h1 : exponent m < k)
    (h2 : k < exponent (m+1)) : ¬ support k := by
  intro h
  obtain ⟨j,rfl⟩ := h
  by_cases hj : j <= m
  · have := exponent_le j m hj
    omega
  · have := exponent_le (m+1) j (by omega)
    omega

theorem exponent_ge (m : Nat) : m <= exponent m := by unfold exponent; omega

/-- No finite-width eventual zero-propagation rule can hold for the literal
    support. Every eventual polynomial-coefficient recurrence with nonzero
    leading polynomial implies such a rule, once past its finitely many roots. -/
theorem support_not_eventual_recurrence (width start : Nat) :
    ¬ (∀ k : Nat, start <= k →
       (∀ j : Nat, j < width → ¬ support (k+j)) → ¬ support (k+width)) := by
  intro h
  let m := start+width+1
  have hg := exponent_gap m
  have hm := exponent_ge m
  have hbig : width < 3*m*m+3*m+2 := by dsimp [m]; omega
  let k := exponent (m+1)-width
  have hk : start <= k := by dsimp [k,m] at *; omega
  have heq : k+width = exponent (m+1) := by dsimp [k]; omega
  have hzeros : ∀ j : Nat, j < width → ¬ support (k+j) := by
    intro j hj
    apply exponent_gap_no_support m (k+j)
    · dsimp [k]; omega
    · omega
  have hn := h k hk hzeros
  apply hn
  exact ⟨m+1,heq⟩

/-- Literal coefficients and actual finite-width linear recurrence with
    arbitrary integer-valued coefficient functions. The sole necessary
    assumption is that the leading coefficient is eventually nonzero. -/
noncomputable def coeff (k : Nat) : Int := @ite _ (support k) (Classical.propDecidable _) 1 0

theorem coeff_zero_iff (k : Nat) : coeff k = 0 ↔ ¬ support k := by
  unfold coeff
  by_cases h : support k <;> simp [h]

theorem coeff_no_linear_recurrence (width start : Nat) (p : Nat → Nat → Int)
    (hlead : ∀ k, start <= k → p k width ≠ 0) :
    ¬ (∀ k, start <= k →
       ((List.range width).map (fun j => p k j * coeff (k+j))).sum +
          p k width * coeff (k+width) = 0) := by
  intro h
  apply support_not_eventual_recurrence width start
  intro k hk hz
  have hsum : ((List.range width).map (fun j => p k j * coeff (k+j))).sum = 0 := by
    have hzero : ∀ j ∈ List.range width, p k j * coeff (k+j)=0 := by
      intro j hj
      have hj' := List.mem_range.mp hj
      rw [(coeff_zero_iff _).mpr (hz j hj')]
      simp
    generalize hl : List.range width = l at hzero ⊢
    clear hl
    induction l with
    | nil => rfl
    | cons j js ih =>
      have hj := hzero j (by simp)
      have hs := ih (by intro i hi; exact hzero i (List.mem_cons_of_mem _ hi))
      simp [hj,hs]
  have he := h k hk
  rw [hsum,Int.zero_add] at he
  exact (coeff_zero_iff _).mp ((Int.mul_eq_zero.mp he).resolve_left (hlead k hk))

#print axioms cusp_kernel_equiv
#print axioms translated_cubic_rat
#print axioms translated_kernel_equiv
#print axioms translated_off_graph
#print axioms translated_on_graph
#print axioms translated_nonzero_witness
#print axioms coeff_no_linear_recurrence
#print axioms jet_monomial_split
#print axioms jet_monomial_product
#print axioms groupMax_mem_le
#print axioms groupMax_upper
#print axioms groupMax_sum
#print axioms group_mu_bound
#print axioms group_mu_covers
#print axioms sum_mu_bound
#print axioms cone_coefficients
#print axioms det6_identity
#print axioms shifted_det6_identity
#print axioms shifted_det6_iff
#print axioms exponent_gap
#print axioms exponent_le
#print axioms exponent_strict
#print axioms exponent_gap_no_support
#print axioms support_not_eventual_recurrence
end PolyhedralDouble69
