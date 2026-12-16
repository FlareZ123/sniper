import CyclePathBridge110

namespace PathSupport110
open CycleInvariant110 CyclePathBridge110

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def table (L : List V) : Rule := fun u c => L[5*u.val+c.val]?.getD 0

def f : Rule := table [4,4,4,4,2,2,0,0,0,3,1,0,0,0,3,1,0,0,0,2,3,0,0,0,3]
def g : Rule := table [4,4,4,4,2,4,4,4,0,3,1,0,1,0,3,1,0,1,0,2,1,0,1,0,3]

def cols : List V := [0,1,2,3,4]
def pairs : List (V × V) := cols.flatMap fun a => (cols.filter fun b => a != b).map fun b => (a,b)

def start (u v : V) : Rel := fun c z => (c == v) && (z == u) && u != v

def pairStep (R : Rel) : Rel := step (step R f) g

def stable (u v : V) : Rel := pairStep (pairStep (start u v))

def stableCheck : Bool := cols.all fun u => cols.all fun v =>
  cols.all fun c => cols.all fun z => pairStep (stable u v) c z == stable u v c z

theorem stableCheck_pass : stableCheck = true := by decide +kernel

theorem mem_cols (u : V) : u ∈ cols := by
  rcases cases5 u with rfl|rfl|rfl|rfl|rfl <;> decide

theorem stable_fixed (u v : V) : pairStep (stable u v) = stable u v := by
  funext c z
  have h := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp stableCheck_pass u (mem_cols u)) v (mem_cols v)) c (mem_cols c)) z (mem_cols z)
  exact beq_iff_eq.mp h

def productSupport (fs : List Rule) : Nat := pairs.foldl (fun n (u,v) => n + total (steps (start u v) fs)) 0

def repeated (n : Nat) : List Rule := (List.replicate n [f,g]).flatten

theorem repeated_succ (n : Nat) : repeated (n+1) = [f,g] ++ repeated n := by simp [repeated,List.replicate_succ]

theorem repeated_succ_end (n : Nat) : repeated (n+1) = repeated n ++ [f,g] := by
  induction n with
  | zero => rfl
  | succ n ih =>
    calc
      repeated (n+1+1) = [f,g] ++ repeated (n+1) := repeated_succ _
      _ = [f,g] ++ (repeated n ++ [f,g]) := congrArg (fun l => [f,g] ++ l) ih
      _ = ([f,g] ++ repeated n) ++ [f,g] := by simp
      _ = repeated (n+1) ++ [f,g] := by rw [repeated_succ n]

theorem steps_append (R : Rel) (l r : List Rule) : steps R (l++r) = steps (steps R l) r := by
  simp [steps,List.foldl_append]

theorem stable_repeat (u v : V) (n : Nat) : steps (start u v) (repeated (n+2)) = stable u v := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [show n+1+2 = (n+2)+1 by omega,repeated_succ_end,steps_append,ih]
    exact stable_fixed u v

theorem support_four : productSupport (repeated 2) = 194 := by decide +kernel

theorem support_all_even (n : Nat) : productSupport (repeated (n+2)) = 194 := by
  rw [← support_four]
  unfold productSupport
  have E (u v : V) : steps (start u v) (repeated (n+2)) = steps (start u v) (repeated 2) := by rw [stable_repeat]; rfl
  simp only [E]

def legalCheck (h : Rule) : Bool := cols.all fun u => cols.all fun c => h u c != u && h u c != c

theorem legalCheck_f : legalCheck f = true := by decide +kernel
theorem legalCheck_g : legalCheck g = true := by decide +kernel

theorem legal_of_check (h : Rule) (H : legalCheck h = true) : legal h := by
  intro u c
  have K := List.all_eq_true.mp (List.all_eq_true.mp H u (mem_cols u)) c (mem_cols c)
  simpa [Bool.and_eq_true,bne_iff_ne] using K

theorem legal_tables : legal f ∧ legal g := ⟨legal_of_check f legalCheck_f,legal_of_check g legalCheck_g⟩

theorem start_valid (u v : V) : valid (start u v) := by
  intro c
  by_cases h : u = v
  · simp [start,h]
  · by_cases k : c = v
    · subst c; simp [start,h,Ne.symm h]
    · simp [start,k]

theorem transfer_exact (u v c z : V) (hne : u ≠ v) (fs : List Rule) :
    steps (start u v) fs c z = true ↔ Chain u v fs z c := by
  rw [steps_chain _ (start_valid u v)]
  constructor
  · rintro ⟨x,y,h,H⟩
    simp [start,hne] at h
    obtain ⟨rfl,rfl⟩ := h
    exact H
  · intro H
    exact ⟨u,v,by simp [start,hne],H⟩

theorem repeated_length (n : Nat) : (repeated n).length = 2*n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [repeated_succ,List.length_append,ih]; simp; omega

#print axioms transfer_exact
#print axioms repeated_length
#print axioms stable_fixed
#print axioms support_all_even
#print axioms legal_tables
end PathSupport110
