import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SignedLarge56

def secondExceptions : Bool :=
  [7,8].all fun b => [11,12].all fun r =>
    let g := r-b
    (List.range b).all fun c =>
      (List.range g).all fun a0 =>
        let a := a0+1
        if 2*(b-c) >= 17-c-a then
          c <= b-5 && a >= 17-2*b+c && 2*(b-c)-(17-c-a) <= b-5
        else true

theorem exact_enumeration_range : secondExceptions = true := by decide

def laterBounds : Bool :=
  [7,8].all fun b => [11,12].all fun r =>
    let g := r-b
    (List.range b).all fun c =>
      (List.range g).all fun a0 =>
        let a := a0+1
        (List.range (g-a)).all fun j0 =>
          let j := j0+3
          decide (j*(j-1)+j*(b-1-c)<(17-c-a)*(j-1))

theorem subsequent_moment_degree_bounds : laterBounds = true := by decide

def momentBudget : Bool :=
  [7,8].all fun b => [11,12].all fun r =>
    let g := r-b
    (List.range b).all fun c =>
      (List.range g).all fun a0 =>
        let a := a0+1
        let u := min (16-b) (17-b-a)
        decide (g-a+2 <= u && u >= 3 && u+b-1-c < 17-c-a && g+1 < 17)

theorem interpolation_and_newton_budget : momentBudget = true := by decide

def missingBound : Bool :=
  [7,8].all fun b => [0,1].all fun heavy =>
    (List.range (b-4)).all fun d0 =>
      let d := d0+5
      decide (17-((b-d)+heavy) >= 13)

theorem recovered_good_line_exceeds_cap : missingBound = true := by decide

#print axioms exact_enumeration_range
#print axioms subsequent_moment_degree_bounds
#print axioms interpolation_and_newton_budget
#print axioms recovered_good_line_exceeds_cap
end SignedLarge56
