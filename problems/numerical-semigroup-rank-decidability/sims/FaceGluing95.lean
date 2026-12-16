import Std

namespace FaceGluing95

abbrev V := Int × Int

def add (u v : V) : V := (u.1+v.1,u.2+v.2)
def sub (u v : V) : V := (u.1-v.1,u.2-v.2)
def smul (k : Int) (v : V) : V := (k*v.1,k*v.2)

structure M2 where
  a : Int
  b : Int
  c : Int
  d : Int

def act (M : M2) (v : V) : V :=
  (M.a*v.1+M.b*v.2,M.c*v.1+M.d*v.2)

def lin : List (Int × V) → V
  | [] => (0,0)
  | (c,v)::xs => add (smul c v) (lin xs)

def mapAct (M : M2) (xs : List (Int × V)) : List (Int × V) :=
  xs.map (fun x => (x.1,act M x.2))

theorem act_add (M : M2) (v w : V) :
    act M (add v w)=add (act M v) (act M w) := by
  cases M; cases v; cases w; simp [act,add]; constructor <;> grind

theorem act_sub (M : M2) (v w : V) :
    act M (sub v w)=sub (act M v) (act M w) := by
  cases M; cases v; cases w; simp [act,sub]; constructor <;> grind

theorem act_smul (M : M2) (c : Int) (v : V) :
    act M (smul c v)=smul c (act M v) := by
  cases M; cases v; simp [act,smul]; constructor <;> grind

theorem lin_act (M : M2) (xs : List (Int × V)) :
    act M (lin xs)=lin (mapAct M xs) := by
  induction xs with
  | nil => simp [lin,mapAct,act]
  | cons x xs ih =>
    rcases x with ⟨c,v⟩
    simp [lin,mapAct] at ih ⊢
    rw [act_add,act_smul,ih]

-- Affine deviation multiplied by a common denominator H.
def deviation (H : Int) (v : V) (xs : List (Int × V)) : V :=
  sub (smul H v) (lin xs)

theorem deviation_act (H : Int) (M : M2) (v : V) (xs : List (Int × V)) :
    deviation H (act M v) (mapAct M xs)=act M (deviation H v xs) := by
  unfold deviation
  rw [act_sub,act_smul,lin_act]

-- A chart correction is an affine function, so it has zero scaled
-- deviation on every shared point with its fixed interpolation coefficients.
abbrev PairAnchors := List (Int × V × V)

def leftAnchors (xs : PairAnchors) : List (Int × V) :=
  xs.map (fun x => (x.1,x.2.1))
def rightAnchors (xs : PairAnchors) : List (Int × V) :=
  xs.map (fun x => (x.1,x.2.2))
def addedAnchors (xs : PairAnchors) : List (Int × V) :=
  xs.map (fun x => (x.1,add x.2.1 x.2.2))

theorem lin_add (xs : PairAnchors) :
    lin (addedAnchors xs)=add (lin (leftAnchors xs)) (lin (rightAnchors xs)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rcases x with ⟨c,v,w⟩
    simp [addedAnchors,leftAnchors,rightAnchors,lin] at ih ⊢
    rw [ih]
    cases v; cases w; simp [add,smul]; constructor <;> grind

theorem deviation_shift (H : Int) (v t : V) (xs : PairAnchors)
    (h : smul H t=lin (rightAnchors xs)) :
    deviation H (add v t) (addedAnchors xs)=deviation H v (leftAnchors xs) := by
  unfold deviation
  rw [lin_add,← h]
  cases v; cases t; simp [sub,smul,add]; constructor <;> grind

-- Exact equality of scaled affine deviations plus corrected anchor
-- agreement is sufficient for equality of the original shared points.
theorem glue_scaled (H : Int) (hH : H ≠ 0) (v w A B : V)
    (hd : sub (smul H v) A=sub (smul H w) B) (ha : A=B) : v=w := by
  subst B
  cases v; cases w; cases A
  simp [sub,smul] at hd
  exact Prod.ext (Int.eq_of_mul_eq_mul_left hH hd.1) (Int.eq_of_mul_eq_mul_left hH hd.2)

theorem corrected_glue (H : Int) (hH : H ≠ 0) (v w t u : V)
    (xs ys : PairAnchors)
    (ht : smul H t=lin (rightAnchors xs))
    (hu : smul H u=lin (rightAnchors ys))
    (hd : deviation H v (leftAnchors xs)=deviation H w (leftAnchors ys))
    (ha : lin (addedAnchors xs)=lin (addedAnchors ys)) :
    add v t=add w u := by
  have h := (deviation_shift H v t xs ht).trans
    (hd.trans (deviation_shift H w u ys hu).symm)
  exact glue_scaled H hH _ _ _ _ h ha

-- Divisibility of scaled affine interpolation can lose at most the
-- chosen common denominator at one gluing step.
def scalarLin : List (Int × Int) → Int
  | [] => 0
  | (c,v)::xs => c*v+scalarLin xs

theorem scalarLin_dvd (B : Int) (xs : List (Int × Int))
    (h : ∀ x ∈ xs, B ∣ x.2) : B ∣ scalarLin xs := by
  induction xs with
  | nil => simp [scalarLin]
  | cons x xs ih =>
    rcases x with ⟨c,v⟩
    have hv : B ∣ v := h (c,v) (by simp)
    have hr : B ∣ scalarLin xs := ih (by
      intro y hy; exact h y (by simp [hy]))
    obtain ⟨a,ha⟩ := hv
    obtain ⟨b,hb⟩ := hr
    refine ⟨c*a+b,?_⟩
    simp [scalarLin,ha,hb]
    grind

theorem interpolation_dvd (H C t : Int) (hH : H ≠ 0)
    (xs : List (Int × Int))
    (h : ∀ x ∈ xs, H*C ∣ x.2)
    (ht : H*t=scalarLin xs) : C ∣ t := by
  obtain ⟨q,hq⟩ := scalarLin_dvd (H*C) xs h
  refine ⟨q,Int.eq_of_mul_eq_mul_left hH ?_⟩
  rw [ht,hq]
  grind

-- In a free abelian quotient, a nonzero fixed target coordinate
-- bounds the multiplier of a variable cyclic generator.
theorem nonzero_target_multiplier (c w n : Int)
    (hw : w ≠ 0) (heq : n*c=w) : n ≠ 0 ∧ n.natAbs ≤ w.natAbs := by
  have hn : n ≠ 0 := by intro h; subst n; simp at heq; exact hw heq.symm
  have hc : c ≠ 0 := by intro h; subst c; simp at heq; exact hw heq.symm
  have hp : 0 < c.natAbs := by omega
  refine ⟨hn,?_⟩
  rw [← heq,Int.natAbs_mul]
  exact Nat.le_mul_of_pos_right _ hp

theorem zero_target_nonzero_coordinate (c n : Int)
    (hc : c ≠ 0) (heq : n*c=0) : n=0 :=
  (Int.mul_eq_zero.mp heq).resolve_right hc

#print axioms act_add
#print axioms act_sub
#print axioms act_smul
#print axioms lin_act
#print axioms deviation_act
#print axioms lin_add
#print axioms deviation_shift
#print axioms glue_scaled
#print axioms corrected_glue
#print axioms scalarLin_dvd
#print axioms interpolation_dvd
#print axioms nonzero_target_multiplier
#print axioms zero_target_nonzero_coordinate

end FaceGluing95
