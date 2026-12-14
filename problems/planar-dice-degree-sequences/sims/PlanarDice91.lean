import Lean
open Lean.Grind

set_option warningAsError true
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
namespace PlanarDice91
variable {I : Type} [DecidableEq I]

def unit (i k : I) : Int := if i=k then 1 else 0
abbrev SignedUnit (I : Type) := Bool × I
structure Edit (I : Type) where
  pos : Bool
  a : I
  b : I

def evalUnit (u : SignedUnit I) (k : I) : Int :=
  if u.1 then unit u.2 k else -unit u.2 k

def evalEdit (e : Edit I) (k : I) : Int :=
  if e.pos then unit e.a k + unit e.b k else -(unit e.a k + unit e.b k)

def unitsVal (w : List (SignedUnit I)) (k : I) : Int :=
  match w with
  | [] => 0
  | u::v => evalUnit u k + unitsVal v k

def editsVal (w : List (Edit I)) (k : I) : Int :=
  match w with
  | [] => 0
  | e::v => evalEdit e k + editsVal v k

def legal (partner : I → I) (e : Edit I) : Prop := e.pos = true ∨ e.b = partner e.a

def minusTwo (partner : I → I) (a : I) : List (Edit I) :=
  [⟨false,a,partner a⟩,⟨false,a,partner a⟩,⟨true,partner a,partner a⟩]

def correction (partner : I → I) (u : SignedUnit I) : List (Edit I) :=
  if u.1 then [] else minusTwo partner u.2

def pairEdits (partner : I → I) (u v : SignedUnit I) : List (Edit I) :=
  [⟨true,u.2,v.2⟩] ++ correction partner u ++ correction partner v

def compile (partner : I → I) : List (SignedUnit I) → List (Edit I)
  | [] => []
  | [_] => []
  | u::v::w => pairEdits partner u v ++ compile partner w

theorem editsVal_append (a b : List (Edit I)) (k : I) :
    editsVal (a++b) k = editsVal a k + editsVal b k := by
  induction a with
  | nil => simp [editsVal]
  | cons h t ih => simp [editsVal,ih]; omega

theorem minusTwo_legal (partner : I → I) (i : I) : ∀ e ∈ minusTwo partner i, legal partner e := by
  simp [minusTwo,legal]

theorem minusTwo_correct (partner : I → I) (i k : I) :
    editsVal (minusTwo partner i) k = -2 * unit i k := by
  simp [minusTwo,editsVal,evalEdit]; omega

theorem correction_legal (partner : I → I) (u : SignedUnit I) : ∀ e ∈ correction partner u, legal partner e := by
  rcases u with ⟨s,a⟩; cases s
  · exact minusTwo_legal partner a
  · simp [correction]

theorem pair_legal (partner : I → I) (u v : SignedUnit I) : ∀ e ∈ pairEdits partner u v, legal partner e := by
  intro e he
  simp [pairEdits] at he
  rcases he with he | he | he
  · subst e; simp [legal]
  · exact correction_legal partner u e he
  · exact correction_legal partner v e he

theorem pair_correct (partner : I → I) (u v : SignedUnit I) (k : I) :
    editsVal (pairEdits partner u v) k = evalUnit u k + evalUnit v k := by
  rcases u with ⟨s,a⟩; rcases v with ⟨t,b⟩
  cases s <;> cases t <;> simp [pairEdits,correction,editsVal_append,editsVal,evalEdit,evalUnit,minusTwo_correct] <;> omega

theorem pair_length (partner : I → I) (u v : SignedUnit I) :
    (pairEdits partner u v).length <= 7 := by
  rcases u with ⟨s,a⟩; rcases v with ⟨t,b⟩
  cases s <;> cases t <;> simp [pairEdits,correction,minusTwo]

theorem compile_legal (partner : I → I) (w : List (SignedUnit I)) :
    ∀ e ∈ compile partner w, legal partner e := by
  cases w with
  | nil => simp [compile]
  | cons u t =>
    cases t with
    | nil => simp [compile]
    | cons v t =>
      intro e he
      simp only [compile,List.mem_append] at he
      exact he.elim (pair_legal partner u v e) (compile_legal partner t e)
termination_by w.length

theorem compile_correct (partner : I → I) (w : List (SignedUnit I)) (h : w.length % 2 = 0) (k : I) :
    editsVal (compile partner w) k = unitsVal w k := by
  cases w with
  | nil => rfl
  | cons u t =>
    cases t with
    | nil => simp at h
    | cons v t =>
      have ht : t.length % 2 = 0 := by simp at h; omega
      simp only [compile,editsVal_append,pair_correct,compile_correct partner t ht k,unitsVal]
      omega
termination_by w.length

theorem compile_length (partner : I → I) (w : List (SignedUnit I)) :
    2*(compile partner w).length <= 7*w.length := by
  cases w with
  | nil => simp [compile]
  | cons u t =>
    cases t with
    | nil => simp [compile]
    | cons v t =>
      have hp := pair_length partner u v
      have ht := compile_length partner t
      simp [compile]; omega
termination_by w.length

def coeffVal (xs : List (I × Int)) (k : I) : Int :=
  match xs with
  | [] => 0
  | (i,a)::t => a * unit i k + coeffVal t k

def coeffSum (xs : List (I × Int)) : Int :=
  match xs with
  | [] => 0
  | (_,a)::t => a + coeffSum t

def coeffWeight (xs : List (I × Int)) : Nat :=
  match xs with
  | [] => 0
  | (_,a)::t => a.natAbs + coeffWeight t

def unitsFor (i : I) (a : Int) : List (SignedUnit I) :=
  List.replicate a.natAbs (decide (0<=a),i)

def encode (xs : List (I × Int)) : List (SignedUnit I) :=
  match xs with
  | [] => []
  | (i,a)::t => unitsFor i a ++ encode t

theorem unitsVal_append (a b : List (SignedUnit I)) (k : I) :
    unitsVal (a++b) k = unitsVal a k + unitsVal b k := by
  induction a with
  | nil => simp [unitsVal]
  | cons h t ih => simp [unitsVal,ih]; omega

theorem unitsVal_replicate (u : SignedUnit I) (n : Nat) (k : I) :
    unitsVal (List.replicate n u) k = (Int.ofNat n)*evalUnit u k := by
  induction n with
  | zero => simp [unitsVal]
  | succ n ih => simp [List.replicate_succ,unitsVal,ih]; grind

theorem unitsFor_correct (i k : I) (a : Int) :
    unitsVal (unitsFor i a) k = a*unit i k := by
  rw [unitsFor,unitsVal_replicate]
  by_cases h : 0<=a
  · simp [evalUnit,h,Int.natAbs_of_nonneg h]
  · have hn : a <= 0 := by omega
    simp [evalUnit,h,Int.ofNat_natAbs_of_nonpos hn]; grind

theorem encode_correct (xs : List (I × Int)) (k : I) :
    unitsVal (encode xs) k = coeffVal xs k := by
  induction xs with
  | nil => rfl
  | cons h t ih => rcases h with ⟨i,a⟩; simp [encode,coeffVal,unitsVal_append,unitsFor_correct,ih]

theorem encode_length (xs : List (I × Int)) : (encode xs).length = coeffWeight xs := by
  induction xs with
  | nil => rfl
  | cons h t ih => rcases h with ⟨i,a⟩; simp [encode,coeffWeight,unitsFor,ih]

theorem weight_parity (xs : List (I × Int)) :
    (↑(coeffWeight xs) : Int) % 2 = coeffSum xs % 2 := by
  induction xs with
  | nil => rfl
  | cons h t ih =>
    rcases h with ⟨i,a⟩
    simp only [coeffWeight,coeffSum,Int.natCast_add]
    rcases Int.natAbs_eq a with ha | ha <;> omega

/-- The actual integer monoid saturation: every finite coefficient vector
    of even total has a legal nonnegative edit word of length <= 7/2 l1.
    No rational-cone theorem, unbounded search, or finite d restriction. -/
theorem parity_lattice_compile (partner : I → I) (xs : List (I × Int)) (h : coeffSum xs % 2 = 0) :
    ∃ edits : List (Edit I), (∀ e ∈ edits, legal partner e) ∧
      (∀ k, editsVal edits k = coeffVal xs k) ∧ 2*edits.length <= 7*coeffWeight xs := by
  refine ⟨compile partner (encode xs),compile_legal partner (encode xs),?_,?_⟩
  · intro k
    have hp := weight_parity xs
    rw [h] at hp
    have he : (encode xs).length % 2 = 0 := by rw [encode_length]; omega
    exact (compile_correct partner (encode xs) he k).trans (encode_correct xs k)
  · rw [← encode_length]
    exact compile_length partner (encode xs)

#print axioms minusTwo_correct
#print axioms pair_legal
#print axioms pair_correct
#print axioms pair_length
#print axioms compile_legal
#print axioms compile_correct
#print axioms compile_length
#print axioms unitsFor_correct
#print axioms encode_correct
#print axioms encode_length
#print axioms weight_parity
#print axioms parity_lattice_compile
end PlanarDice91

namespace PlanarDiceArithmetic91
-- 2d times the mean excess in the degree-one/two adjusted Euler obstruction.
theorem euler_mean_positive (d : Int) (h : 10 <= d) : 0 < d*d - 11*d + 12 := by
  have h1 : 0 <= (d-10)*(d-10) := Int.mul_nonneg (by omega) (by omega)
  have he : d*d - 11*d + 12 = (d-10)*(d-10)+9*(d-10)+2 := by grind
  omega
-- After multiplication by 10 * 49^3 * 50^4, E[(49/50)^Y] < 1 at d=10.
theorem tilted_moment_exact :
  2*49^2*50^5 + 2*49*50^6 + 50^7 + 49^3*50^4 + 49^4*50^3 + 49^5*50^2 + 49^6*50 + 49^7 <
  (10:Nat)*49^3*50^4 := by decide
#print axioms euler_mean_positive
#print axioms tilted_moment_exact
end PlanarDiceArithmetic91
