import Std
namespace TwoSavingOrder16

-- Triangular tournament code: bit (j*(j-1)/2+i) says i -> j for i<j.
def arc (code i j : Nat) : Bool :=
  if i < j then code.testBit (j*(j-1)/2+i)
  else if j < i then !(code.testBit (i*(i-1)/2+j)) else false

def exceptional : List Nat := [272769024,369640336,4042007098,4664607696,
  6543655362,17721001217,19378811053,23673446906,34634604544,51560056100]

-- Encode a degree multiset as sum of 10^degree. No carries for nine vertices.
def score (code : Nat) (vs : List Nat) : Nat :=
  vs.foldl (fun total i => total + 10 ^ ((vs.filter (arc code i)).length)) 0

def scores : List Nat := exceptional.map fun code => score code (List.range 9)

def extendCode (code incident : Nat) : Nat := code + incident * 2^36

def deletionScore (code incident v : Nat) : Nat :=
  score (extendCode code incident) ((List.range 10).filter (· != v))

def excludes (code incident : Nat) : Bool :=
  (List.range 9).any fun v => !(scores.contains (deletionScore code incident v))

-- Split by original class; each statement uses all 512 possible incidences.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c0 : (List.range 512).all (excludes 272769024) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c1 : (List.range 512).all (excludes 369640336) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c2 : (List.range 512).all (excludes 4042007098) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c3 : (List.range 512).all (excludes 4664607696) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c4 : (List.range 512).all (excludes 6543655362) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c5 : (List.range 512).all (excludes 17721001217) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c6 : (List.range 512).all (excludes 19378811053) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c7 : (List.range 512).all (excludes 23673446906) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c8 : (List.range 512).all (excludes 34634604544) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c9 : (List.range 512).all (excludes 51560056100) = true := by decide

theorem all_extensions (code incident : Nat) (hc : code ∈ exceptional)
    (hi : incident < 512) : excludes code incident = true := by
  have hmem : incident ∈ List.range 512 := List.mem_range.mpr hi
  have hc' : (List.range 512).all (excludes code) = true := by
    simp only [exceptional, List.mem_cons, List.not_mem_nil, or_false] at hc
    rcases hc with h|h|h|h|h|h|h|h|h|h
    · subst code; exact c0
    · subst code; exact c1
    · subst code; exact c2
    · subst code; exact c3
    · subst code; exact c4
    · subst code; exact c5
    · subst code; exact c6
    · subst code; exact c7
    · subst code; exact c8
    · subst code; exact c9
  exact List.all_eq_true.mp hc' incident hmem

theorem degree_obstruction (code incident : Nat) (hc : code ∈ exceptional)
    (hi : incident < 512) :
    ∃ v, v < 9 ∧ scores.contains (deletionScore code incident v) = false := by
  have h := all_extensions code incident hc hi
  unfold excludes at h
  obtain ⟨v,hv,hs⟩ := List.any_eq_true.mp h
  refine ⟨v, List.mem_range.mp hv, ?_⟩
  cases hscore : scores.contains (deletionScore code incident v) <;> simp_all

-- If rho<=n-6 and 3*rho<=4*excess, a saving of two needs n>=14.
theorem saving_two_order (n rho excess : Nat) (h : rho+6 <= n)
    (hr : 3*rho <= 4*excess) (hs : excess+2 <= rho) : 14 <= n := by omega

#print axioms c0
#print axioms c1
#print axioms c2
#print axioms c3
#print axioms c4
#print axioms c5
#print axioms c6
#print axioms c7
#print axioms c8
#print axioms c9
#print axioms all_extensions
#print axioms degree_obstruction
#print axioms saving_two_order
end TwoSavingOrder16
