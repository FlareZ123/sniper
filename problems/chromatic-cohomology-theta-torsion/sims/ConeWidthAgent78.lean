import Std

namespace ConeWidthAgent78

/- The additive presentation of the shifted integral cone quotient.  The
   generators are all monomials x^a z_s, where s is a word of rim vertices.
   Permutation identifies commutative monomials.  The three homogeneous
   families are exactly all monomial multiples of x^3=0,
   z_i^2=-3xz_i-3x^2, z_i z_j=3x^2 on edges.  No finite graph is fixed. -/
inductive Expr (V : Type) where
  | zero
  | mono (a : Nat) (s : List V)
  | add (p q : Expr V)
  | scale (c : Int) (p : Expr V)

open Expr

def Independent (E : V → V → Prop) (s : List V) : Prop :=
  s.Nodup ∧ ∀ i ∈ s, ∀ j ∈ s, ¬ E i j

inductive Eqv (E : V → V → Prop) : Expr V → Expr V → Prop where
  | refl (p) : Eqv E p p
  | symm : Eqv E p q → Eqv E q p
  | trans : Eqv E p q → Eqv E q r → Eqv E p r
  | add_congr : Eqv E p p' → Eqv E q q' → Eqv E (.add p q) (.add p' q')
  | scale_congr (c) : Eqv E p q → Eqv E (.scale c p) (.scale c q)
  | add_assoc (p q r) : Eqv E (.add (.add p q) r) (.add p (.add q r))
  | add_comm (p q) : Eqv E (.add p q) (.add q p)
  | add_zero (p) : Eqv E (.add p .zero) p
  | scale_zero (c) : Eqv E (.scale c .zero) .zero
  | zero_scale (p) : Eqv E (.scale 0 p) .zero
  | one_scale (p) : Eqv E (.scale 1 p) p
  | add_scale (a b) (p) : Eqv E (.add (.scale a p) (.scale b p)) (.scale (a+b) p)
  | mul_scale (a b) (p) : Eqv E (.scale a (.scale b p)) (.scale (a*b) p)
  | scale_add (c) (p q) : Eqv E (.scale c (.add p q)) (.add (.scale c p) (.scale c q))
  | perm (a) : List.Perm s t → Eqv E (.mono a s) (.mono a t)
  | hub (a s) : 3 ≤ a → Eqv E (.mono a s) .zero
  | square (a i s) : Eqv E (.mono a (i::i::s))
      (.add (.scale (-3) (.mono (a+1) (i::s))) (.scale (-3) (.mono (a+2) s)))
  | rim (a i j s) : E i j → Eqv E (.mono a (i::j::s)) (.scale 3 (.mono (a+2) s))

variable {V : Type} {E : V → V → Prop}

private theorem Eqv.add_zero_right (h : Eqv E q .zero) : Eqv E (.add p q) p :=
  .trans (.add_congr (.refl _) h) (.add_zero _)

private theorem Eqv.add_zero_left (h : Eqv E p .zero) : Eqv E (.add p q) q :=
  .trans (.add_comm _ _) (Eqv.add_zero_right h)

private theorem Eqv.scale_vanish (c : Int) (h : Eqv E p .zero) : Eqv E (.scale c p) .zero :=
  .trans (.scale_congr c h) (.scale_zero c)

private theorem Eqv.edge_high (a : Nat) (i j : V) (s : List V)
    (ha : 1 ≤ a) (h : E i j) : Eqv E (.mono a (i::j::s)) .zero :=
  .trans (.rim a i j s h) (Eqv.scale_vanish 3 (.hub (a+2) s (by omega)))

-- Derive the signed slide relation from the literal shifted ring relations.
theorem three_slide (i j : V) (s : List V) (h : E i j) :
    Eqv E (.scale 3 (.add (.mono 2 (i::s)) (.mono 2 (j::s)))) .zero := by
  have p : Eqv E (.scale 3 (.mono 2 (i::s))) (.scale (-3) (.mono 2 (j::s))) :=
    .trans (.symm (.rim 0 i j (i::s) h))
      (.trans (.perm 0 (.cons i (.swap i j s)))
        (.trans (.square 0 i (j::s))
          (Eqv.add_zero_left (Eqv.scale_vanish (-3) (Eqv.edge_high 1 i j s (by decide) h)))))
  exact .trans (.scale_add 3 _ _) (.trans (.add_congr p (.refl _))
    (.trans (.add_scale (-3) 3 _) (.zero_scale _)))

-- Extract a double occurrence, or an edge, at the beginning of a word.
private theorem double_head [DecidableEq V] (s : List V) (h : ¬ s.Nodup) :
    ∃ i r, s.Perm (i::i::r) := by
  induction s with
  | nil => simp at h
  | cons i s ih =>
    by_cases hi : i ∈ s
    · exact ⟨i, s.erase i, .cons i (List.perm_cons_erase hi)⟩
    · have h' : ¬ s.Nodup := by simpa [List.nodup_cons, hi] using h
      obtain ⟨j,r,hp⟩ := ih h'
      exact ⟨j,i::r, (List.Perm.cons i hp).trans ((List.Perm.swap j i (j::r)).trans (.cons j (.swap j i r)))⟩

private theorem pair_head [DecidableEq V] (s : List V) (i j : V)
    (hi : i ∈ s) (hj : j ∈ s) (hne : j ≠ i) : ∃ r, s.Perm (i::j::r) := by
  have hj' : j ∈ s.erase i := by
    exact List.mem_erase_of_ne hne |>.mpr hj
  exact ⟨(s.erase i).erase j, (List.perm_cons_erase hi).trans (.cons i (List.perm_cons_erase hj'))⟩

-- This is the exact all-degree upper support argument, independent of any
-- enumeration. alpha is any upper bound on the size of independent sets.
theorem mono_vanish_above [DecidableEq V] (irr : ∀ i, ¬ E i i)
    (alpha : Nat) (bound : ∀ s, Independent E s → s.length ≤ alpha)
    (a : Nat) (s : List V) (high : alpha + 2 < a + s.length) :
    Eqv E (.mono a s) .zero := by
  by_cases ha : 3 ≤ a
  · exact .hub a s ha
  by_cases hn : s.Nodup
  · by_cases hi : Independent E s
    · have := bound s hi
      omega
    · have ex : ∃ i ∈ s, ∃ j ∈ s, E i j := by
        apply Classical.byContradiction
        intro h
        apply hi
        exact ⟨hn, fun i h_i j h_j h_e => h ⟨i,h_i,j,h_j,h_e⟩⟩
      obtain ⟨i,hi,j,hj,he⟩ := ex
      have hne : j ≠ i := by intro e; subst j; exact irr i he
      obtain ⟨r,hp⟩ := pair_head s i j hi hj hne
      have hlen := hp.length_eq
      simp at hlen
      exact .trans (.perm a hp) (.trans (.rim a i j r he)
        (Eqv.scale_vanish 3 (mono_vanish_above irr alpha bound (a+2) r (by omega))))
  · obtain ⟨i,r,hp⟩ := double_head s hn
    have hlen := hp.length_eq
    simp at hlen
    exact .trans (.perm a hp) (.trans (.square a i r)
      (Eqv.add_zero_right (Eqv.scale_vanish (-3)
        (mono_vanish_above irr alpha bound (a+2) r (by omega))) |>.trans
        (Eqv.scale_vanish (-3) (mono_vanish_above irr alpha bound (a+1) (i::r) (by simp; omega)))))
termination_by 3-a

-- Homogeneous expressions represent arbitrary finite integer linear
-- combinations, not just individual monomials.
inductive Homogeneous : Nat → Expr V → Prop where
  | zero (d) : Homogeneous d .zero
  | mono (a s) : Homogeneous (a+s.length) (.mono a s)
  | add : Homogeneous d p → Homogeneous d q → Homogeneous d (.add p q)
  | scale (c) : Homogeneous d p → Homogeneous d (.scale c p)

theorem high_degree_zero [DecidableEq V] (irr : ∀ i, ¬ E i i)
    (alpha : Nat) (bound : ∀ s, Independent E s → s.length ≤ alpha)
    (hp : Homogeneous d p) (h : alpha+2 < d) : Eqv E p .zero := by
  induction hp with
  | zero => exact .refl _
  | mono a s => exact mono_vanish_above irr alpha bound a s h
  | add _ _ ihp ihq => exact .trans (.add_congr (ihp h) (ihq h)) (.add_zero _)
  | scale c _ ih => exact Eqv.scale_vanish c (ih h)

-- A coefficient functional on the mod-3 independent-monomial basis.
-- It is defined on the literal relation presentation, so nonzero witnesses
-- do not depend on assuming that a reduction system is confluent.
noncomputable def coeff (b : Nat) (t : List V) : Expr V → Int
  | .zero => 0
  | .mono a s => by classical exact if a = b ∧ s.Perm t then 1 else 0
  | .add p q => coeff b t p + coeff b t q
  | .scale c p => c * coeff b t p

private theorem coeff_perm (b : Nat) (t : List V) (a : Nat) {s r : List V}
    (hp : s.Perm r) : coeff b t (.mono a s) = coeff b t (.mono a r) := by
  classical
  have h : s.Perm t ↔ r.Perm t := ⟨fun h => hp.symm.trans h, hp.trans⟩
  simp [coeff, h]

private theorem coeff_hub (b : Nat) (t : List V) (hb : b ≤ 2) (a : Nat) (s : List V)
    (ha : 3 ≤ a) : coeff b t (.mono a s) = 0 := by
  classical
  have h : a ≠ b := by omega
  simp [coeff,h]

private theorem coeff_square (b : Nat) (t : List V) (ht : Independent E t)
    (a : Nat) (i : V) (s : List V) : coeff b t (.mono a (i::i::s)) = 0 := by
  classical
  have h : ¬ (i::i::s).Perm t := by
    intro hp
    have hn := hp.symm.nodup ht.1
    simp at hn
  simp [coeff,h]

private theorem coeff_rim (b : Nat) (t : List V) (ht : Independent E t)
    (a : Nat) (i j : V) (s : List V) (he : E i j) : coeff b t (.mono a (i::j::s)) = 0 := by
  classical
  have h : ¬ (i::j::s).Perm t := by
    intro hp
    exact ht.2 i (hp.mem_iff.mp (by simp)) j (hp.mem_iff.mp (by simp)) he
  simp [coeff,h]

theorem coeff_mod3_invariant (b : Nat) (t : List V) (hb : b ≤ 2)
    (ht : Independent E t) (h : Eqv E p q) : coeff b t p % 3 = coeff b t q % 3 := by
  induction h with
  | refl => rfl
  | symm _ ih => exact ih.symm
  | trans _ _ ih1 ih2 => exact ih1.trans ih2
  | add_congr _ _ ih1 ih2 => simp only [coeff]; rw [Int.add_emod, ih1, ih2, ← Int.add_emod]
  | scale_congr c _ ih => simp only [coeff]; rw [Int.mul_emod, ih, ← Int.mul_emod]
  | add_assoc => simp [coeff, Int.add_assoc]
  | add_comm => simp [coeff, Int.add_comm]
  | add_zero => simp [coeff]
  | scale_zero => simp [coeff]
  | zero_scale => simp [coeff]
  | one_scale => simp [coeff]
  | add_scale => simp [coeff, Int.add_mul]
  | mul_scale => simp [coeff, Int.mul_assoc]
  | scale_add => simp [coeff, Int.mul_add]
  | perm a hp => rw [coeff_perm b t a hp]
  | hub a s ha => rw [coeff_hub b t hb a s ha]; rfl
  | square a i s =>
    rw [coeff_square b t ht a i s]
    simp only [coeff]
    omega
  | rim a i j s he =>
    rw [coeff_rim b t ht a i j s he]
    simp only [coeff]
    omega

-- A nonzero class of exact order three in every indicated degree, even if
-- the moved independent set is not independent (its coefficient is zero).
theorem slide_nonzero (i j : V) (s : List V) (h : E i j)
    (hi : Independent E (i::s)) : ¬ Eqv E (.add (.mono 2 (i::s)) (.mono 2 (j::s))) .zero := by
  classical
  intro heq
  have hperm : ¬ (j::s).Perm (i::s) := by
    intro hp
    have hj : j ∈ i::s := hp.mem_iff.mp (by simp)
    exact hi.2 i (by simp) j hj h
  have hinv := coeff_mod3_invariant 2 (i::s) (by decide) hi heq
  simp [coeff, hperm] at hinv

theorem torsion_witness (i j : V) (s : List V) (h : E i j)
    (hi : Independent E (i::s)) :
    ∃ p : Expr V, Homogeneous (3+s.length) p ∧
      ¬ Eqv E p .zero ∧ Eqv E (.scale 3 p) .zero := by
  refine ⟨.add (.mono 2 (i::s)) (.mono 2 (j::s)), ?_, slide_nonzero i j s h hi, three_slide i j s h⟩
  have h1 := Homogeneous.mono 2 (i::s)
  have h2 := Homogeneous.mono 2 (j::s)
  simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using Homogeneous.add h1 h2

-- Degree <=2 admits an integral, not just mod-3, normal coefficient map.
-- The duplicate and edge tests are permutation-invariant by construction.
noncomputable def lowMono (E : V → V → Prop) (b : Nat) (t : List V)
    (a : Nat) (s : List V) : Int := by
  classical
  exact if 2 < a+s.length then 0
    else if ∃ i, s.Perm [i,i] then
      -3 * (if ∃ i, s.Perm [i,i] ∧ b=1 ∧ [i].Perm t then 1 else 0)
        -3 * coeff b t (.mono 2 [])
    else if ∃ i j, E i j ∧ s.Perm [i,j] then
      3 * coeff b t (.mono 2 [])
    else coeff b t (.mono a s)

noncomputable def lowCoeff (E : V → V → Prop) (b : Nat) (t : List V) : Expr V → Int
  | .zero => 0
  | .mono a s => lowMono E b t a s
  | .add p q => lowCoeff E b t p + lowCoeff E b t q
  | .scale c p => c * lowCoeff E b t p

private theorem lowMono_perm (b : Nat) (t : List V) (a : Nat) {s r : List V}
    (hp : s.Perm r) : lowMono E b t a s = lowMono E b t a r := by
  classical
  have h (u : List V) : s.Perm u ↔ r.Perm u := ⟨fun h => hp.symm.trans h, hp.trans⟩
  simp [lowMono, hp.length_eq, h, coeff_perm b t a hp]

private theorem lowMono_large (b : Nat) (t : List V) (a : Nat) (s : List V)
    (h : 2 < a+s.length) : lowMono E b t a s = 0 := by
  classical
  simp [lowMono,h]

private theorem lowMono_short (b : Nat) (t : List V) (a : Nat) (s : List V)
    (hlen : s.length < 2) (hd : a+s.length ≤ 2) :
    lowMono E b t a s = coeff b t (.mono a s) := by
  classical
  have h (i j : V) : ¬ s.Perm [i,j] := by
    intro hp
    have hl := hp.length_eq
    simp at hl
    omega
  simp [lowMono, Nat.not_lt.mpr hd, h]

private theorem lowMono_square (b : Nat) (t : List V) (a : Nat) (i : V) (s : List V) :
    lowMono E b t a (i::i::s) = -3 * lowMono E b t (a+1) (i::s) + -3 * lowMono E b t (a+2) s := by
  classical
  by_cases hd : 2 < a+(i::i::s).length
  · rw [lowMono_large b t a (i::i::s) hd,
        lowMono_large b t (a+1) (i::s) (by simp at *; omega),
        lowMono_large b t (a+2) s (by simp at *; omega)]
    decide
  · have ha : a = 0 := by simp at hd; omega
    have hs : s = [] := by apply List.eq_nil_of_length_eq_zero; simp at hd; omega
    subst a; subst s
    rw [lowMono_short b t 1 [i] (by simp) (by simp),
        lowMono_short b t 2 [] (by simp) (by simp)]
    have he : (∃ j, [i,i].Perm [j,j] ∧ b=1 ∧ [j].Perm t) ↔ (1=b ∧ [i].Perm t) := by
      constructor
      · intro ⟨j,hp,hb,ht⟩
        have hji : j = i := by
          have hj : j ∈ [i,i] := hp.mem_iff.mpr (by simp)
          simpa using hj
        subst j
        exact ⟨hb.symm,ht⟩
      · intro ⟨hb,ht⟩
        exact ⟨i,.refl _,hb.symm,ht⟩
    have hd' : ∃ j, [i,i].Perm [j,j] := ⟨i,.refl _⟩
    simp only [lowMono, List.length_cons, List.length_nil, Nat.reduceAdd,
      Nat.reduceLT, ↓reduceIte, hd', he, coeff]
    omega

private theorem lowMono_rim (irr : ∀ i, ¬ E i i) (b : Nat) (t : List V)
    (a : Nat) (i j : V) (s : List V) (he : E i j) :
    lowMono E b t a (i::j::s) = 3 * lowMono E b t (a+2) s := by
  classical
  by_cases hd : 2 < a+(i::j::s).length
  · rw [lowMono_large b t a (i::j::s) hd,
        lowMono_large b t (a+2) s (by simp at *; omega)]
    decide
  · have ha : a = 0 := by simp at hd; omega
    have hs : s = [] := by apply List.eq_nil_of_length_eq_zero; simp at hd; omega
    subst a; subst s
    rw [lowMono_short b t 2 [] (by simp) (by simp)]
    have hdup : ¬ ∃ k, [i,j].Perm [k,k] := by
      intro ⟨k,hp⟩
      have hi : i = k := by simpa using (hp.mem_iff.mp (by simp : i ∈ [i,j]))
      have hj : j = k := by simpa using (hp.mem_iff.mp (by simp : j ∈ [i,j]))
      subst i; subst j
      exact irr k he
    have hed : ∃ k l, E k l ∧ [i,j].Perm [k,l] := ⟨i,j,he,.refl _⟩
    simp [lowMono,hdup,hed]

theorem lowCoeff_invariant (irr : ∀ i, ¬ E i i) (b : Nat) (t : List V)
    (h : Eqv E p q) : lowCoeff E b t p = lowCoeff E b t q := by
  induction h with
  | refl => rfl
  | symm _ ih => exact ih.symm
  | trans _ _ ih1 ih2 => exact ih1.trans ih2
  | add_congr _ _ ih1 ih2 => simp [lowCoeff,ih1,ih2]
  | scale_congr c _ ih => simp [lowCoeff,ih]
  | add_assoc => simp [lowCoeff, Int.add_assoc]
  | add_comm => simp [lowCoeff, Int.add_comm]
  | add_zero => simp [lowCoeff]
  | scale_zero => simp [lowCoeff]
  | zero_scale => simp [lowCoeff]
  | one_scale => simp [lowCoeff]
  | add_scale => simp [lowCoeff, Int.add_mul]
  | mul_scale => simp [lowCoeff, Int.mul_assoc]
  | scale_add => simp [lowCoeff, Int.mul_add]
  | perm a hp => exact lowMono_perm b t a hp
  | hub a s ha => exact lowMono_large b t a s (by omega)
  | square a i s => exact lowMono_square b t a i s
  | rim a i j s he => exact lowMono_rim irr b t a i j s he

-- A normal expression has only independent, low-degree monomials.
inductive LowNormal (E : V → V → Prop) : Expr V → Prop where
  | zero : LowNormal E .zero
  | mono (a s) : a+s.length ≤ 2 → Independent E s → LowNormal E (.mono a s)
  | add : LowNormal E p → LowNormal E q → LowNormal E (.add p q)
  | scale (c) : LowNormal E p → LowNormal E (.scale c p)

private theorem lowMono_good (b : Nat) (t : List V) (a : Nat) (s : List V)
    (hd : a+s.length ≤ 2) (hi : Independent E s) :
    lowMono E b t a s = coeff b t (.mono a s) := by
  classical
  have hdup : ¬ ∃ i, s.Perm [i,i] := by
    intro ⟨i,hp⟩
    have hn := hp.nodup hi.1
    simp at hn
  have hed : ¬ ∃ i j, E i j ∧ s.Perm [i,j] := by
    intro ⟨i,j,he,hp⟩
    exact hi.2 i (hp.mem_iff.mpr (by simp)) j (hp.mem_iff.mpr (by simp)) he
  simp [lowMono, Nat.not_lt.mpr hd,hdup,hed]

private theorem lowCoeff_good (b : Nat) (t : List V) (hn : LowNormal E p) :
    lowCoeff E b t p = coeff b t p := by
  induction hn with
  | zero => rfl
  | mono a s hd hi => exact lowMono_good b t a s hd hi
  | add _ _ hp hq => simp [lowCoeff,coeff,hp,hq]
  | scale c _ hp => simp [lowCoeff,coeff,hp]

private theorem independent_nil : Independent E ([] : List V) := by simp [Independent]
private theorem independent_single (irr : ∀ i, ¬ E i i) (i : V) : Independent E [i] := by
  simp [Independent,irr]

private theorem low_mono_normal [DecidableEq V] (irr : ∀ i, ¬ E i i)
    (a : Nat) (s : List V) (hd : a+s.length ≤ 2) :
    ∃ q, Eqv E (.mono a s) q ∧ LowNormal E q := by
  by_cases hn : s.Nodup
  · by_cases hi : Independent E s
    · exact ⟨_, .refl _, .mono _ _ hd hi⟩
    · have ex : ∃ i ∈ s, ∃ j ∈ s, E i j := by
        apply Classical.byContradiction
        intro h
        apply hi
        exact ⟨hn, fun i h_i j h_j h_e => h ⟨i,h_i,j,h_j,h_e⟩⟩
      obtain ⟨i,hi,j,hj,he⟩ := ex
      have hne : j ≠ i := by intro e; subst j; exact irr i he
      obtain ⟨r,hp⟩ := pair_head s i j hi hj hne
      have hlen := hp.length_eq
      simp at hlen
      have ha : a=0 := by omega
      have hr : r=[] := List.eq_nil_of_length_eq_zero (by omega)
      subst a; subst r
      exact ⟨_, .trans (.perm 0 hp) (.rim 0 i j [] he), .scale 3 (.mono 2 [] (by simp) independent_nil)⟩
  · obtain ⟨i,r,hp⟩ := double_head s hn
    have hlen := hp.length_eq
    simp at hlen
    have ha : a=0 := by omega
    have hr : r=[] := List.eq_nil_of_length_eq_zero (by omega)
    subst a; subst r
    exact ⟨_, .trans (.perm 0 hp) (.square 0 i []), .add
      (.scale (-3) (.mono 1 [i] (by simp) (independent_single irr i)))
      (.scale (-3) (.mono 2 [] (by simp) independent_nil))⟩

theorem low_normal_form [DecidableEq V] (irr : ∀ i, ¬ E i i)
    (hp : Homogeneous d p) (hd : d ≤ 2) : ∃ q, Eqv E p q ∧ LowNormal E q := by
  induction hp with
  | zero => exact ⟨_, .refl _, .zero⟩
  | mono a s => exact low_mono_normal irr a s hd
  | add _ _ ihp ihq =>
    obtain ⟨p,hp,np⟩ := ihp hd
    obtain ⟨q,hq,nq⟩ := ihq hd
    exact ⟨_, .add_congr hp hq, .add np nq⟩
  | scale c _ ih =>
    obtain ⟨q,hq,nq⟩ := ih hd
    exact ⟨_, .scale_congr c hq, .scale c nq⟩

-- Completeness of the raw monomial coefficient functionals for finite
-- expressions (uses only the additive group and commutative monomial laws).
noncomputable def strip (b : Nat) (t : List V) : Expr V → Expr V
  | .zero => .zero
  | .mono a s => by classical exact if a=b ∧ s.Perm t then .zero else .mono a s
  | .add p q => .add (strip b t p) (strip b t q)
  | .scale c p => .scale c (strip b t p)

private theorem Eqv.middle_swap (p q r s : Expr V) :
    Eqv E (.add (.add p q) (.add r s)) (.add (.add p r) (.add q s)) :=
  .trans (.add_assoc p q (.add r s))
    (.trans (.add_congr (.refl p) (.symm (.add_assoc q r s)))
      (.trans (.add_congr (.refl p) (.add_congr (.add_comm q r) (.refl s)))
        (.trans (.add_congr (.refl p) (.add_assoc r q s))
          (.symm (.add_assoc p r (.add q s))))))

private theorem split_coeff (b : Nat) (t : List V) (p : Expr V) :
    Eqv E p (.add (.scale (coeff b t p) (.mono b t)) (strip b t p)) := by
  classical
  induction p with
  | zero =>
    simp only [coeff,strip]
    exact .symm (Eqv.add_zero_left (.zero_scale _))
  | mono a s =>
    by_cases h : a=b ∧ s.Perm t
    · simp only [coeff,strip,h]
      obtain ⟨ha,hp⟩ := h
      subst a
      exact .trans (.perm b hp) (.symm (.trans (.add_zero _) (.one_scale _)))
    · simp only [coeff,strip,h]
      exact .symm (Eqv.add_zero_left (.zero_scale _))
  | add p q hp hq =>
    simp only [coeff,strip]
    exact .trans (.add_congr hp hq) (.trans (Eqv.middle_swap _ _ _ _)
      (.add_congr (.add_scale _ _ _) (.refl _)))
  | scale c p hp =>
    simp only [coeff,strip]
    exact .trans (.scale_congr c hp) (.trans (.scale_add c _ _)
      (.add_congr (.mul_scale c _ _) (.refl _)))

private theorem coeff_strip_same (b b' : Nat) (t t' : List V) (p : Expr V)
    (h : b'=b ∧ t'.Perm t) : coeff b' t' (strip b t p) = 0 := by
  classical
  induction p with
  | zero => rfl
  | mono a s =>
    by_cases hs : a=b ∧ s.Perm t
    · simp [strip,hs,coeff]
    · have hnot : ¬ (a=b' ∧ s.Perm t') := by
        intro ⟨ha,hp⟩
        exact hs ⟨ha.trans h.1,hp.trans h.2⟩
      simp [strip,hs,coeff,hnot]
  | add p q hp hq => simp [strip,coeff,hp,hq]
  | scale c p hp => simp [strip,coeff,hp]

private theorem coeff_strip_diff (b b' : Nat) (t t' : List V) (p : Expr V)
    (h : ¬ (b'=b ∧ t'.Perm t)) : coeff b' t' (strip b t p) = coeff b' t' p := by
  classical
  induction p with
  | zero => rfl
  | mono a s =>
    by_cases hs : a=b ∧ s.Perm t
    · have hnot : ¬ (a=b' ∧ s.Perm t') := by
        intro ⟨ha,hp⟩
        exact h ⟨ha.symm.trans hs.1,hp.symm.trans hs.2⟩
      rw [strip, ite_eq_left hs, coeff, coeff, ite_eq_right hnot]
    · simp [strip,hs]
  | add p q hp hq => simp [strip,coeff,hp,hq]
  | scale c p hp => simp [strip,coeff,hp]

def countMonos : Expr V → Nat
  | .zero => 0
  | .mono _ _ => 1
  | .add p q => countMonos p + countMonos q
  | .scale _ p => countMonos p

inductive Occurs (b : Nat) (t : List V) : Expr V → Prop where
  | mono : Occurs b t (.mono b t)
  | left : Occurs b t p → Occurs b t (.add p q)
  | right : Occurs b t q → Occurs b t (.add p q)
  | scale : Occurs b t p → Occurs b t (.scale c p)

private theorem count_zero_eqv (p : Expr V) (h : countMonos p = 0) : Eqv E p .zero := by
  induction p with
  | zero => exact .refl _
  | mono a s => simp [countMonos] at h
  | add p q hp hq =>
    simp only [countMonos] at h
    exact .trans (.add_congr (hp (by omega)) (hq (by omega))) (.add_zero _)
  | scale c p hp => exact Eqv.scale_vanish c (hp h)

private theorem occurs_of_pos (p : Expr V) (h : 0 < countMonos p) :
    ∃ b t, Occurs b t p := by
  induction p with
  | zero => simp [countMonos] at h
  | mono a s => exact ⟨a,s,.mono⟩
  | add p q hp hq =>
    simp only [countMonos] at h
    by_cases h' : 0 < countMonos p
    · obtain ⟨b,t,ho⟩ := hp h'
      exact ⟨b,t,.left ho⟩
    · obtain ⟨b,t,ho⟩ := hq (by omega)
      exact ⟨b,t,.right ho⟩
  | scale c p hp =>
    obtain ⟨b,t,ho⟩ := hp h
    exact ⟨b,t,.scale ho⟩

private theorem strip_count_le (b : Nat) (t : List V) (p : Expr V) :
    countMonos (strip b t p) ≤ countMonos p := by
  classical
  induction p with
  | zero => simp [strip,countMonos]
  | mono a s =>
    by_cases h : a=b ∧ s.Perm t <;> simp [strip,h,countMonos]
  | add p q hp hq => simp only [strip,countMonos]; omega
  | scale c p hp => exact hp

private theorem strip_count_lt (b : Nat) (t : List V) (p : Expr V) (ho : Occurs b t p) :
    countMonos (strip b t p) < countMonos p := by
  classical
  induction ho with
  | mono => simp [strip,countMonos]
  | @left p q _ hp =>
    have hq := strip_count_le b t q
    simp only [strip,countMonos]
    omega
  | @right q p _ hq =>
    have hp := strip_count_le b t p
    simp only [strip,countMonos]
    omega
  | scale _ hp => exact hp

private theorem raw_coeff_zero (p : Expr V) (h : ∀ b t, coeff b t p = 0) : Eqv E p .zero := by
  by_cases hc : countMonos p = 0
  · exact count_zero_eqv p hc
  · obtain ⟨b,t,ho⟩ := occurs_of_pos p (by omega)
    have hsplit : Eqv E p (.add (.scale 0 (.mono b t)) (strip b t p)) := by
      simpa only [h b t] using (split_coeff (E:=E) b t p)
    have hnext : ∀ b' t', coeff b' t' (strip b t p) = 0 := by
      intro b' t'
      by_cases he : b'=b ∧ t'.Perm t
      · exact coeff_strip_same b b' t t' p he
      · exact (coeff_strip_diff b b' t t' p he).trans (h b' t')
    have hlt := strip_count_lt b t p ho
    exact .trans hsplit (.trans (Eqv.add_zero_left (.zero_scale _)) (raw_coeff_zero (strip b t p) hnext))
termination_by countMonos p

theorem low_degree_torsion_free [DecidableEq V] (irr : ∀ i, ¬ E i i)
    (hp : Homogeneous d p) (hd : d ≤ 2) (c : Int) (hc : c ≠ 0)
    (h : Eqv E (.scale c p) .zero) : Eqv E p .zero := by
  obtain ⟨q,hq,nq⟩ := low_normal_form irr hp hd
  have hkill : Eqv E (.scale c q) .zero := .trans (.symm (.scale_congr c hq)) h
  have hz : ∀ b t, coeff b t q = 0 := by
    intro b t
    have hinv := lowCoeff_invariant irr b t hkill
    change c * lowCoeff E b t q = 0 at hinv
    rw [lowCoeff_good b t nq] at hinv
    exact (Int.mul_eq_zero.mp hinv).resolve_left hc
  exact .trans hq (raw_coeff_zero q hz)

-- Assemble the exact interval of torsion support, for any graph with an
-- edge and an attained independent-set maximum.  No connectedness needed.
def HasTorsion (E : V → V → Prop) (d : Nat) : Prop :=
  ∃ (p : Expr V) (c : Int), Homogeneous d p ∧ c ≠ 0 ∧
    ¬ Eqv E p .zero ∧ Eqv E (.scale c p) .zero

private theorem independent_perm {s t : List V} (hp : s.Perm t)
    (hi : Independent E s) : Independent E t :=
  ⟨hp.nodup hi.1, fun i h_i j h_j => hi.2 i (hp.mem_iff.mpr h_i) j (hp.mem_iff.mpr h_j)⟩

private theorem independent_sublist {s t : List V} (hp : s.Sublist t)
    (hi : Independent E t) : Independent E s :=
  ⟨hp.nodup hi.1, fun i h_i j h_j => hi.2 i (hp.subset h_i) j (hp.subset h_j)⟩

theorem torsion_iff_interval [DecidableEq V] (irr : ∀ i, ¬ E i i)
    (sym : ∀ i j, E i j → E j i) (alpha d : Nat)
    (bound : ∀ s, Independent E s → s.length ≤ alpha)
    (attained : ∃ s, Independent E s ∧ s.length=alpha)
    (edge : ∃ i j, E i j) : HasTorsion E d ↔ 3 ≤ d ∧ d ≤ alpha+2 := by
  constructor
  · intro ⟨p,c,hp,hc,hn,hkill⟩
    constructor
    · by_cases hd : d ≤ 2
      · exact False.elim (hn (low_degree_torsion_free irr hp hd c hc hkill))
      · omega
    · by_cases hd : alpha+2 < d
      · exact False.elim (hn (high_degree_zero irr alpha bound hp hd))
      · omega
  · intro ⟨hlo,hhi⟩
    obtain ⟨s,hs,hlen⟩ := attained
    have ex : ∃ i ∈ s, ∃ j, E i j := by
      apply Classical.byContradiction
      intro hno
      obtain ⟨u,v,he⟩ := edge
      have hu : u ∉ s := fun hmem => hno ⟨u,hmem,v,he⟩
      have hn : Independent E (u::s) := by
        constructor
        · exact List.nodup_cons.mpr ⟨hu,hs.1⟩
        · intro i hi j hj hij
          rcases List.mem_cons.mp hi with hiEq | hi
          · subst i
            rcases List.mem_cons.mp hj with hjEq | hj
            · subst j
              exact irr u hij
            · exact hno ⟨j,hj,u,sym u j hij⟩
          · exact hno ⟨i,hi,j,hij⟩
      have hb := bound (u::s) hn
      simp at hb
      omega
    obtain ⟨i,hi,j,hij⟩ := ex
    let r := s.erase i
    have hp : s.Perm (i::r) := List.perm_cons_erase hi
    have hir := independent_perm hp hs
    have hr := hp.length_eq
    simp only [List.length_cons] at hr
    let t := r.take (d-3)
    have hsub : (i::t).Sublist (i::r) := (List.take_sublist (d-3) r).cons_cons i
    have ht := independent_sublist hsub hir
    have htlen : 3+t.length=d := by
      dsimp [t]
      rw [List.length_take]
      omega
    obtain ⟨p,hp,hn,hkill⟩ := torsion_witness i j t hij ht
    exact ⟨p,3,htlen ▸ hp,by decide,hn,hkill⟩

-- Literal cycle on N vertices.  The two directed successor orientations
-- give precisely the undirected N-gon for N >= 3.
def CycleEdge (N : Nat) (i j : Fin N) : Prop :=
  i.val+1=j.val ∨ j.val+1=i.val ∨
    (i.val=0 ∧ j.val+1=N) ∨ (j.val=0 ∧ i.val+1=N)

private theorem cycle_irrefl (N : Nat) (hN : 3 ≤ N) (i : Fin N) : ¬ CycleEdge N i i := by
  unfold CycleEdge
  omega

private theorem cycle_sym (N : Nat) (i j : Fin N) : CycleEdge N i j → CycleEdge N j i := by
  unfold CycleEdge
  grind

private def cycSucc (N : Nat) (hN : 0 < N) (i : Fin N) : Fin N :=
  if h : i.val+1<N then ⟨i.val+1,h⟩ else ⟨0,hN⟩

private theorem cycSucc_edge (N : Nat) (hN : 0 < N) (i : Fin N) :
    CycleEdge N i (cycSucc N hN i) := by
  have hi := i.isLt
  unfold cycSucc CycleEdge
  split <;> simp <;> omega

private theorem cycSucc_inj (N : Nat) (hN : 0 < N) (i j : Fin N)
    (he : cycSucc N hN i = cycSucc N hN j) : i=j := by
  have hi := i.isLt
  have hj := j.isLt
  apply Fin.ext
  have hv := congrArg Fin.val he
  unfold cycSucc at hv
  split at hv <;> split at hv <;> simp at hv <;> omega

-- The successor set is disjoint from the independent set, with the same
-- cardinality.  This establishes the upper bound for every N, not a census.
theorem cycle_independence_upper (N : Nat) (hN : 3 ≤ N) (s : List (Fin N))
    (hs : Independent (CycleEdge N) s) : s.length ≤ N/2 := by
  let f := cycSucc N (by omega : 0 < N)
  have hmap : (s.map f).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    exact hs.1.imp (fun hneq he => hneq (cycSucc_inj N (by omega) _ _ he))
  have hdis : ∀ a ∈ s, ∀ b ∈ s.map f, a ≠ b := by
    intro a ha b hb he
    obtain ⟨i,hi,hfi⟩ := List.mem_map.mp hb
    have h := cycSucc_edge N (by omega) i
    change CycleEdge N i (f i) at h
    rw [hfi, ← he] at h
    exact hs.2 i hi a ha h
  have hn := List.nodup_append.mpr ⟨hs.1,hmap,hdis⟩
  have hsub : s ++ s.map f ⊆ List.finRange N := fun _ _ => List.mem_finRange _
  have hlen := hn.length_le_of_subset hsub
  simp at hlen
  omega

private def evenVertex (N : Nat) (i : Fin (N/2)) : Fin N :=
  ⟨2*i.val, by have := i.isLt; omega⟩

-- Explicit alternating independent set of size floor(N/2).
theorem cycle_independence_attained (N : Nat) (_hN : 3 ≤ N) :
    ∃ s : List (Fin N), Independent (CycleEdge N) s ∧ s.length = N/2 := by
  let s := (List.finRange (N/2)).map (evenVertex N)
  refine ⟨s,?_,by simp [s]⟩
  constructor
  · have hn : (List.finRange (N/2)).Nodup := List.nodup_finRange _
    dsimp [s]
    rw [List.Nodup,List.pairwise_map]
    apply hn.imp
    intro i j hneq he
    apply hneq
    apply Fin.ext
    have hv := congrArg Fin.val he
    simp [evenVertex] at hv
    omega
  · intro i hi j hj he
    obtain ⟨a,ha,hai⟩ := List.mem_map.mp hi
    obtain ⟨b,hb,hbj⟩ := List.mem_map.mp hj
    subst i; subst j
    have ha' := a.isLt
    have hb' := b.isLt
    simp [CycleEdge,evenVertex] at he
    omega

-- The complete unbounded support statement for the literal shifted ring
-- of W_(N+1), with the standard degree reversal delta=2v-j external to
-- this presentation.
theorem wheel_torsion_support (N : Nat) (hN : 3 ≤ N) (d : Nat) :
    HasTorsion (CycleEdge N) d ↔ 3 ≤ d ∧ d ≤ N/2+2 := by
  apply torsion_iff_interval (cycle_irrefl N hN) (cycle_sym N) (N/2) d
    (cycle_independence_upper N hN) (cycle_independence_attained N hN)
  exact ⟨⟨0,by omega⟩,⟨1,by omega⟩,Or.inl rfl⟩

theorem wheel_width_arithmetic (N : Nat) (hN : 3 ≤ N) :
    (2*(N+1)-3) - (2*(N+1)-(N/2+2)) = (N+1-3)/2 := by omega

#print axioms high_degree_zero
#print axioms torsion_witness
#print axioms low_degree_torsion_free
#print axioms torsion_iff_interval
#print axioms wheel_torsion_support
#print axioms wheel_width_arithmetic

end ConeWidthAgent78
