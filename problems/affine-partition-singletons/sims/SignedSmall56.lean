import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SignedSmall56

-- All possible failures of the second-moment root bound when b=5,6,
-- r=11,12 and a>=1 singly-bad exceptional sites.
def secondExceptions : Bool :=
  [5,6].all fun b => [11,12].all fun r =>
    let g := r-b
    (List.range b).all fun c =>
      (List.range g).all fun a0 =>
        let a := a0+1
        if 2+2*(b-1-c) < 17-c-a then true
        else (b==5 && r==12 && c==0 && a==7) ||
             (b==6 && c==0 && (a==5 || a==6)) ||
             (b==6 && r==12 && c==1 && a==6)

theorem exact_second_moment_exception_list : secondExceptions = true := by decide

-- Once the second moment agrees, every higher needed Newton moment
-- interpolates strictly below the number of clean sites.
def laterBounds : Bool :=
  [5,6].all fun b => [11,12].all fun r =>
    let g := r-b
    (List.range b).all fun c =>
      (List.range g).all fun a0 =>
        let a := a0+1
        (List.range (g-a)).all fun j0 =>
          let j := j0+3
          decide (j*(j-1)+j*(b-1-c)<(17-c-a)*(j-1))

theorem subsequent_moment_degree_bounds : laterBounds = true := by decide

-- All required moments are within the isolating polynomial degree budget.
def momentBudget : Bool :=
  [5,6].all fun b => [11,12].all fun r =>
    let g := r-b
    (List.range g).all fun a0 =>
      let a := a0+1
      decide (g-a+2 <= 16-b)

theorem needed_moments_available : momentBudget = true := by decide

-- At most one multi-bad crossing and one heavy crossing can be lost when
-- b<=6 and the good completion meets at least five distinct bad sites.
def missingBound : Bool :=
  [5,6].all fun b => [0,1].all fun heavy =>
    (List.range (b-4)).all fun d0 =>
      let d := d0+5
      decide (17-((b-d)+heavy) >= 15)

theorem recovered_good_line_exceeds_cap : missingBound = true := by decide

#print axioms exact_second_moment_exception_list
#print axioms subsequent_moment_degree_bounds
#print axioms needed_moments_available
#print axioms recovered_good_line_exceeds_cap
end SignedSmall56
