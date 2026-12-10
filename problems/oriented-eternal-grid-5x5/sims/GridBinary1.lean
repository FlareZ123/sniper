import GridRect1
namespace EternalGridBinary1
open EternalGrid88 (Wins Indep independent_wins)
open EternalGridRect1
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def dot {r : Nat} (c l : BitVec r) : List Nat → Bool
  | [] => false
  | i::is => (c.getLsbD i && l.getLsbD i) ^^ dot c l is

theorem and_xor (b c e : Bool) : ((b ^^ c) && e) = ((b && e) ^^ (c && e)) := by
  cases b <;> cases c <;> cases e <;> decide

theorem xor_shuffle (a b c d : Bool) : ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem dot_add {r : Nat} (c d l : BitVec r) (is : List Nat) :
    dot (c ^^^ d) l is = (dot c l is ^^ dot d l is) := by
  induction is with
  | nil => rfl
  | cons i is ih => simp only [dot,BitVec.getLsbD_xor,and_xor,ih]; apply xor_shuffle

theorem dot_comm {r : Nat} (c l : BitVec r) (is : List Nat) : dot c l is = dot l c is := by
  induction is with
  | nil => rfl
  | cons i is ih => simp only [dot,ih]; rw [Bool.and_comm]

theorem dot_add_right {r : Nat} (c l d : BitVec r) (is : List Nat) :
    dot c (l ^^^ d) is = (dot c l is ^^ dot c d is) := by
  rw [dot_comm c, dot_add, dot_comm l, dot_comm d]

theorem dot_zero {r : Nat} (c : BitVec r) (is : List Nat) : dot c 0 is = false := by
  induction is with
  | nil => rfl
  | cons i is ih =>
    simp [dot]
    exact ih

def xorSum {V : Type} {r : Nat} (label : V → BitVec r) : List V → BitVec r
  | [] => 0
  | v::vs => label v ^^^ xorSum label vs

def cross {V : Type} {r : Nat} (label : V → BitVec r) (c : BitVec r) (v : V) : Bool :=
  dot c (label v) (List.range r)

theorem dot_sum_false {V : Type} {r : Nat} (label : V → BitVec r) (c : BitVec r) (vs : List V)
    (h : ∀ v ∈ vs, cross label c v = false) : dot c (xorSum label vs) (List.range r) = false := by
  induction vs with
  | nil => exact dot_zero _ _
  | cons v vs ih =>
    have hv := h v (by simp)
    have hr := ih (fun u hu => h u (List.mem_cons_of_mem _ hu))
    simpa [xorSum,dot_add_right,cross,hr] using hv

theorem xor_predecessors {V : Type} {r : Nat} (arc : V → V → Bool) (label : V → BitVec r) (preds : V → List V)
    (hspan : ∀ v, label v = xorSum label (preds v))
    (harc : ∀ v u, u ∈ preds v → u ≠ v ∧ arc u v = true) :
    ∀ e c, cross label c e = true → ∃ f, f ≠ e ∧ arc f e = true ∧ cross label c f = true := by
  classical
  intro e c he
  by_cases h : ∃ f ∈ preds e, cross label c f = true
  · obtain ⟨f,hf,hcf⟩ := h
    exact ⟨f,(harc e f hf).1,(harc e f hf).2,hcf⟩
  · exfalso
    have hall : ∀ f ∈ preds e, cross label c f = false := by
      intro f hf
      cases hcf : cross label c f with
      | false => rfl
      | true => exact False.elim (h ⟨f,hf,hcf⟩)
    have hz := dot_sum_false label c (preds e) hall
    unfold cross at he
    rw [hspan e,hz] at he
    contradiction

theorem binary_wins {V : Type} [DecidableEq V] {r : Nat} (arc : V → V → Bool)
    (label : V → BitVec r) (preds : V → List V)
    (hspan : ∀ v, label v = xorSum label (preds v))
    (harc : ∀ v u, u ∈ preds v → u ≠ v ∧ arc u v = true)
    (init : List V) (hn : init.Nodup)
    (hi : ∀ e ∈ init, cross label (label e) e = true ∧
      ∀ g ∈ init, g ≠ e → cross label (label e) g = false) : Wins arc init.length := by
  have hI : Indep (cross label) init := fun e he => ⟨label e,hi e he⟩
  have hadd : ∀ c d g, cross label (c ^^^ d) g = (cross label c g ^^ cross label d g) :=
    fun c d g => dot_add c d (label g) _
  exact independent_wins arc (cross label) (fun c d => c ^^^ d) hadd (xor_predecessors arc label preds hspan harc) init hn hI

#print axioms binary_wins
end EternalGridBinary1
