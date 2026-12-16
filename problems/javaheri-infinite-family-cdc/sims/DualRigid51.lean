import Std

namespace DualRigid51

/-- The nonzero cut types on a triangle are determined by its three distances. -/
theorem triangle_unique (a b c a' b' c' : Nat)
    (h01 : a+b = a'+b') (h02 : a+c = a'+c') (h12 : b+c = b'+c') :
    a=a' ∧ b=b' ∧ c=c' := by omega

/-- Seven unoriented nontrivial cuts of K4: four singletons and three 2+2 splits.
    `t01` represents 01|23, `t02` represents 02|13, `t03` represents 03|12. -/
structure Counts where
  s0 : Int
  s1 : Int
  s2 : Int
  s3 : Int
  t01 : Int
  t02 : Int
  t03 : Int
  deriving DecidableEq

def Counts.nonneg (x : Counts) : Prop :=
  0 ≤ x.s0 ∧ 0 ≤ x.s1 ∧ 0 ≤ x.s2 ∧ 0 ≤ x.s3 ∧
  0 ≤ x.t01 ∧ 0 ≤ x.t02 ∧ 0 ≤ x.t03

def Counts.d01 (x : Counts) : Int := x.s0+x.s1+x.t02+x.t03
def Counts.d02 (x : Counts) : Int := x.s0+x.s2+x.t01+x.t03
def Counts.d03 (x : Counts) : Int := x.s0+x.s3+x.t01+x.t02
def Counts.d12 (x : Counts) : Int := x.s1+x.s2+x.t01+x.t02
def Counts.d13 (x : Counts) : Int := x.s1+x.s3+x.t01+x.t03
def Counts.d23 (x : Counts) : Int := x.s2+x.s3+x.t02+x.t03

def Counts.sameMetric (x y : Counts) : Prop :=
  x.d01=y.d01 ∧ x.d02=y.d02 ∧ x.d03=y.d03 ∧
  x.d12=y.d12 ∧ x.d13=y.d13 ∧ x.d23=y.d23

def Counts.shift (x : Counts) (k : Int) : Counts :=
  ⟨x.s0+k,x.s1+k,x.s2+k,x.s3+k,x.t01-k,x.t02-k,x.t03-k⟩

/-- The complete integral kernel of the 6 x 7 cut-incidence matrix. -/
theorem k4_kernel (x y : Counts) (h : x.sameMetric y) :
    y = x.shift (y.s0-x.s0) := by
  rcases x with ⟨a,b,c,d,p,q,r⟩
  rcases y with ⟨A,B,C,D,P,Q,R⟩
  simp [Counts.sameMetric,Counts.d01,Counts.d02,Counts.d03,Counts.d12,
    Counts.d13,Counts.d23] at h
  simp [Counts.shift]
  omega

/-- Every integer shift preserves all six distances. -/
theorem k4_shift_metric (x : Counts) (k : Int) : x.sameMetric (x.shift k) := by
  simp [Counts.sameMetric,Counts.shift,Counts.d01,Counts.d02,Counts.d03,
    Counts.d12,Counts.d13,Counts.d23]
  omega

/-- Zero in a singleton coordinate and in a 2+2 coordinate forbids all nonzero shifts.
    Here the designated zero coordinates are s0 and t03; the other cases are relabelings. -/
theorem k4_tight_triangle_unique (x y : Counts) (hx : x.nonneg) (hy : y.nonneg)
    (hm : x.sameMetric y) (ht : x.d01+x.d02=x.d12) : x=y := by
  have hk := k4_kernel x y hm
  have hxs : x.s0=0 ∧ x.t03=0 := by
    simp [Counts.nonneg,Counts.d01,Counts.d02,Counts.d12] at hx ht
    omega
  have hys : y.s0=0 ∧ y.t03=0 := by
    simp [Counts.sameMetric] at hm
    simp [Counts.nonneg,Counts.d01,Counts.d02,Counts.d12] at hy ht hm
    omega
  have hz : y.s0-x.s0=0 := by omega
  rw [hz] at hk
  cases x
  simp [Counts.shift] at hk
  exact hk.symm

/-- The 12 triangle slacks, divided by two, are exactly the 12 sums s_i+t_j. -/
theorem k4_all_slacks (x : Counts) :
    x.d01+x.d02-x.d12=2*(x.s0+x.t03) ∧
    x.d01+x.d03-x.d13=2*(x.s0+x.t02) ∧
    x.d02+x.d03-x.d23=2*(x.s0+x.t01) ∧
    x.d01+x.d12-x.d02=2*(x.s1+x.t02) ∧
    x.d01+x.d13-x.d03=2*(x.s1+x.t03) ∧
    x.d12+x.d13-x.d23=2*(x.s1+x.t01) ∧
    x.d02+x.d12-x.d01=2*(x.s2+x.t01) ∧
    x.d02+x.d23-x.d03=2*(x.s2+x.t03) ∧
    x.d12+x.d23-x.d13=2*(x.s2+x.t02) ∧
    x.d03+x.d13-x.d01=2*(x.s3+x.t01) ∧
    x.d03+x.d23-x.d02=2*(x.s3+x.t02) ∧
    x.d13+x.d23-x.d12=2*(x.s3+x.t03) := by
  simp [Counts.d01,Counts.d02,Counts.d03,Counts.d12,Counts.d13,Counts.d23]
  omega

/-- If every singleton-plus-pair sum is positive, an integral alternative exists.
    Consequently strict triangle inequalities never yield rigidity on K4. -/
theorem k4_strict_nonunique (x : Counts) (hx : x.nonneg)
    (hp : (0<x.s0+x.t01 ∧ 0<x.s0+x.t02 ∧ 0<x.s0+x.t03) ∧
          (0<x.s1+x.t01 ∧ 0<x.s1+x.t02 ∧ 0<x.s1+x.t03) ∧
          (0<x.s2+x.t01 ∧ 0<x.s2+x.t02 ∧ 0<x.s2+x.t03) ∧
          (0<x.s3+x.t01 ∧ 0<x.s3+x.t02 ∧ 0<x.s3+x.t03)) :
    ∃ y : Counts, y.nonneg ∧ x.sameMetric y ∧ x≠y := by
  by_cases hs : 0<x.s0 ∧ 0<x.s1 ∧ 0<x.s2 ∧ 0<x.s3
  · refine ⟨x.shift (-1), ?_, k4_shift_metric x (-1), ?_⟩
    · simp [Counts.nonneg,Counts.shift] at hx ⊢
      omega
    · intro he
      have hh := congrArg Counts.s0 he
      simp [Counts.shift] at hh
      omega
  · have ht : 0<x.t01 ∧ 0<x.t02 ∧ 0<x.t03 := by
      simp [Counts.nonneg] at hx
      omega
    refine ⟨x.shift 1, ?_, k4_shift_metric x 1, ?_⟩
    · simp [Counts.nonneg,Counts.shift] at hx ⊢
      omega
    · intro he
      have hh := congrArg Counts.s0 he
      simp [Counts.shift] at hh
      omega

/-- Equal edge-crossing bits imply consistent orientations on a connected overlap. -/
inductive Reach {V : Type} (adj : V → V → Prop) : V → V → Prop where
  | refl (v : V) : Reach adj v v
  | step {u v z : V} : Reach adj u v → adj v z → Reach adj u z

theorem xor_constant_along {V : Type} {adj : V → V → Prop}
    (p q : V → Bool)
    (h : ∀ u v, adj u v → (p u != p v) = (q u != q v))
    {u v : V} (hr : Reach adj u v) : (p u != q u) = (p v != q v) := by
  induction hr with
  | refl => rfl
  | @step v z _ hv ih =>
    rw [ih]
    have he := h v z hv
    cases hpv : p v <;> cases hpz : p z <;>
      cases hqv : q v <;> cases hqz : q z <;>
      simp_all

theorem overlap_orientable {V : Type} {adj : V → V → Prop}
    (root : V) (p q : V → Bool) (hc : ∀ v, Reach adj root v)
    (h : ∀ u v, adj u v → (p u != p v) = (q u != q v)) :
    (∀ v, p v = q v) ∨ (∀ v, p v = !q v) := by
  by_cases hr : p root = q root
  · left
    intro v
    have hh := xor_constant_along p q h (hc v)
    rw [hr] at hh
    cases hp : p v <;> cases hq : q v <;> simp_all
  · right
    intro v
    have hh := xor_constant_along p q h (hc v)
    cases hpr : p root <;> cases hqr : q root <;>
      cases hp : p v <;> cases hq : q v <;> simp_all

/-- Each cut must cross a path at least as often as it separates its endpoints. -/
def crosses (a b : Bool) : Nat := if a=b then 0 else 1

def pathCross : Bool → List Bool → Nat
  | _, [] => 0
  | a, b::bs => crosses a b + pathCross b bs

def pathEnd : Bool → List Bool → Bool
  | a, [] => a
  | _, b::bs => pathEnd b bs

theorem path_cross_ge (a : Bool) (bs : List Bool) :
    crosses a (pathEnd a bs) ≤ pathCross a bs := by
  induction bs generalizing a with
  | nil => simp [pathEnd,pathCross,crosses]
  | cons b bs ih =>
    have h := ih b
    change crosses a (pathEnd b bs) ≤ crosses a b + pathCross b bs
    have ht : crosses a (pathEnd b bs) ≤ crosses a b + crosses b (pathEnd b bs) := by
      generalize pathEnd b bs = c
      cases a <;> cases b <;> cases c <;> decide
    omega

theorem sum_le_of_pointwise {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons y ys ih =>
    have hy := h y (by simp)
    have hys : ∀ x ∈ ys, f x ≤ g x := by
      intro x hx
      exact h x (by simp [hx])
    simp only [List.map_cons,List.sum_cons]
    exact Nat.add_le_add hy (ih hys)

/-- Equality of sums of individual inequalities forces equality term by term. -/
theorem sum_tight_forces_all {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x)
    (hs : (xs.map f).sum=(xs.map g).sum) : ∀ x ∈ xs, f x=g x := by
  induction xs with
  | nil => simp
  | cons y ys ih =>
    have hy := h y (by simp)
    have hys : ∀ x ∈ ys, f x ≤ g x := by
      intro x hx
      exact h x (by simp [hx])
    have hle := sum_le_of_pointwise ys f g hys
    simp only [List.map_cons,List.sum_cons] at hs
    have h1 : f y=g y := by omega
    have h2 : (ys.map f).sum=(ys.map g).sum := by omega
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact h1
    · exact ih hys h2 x hx

#print axioms triangle_unique
#print axioms k4_kernel
#print axioms k4_shift_metric
#print axioms k4_tight_triangle_unique
#print axioms k4_all_slacks
#print axioms k4_strict_nonunique
#print axioms xor_constant_along
#print axioms overlap_orientable
#print axioms path_cross_ge
#print axioms sum_tight_forces_all

end DualRigid51
