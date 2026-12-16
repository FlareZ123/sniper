import Std

namespace UniformCsSlackOne29

/- The sole exceptional Z2 shape is b=3,t=4,k=3,m=5,n=17.
   A grouped transfer reserves masses 4 and 2, leaving three 3-slots.
   The checker uses precisely this reserve condition. -/
structure P where
  a : Nat
  b : Nat
  c : Nat
  deriving DecidableEq, Repr

def P.get (v : P) (i : Nat) : Nat :=
  if i=0 then v.a else if i=1 then v.b else v.c

def P.set (v : P) (i x : Nat) : P :=
  if i=0 then {v with a := x} else if i=1 then {v with b := x} else {v with c := x}

def P.quota (v : P) : Nat := v.a/3+v.b/3+v.c/3

def step (v : P) (i j : Nat) : Option P :=
  let a := v.get i
  let c := v.get j
  if i<3 ∧ j<3 ∧ i≠j ∧ a≥4 ∧ c≥2 ∧
      v.quota≥4+(if a%3=0 then 1 else 0)+(if c%3<2 then 1 else 0) then
    some ((v.set i (a-2)).set j (c+2))
  else none

def follow (v : P) (moves : List (Nat × Nat)) : Option P :=
  match moves with
  | [] => some v
  | (i,j)::ms => (step v i j).bind fun w => follow w ms

theorem followSound {B : Type} (F : P → B)
    (h : ∀ v w i j, step v i j = some w → F v=F w)
    (v w : P) (moves : List (Nat×Nat)) (hm : follow v moves=some w) : F v=F w := by
  induction moves generalizing v with
  | nil => simp [follow] at hm; subst w; rfl
  | cons p ps ih =>
    rcases p with ⟨i,j⟩
    simp only [follow] at hm
    cases he : step v i j with
    | none => simp [he] at hm
    | some u =>
      simp only [he, Option.bind_some] at hm
      exact (h v u i j he).trans (ih u hm)

def allProfiles : List P := (List.range 18).flatMap fun a =>
  (List.range 18).map fun b => ⟨a,b,17-a-b⟩

def admissible (v : P) : Prop := v.a≥2 ∧ v.b≥2 ∧ v.c≥2 ∧ v.a+v.b+v.c=17

def oee (v : P) : Prop := v.a%2=1 ∧ v.b%2=0 ∧ v.c%2=0

def ooo (v : P) : Prop := v.a%2=1 ∧ v.b%2=1 ∧ v.c%2=1

instance (v : P) : Decidable (admissible v) := by unfold admissible; infer_instance
instance (v : P) : Decidable (oee v) := by unfold oee; infer_instance
instance (v : P) : Decidable (ooo v) := by unfold ooo; infer_instance

theorem allProfilesCover (v : P) (hv : admissible v) : v ∈ allProfiles := by
  rcases v with ⟨a,b,c⟩
  simp only [admissible] at hv
  unfold allProfiles
  apply List.mem_flatMap.mpr
  refine ⟨a,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_map.mpr
  refine ⟨b,List.mem_range.mpr (by omega),?_⟩
  have he : 17-a-b=c := by omega
  simp [he]

def candidates (pred : P→Bool) : List P := allProfiles.filter fun v => decide (admissible v) && pred v

def cert (p root : P) (paths : List (P × List (Nat×Nat))) : Bool :=
  paths.any fun u => decide (u.1=p) && decide (follow p u.2=some root)

theorem certSound {B : Type} (F : P→B)
    (h : ∀ v w i j, step v i j = some w → F v=F w)
    (p root : P) (paths : List (P×List (Nat×Nat))) (hc : cert p root paths=true) : F p=F root := by
  obtain ⟨u,_,hu⟩ := List.any_eq_true.mp hc
  have hm := (Bool.and_eq_true _ _).mp hu
  exact followSound F h p root u.2 (of_decide_eq_true hm.2)

def pathsOEE : List (P × List (Nat×Nat)) := [
  (⟨3,2,12⟩, [(2,1), (2,0), (2,0), (1,0), (2,1), (2,0), (1,0)]),
  (⟨3,4,10⟩, [(2,0), (2,0), (1,0), (2,1), (2,0), (1,0)]),
  (⟨3,6,8⟩, [(2,0), (1,0), (1,0), (2,1), (2,0), (1,0)]),
  (⟨3,8,6⟩, [(1,0), (1,0), (1,0), (2,1), (2,0), (1,0)]),
  (⟨3,10,4⟩, [(1,0), (1,0), (2,0), (1,2), (2,0), (1,0)]),
  (⟨3,12,2⟩, [(1,2), (1,0), (1,0), (2,0), (1,2), (2,0), (1,0)]),
  (⟨5,2,10⟩, [(2,1), (2,0), (1,0), (2,1), (2,0), (1,0)]),
  (⟨5,4,8⟩, [(2,0), (1,0), (2,1), (2,0), (1,0)]),
  (⟨5,6,6⟩, [(1,0), (1,0), (2,1), (2,0), (1,0)]),
  (⟨5,8,4⟩, [(1,0), (2,0), (1,2), (2,0), (1,0)]),
  (⟨5,10,2⟩, [(1,2), (1,0), (2,0), (1,2), (2,0), (1,0)]),
  (⟨7,2,8⟩, [(2,1), (1,0), (2,1), (2,0), (1,0)]),
  (⟨7,4,6⟩, [(1,0), (2,1), (2,0), (1,0)]),
  (⟨7,6,4⟩, [(2,0), (1,2), (2,0), (1,0)]),
  (⟨7,8,2⟩, [(1,2), (2,0), (1,2), (2,0), (1,0)]),
  (⟨9,2,6⟩, [(2,1), (2,0), (1,0)]),
  (⟨9,4,4⟩, [(2,0), (1,0)]),
  (⟨9,6,2⟩, [(1,2), (2,0), (1,0)]),
  (⟨11,2,4⟩, [(2,0)]),
  (⟨11,4,2⟩, [(1,0)]),
  (⟨13,2,2⟩, [])
]

def rootOEE : P := ⟨13,2,2⟩
def candOEE := candidates fun p => decide (oee p)
theorem checkOEE : candOEE.all (fun p => cert p rootOEE pathsOEE) = true := by decide
theorem connectedOEE {B : Type} (F : P→B)
    (h : ∀ v w i j, step v i j = some w → F v=F w)
    (p : P) (ha : admissible p) (hp : oee p) : F p = F rootOEE := by
  have hm : p ∈ candOEE := by
    unfold candOEE candidates
    exact List.mem_filter.mpr ⟨allProfilesCover p ha, by simp [ha,hp]⟩
  exact certSound F h p rootOEE pathsOEE (List.all_eq_true.mp checkOEE p hm)

def pathsOOO : List (P × List (Nat×Nat)) := [
  (⟨3,3,11⟩, [(2,1), (2,1), (1,0)]),
  (⟨3,5,9⟩, [(2,1), (1,0)]),
  (⟨3,7,7⟩, [(1,0)]),
  (⟨3,9,5⟩, [(1,2), (1,0)]),
  (⟨3,11,3⟩, [(1,2), (1,2), (1,0)]),
  (⟨5,3,9⟩, [(2,0), (0,1)]),
  (⟨5,5,7⟩, []),
  (⟨5,7,5⟩, [(1,2)]),
  (⟨5,9,3⟩, [(0,2), (1,2), (1,0)]),
  (⟨7,3,7⟩, [(0,1)]),
  (⟨7,5,5⟩, [(0,2)]),
  (⟨7,7,3⟩, [(1,2), (0,2)]),
  (⟨9,3,5⟩, [(0,2), (0,1)]),
  (⟨9,5,3⟩, [(1,2), (0,2), (0,1)]),
  (⟨11,3,3⟩, [(0,2), (0,2), (0,1)])
]

def rootOOO : P := ⟨5,5,7⟩
def candOOO := candidates fun p => decide (ooo p)
theorem checkOOO : candOOO.all (fun p => cert p rootOOO pathsOOO) = true := by decide
theorem connectedOOO {B : Type} (F : P→B)
    (h : ∀ v w i j, step v i j = some w → F v=F w)
    (p : P) (ha : admissible p) (hp : ooo p) : F p = F rootOOO := by
  have hm : p ∈ candOOO := by
    unfold candOOO candidates
    exact List.mem_filter.mpr ⟨allProfilesCover p ha, by simp [ha,hp]⟩
  exact certSound F h p rootOOO pathsOOO (List.all_eq_true.mp checkOOO p hm)

/- For a one-singleton all-odd profile, the only unsafe repeated
   counts are 3 and 13, and one grouped move eliminates the 3. -/
theorem escapeSingletonA : step ⟨1,3,13⟩ 2 1 = some ⟨1,5,11⟩ := by decide
theorem escapeSingletonB : step ⟨1,13,3⟩ 1 2 = some ⟨1,11,5⟩ := by decide

#print axioms followSound
#print axioms allProfilesCover
#print axioms certSound
#print axioms checkOEE
#print axioms connectedOEE
#print axioms checkOOO
#print axioms connectedOOO
#print axioms escapeSingletonA
#print axioms escapeSingletonB

end UniformCsSlackOne29
