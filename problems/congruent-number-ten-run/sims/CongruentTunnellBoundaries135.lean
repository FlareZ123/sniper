import CongruentTriangles135
import CongruentTunnell8783193A135
import CongruentTunnell8783193B135
import CongruentTunnell2195801A135
import CongruentTunnell2195801B135

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CongruentTunnell135

theorem exact_boundary_counts :
    (solutionList 8783193 8).length=6048 ∧
    (solutionList 8783193 32).length=2888 ∧
    (solutionList 2195801 8).length=8528 ∧
    (solutionList 2195801 32).length=4204 :=
  ⟨count8783193_8,count8783193_32,count2195801_8,count2195801_32⟩

theorem first_boundary_fails :
    (solutionList 8783193 8).length ≠ 2*(solutionList 8783193 32).length := by
  simpa only [count8783193_8,count8783193_32] using
    (by decide : (6048 : Nat) ≠ 2*2888)

theorem second_boundary_part_fails :
    (solutionList 2195801 8).length ≠ 2*(solutionList 2195801 32).length := by
  simpa only [count2195801_8,count2195801_32] using
    (by decide : (8528 : Nat) ≠ 2*4204)

theorem boundary_squarefree_parts :
    CongruentRun135.NoSquareDivisor 8783193 ∧
    CongruentRun135.NoSquareDivisor 2195801 ∧
    8783204=2195801*2^2 ∧ 8783193%2=1 ∧ 2195801%2=1 :=
  ⟨CongruentRun135.squarefree8783193,
   CongruentRun135.squarefree2195801,
   CongruentRun135.boundary_reduction⟩

/-- This transfer makes the external mathematical dependency explicit.
Tunnell's necessary theorem is an argument, not an added axiom. -/
theorem exclude_squarefree_parts_of_tunnell
    (necessary : ∀ n : Nat, 0 < n → n%2=1 →
      CongruentRun135.NoSquareDivisor n → CongruentRun135.Congruent n →
      (solutionList n 8).length=2*(solutionList n 32).length) :
    ¬ CongruentRun135.Congruent 8783193 ∧
    ¬ CongruentRun135.Congruent 2195801 := by
  constructor
  · intro h
    exact first_boundary_fails
      (necessary 8783193 (by decide) (by decide) CongruentRun135.squarefree8783193 h)
  · intro h
    exact second_boundary_part_fails
      (necessary 2195801 (by decide) (by decide) CongruentRun135.squarefree2195801 h)


private theorem scale_pair_product (a b q : Rat) :
    (a*q)*(b*q)=(a*b)*(q*q) := by
  calc
    (a*q)*(b*q)=a*(q*(b*q)) := Rat.mul_assoc a q (b*q)
    _=a*((q*b)*q) := congrArg (fun t : Rat => a*t) (Rat.mul_assoc q b q).symm
    _=a*((b*q)*q) := by rw [Rat.mul_comm q b]
    _=a*(b*(q*q)) := congrArg (fun t : Rat => a*t) (Rat.mul_assoc b q q)
    _=(a*b)*(q*q) := (Rat.mul_assoc a b (q*q)).symm

/-- Dividing each of three positive rational sides by two divides area by
four; this connects the upper original boundary to its squarefree part. -/
theorem upper_boundary_scale_back
    (h : CongruentRun135.Congruent 8783204) :
    CongruentRun135.Congruent 2195801 := by
  rcases h with ⟨a,b,c,ha,hb,hc,hpy,harea⟩
  let q : Rat := mkRat 1 2
  have hq : 0 < q := by
    change 0 < (mkRat 1 2 : Rat)
    decide +kernel
  refine ⟨a*q,b*q,c*q,Rat.mul_pos ha hq,Rat.mul_pos hb hq,Rat.mul_pos hc hq,?_,?_⟩
  · calc
      (a*q)*(a*q)+(b*q)*(b*q)=(a*a)*(q*q)+(b*b)*(q*q) := by
        rw [scale_pair_product a a q,scale_pair_product b b q]
      _=(a*a+b*b)*(q*q) := (Rat.add_mul (a*a) (b*b) (q*q)).symm
      _=(c*c)*(q*q) := congrArg (fun v : Rat => v*(q*q)) hpy
      _=(c*q)*(c*q) := (scale_pair_product c c q).symm
  · calc
      (a*q)*(b*q)=(a*b)*(q*q) := scale_pair_product a b q
      _=(2*(8783204 : Rat))*(q*q) := congrArg (fun v : Rat => v*(q*q)) harea
      _=2*(2195801 : Rat) := by
        change (2*(8783204 : Rat))*((mkRat 1 2)*(mkRat 1 2))=2*(2195801 : Rat)
        decide +kernel

theorem raw_boundaries_noncongruent_of_tunnell
    (necessary : ∀ n : Nat, 0 < n → n%2=1 →
      CongruentRun135.NoSquareDivisor n → CongruentRun135.Congruent n →
      (solutionList n 8).length=2*(solutionList n 32).length) :
    ¬ CongruentRun135.Congruent 8783193 ∧
    ¬ CongruentRun135.Congruent 8783204 := by
  have h := exclude_squarefree_parts_of_tunnell necessary
  exact ⟨h.1,fun hraw => h.2 (upper_boundary_scale_back hraw)⟩

#print axioms exact_boundary_counts
#print axioms first_boundary_fails
#print axioms second_boundary_part_fails
#print axioms boundary_squarefree_parts
#print axioms exclude_squarefree_parts_of_tunnell
#print axioms upper_boundary_scale_back
#print axioms raw_boundaries_noncongruent_of_tunnell

end CongruentTunnell135
