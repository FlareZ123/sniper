import Std
import Std.Tactic

namespace OrbitSingleBlock15

-- A high coordinate of subgroup order u with a low projection of order w.
-- d is the difference of the ambient exponents, v the pure low order.
def ActiveLow (d v u w : Nat) : Prop := v<w ∧ w<u ∧ u<w+d

-- A residual component survives the two independent elimination operations
-- exactly when its defect is in [1,d-1] and its low order exceeds v.
theorem active_low_defect {d v u w : Nat} :
    ActiveLow d v u w ↔ v<w ∧ 0<u-w ∧ u-w<d := by
  unfold ActiveLow
  omega

-- A high-block shear transfers from subgroup length u' to u using a
-- coefficient divisible by p^(u'-u)_+. This gives the exact dominance order.
theorem column_shear_dominance {u w U W : Nat} (h : w≤u) (H : W≤U) :
    w+(U-u)≤W ↔ w≤W ∧ U-W≤u-w := by omega

-- A low-block shear preserving the pure low subgroup transfers from a
-- coordinate with pure length V to one with pure length v.
theorem row_shear_dominance {v w V W : Nat} (h : v≤w) (H : V≤W) :
    w+(V-v)≤W ↔ w≤W ∧ w-v≤W-V := by omega

-- For incomparable mixed components in the single-low normal form,
-- their low order and defect must be strictly increasing together.
theorem antichain_low_order {u w U W : Nat} (h : w≤u) (H : W≤U)
    (n1 : ¬ (w≤W ∧ U-W≤u-w)) (n2 : ¬ (W≤w ∧ u-w≤U-W))
    (hw : w≤W) : w<W ∧ u-w<U-W ∧ u<U := by omega

-- In the single-high normal form the order increases while its slack
-- relative to the pure low length decreases, so pure lengths increase.
theorem antichain_high_order {v w V W : Nat} (h : v≤w) (H : V≤W)
    (n1 : ¬ (w≤W ∧ w-v≤W-V)) (n2 : ¬ (W≤w ∧ W-V≤w-v))
    (hw : w≤W) : w<W ∧ W-V<w-v ∧ v<V := by omega

-- The low order capacity of a mixed target contribution for a source
-- high generator of length u. Its coefficient in the target subgroup
-- must be divisible by p^(U-u)_+.
def capacity (u U W : Nat) : Nat := W-(U-u)

theorem capacity_eligible {u U W : Nat} (h : W≤U) (e : u≤U) :
    capacity u U W = u-(U-W) := by unfold capacity; omega

-- Among eligible, active target mixed rows, positive capacities are all
-- different: strict defect increase forces strict capacity decrease.
theorem eligible_capacity_strict {u U W U' W' : Nat}
    (h : W≤U) (h' : W'≤U') (e : u≤U) (e' : u≤U')
    (defect : U-W<U'-W') (pos : 0<capacity u U' W') :
    capacity u U' W' < capacity u U W := by
  unfold capacity at *
  omega

-- In the equal-length diagonal block, a mixed target row has a capacity
-- above the pure low length and high-shear capacity, and above every
-- shorter mixed row, by strict order increase.
theorem equal_length_distinguished {d v U W u' w' : Nat}
    (act : ActiveLow d v U W) (short : u'<U)
    (h : w'≤u') (_H : W≤U)
    (_n1 : ¬ (w'≤W ∧ U-W≤u'-w'))
    (n2 : ¬ (W≤w' ∧ u'-w'≤U-W)) :
    v<W ∧ U-d<W ∧ w'<W := by
  unfold ActiveLow at act
  omega

-- For the single-high row calculation, a contribution reaches a required
-- positive low order precisely when it dominates that target profile.
theorem capacity_reaches_iff {v w V W : Nat} (pos : 0<W) :
    W≤capacity V v w ↔ W≤w ∧ W+(v-V)≤w := by
  unfold capacity
  omega

theorem reach_mixed_iff {v w V W : Nat} (h : v≤w) (H : V≤W)
    (pos : 0<W) : W≤capacity V v w ↔ W≤w ∧ W-V≤w-v := by
  unfold capacity
  omega

-- Abstract matching lemma: the unavoidable nonzero entries consist of at
-- most one per column. All other allowed entries can independently be set
-- to zero or one. A perfect matching of the allowed support suffices.
-- The selected support can be made to have a unique perfect matching.

def Forced {C R : Type} (f : C → Option R) (m : C → R) (c : C) : Prop :=
    f c = some (m c)

def Supported {C R : Type} (f : C → Option R) (m alt : C → R) : Prop :=
    ∀ c, alt c=m c ∨ f c=some (alt c)

theorem retain_forced {C R : Type} (f : C → Option R) (m alt : C → R)
    (hs : Supported f m alt) (c : C) (h : Forced f m c) : Forced f alt c := by
  unfold Forced at *
  rcases hs c with eq|h'
  · rwa [eq]
  · exact h'

theorem change_gains_forced {C R : Type} (f : C → Option R) (m alt : C → R)
    (hs : Supported f m alt) (c : C) (h : alt c≠m c) :
    ¬ Forced f m c ∧ Forced f alt c := by
  have h' := (hs c).resolve_left h
  refine ⟨?_,h'⟩
  intro hf
  exact h (Option.some.inj (h'.symm.trans hf))

theorem countP_strict {R : Type} (p q : R → Bool) (xs : List R)
    (h : ∀ r ∈ xs, p r → q r) (s : ∃ r ∈ xs, ¬p r ∧ q r) :
    xs.countP p < xs.countP q := by
  induction xs with
  | nil => simp at s
  | cons a xs ih =>
    have h' : ∀ r ∈ xs, p r → q r := fun r hr => h r (List.mem_cons_of_mem _ hr)
    have hm := List.countP_mono_left h'
    have ha := h a (List.mem_cons_self)
    obtain ⟨r, hr, hp, hq⟩ := s
    rw [List.mem_cons] at hr
    rw [List.countP_cons, List.countP_cons]
    rcases hr with e | hr
    · subst r
      simp [hp, hq]
      omega
    · have hlt := ih h' ⟨r, hr, hp, hq⟩
      cases e1 : p a <;> cases e2 : q a <;> simp_all <;> omega

noncomputable def score {C R : Type} (cols : List C) (f : C → Option R)
    (m : C → R) : Nat := by
  classical
  exact cols.countP (fun c => decide (Forced f m c))

theorem score_le {C R : Type} (cols : List C) (f : C → Option R) (m : C → R) :
    score cols f m ≤ cols.length := by
  unfold score
  exact List.countP_le_length

theorem change_increases_score {C R : Type} (cols : List C)
    (complete : ∀ c : C, c ∈ cols) (f : C → Option R)
    (m alt : C → R) (hs : Supported f m alt) (hn : alt≠m) :
    score cols f m < score cols f alt := by
  classical
  unfold score
  apply countP_strict
  · intro c _ h
    simp only [decide_eq_true_eq] at h ⊢
    exact retain_forced f m alt hs c h
  · have ex : ∃ c, alt c≠m c := by
      apply Classical.byContradiction
      intro h
      apply hn
      funext c
      exact Classical.byContradiction (fun hne => h ⟨c,hne⟩)
    obtain ⟨c,h⟩ := ex
    obtain ⟨hp,hq⟩ := change_gains_forced f m alt hs c h
    exact ⟨c,complete c,by simpa using hp,by simpa using hq⟩

theorem exists_max {A : Type} (P : A → Prop) (f : A → Nat)
    (h : ∃ a, P a) (N : Nat) (bounded : ∀ a, P a → f a ≤ N) :
    ∃ a, P a ∧ ∀ b, P b → f b ≤ f a := by
  induction N with
  | zero =>
    obtain ⟨a,ha⟩ := h
    exact ⟨a,ha,fun b hb => Nat.le_trans (bounded b hb) (Nat.zero_le _)⟩
  | succ N ih =>
    by_cases ex : ∃ a, P a ∧ f a=N+1
    · obtain ⟨a,ha,e⟩ := ex
      exact ⟨a,ha,fun b hb => e ▸ bounded b hb⟩
    · apply ih
      intro a ha
      have hb := bounded a ha
      have ne : f a≠N+1 := fun e => ex ⟨a,ha,e⟩
      omega

-- In particular, take OK to mean a perfect matching of all allowed entries.
-- Turn on its free entries and all forced entries, and turn off other free
-- entries. The one surviving determinant term is +/-1 over every field.
theorem unique_matching_with_forced {C R : Type} (cols : List C)
    (complete : ∀ c : C, c∈cols) (f : C → Option R)
    (OK : (C → R) → Prop) (h : ∃ m, OK m) :
    ∃ m, OK m ∧ ∀ alt, OK alt → Supported f m alt → alt=m := by
  obtain ⟨m,hm,hmax⟩ := exists_max OK (score cols f) h cols.length
    (fun m _ => score_le cols f m)
  refine ⟨m,hm,?_⟩
  intro alt ha hs
  apply Classical.byContradiction
  intro ne
  have inc := change_increases_score cols complete f m alt hs ne
  have bd := hmax alt ha
  omega

#print axioms active_low_defect
#print axioms column_shear_dominance
#print axioms row_shear_dominance
#print axioms antichain_low_order
#print axioms antichain_high_order
#print axioms capacity_eligible
#print axioms eligible_capacity_strict
#print axioms equal_length_distinguished
#print axioms capacity_reaches_iff
#print axioms reach_mixed_iff
#print axioms unique_matching_with_forced
end OrbitSingleBlock15
