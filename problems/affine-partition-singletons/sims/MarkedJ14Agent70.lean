import Std

/-! A kernel-checked integer separator for the exceptional marked histogram.
    Geometric reductions and inherited catalog certificates are separate. -/
namespace MarkedJ14Agent70

def choose2 (x : Nat) : Int := (x : Int) * ((x : Int) - 1) / 2

def localCut (t p1 p3 p5 p6 : Nat) : Int :=
  3 + 20*p1 - 25*p3 - 5*p5 + 8*p6
    + 5*choose2 p1 + 80*choose2 p3 + 4*choose2 p5
    - 11*(p1 : Int)*p3 - 5*(p1 : Int)*p5 - 10*(p3 : Int)*p6
    - (if t = 0 then 19 else 0) - (t : Int)*p1 + 5*(t : Int)*p5
    + (p6 : Int)*p6

def cap (t : Nat) : Nat := if t = 0 then 1 else if t = 1 then 2 else 7

structure Profile where
  t : Nat
  p1 : Nat
  p3 : Nat
  p5 : Nat
  p6 : Nat
  deriving DecidableEq, Repr

def admissible (p : Profile) : Prop :=
  p.t <= 2 ∧ p.p1 + 3*p.p3 + 5*p.p5 + 6*p.p6 = 12+17*p.t ∧
  p.p1+p.p3+p.p5+p.p6 <= 18 ∧
  (p.t ≠ 0 ∨ p.p1+p.p3+p.p5+p.p6 >= 3) ∧
  p.p1+p.p3+p.p5 > 0 ∧ p.p6 <= cap p.t

instance (p : Profile) : Decidable (admissible p) := by unfold admissible; infer_instance

def candidates (t : Nat) : List Profile :=
  (List.range (cap t + 1)).flatMap fun p6 =>
  (List.range ((12+17*t-6*p6)/5+1)).flatMap fun p5 =>
  (List.range ((12+17*t-6*p6-5*p5)/3+1)).map fun p3 =>
    {t, p1 := 12+17*t - (3*p3+5*p5+6*p6), p3, p5, p6}

def profiles (t : Nat) : List Profile := (candidates t).filter fun p => decide (admissible p)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem residual_cut_check0 :
  (profiles 0).all (fun p => decide (0 <= localCut p.t p.p1 p.p3 p.p5 p.p6)) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem residual_cut_check1 :
  (profiles 1).all (fun p => decide (0 <= localCut p.t p.p1 p.p3 p.p5 p.p6)) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem residual_cut_check2 :
  (profiles 2).all (fun p => decide (0 <= localCut p.t p.p1 p.p3 p.p5 p.p6)) = true := by decide

theorem all_admissible_mem (p : Profile) (h : admissible p) : p ∈ profiles p.t := by
  rcases h with ⟨ht, hdeg, hsum, hzero, hpos, hcap⟩
  have hp1 : 12+17*p.t - (3*p.p3+5*p.p5+6*p.p6) = p.p1 := by omega
  apply List.mem_filter.mpr
  refine ⟨?_, by exact decide_eq_true ⟨ht,hdeg,hsum,hzero,hpos,hcap⟩⟩
  unfold candidates
  apply List.mem_flatMap.mpr
  refine ⟨p.p6, List.mem_range.mpr (by omega), ?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨p.p5, List.mem_range.mpr (by omega), ?_⟩
  apply List.mem_map.mpr
  refine ⟨p.p3, List.mem_range.mpr (by omega), ?_⟩
  cases p
  simp_all

theorem local_cut_universal (p : Profile) (h : admissible p) :
    0 <= localCut p.t p.p1 p.p3 p.p5 p.p6 := by
  have hm := all_admissible_mem p h
  have ht := h.1
  have hcase : p.t = 0 ∨ p.t = 1 ∨ p.t = 2 := by omega
  rcases hcase with h0 | h1 | h2
  · rw [h0] at hm
    exact of_decide_eq_true (List.all_eq_true.mp residual_cut_check0 p hm)
  · rw [h1] at hm
    exact of_decide_eq_true (List.all_eq_true.mp residual_cut_check1 p hm)
  · rw [h2] at hm
    exact of_decide_eq_true (List.all_eq_true.mp residual_cut_check2 p hm)

/- For the sole surviving old-separator histogram H=(20,0,14,0,22,13),
   B=(0,0,0,0,1,13), t-type counts (267,32,8), the exact feature sum
   of localCut follows from projective pair incidences. -/
def residualRHS : Int :=
  3*307 + 20*(18*20) - 25*(18*14) - 5*(18*22) + 8*(18*13)
  + 5*choose2 20 + 80*choose2 14 + 4*choose2 22
  - 11*20*14 - 5*20*22 - 10*14*13 - 19*267
  - 3*20 + 5*7*22 + (13*13+17*13)

theorem residual_rhs_strict : residualRHS = -206 := by decide

theorem v4_impossible (m : Nat) (h1 : 9 <= m) (h2 : m <= 8) : False := by omega

theorem v5_mark_has_two_doubles (r : Nat) (h : 10 <= 8+r) : 2 <= r := by omega

theorem v5_incidence_impossible (i : Nat) (h1 : 11*2 <= i) (h2 : i <= 5*4) : False := by omega

theorem bound_v (v : Nat) (h : 170+34*v <= 608) : v <= 12 := by omega

#print axioms residual_cut_check0
#print axioms residual_cut_check1
#print axioms residual_cut_check2
#print axioms local_cut_universal
#print axioms residual_rhs_strict
#print axioms v4_impossible
#print axioms v5_mark_has_two_doubles
#print axioms v5_incidence_impossible
#print axioms bound_v
end MarkedJ14Agent70
