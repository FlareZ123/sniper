import Std

namespace GatedRootAmalgam62

variable {V : Type}

def Between (d : V → V → Nat) (a b m : V) : Prop := d a m + d m b = d a b

def Median (d : V → V → Nat) (r a b m : V) : Prop :=
  Between d r a m ∧ Between d r b m ∧ Between d a b m

def RootIn (d : V → V → Nat) (S : V → Prop) (r : V) : Prop :=
  S r ∧ ∀ a b, S a → S b → ∃ m, S m ∧ Median d r a b m ∧
    ∀ z, S z → Median d r a b z → z = m

def Root (d : V → V → Nat) (r : V) : Prop := RootIn d (fun _ => True) r

def Convex (d : V → V → Nat) (S : V → Prop) : Prop :=
  ∀ a b m, S a → S b → Between d a b m → S m

def Gate (d : V → V → Nat) (S : V → Prop) (x g : V) : Prop :=
  S g ∧ ∀ y, S y → d x y = d x g + d g y

-- A gate reduces all distance equalities involving one external argument.
theorem gate_reduces_median {d : V → V → Nat} (symm : ∀ x y, d x y = d y x)
    {S : V → Prop} {x g r a m : V} (h : Gate d S x g)
    (hr : S r) (ha : S a) (hm : S m) :
    Median d r a x m ↔ Median d r a g m := by
  have hxr := h.2 r hr
  have hxa := h.2 a ha
  have hxm := h.2 m hm
  have hrg : d r x = d x g + d r g := by rw [symm r x, hxr, symm g r]
  have hag : d a x = d x g + d a g := by rw [symm a x, hxa, symm g a]
  have hmg : d m x = d x g + d m g := by rw [symm m x, hxm, symm g m]
  unfold Median Between
  omega

theorem median_swap_root {d : V → V → Nat} (symm : ∀ x y, d x y = d y x)
    (r a b m : V) : Median d r a b m ↔ Median d b a r m := by
  unfold Median Between
  have h1 := symm r a
  have h2 := symm r b
  have h3 := symm a b
  have h4 := symm r m
  have h5 := symm a m
  have h6 := symm b m
  omega

theorem median_swap_args {d : V → V → Nat} (symm : ∀ x y, d x y = d y x)
    (r a b m : V) : Median d r a b m ↔ Median d r b a m := by
  unfold Median Between
  rw [symm b m, symm m a, symm b a]
  constructor <;> intro h <;> omega

theorem root_gate_necessity {d : V → V → Nat} (symm : ∀ x y, d x y = d y x)
    {S : V → Prop} (cv : Convex d S) {r g : V}
    (hr : Root d r) (hg : Gate d S r g) : RootIn d S g := by
  refine ⟨hg.1, ?_⟩
  intro a b ha hb
  obtain ⟨m, _, hm, hu⟩ := hr.2 a b trivial trivial
  have hms := cv a b m ha hb hm.2.2
  have convert (z : V) (hz : S z) : Median d r a b z ↔ Median d g a b z := by
    calc
      Median d r a b z ↔ Median d b a r z := median_swap_root symm ..
      _ ↔ Median d b a g z := gate_reduces_median symm hg hb ha hz
      _ ↔ Median d g a b z := median_swap_root symm ..
  exact ⟨m, hms, (convert m hms).1 hm, fun z hz hmed => hu z trivial ((convert z hz).2 hmed)⟩

theorem root_restrict {d : V → V → Nat} {S : V → Prop} (cv : Convex d S)
    {r : V} (hr : Root d r) (hrs : S r) : RootIn d S r := by
  refine ⟨hrs, ?_⟩
  intro a b ha hb
  obtain ⟨m, _, hm, hu⟩ := hr.2 a b trivial trivial
  exact ⟨m, cv a b m ha hb hm.2.2, hm, fun z _ hz => hu z trivial hz⟩

-- Exact rooted-median criterion for a convex gated union, with the
-- root in A. The gate hypotheses are only needed across the two pieces.
theorem root_union_iff {d : V → V → Nat} (symm : ∀ x y, d x y = d y x)
    {A B : V → Prop} (cvA : Convex d A) (cvB : Convex d B)
    (cover : ∀ x, A x ∨ B x) (gA gB : V → V)
    (gateA : ∀ x, B x → Gate d A x (gA x))
    (gateB : ∀ x, A x → Gate d B x (gB x))
    {r : V} (hr : A r) : Root d r ↔ RootIn d A r ∧ RootIn d B (gB r) := by
  constructor
  · intro h
    exact ⟨root_restrict cvA h hr, root_gate_necessity symm cvB h (gateB r hr)⟩
  · rintro ⟨hA,hB⟩
    refine ⟨trivial, ?_⟩
    have mixed (a b : V) (ha : A a) (hb : B b) :
        ∃ m, True ∧ Median d r a b m ∧ ∀ z, True → Median d r a b z → z = m := by
      have hg := gateA b hb
      obtain ⟨m, hmA, hm, hu⟩ := hA.2 a (gA b) ha hg.1
      refine ⟨m, trivial, (gate_reduces_median symm hg hr ha hmA).2 hm, ?_⟩
      intro z _ hz
      have hzA := cvA r a z hr ha hz.1
      exact hu z hzA ((gate_reduces_median symm hg hr ha hzA).1 hz)
    intro a b _ _
    rcases cover a with ha | ha
    · rcases cover b with hb | hb
      · obtain ⟨m, hmA, hm, hu⟩ := hA.2 a b ha hb
        exact ⟨m, trivial, hm, fun z _ hz => hu z (cvA a b z ha hb hz.2.2) hz⟩
      · exact mixed a b ha hb
    · rcases cover b with hb | hb
      · obtain ⟨m, _, hm, hu⟩ := mixed b a hb ha
        exact ⟨m, trivial, (median_swap_args symm ..).1 hm,
          fun z _ hz => hu z trivial ((median_swap_args symm ..).1 hz)⟩
      · have hg := gateB r hr
        have convert (z : V) (hz : B z) : Median d r a b z ↔ Median d (gB r) a b z := by
          calc
            Median d r a b z ↔ Median d b a r z := median_swap_root symm ..
            _ ↔ Median d b a (gB r) z := gate_reduces_median symm hg hb ha hz
            _ ↔ Median d (gB r) a b z := median_swap_root symm ..
        obtain ⟨m, hmB, hm, hu⟩ := hB.2 a b ha hb
        exact ⟨m, trivial, (convert m hmB).2 hm,
          fun z _ hz => hu z (cvB a b z ha hb hz.2.2) ((convert z (cvB a b z ha hb hz.2.2)).1 hz)⟩

-- Gates compose across nested gated subsets, so old faces stay gated.
theorem gates_compose {d : V → V → Nat} {S T : V → Prop}
    {x g h : V} (sub : ∀ y, T y → S y) (hg : Gate d S x g) (hh : Gate d T g h) :
    Gate d T x h := by
  refine ⟨hh.1, ?_⟩
  intro y hy
  have hxy := hg.2 y (sub y hy)
  have hxh := hg.2 h (sub h hh.1)
  have hgy := hh.2 y hy
  omega

#print axioms gate_reduces_median
#print axioms median_swap_root
#print axioms median_swap_args
#print axioms root_gate_necessity
#print axioms root_restrict
#print axioms root_union_iff
#print axioms gates_compose
end GatedRootAmalgam62
