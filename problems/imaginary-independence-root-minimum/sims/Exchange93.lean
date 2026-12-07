import Std

namespace Exchange93

variable {V : Type}

def Clique (adj : V → V → Prop) (S : V → Prop) : Prop :=
  ∀ ⦃u v⦄, S u → S v → u ≠ v → adj u v

def kept (adj : V → V → Prop) (K A : V → Prop) : V → Prop :=
  fun v => K v ∧ ∀ u, A u → adj u v

def exchanged (adj : V → V → Prop) (K A : V → Prop) : V → Prop :=
  fun v => kept adj K A v ∨ A v

theorem swap_clique {adj : V → V → Prop} {K A : V → Prop}
    (symm : ∀ {u v}, adj u v → adj v u)
    (hk : Clique adj K) (ha : Clique adj A) :
    Clique adj (exchanged adj K A) := by
  intro u v hu hv hne
  rcases hu with hu | hu <;> rcases hv with hv | hv
  · exact hk hu.1 hv.1 hne
  · exact symm (hu.2 v hv)
  · exact hv.2 u hu
  · exact ha hu hv hne

theorem swap_disjoint {adj : V → V → Prop} {K Q A B : V → Prop}
    (hkq : ∀ v, K v → Q v → False)
    (hkb : ∀ v, K v → B v → False)
    (haq : ∀ v, A v → Q v → False)
    (hab : ∀ v, A v → B v → False) :
    ∀ v, exchanged adj K A v → exchanged adj Q B v → False := by
  intro v hv hw
  rcases hv with hv | hv <;> rcases hw with hw | hw
  · exact hkq v hv.1 hw.1
  · exact hkb v hv.1 hw
  · exact haq v hv hw.1
  · exact hab v hv hw

-- The remainder after exchanging both disjoint cliques is exactly the
-- old unexchanged marks plus the removed vertices of each core clique.
theorem remainder {adj : V → V → Prop} {K Q D A B : V → Prop}
    (partition : ∀ v, K v ∨ Q v ∨ D v)
    (hkq : ∀ v, K v → Q v → False)
    (hkd : ∀ v, K v → D v → False)
    (hqd : ∀ v, Q v → D v → False)
    (had : ∀ v, A v → D v) (hbd : ∀ v, B v → D v) (v : V) :
    (¬ exchanged adj K A v ∧ ¬ exchanged adj Q B v) ↔
    (K v ∧ ¬ kept adj K A v) ∨ (Q v ∧ ¬ kept adj Q B v) ∨
    (D v ∧ ¬ A v ∧ ¬ B v) := by
  constructor
  · intro h
    rcases partition v with hk | hq | hd
    · exact Or.inl ⟨hk, fun z => h.1 (Or.inl z)⟩
    · exact Or.inr (Or.inl ⟨hq, fun z => h.2 (Or.inl z)⟩)
    · exact Or.inr (Or.inr ⟨hd, fun z => h.1 (Or.inr z), fun z => h.2 (Or.inr z)⟩)
  · intro h
    rcases h with ⟨hk, hn⟩ | ⟨hq, hn⟩ | ⟨hd, ha, hb⟩
    · exact ⟨fun z => z.elim hn (fun a => hkd v hk (had v a)),
        fun z => z.elim (fun q => hkq v hk q.1) (fun b => hkd v hk (hbd v b))⟩
    · exact ⟨fun z => z.elim (fun k => hkq v k.1 hq) (fun a => hqd v hq (had v a)),
        fun z => z.elim hn (fun b => hqd v hq (hbd v b))⟩
    · exact ⟨fun z => z.elim (fun k => hkd v k.1 hd) ha,
        fun z => z.elim (fun q => hqd v q.1 hd) hb⟩

theorem filter_partition {α : Type} (p : α → Bool) (xs : List α) :
    (xs.filter p).length + (xs.filter (fun x => !p x)).length = xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih => cases h : p a <;> simp [h, List.filter] <;> omega

theorem tight_omission {α : Type} (p : α → Bool) (xs : List α) (a : Nat)
    (tight : (xs.filter p).length + a = xs.length) :
    (xs.filter (fun x => !p x)).length = a := by
  have h := filter_partition p xs
  omega

theorem intersection_lower {α : Type} (p q : α → Bool) (xs : List α) :
    (xs.filter p).length + (xs.filter q).length ≤
    xs.length + (xs.filter (fun x => p x && q x)).length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    cases hp : p a <;> cases hq : q a <;> simp [List.filter, hp, hq] <;> omega

-- In an orbit of ordered exchanges the number of jointly tight pairs is
-- bounded below by the two marginal tight counts minus the orbit size.
-- An upper support deficit delta >= 0 valid on jointly tight pairs can
-- therefore be charged to that lower bound, even if it is negative.
theorem orbit_support (h base j L tk tq delta : Int)
    (deficit_nonneg : 0 ≤ delta) (joint_lower : tk + tq - L ≤ j)
    (support : h + delta * j ≤ base) :
    h + delta * (tk + tq - L) ≤ base := by
  have m := Int.mul_le_mul_of_nonneg_left joint_lower deficit_nonneg
  omega

-- A nonnegative variable with positive coefficient in a residual
-- nonnegative linear form bounded above by zero is forced to vanish.
theorem zero_elimination (a x other : Int) (ha : 0 < a) (hx : 0 ≤ x)
    (ho : 0 ≤ other) (row : a*x + other ≤ 0) : x = 0 := by
  by_cases hn : x = 0
  · exact hn
  · have xp : 0 < x := by omega
    have hp := Int.mul_pos ha xp
    omega

#print axioms swap_clique
#print axioms swap_disjoint
#print axioms remainder
#print axioms filter_partition
#print axioms tight_omission
#print axioms intersection_lower
#print axioms orbit_support
#print axioms zero_elimination

end Exchange93
