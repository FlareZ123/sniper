import Std

/-! Independent algebraic core of the Bienvenu--Leonetti Q2.9 reduction.
No Mathlib, external axioms, or unproved declarations.  This formalizes
abstract coefficient profiles, not the topological or density-theoretic
part of the argument. -/
namespace ResidueRigidity62

def basis (i k : Nat) : Int := if i = k then 1 else 0

theorem basis_nonneg (i k : Nat) : 0 ≤ basis i k := by
  unfold basis; split <;> omega

theorem basis_le_one (i k : Nat) : basis i k ≤ 1 := by
  unfold basis; split <;> omega

theorem basis_eq_one_iff (i k : Nat) : basis i k = 1 ↔ i = k := by
  simp [basis]

def root (i j k : Nat) : Int := basis i k - basis j k

/-- A nonzero root determines its ordered positive and negative indices. -/
theorem root_unique {i j a b : Nat} (hij : i ≠ j)
    (h : ∀ k, root i j k = root a b k) : a = i ∧ b = j := by
  have hi := h i
  have hj := h j
  have hia : basis a i = 1 := by
    have hh : root i j i = 1 := by simp [root,basis,Ne.symm hij]
    rw [hh] at hi
    unfold root at hi
    have := basis_nonneg b i
    have := basis_le_one a i
    omega
  have hjb : basis b j = 1 := by
    have hh : root i j j = -1 := by simp [root,basis,hij]
    rw [hh] at hj
    unfold root at hj
    have := basis_nonneg a j
    have := basis_le_one b j
    omega
  exact ⟨(basis_eq_one_iff a i).mp hia, (basis_eq_one_iff b j).mp hjb⟩

/-- Two distinct formal roots with root-or-zero difference share a sign index.
The target root is allowed to be zero by taking e=f. -/
theorem root_compatibility {a b c d e f : Nat} (hab : a ≠ b) (hcd : c ≠ d)
    (h : ∀ k, root a b k - root c d k = root e f k) : a = c ∨ b = d := by
  by_cases hac : a = c
  · exact Or.inl hac
  by_cases hbd : b = d
  · exact Or.inr hbd
  exfalso
  have hi := h a
  have hj := h d
  have h1 := basis_nonneg f a
  have h2 := basis_le_one e a
  have h3 := basis_nonneg f d
  have h4 := basis_le_one e d
  by_cases had : a = d
  · subst d
    have hh : root a b a - root c a a = 2 := by simp [root,basis,Ne.symm hab,Ne.symm hac]
    rw [hh] at hi
    unfold root at hi
    omega
  · have hia : basis e a = 1 := by
      have hh : root a b a - root c d a = 1 := by simp [root,basis,Ne.symm hab,Ne.symm hac,Ne.symm had]
      rw [hh] at hi
      unfold root at hi
      omega
    have hjd : basis e d = 1 := by
      have hh : root a b d - root c d d = 1 := by simp [root,basis,had,hbd,hcd]
      rw [hh] at hj
      unfold root at hj
      omega
    exact had (((basis_eq_one_iff e a).mp hia).symm.trans ((basis_eq_one_iff e d).mp hjd))

/-- A family of roots pairwise sharing a positive or negative index is a star. -/
theorem root_star (S : Nat → Nat → Prop)
    (h : ∀ a b c d, S a b → S c d → a = c ∨ b = d) :
    (∃ i, ∀ a b, S a b → a = i) ∨ (∃ j, ∀ a b, S a b → b = j) := by
  classical
  by_cases hdif : ∃ a b c d, S a b ∧ S c d ∧ a ≠ c
  · obtain ⟨a,b,c,d,hab,hcd,hac⟩ := hdif
    have hbd : b = d := (h a b c d hab hcd).resolve_left hac
    right
    refine ⟨b, ?_⟩
    intro u v huv
    by_cases hnv : v = b
    · exact hnv
    · have hua := (h u v a b huv hab).resolve_right hnv
      have huc := (h u v c d huv hcd).resolve_right (fun x => hnv (x.trans hbd.symm))
      exact False.elim (hac (hua.symm.trans huc))
  · left
    by_cases hn : ∃ a b, S a b
    · obtain ⟨a,b,hab⟩ := hn
      refine ⟨a, ?_⟩
      intro c d hcd
      by_cases hca : c = a
      · exact hca
      · exact False.elim (hdif ⟨c,d,a,b,hcd,hab,hca⟩)
    · exact ⟨0, fun a b hab => False.elim (hn ⟨a,b,hab⟩)⟩

/-- Coefficient of a high slot; `none` represents an old, low code element. -/
def slot (u : Option Nat) (k : Nat) : Int := match u with
  | none => 0
  | some i => basis i k

theorem slot_nonneg (u : Option Nat) (k : Nat) : 0 ≤ slot u k := by
  cases u <;> simp [slot, basis_nonneg]

theorem slot_le_one (u : Option Nat) (k : Nat) : slot u k ≤ 1 := by
  cases u <;> simp [slot, basis_le_one]

theorem slot_eq_one_iff (u : Option Nat) (k : Nat) : slot u k = 1 ↔ u = some k := by
  cases u <;> simp [slot, basis]

theorem slot_injective {u v : Option Nat} (h : ∀ k, slot u k = slot v k) : u = v := by
  cases u with
  | none =>
    cases v with
    | none => rfl
    | some j => have := h j; simp [slot,basis] at this
  | some i =>
    have hi := h i
    have hvi : slot v i = 1 := by simpa [slot,basis] using hi.symm
    exact ((slot_eq_one_iff v i).mp hvi).symm

/-- Exact high-slot cancellation for a difference of two shifted copies.
If the copies have different roots, both terms must be their own root,
so the integer difference is zero. If the copies agree, the terms are both
low (none) or the same high slot. -/
theorem shifted_copy_cancellation {u v : Option Nat} {c d : Nat}
    (h : ∀ k, slot u k - basis c k - slot v k + basis d k = 0) :
    (c = d ∧ u = v) ∨ (u = some c ∧ v = some d) := by
  by_cases hc : c = d
  · left
    refine ⟨hc, slot_injective ?_⟩
    intro k
    have hk := h k
    rw [hc] at hk
    omega
  · right
    have h1 := h c
    have h2 := h d
    have h3 := slot_nonneg v c
    have h4 := slot_le_one u c
    have h5 := slot_nonneg u d
    have h6 := slot_le_one v d
    simp [basis,Ne.symm hc] at h1
    simp [basis,hc] at h2
    exact ⟨(slot_eq_one_iff u c).mp (by omega), (slot_eq_one_iff v d).mp (by omega)⟩

/-- A sentinel different from the chosen marker cannot masquerade as an
old-element-minus-marker difference. -/
theorem sentinel_excluded {u : Option Nat} {s c : Nat} (hsc : s ≠ c)
    (h : ∀ k, -basis s k = slot u k - basis c k) : False := by
  have hs := h s
  have := slot_nonneg u s
  simp [basis, Ne.symm hsc] at hs
  omega

/-! Lifted formal profiles and fiber reconstruction. -/
structure Profile where
  e : Nat → Int
  f : Nat → Int

theorem profile_ext {x y : Profile} (he : ∀ k, x.e k = y.e k)
    (hf : ∀ k, x.f k = y.f k) : x = y := by
  cases x; cases y
  simp only [Profile.mk.injEq]
  exact ⟨funext he, funext hf⟩

def code (i : Nat) (r : Int) : Profile := ⟨basis i, fun k => r * basis i k⟩

def diff (x y : Profile) : Profile := ⟨fun k => x.e k - y.e k, fun k => x.f k - y.f k⟩

def shift (x y : Profile) : Profile := ⟨fun k => x.e k + y.e k, fun k => x.f k + y.f k⟩

/-- Distinct e-labels force the f-coordinate difference to be supported on
those two labels, with the positive coordinate in the selected code range. -/
theorem pair_coordinates (L : Nat → Nat) (E : Nat → Int)
    {x y : Profile} {i j : Nat} (hij : i ≠ j)
    (hx : ∀ k, x.e k = E k + basis i k)
    (hy : ∀ k, y.e k = E k + basis j k)
    (h : ∃ a b r s, 0 ≤ r ∧ r < (L a : Int) ∧ 0 ≤ s ∧ s < (L b : Int) ∧
          diff x y = diff (code a r) (code b s)) :
    (∀ k, k ≠ i → k ≠ j → x.f k = y.f k) ∧
    0 ≤ x.f i - y.f i ∧ x.f i - y.f i < (L i : Int) := by
  obtain ⟨a,b,r,s,hr0,hr,hs0,hs,hh⟩ := h
  have eroot : ∀ k, root i j k = root a b k := by
    intro k
    have hhE := congrArg (fun p : Profile => p.e k) hh
    simp [diff,code] at hhE
    rw [hx k,hy k] at hhE
    unfold root
    omega
  obtain ⟨hai,hbj⟩ := root_unique hij eroot
  subst a; subst b
  have ff : ∀ k, x.f k - y.f k = r * basis i k - s * basis j k := by
    intro k
    exact congrArg (fun p : Profile => p.f k) hh
  constructor
  · intro k hki hkj
    have hk := ff k
    simp [basis,Ne.symm hki,Ne.symm hkj] at hk
    omega
  · have hi := ff i
    simp [basis,Ne.symm hij] at hi
    omega

/-- Once e-labels form a translated positive star, the f-baseline is common
across every fiber.  This is the delicate fiber-gluing step of the rigidity
lemma.  The abundance assumption is weaker than infinitely many labels. -/
theorem glue_fibers {ι : Type} (L : Nat → Nat) (E : Nat → Int)
    (W : ι → Profile) (label : ι → Nat)
    (many : ∀ i j, ∃ x, label x ≠ i ∧ label x ≠ j)
    (he : ∀ x k, (W x).e k = E k + basis (label x) k)
    (hd : ∀ x y, ∃ a b r s, 0 ≤ r ∧ r < (L a : Int) ∧ 0 ≤ s ∧ s < (L b : Int) ∧
          diff (W x) (W y) = diff (code a r) (code b s)) :
    ∃ F : Nat → Int, ∀ x, ∃ r : Int, 0 ≤ r ∧ r < (L (label x) : Int) ∧
      W x = shift ⟨E,F⟩ (code (label x) r) := by
  classical
  have ref_exists (k : Nat) : ∃ x, label x ≠ k := by
    obtain ⟨x,hx,_⟩ := many k k
    exact ⟨x,hx⟩
  let ref (k : Nat) : ι := Classical.choose (ref_exists k)
  have href (k : Nat) : label (ref k) ≠ k := Classical.choose_spec (ref_exists k)
  let F (k : Nat) : Int := (W (ref k)).f k
  have agree (x y : ι) (k : Nat) (hx : label x ≠ k) (hy : label y ≠ k) :
      (W x).f k = (W y).f k := by
    by_cases hxy : label x = label y
    · obtain ⟨z,hzk,hzx⟩ := many k (label x)
      have hzy : label z ≠ label y := by simpa [← hxy] using hzx
      have px := pair_coordinates L E (Ne.symm hzx) (he x) (he z) (hd x z)
      have py := pair_coordinates L E (Ne.symm hzy) (he y) (he z) (hd y z)
      exact (px.1 k (Ne.symm hx) (Ne.symm hzk)).trans (py.1 k (Ne.symm hy) (Ne.symm hzk)).symm
    · exact (pair_coordinates L E hxy (he x) (he y) (hd x y)).1 k (Ne.symm hx) (Ne.symm hy)
  refine ⟨F, ?_⟩
  intro x
  let i := label x
  let r := (W x).f i - F i
  have hi : label x ≠ label (ref i) := Ne.symm (href i)
  have hr := (pair_coordinates L E hi (he x) (he (ref i)) (hd x (ref i))).2
  refine ⟨r, hr.1, hr.2, ?_⟩
  apply profile_ext
  · intro k
    exact he x k
  · intro k
    change (W x).f k = F k + r * basis i k
    by_cases hk : k = i
    · subst k
      simp [basis,r]
      omega
    · have h := agree x (ref k) k (Ne.symm hk) (href k)
      simp [basis,Ne.symm hk, F] at *
      exact h

#print axioms root_unique
#print axioms root_compatibility
#print axioms root_star
#print axioms shifted_copy_cancellation
#print axioms sentinel_excluded
#print axioms pair_coordinates
#print axioms glue_fibers

end ResidueRigidity62
