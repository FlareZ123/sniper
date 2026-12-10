import MedicoBalanced7

/- Upper-layer minimum transfer. The geometric premises (cover by
inclusion minima, zero-pattern coverage of the edge boundary and
restricted oriented-layer transfer) are proved in upper-minimum-transfer-agent7.md. -/
namespace MedicoUpperMin7
open MedicoBalanced7

abbrev union {n} (x y : Bits n) : Bits n := fun i => x i || y i

def PairUnion {n} (M : Family n) (u : Bits n) : Prop :=
  ∀ a b, M a → M b → a ≠ b → u = union a b

def Covered {n} (P M : Family n) : Prop := ∀ x, P x → ∃ m, M m ∧ incl m x

def ZeroCoverage {n} (B H : Family n) : Prop :=
  ∀ i, (∃ x, B x ∧ x i = false) → ∃ y, H y ∧ y i = false

structure GuardAt {n} (B H : Family n) (m g : Bits n) : Prop where
  mem : H g
  above : incl m g
  least : ∀ x, H x → incl m x → incl g x
  convex : ∀ z y, B z → H y → incl m y → incl g z → incl z y → H z

def Transfer {n} (B H M : Family n) : Prop :=
  ∀ m, M m → (∃ h, H h ∧ incl m h) → ∃ g, GuardAt B H m g

theorem incl_antisymm {n} {x y : Bits n} (h : incl x y) (g : incl y x) : x = y := by
  funext i; have h' := h i; have g' := g i
  cases hx : x i <;> cases hy : y i <;> simp_all

theorem union_le {n} {a b x : Bits n} (ha : incl a x) (hb : incl b x) : incl (union a b) x := by
  intro i hi; have h := ha i; have g := hb i
  cases h1 : a i <;> cases h2 : b i <;> simp_all [union]

theorem le_union_left {n} (a b : Bits n) : incl a (union a b) := by intro i h; simp [union,h]
theorem le_union_right {n} (a b : Bits n) : incl b (union a b) := by intro i h; simp [union,h]

theorem not_incl_bit {n} {a b : Bits n} (h : ¬ incl a b) : ∃ i, a i = true ∧ b i = false := by
  classical
  apply Classical.byContradiction; intro hn; apply h; intro i hi
  cases hb : b i
  · exact False.elim (hn ⟨i,hi,hb⟩)
  · rfl

theorem flip_stays_below {n} {x y cap : Bits n} (hx : incl x cap) (hy : incl y cap)
    {i : Fin n} (hi : x i ≠ y i) : incl (MedicoBalanced7.flip x i) cap := by
  intro j hj; by_cases e : j = i
  · subst j; apply hy i; cases h1 : x i <;> cases h2 : y i <;> simp_all [MedicoBalanced7.flip]
  · exact hx j (by simpa [MedicoBalanced7.flip,e] using hj)

theorem losing_is_down {n} {m x : Bits n} (h : incl m x) {i : Fin n}
    (hl : ¬ incl m (MedicoBalanced7.flip x i)) : incl (MedicoBalanced7.flip x i) x := by
  obtain ⟨j,hj,h0⟩ := not_incl_bit hl
  have h1 := h j hj
  have e : j = i := by
    apply Classical.byContradiction; intro e
    have hh : x j = false := by simpa [MedicoBalanced7.flip,e] using h0
    simp_all
  subst j
  intro k hk; by_cases e : k = i
  · subst k; exact h1
  · simpa [MedicoBalanced7.flip,e] using hk

-- A path between different minimum cones must pass a support containing
-- the common pairwise union, and it can be kept below the endpoint union.
theorem cross_common {n} {P M : Family n} {u m : Bits n}
    (step : FirstStep P) (cover : Covered P M) (pu : PairUnion M u) (hm : M m)
    (x y cap : Bits n) (hx : P x) (hy : P y) (hmx : incl m x) (hmy : ¬ incl m y)
    (hxc : incl x cap) (hyc : incl y cap) : ∃ z, P z ∧ incl u z ∧ incl z cap := by
  have go : ∀ d : Nat, ∀ v : Bits n, wt (diff v y) = d → P v → incl m v → incl v cap →
      ∃ z, P z ∧ incl u z ∧ incl z cap := by
    intro d; induction d using Nat.strongRecOn with
    | ind d ih =>
      intro v hw hv hmv hvc
      by_cases hu : incl u v
      · exact ⟨v,hv,hu,hvc⟩
      · have hne : v ≠ y := by intro e; subst v; exact hmy hmv
        obtain ⟨i,hi,hf⟩ := step v y hv hy hne
        have hmc : incl m (MedicoBalanced7.flip v i) := by
          apply Classical.byContradiction; intro hl
          obtain ⟨a,ha,haF⟩ := cover _ hf
          have hne : m ≠ a := by intro e; subst a; exact hl haF
          have hd := losing_is_down hmv hl
          have hau := incl_trans haF hd
          exact hu (by rw [pu m a hm ha hne]; exact union_le hmv hau)
        have hlt := distance_decreases v y i hi
        exact ih _ (by omega) _ rfl hf hmc (flip_stays_below hvc hyc hi)
  exact go _ x rfl hx hmx hxc

theorem min_below_union {n} {M : Family n} {u a b : Bits n}
    (pu : PairUnion M u) (ha : M a) (hb : M b) (hab : a ≠ b) :
    ∀ m, M m → incl m u := by
  intro m hm
  by_cases e : m = a
  · subst m; rw [pu a b ha hb hab]; exact le_union_left a b
  · rw [pu m a hm ha e]; exact le_union_left m a

-- For each minimum m, every other minimum contains each bit of u\m.
-- Zero coverage therefore gives boundary witnesses above m omitting
-- every such bit; its least guard avoids all of them.
theorem guard_of_min {n} {B H M : Family n} {u : Bits n}
    (actual : ∀ m, M m → B m) (cover : Covered H M) (zc : ZeroCoverage B H)
    (pu : PairUnion M u) (tr : Transfer B H M)
    {m a : Bits n} (hm : M m) (ha : M a) (hne : m ≠ a) (han : ¬ incl a m) :
    ∃ g, GuardAt B H m g ∧ ∀ i, m i = false → u i = true → g i = false := by
  have get : ∀ i, m i = false → u i = true → ∃ y, H y ∧ incl m y ∧ y i = false := by
    intro i hi hu
    obtain ⟨y,hy,hy0⟩ := zc i ⟨m,actual m hm,hi⟩
    obtain ⟨b,hb,hby⟩ := cover y hy
    have e : m = b := by
      apply Classical.byContradiction; intro e
      have hh := congrFun (pu m b hm hb e) i
      have hb1 : b i = true := by simpa [union,hi,hu] using hh.symm
      have h := hby i hb1; simp_all
    subst b; exact ⟨y,hy,hby,hy0⟩
  obtain ⟨i,hi,hm0⟩ := not_incl_bit han
  have hu : u i = true := by rw [pu m a hm ha hne]; simp [union,hi]
  obtain ⟨y,hy,hmy,_⟩ := get i hm0 hu
  obtain ⟨g,hg⟩ := tr m hm ⟨y,hy,hmy⟩
  refine ⟨g,hg,?_⟩
  intro j hm0 hu
  obtain ⟨y,hy,hmy,hy0⟩ := get j hm0 hu
  have h := hg.least y hy hmy j
  cases hgj : g j <;> simp_all

-- Main statement: if at least two inclusion minima have a common pairwise
-- union, all of the upper minima are present in the boundary.
theorem common_union_transfer {n} {B H M : Family n} {u a b : Bits n}
    (bstep : FirstStep B) (hstep : FirstStep H) (actual : ∀ m, M m → B m)
    (sub : ∀ x, H x → B x) (bcov : Covered B M) (zc : ZeroCoverage B H)
    (anti : ∀ x y, M x → M y → incl x y → x = y)
    (pu : PairUnion M u) (tr : Transfer B H M) (ha : M a) (hb : M b) (hab : a ≠ b) :
    ∀ m, M m → H m := by
  have allU := min_below_union pu ha hb hab
  have hcov : Covered H M := fun x hx => bcov x (sub x hx)
  have get : ∀ m, M m → ∃ g, GuardAt B H m g ∧ ∀ i, m i = false → u i = true → g i = false := by
    intro m hm
    by_cases e : m = a
    · subst m; exact guard_of_min actual hcov zc pu tr ha hb hab (fun h => hab (anti b a hb ha h).symm)
    · exact guard_of_min actual hcov zc pu tr hm ha e (fun h => e (anti a m ha hm h).symm)
  obtain ⟨ga,hga,hga0⟩ := get a ha
  obtain ⟨gb,hgb,hgb0⟩ := get b hb
  have hna : ¬ incl a b := fun h => hab (anti a b ha hb h)
  obtain ⟨j,haj,hbj⟩ := not_incl_bit hna
  have huj : u j = true := by rw [pu a b ha hb hab]; simp [union,haj]
  have hgbj := hgb0 j hbj huj
  have hnaGB : ¬ incl a gb := by intro h; have h' := h j haj; simp_all
  obtain ⟨k,hk,huk,hkc⟩ := cross_common hstep hcov pu ha ga gb (union ga gb) hga.mem hgb.mem hga.above hnaGB (le_union_left _ _) (le_union_right _ _)
  have kleast : ∀ x, H x → incl u x → incl k x := by
    intro x hx hu
    have hax := incl_trans (allU a ha) hu
    have hbx := incl_trans (allU b hb) hu
    exact incl_trans hkc (union_le (hga.least x hx hax) (hgb.least x hx hbx))
  obtain ⟨v,hv,huv,hvu⟩ := cross_common bstep bcov pu ha a b u (actual a ha) (actual b hb) (incl_refl a) hna (allU a ha) (allU b hb)
  have bu : B u := by have e := incl_antisymm huv hvu; simpa [e] using hv
  have eku : k = u := by
    apply Classical.byContradiction; intro hne
    obtain ⟨i,hi,hf⟩ := bstep k u (sub k hk) bu hne
    have hk1 : k i = true := by
      cases hk0 : k i <;> cases hu0 : u i <;> simp_all [incl]
    have hu0 : u i = false := by cases h : u i <;> simp_all
    obtain ⟨y,hy,hy0⟩ := zc i ⟨u,bu,hu0⟩
    obtain ⟨m,hm,hmy⟩ := hcov y hy
    obtain ⟨g,hg,_⟩ := get m hm
    have hgu := hg.least k hk (incl_trans (allU m hm) huk)
    have hgy := hg.least y hy hmy
    have hg0 : g i = false := by have h := hgy i; cases e : g i <;> simp_all
    have hgf : incl g (MedicoBalanced7.flip k i) := by
      intro j hj; by_cases e : j = i
      · subst j; simp_all
      · simpa [MedicoBalanced7.flip,e] using hgu j hj
    have hfK : incl (MedicoBalanced7.flip k i) k := by
      intro j hj; by_cases e : j = i
      · subst j; exact hk1
      · simpa [MedicoBalanced7.flip,e] using hj
    have hh := hg.convex _ k hf hk (incl_trans (allU m hm) huk) hgf hfK
    have huF : incl u (MedicoBalanced7.flip k i) := by
      intro j hj; by_cases e : j = i
      · subst j; simp_all
      · simpa [MedicoBalanced7.flip,e] using huk j hj
    have hh' := kleast _ hh huF i hk1
    simp [MedicoBalanced7.flip,hk1] at hh'
  intro m hm
  obtain ⟨g,hg,hg0⟩ := get m hm
  have hgu : incl g u := by rw [← eku]; exact hg.least k hk (incl_trans (allU m hm) huk)
  have hgm : incl g m := by
    intro i hi; cases hm0 : m i
    · have h0 := hg0 i hm0 (hgu i hi); simp_all
    · rfl
  have e := incl_antisymm hgm hg.above
  simpa [e] using hg.mem

-- A unique minimum is the easier special case.
theorem unique_min_transfer {n} {B H M : Family n} {m : Bits n}
    (bm : B m) (hm : M m) (hc : Covered H M) (unique : ∀ x, M x → x = m)
    (hn : ∃ x, H x) (zc : ZeroCoverage B H) (tr : Transfer B H M) : H m := by
  have above : ∀ x, H x → incl m x := by
    intro x hx; obtain ⟨a,ha,hax⟩ := hc x hx; simpa [unique a ha] using hax
  obtain ⟨x,hx⟩ := hn
  obtain ⟨g,hg⟩ := tr m hm ⟨x,hx,above x hx⟩
  have hgm : incl g m := by
    intro i hi; cases hmi : m i
    · obtain ⟨y,hy,hy0⟩ := zc i ⟨m,bm,hmi⟩
      have h := hg.least y hy (above y hy) i hi; simp_all
    · rfl
  have e := incl_antisymm hgm hg.above
  simpa [e] using hg.mem

#print axioms cross_common
#print axioms guard_of_min
#print axioms common_union_transfer
#print axioms unique_min_transfer
end MedicoUpperMin7
