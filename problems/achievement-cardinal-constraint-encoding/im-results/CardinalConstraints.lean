import Std

namespace CardinalConstraints

set_option maxHeartbeats 1000000

def bit (b : Bool) : Int := if b then 1 else 0

theorem bit_bounds (b : Bool) : 0 ≤ bit b ∧ bit b ≤ 1 := by cases b <;> decide

theorem bit_inj {a b : Bool} (h : bit a = bit b) : a = b := by
  cases a <;> cases b <;> simp_all [bit]

theorem bit_diff_bounds (a b : Bool) : -1 ≤ bit a - bit b ∧ bit a - bit b ≤ 1 := by
  have ha := bit_bounds a
  have hb := bit_bounds b
  omega

theorem bit_diff_ne {a b : Bool} (h : a ≠ b) : bit a - bit b ≠ 0 := by
  intro e
  apply h
  apply bit_inj
  omega

-- The two cross-group equations are incompatible with nonzero changes
-- in both groups, for ANY signs, and not only in a finite search.
theorem conflict (a b p m : Int)
    (ha : -1 ≤ a ∧ a ≤ 1) (hb : -1 ≤ b ∧ b ≤ 1)
    (hp : -1 ≤ p ∧ p ≤ 1) (hm : -1 ≤ m ∧ m ≤ 1)
    (ep : p = a+b) (em : m = a-b) : a = 0 ∨ b = 0 := by omega

structure Param where
  grp : Nat
  slot : Fin (grp+1)
  deriving DecidableEq

structure CrossPair where
  a : Param
  b : Param
  ord : a.grp < b.grp

structure Config where
  p : Param → Bool
  pos : CrossPair → Bool
  neg : CrossPair → Bool

def plusInv (x : Config) (e : CrossPair) : Int :=
  bit (x.pos e) - bit (x.p e.a) - bit (x.p e.b)

def minusInv (x : Config) (e : CrossPair) : Int :=
  bit (x.neg e) - bit (x.p e.a) + bit (x.p e.b)

def Same (x y : Config) : Prop := ∀ e : CrossPair, plusInv x e = plusInv y e ∧ minusInv x e = minusInv y e

theorem same_refl (x : Config) : Same x x := fun _ => ⟨rfl,rfl⟩
theorem same_symm {x y : Config} (h : Same x y) : Same y x := fun e => ⟨(h e).1.symm,(h e).2.symm⟩
theorem same_trans {x y z : Config} (h : Same x y) (k : Same y z) : Same x z :=
  fun e => ⟨(h e).1.trans (k e).1,(h e).2.trans (k e).2⟩

-- A difference vector in a fiber is determined by the parameter changes.
theorem config_eq_of_params {x y : Config} (h : Same x y) (hp : ∀ a, x.p a = y.p a) : x = y := by
  have p : x.p = y.p := funext hp
  have pos : x.pos = y.pos := by
    funext e
    apply bit_inj
    have he := (h e).1
    simp only [plusInv,p] at he
    omega
  have neg : x.neg = y.neg := by
    funext e
    apply bit_inj
    have he := (h e).2
    simp only [minusInv,p] at he
    omega
  cases x; cases y; simp_all

-- Every changed parameter in one difference belongs to a single group.
theorem no_cross_lt {x y : Config} (h : Same x y) {a b : Param} (hab : a.grp < b.grp)
    (ha : x.p a ≠ y.p a) (hb : x.p b ≠ y.p b) : False := by
  let e : CrossPair := ⟨a,b,hab⟩
  have ep : bit (x.pos e)-bit (x.p a)-bit (x.p b) = bit (y.pos e)-bit (y.p a)-bit (y.p b) := (h e).1
  have em : bit (x.neg e)-bit (x.p a)+bit (x.p b) = bit (y.neg e)-bit (y.p a)+bit (y.p b) := (h e).2
  have ha' := bit_diff_ne ha
  have hb' := bit_diff_ne hb
  have hc := conflict (bit (x.p a)-bit (y.p a)) (bit (x.p b)-bit (y.p b))
    (bit (x.pos e)-bit (y.pos e)) (bit (x.neg e)-bit (y.neg e))
    (bit_diff_bounds _ _) (bit_diff_bounds _ _) (bit_diff_bounds _ _) (bit_diff_bounds _ _)
    (by omega) (by omega)
  rcases hc with h0 | h0
  · exact ha' h0
  · exact hb' h0

theorem changes_one_group {x y : Config} (h : Same x y) {a b : Param}
    (ha : x.p a ≠ y.p a) (hb : x.p b ≠ y.p b) : a.grp = b.grp := by
  rcases Nat.lt_trichotomy a.grp b.grp with lt | eq | gt
  · exact False.elim (no_cross_lt h lt ha hb)
  · exact eq
  · exact False.elim (no_cross_lt h gt hb ha)

-- Crucial stronger property: two distinct alternatives to the same
-- representation cannot be in different groups either.
theorem fiber_one_group {x y z : Config} (h : Same x y) (k : Same x z) {a b : Param}
    (ha : x.p a ≠ y.p a) (hb : x.p b ≠ z.p b) : a.grp = b.grp := by
  apply Classical.byContradiction
  intro hn
  have hby : x.p b = y.p b := by
    apply Classical.byContradiction
    intro hby
    exact hn (changes_one_group h ha hby)
  have haz : x.p a = z.p a := by
    apply Classical.byContradiction
    intro haz
    exact hn (changes_one_group k haz hb)
  have hya : y.p a ≠ z.p a := by
    rw [← haz]
    exact Ne.symm ha
  have hyb : y.p b ≠ z.p b := by rwa [← hby]
  exact hn (changes_one_group (same_trans (same_symm h) k) hya hyb)

-- Given any nontrivial alternative, the entire fiber injects into a
-- single finite Boolean cube of explicitly bounded dimension.
theorem fiber_projection_injective {x y : Config} (h : Same x y) (a : Param)
    (ha : x.p a ≠ y.p a) {z w : Config} (hz : Same x z) (hw : Same x w)
    (hp : ∀ i : Fin (a.grp+1), z.p ⟨a.grp,i⟩ = w.p ⟨a.grp,i⟩) : z = w := by
  apply config_eq_of_params (same_trans (same_symm hz) hw)
  intro b
  by_cases hb : b.grp = a.grp
  · cases b with
    | mk g i => simp only at hb; subst g; exact hp i
  · have hzb : x.p b = z.p b := by
      apply Classical.byContradiction
      intro hn
      exact hb (fiber_one_group hz h hn ha)
    have hwb : x.p b = w.p b := by
      apply Classical.byContradiction
      intro hn
      exact hb (fiber_one_group hw h hn ha)
    exact hzb.symm.trans hwb

theorem nontrivial_has_changed_param {x y : Config} (h : Same x y) (hne : x ≠ y) : ∃ a : Param, x.p a ≠ y.p a := by
  apply Classical.byContradiction
  intro hn
  apply hne
  apply config_eq_of_params h
  intro a
  apply Classical.byContradiction
  intro ha
  exact hn ⟨a,ha⟩

-- Exact witnesses: the arbitrary j+1 parameter bits of group j are
-- all free, and every auxiliary bit is explicitly supplied.
def groupBit (j : Nat) (u : Fin (j+1) → Bool) (a : Param) : Bool :=
  if h : a.grp = j then u (Fin.cast (congrArg (fun n : Nat => n+1) h) a.slot) else false

def groupConfig (j : Nat) (u : Fin (j+1) → Bool) : Config where
  p := groupBit j u
  pos := fun e => groupBit j u e.a || groupBit j u e.b
  neg := fun e => if e.b.grp = j then !(groupBit j u e.b) else groupBit j u e.a

def zeroConfig (j : Nat) : Config := groupConfig j (fun _ => false)

theorem group_same (j : Nat) (u : Fin (j+1) → Bool) : Same (zeroConfig j) (groupConfig j u) := by
  intro e
  by_cases ha : e.a.grp = j
  · have hb : e.b.grp ≠ j := by have hh := e.ord; omega
    simp [plusInv,minusInv,zeroConfig,groupConfig,groupBit,ha,hb,bit]
  · by_cases hb : e.b.grp = j
    · simp [plusInv,minusInv,zeroConfig,groupConfig,groupBit,ha,hb,bit]
      split <;> simp_all
    · simp [plusInv,minusInv,zeroConfig,groupConfig,groupBit,ha,hb,bit]

theorem group_config_injective (j : Nat) {u v : Fin (j+1) → Bool}
    (h : groupConfig j u = groupConfig j v) : u = v := by
  funext i
  have he := congrArg (fun c : Config => c.p ⟨j,i⟩) h
  simpa [groupConfig,groupBit] using he

-- No other representations are hidden in the exhibited fiber: it is
-- literally equivalent to the entire finite Boolean cube.
theorem group_config_surjective (j : Nat) (z : Config) (h : Same (zeroConfig j) z) :
    ∃ u : Fin (j+1) → Bool, groupConfig j u = z := by
  let u : Fin (j+1) → Bool := fun i => z.p ⟨j,i⟩
  let a : Param := ⟨j,⟨0,by omega⟩⟩
  let t : Fin (j+1) → Bool := fun _ => true
  have ha : (zeroConfig j).p a ≠ (groupConfig j t).p a := by
    simp [zeroConfig,groupConfig,groupBit,a,t]
  refine ⟨u, ?_⟩
  apply fiber_projection_injective (group_same j t) a ha (group_same j u) h
  intro i
  simp [a,groupConfig,groupBit,u]

-- Second construction, one plus equation for every pair. It admits
-- one positive and one negative change, but never two of either sign.
structure OrderedPair where
  a : Nat
  b : Nat
  ord : a < b

structure CountConfig where
  p : Nat → Bool
  v : OrderedPair → Bool

def countInv (x : CountConfig) (e : OrderedPair) : Int := bit (x.v e)-bit (x.p e.a)-bit (x.p e.b)
def CountSame (x y : CountConfig) : Prop := ∀ e, countInv x e = countInv y e

theorem count_eq_of_params {x y : CountConfig} (h : CountSame x y) (hp : ∀ i, x.p i = y.p i) : x = y := by
  have p : x.p = y.p := funext hp
  have v : x.v = y.v := by
    funext e
    apply bit_inj
    have he := h e
    simp only [countInv,p] at he
    omega
  cases x; cases y; simp_all

def delta (x y : CountConfig) (i : Nat) : Int := bit (y.p i)-bit (x.p i)

theorem no_same_sign_lt {x y : CountConfig} (h : CountSame x y) {a b : Nat} (hab : a < b)
    (ha : delta x y a = delta x y b) (hn : delta x y a ≠ 0) : False := by
  let e : OrderedPair := ⟨a,b,hab⟩
  have he : bit (x.v e)-bit (x.p a)-bit (x.p b) = bit (y.v e)-bit (y.p a)-bit (y.p b) := h e
  have hv := bit_diff_bounds (y.v e) (x.v e)
  have hp := bit_diff_bounds (y.p a) (x.p a)
  unfold delta at ha hn
  omega

theorem unique_sign_change {x y : CountConfig} (h : CountSame x y) {a b : Nat}
    (he : delta x y a = delta x y b) (hn : delta x y a ≠ 0) : a = b := by
  rcases Nat.lt_trichotomy a b with lt | eq | gt
  · exact False.elim (no_same_sign_lt h lt he hn)
  · exact eq
  · exact False.elim (no_same_sign_lt h gt he.symm (by rwa [← he]))

-- A direct countable code for all differences in a fiber.
noncomputable def signIndex (x y : CountConfig) (s : Int) : Option Nat := by
  classical
  exact if h : ∃ i, delta x y i = s then some (Classical.choose h) else none

theorem signIndex_spec {x y : CountConfig} (h : CountSame x y) {s : Int} (hs : s ≠ 0) (i : Nat) :
    signIndex x y s = some i ↔ delta x y i = s := by
  classical
  unfold signIndex
  split
  · rename_i hEx
    have he := Classical.choose_spec hEx
    constructor
    · intro hi
      have hh : Classical.choose hEx = i := Option.some.inj hi
      simpa [hh] using he
    · intro hi
      congr 1
      exact unique_sign_change h (he.trans hi.symm) (by rwa [he])
  · rename_i hn
    constructor
    · intro hi; contradiction
    · intro hi; exact False.elim (hn ⟨i,hi⟩)

noncomputable def fiberCode (x y : CountConfig) : Option Nat × Option Nat :=
  (signIndex x y 1, signIndex x y (-1))

theorem fiber_code_injective {x y z : CountConfig} (hy : CountSame x y) (hz : CountSame x z)
    (hc : fiberCode x y = fiberCode x z) : y = z := by
  apply count_eq_of_params (fun e => (hy e).symm.trans (hz e))
  intro i
  have hp := congrArg Prod.fst hc
  have hm := congrArg Prod.snd hc
  have h1 : delta x y i = 1 ↔ delta x z i = 1 := by
    rw [← signIndex_spec hy (by decide : (1:Int) ≠ 0) i, ← signIndex_spec hz (by decide : (1:Int) ≠ 0) i]
    exact Iff.of_eq (congrArg (fun a => a = some i) hp)
  have h2 : delta x y i = -1 ↔ delta x z i = -1 := by
    rw [← signIndex_spec hy (by decide : (-1:Int) ≠ 0) i, ← signIndex_spec hz (by decide : (-1:Int) ≠ 0) i]
    exact Iff.of_eq (congrArg (fun a => a = some i) hm)
  have hyb := bit_diff_bounds (y.p i) (x.p i)
  have hzb := bit_diff_bounds (z.p i) (x.p i)
  unfold delta at h1 h2
  apply bit_inj
  omega

def countZero : CountConfig := ⟨fun _ => false, fun _ => false⟩
def countWitness (n : Nat) : CountConfig where
  p := fun i => i == n
  v := fun e => e.a == n || e.b == n

theorem count_witness_same (n : Nat) : CountSame countZero (countWitness n) := by
  intro e
  have hab := e.ord
  by_cases ha : e.a = n <;> by_cases hb : e.b = n
  · omega
  · simp [countInv,countZero,countWitness,bit,ha,hb]
  · simp [countInv,countZero,countWitness,bit,ha,hb]
  · simp [countInv,countZero,countWitness,bit,ha,hb]

theorem count_witness_injective {m n : Nat} (h : countWitness m = countWitness n) : m = n := by
  have he := congrArg (fun x : CountConfig => x.p m) h
  simpa [countWitness] using he.symm

-- Base-five scalar encoding: a bounded integer row cannot be canceled
-- by the tail. This exact finite inequality is uniform in tail length.
def rowValue : List Int → Int
  | [] => 0
  | d :: ds => d * (5 : Int)^ds.length + rowValue ds

theorem row_tail_bound (ds : List Int) (h : ∀ d ∈ ds, -3 ≤ d ∧ d ≤ 3) :
    -3*((5:Int)^ds.length-1) ≤ 4*rowValue ds ∧
    4*rowValue ds ≤ 3*((5:Int)^ds.length-1) := by
  induction ds with
  | nil => simp [rowValue]
  | cons d ds ih =>
    have hd := h d (by simp)
    have hds := ih (fun z hz => h z (by simp [hz]))
    have hp : 0 ≤ (5:Int)^ds.length := Int.pow_nonneg (by decide)
    have hl := Int.mul_le_mul_of_nonneg_right hd.1 hp
    have hu := Int.mul_le_mul_of_nonneg_right hd.2 hp
    simp only [rowValue,List.length_cons,Int.pow_succ]
    omega

theorem first_nonzero_row_gap (d : Int) (ds : List Int)
    (h : ∀ z ∈ ds, -3 ≤ z ∧ z ≤ 3) (hd : d ≠ 0) :
    (5:Int)^ds.length+3 ≤ 4*rowValue (d::ds) ∨
    4*rowValue (d::ds) ≤ -((5:Int)^ds.length+3) := by
  have ht := row_tail_bound ds h
  have hp : 0 ≤ (5:Int)^ds.length := Int.pow_nonneg (by decide)
  by_cases hpos : 1 ≤ d
  · have hm := Int.mul_le_mul_of_nonneg_right hpos hp
    left
    simp only [rowValue] at *
    omega
  · have hneg : d ≤ -1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_right hneg hp
    right
    simp only [rowValue] at *
    omega

#print axioms conflict
#print axioms config_eq_of_params
#print axioms no_cross_lt
#print axioms changes_one_group
#print axioms fiber_one_group
#print axioms fiber_projection_injective
#print axioms nontrivial_has_changed_param
#print axioms group_same
#print axioms group_config_injective
#print axioms group_config_surjective
#print axioms count_eq_of_params
#print axioms unique_sign_change
#print axioms signIndex_spec
#print axioms fiber_code_injective
#print axioms count_witness_same
#print axioms count_witness_injective
#print axioms row_tail_bound
#print axioms first_nonzero_row_gap

end CardinalConstraints
