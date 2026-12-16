import Std
import Std.Tactic

namespace OrbitSupport15

-- A directed gap from a higher exponent to a lower exponent.
def Gap (a b : Nat) : Prop := b+2 <= a

def Closed {I : Type} (ex : I -> Nat) (S : I -> Prop) : Prop :=
  forall i j, S i -> Gap (ex i) (ex j) -> S j

theorem gap_trans {a b c : Nat} (h : Gap a b) (k : Gap b c) : Gap a c := by
  unfold Gap at *; omega

theorem gap_irrefl (a : Nat) : ¬ Gap a a := by unfold Gap; omega

-- From the family of support slices with greatest elements (which in the
-- group proof is exactly Closed), recover the directed gap relation.
theorem recover_gap {I : Type} (ex : I -> Nat) (i j : I) (ne : i ≠ j) :
    Gap (ex i) (ex j) ↔ forall S : I -> Prop, Closed ex S -> S i -> S j := by
  constructor
  · intro h S hs hi; exact hs i j hi h
  · intro h
    let S : I -> Prop := fun k => k=i ∨ Gap (ex i) (ex k)
    have cl : Closed ex S := by
      intro k l hk kl
      rcases hk with eq|g
      · subst k; exact Or.inr kl
      · exact Or.inr (gap_trans g kl)
    rcases h S cl (Or.inl rfl) with eq|g
    · exact False.elim (ne eq.symm)
    · exact g

-- A bipartition can give independent factors only if it cuts no gap.
theorem closed_both_iff_no_cross {I : Type} (ex : I -> Nat) (S : I -> Prop) :
    (Closed ex S ∧ Closed ex (fun i=>¬ S i)) ↔
    (forall i j, Gap (ex i) (ex j) -> (S i ↔ S j)) := by
  constructor
  · rintro ⟨cl,cr⟩ i j g
    constructor
    · intro hi; exact cl i j hi g
    · intro hj
      apply Classical.byContradiction
      intro ni
      exact cr i j ni g hj
  · intro h
    exact ⟨fun i j hi g=>(h i j g).mp hi,
      fun i j ni g hj=>ni ((h i j g).mpr hj)⟩

-- If the spread is at least three, every exponent has an undirected gap
-- to at least one of the extrema.
theorem large_spread_connected_step {a b c : Nat}
    (ab : b+3 <= a) (lo : b <= c) (hi : c <= a) : Gap a c ∨ Gap c b := by
  unfold Gap; omega

-- In the two-exponent group with a>b, a nonpure cyclic subgroup supported
-- on the high atom is normalized by its two projection-order exponents.
def Mixed (a b u v : Nat) : Prop :=
  1 <= b ∧ b+2 <= a ∧ 1 <= v ∧ v <= b ∧ v < u ∧ u <= a ∧ b-v < a-u

-- Every possible type is parametrized by v in [1,b] and u-v in [1,a-b-1].
theorem mixed_rectangle {a b u v : Nat} (hb : 1 <= b) (hd : b+2 <= a) :
    Mixed a b u v ↔ 1 <= v ∧ v <= b ∧ 1 <= u-v ∧ u-v < a-b := by
  unfold Mixed; omega

theorem mixed_rank_bound {a b u v : Nat} (h : Mixed a b u v) : u <= a-1 := by
  unfold Mixed at h; omega

theorem mixed_tail_bound {a b u v : Nat} (h : Mixed a b u v) : v <= b := h.2.2.2.1

theorem mixed_corner {a b : Nat} (hb : 1 <= b) (hd : b+2 <= a) :
    Mixed a b (a-1) b := by unfold Mixed; omega

-- The rank-j subgroup of a mixed cyclic subgroup is obtained by multiplying
-- a generator by p^(u-j). Its low projection order is p^lowAfter.
def lowAfter (u v j : Nat) : Nat := v-(u-j)

-- The rank-j subgroup is pure high iff the low projection vanishes or is
-- divisible enough to be eliminated. Under Mixed the second possibility
-- cannot occur while that projection is nonzero.
def PureAfter (a b u v j : Nat) : Prop :=
  lowAfter u v j = 0 ∨ a-j <= b-lowAfter u v j

theorem pure_cutoff {a b u v j : Nat} (h : Mixed a b u v) (hj : j <= u) :
    PureAfter a b u v j ↔ j <= u-v := by
  unfold Mixed at h
  unfold PureAfter lowAfter
  omega

theorem cutoff_attained {a b u v : Nat} (h : Mixed a b u v) :
    u-v <= u ∧ PureAfter a b u v (u-v) := by
  have le : u-v <= u := Nat.sub_le _ _
  exact ⟨le,(pure_cutoff h le).mpr (Nat.le_refl _)⟩

-- The intrinsic observable is the pair (rank, largest pure-high rank below).
def Observable (a b u c : Nat) : Prop := Exists fun v => Mixed a b u v ∧ c=u-v

theorem observable_bounds {a b u c : Nat} (h : Observable a b u c) :
    u <= a-1 ∧ u-c <= b := by
  rcases h with ⟨v,hv,eq⟩
  have R := mixed_rank_bound hv
  have V := mixed_tail_bound hv
  unfold Mixed at hv
  omega

theorem observable_corner {a b : Nat} (hb : 1 <= b) (hd : b+2 <= a) :
    Observable a b (a-1) (a-1-b) := ⟨b,mixed_corner hb hd,rfl⟩

-- Equality of the observable sets forces both exponent parameters, not just
-- their unordered values or their difference. All variables are unbounded.
theorem exponent_rigidity {a b a' b' : Nat}
    (hb : 1 <= b) (hd : b+2 <= a) (hb' : 1 <= b') (hd' : b'+2 <= a')
    (eq : forall u c, Observable a b u c ↔ Observable a' b' u c) :
    a=a' ∧ b=b' := by
  have L := observable_bounds ((eq _ _).mp (observable_corner hb hd))
  have R := observable_bounds ((eq _ _).mpr (observable_corner hb' hd'))
  omega

-- Once exponent and intrinsic maximal rank of the support slice are known,
-- multiplicity is unique (the rank is exponent times multiplicity).
theorem multiplicity_rigidity {a m n : Nat} (ha : 0 < a) (h : a*m=a*n) : m=n := by
  exact Nat.eq_of_mul_eq_mul_left ha h

#print axioms recover_gap
#print axioms closed_both_iff_no_cross
#print axioms large_spread_connected_step
#print axioms mixed_rectangle
#print axioms pure_cutoff
#print axioms cutoff_attained
#print axioms observable_bounds
#print axioms exponent_rigidity
#print axioms multiplicity_rigidity
end OrbitSupport15
