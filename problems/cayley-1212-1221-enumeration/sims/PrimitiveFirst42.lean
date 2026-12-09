import Std

/-- Independent literal greedy automata for the three exact binary patterns.
0=A, 1=B, 2=C; the initial last letter 3 is a sentinel. -/
def pfNext (a h b lo hi i x : Nat) : Nat :=
  if i >= a+h+b then i
  else if x == (if i < a || i >= a+h then lo else hi) then i+1 else i

def pfIndex (m i j k l : Nat) : Nat := (((i*m+j)*m+k)*4+l)

def pfCount (a h b n : Nat) : Nat := Id.run do
  let L := a+h+b
  let m := L+1
  let size := m*m*m*4
  let mut dp : Array Nat := (Array.replicate size 0).set! 3 1
  for _ in [:n] do
    let mut dp' : Array Nat := Array.replicate size 0
    for i in [:m] do
      for j in [:m] do
        for k in [:m] do
          for l in [:4] do
            let v := dp[pfIndex m i j k l]!
            if v != 0 then
              for x in [:3] do
                if x != l then
                  let p := pfIndex m (pfNext a h b 0 1 i x)
                    (pfNext a h b 0 2 j x) (pfNext a h b 1 2 k x) x
                  dp' := dp'.set! p (dp'[p]! + v)
    dp := dp'
  let mut s := 0
  for i in [:m] do
    for j in [:m] do
      if i == L || j == L then
        for l in [:3] do
          s := s + dp[pfIndex m i j L l]!
  return s

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pfHeightTwoValues :
  pfCount 1 2 3 13 = 1098 ∧ pfCount 2 2 2 13 = 1098 ∧
  pfCount 1 2 3 14 = 4987 ∧ pfCount 2 2 2 14 = 4986 ∧
  pfCount 1 2 4 16 = 9457 ∧ pfCount 2 2 3 16 = 9455 := by
  native_decide

/-- Doubled leading coefficients of the low-defect prefix polynomials. -/
def pfP (c l : Nat) : Nat :=
  match c,l with
  | 0,1 => 2
  | 1,1 => 6
  | 1,2 => 2
  | 2,1 => 10
  | 2,2 => 5
  | 2,3 => 1
  | _,_ => 0

def pfF (c k : Nat) : Nat := (if k == 0 then 0 else pfP c k) + pfP c (k+1)

def pfG (c r : Nat) : Nat :=
  (List.range 3).foldl (fun acc t =>
    let l := t+1
    acc + pfP c l * (2^t * pfF r l + (2^t-1)*pfF r t)) 0

theorem pfLeadingTables :
  pfF 0 0 = 2 ∧ pfF 0 1 = 2 ∧ pfF 0 2 = 0 ∧
  pfF 1 0 = 6 ∧ pfF 1 1 = 8 ∧ pfF 1 2 = 2 ∧
  pfF 2 0 = 10 ∧ pfF 2 1 = 15 ∧ pfF 2 2 = 6 ∧ pfF 2 3 = 1 ∧
  pfG 2 0 = 30 ∧ pfG 0 2 = 30 ∧ pfG 1 1 = 72 := by decide

/-- Positive separation factor at every height h = d+3. -/
theorem pfPositive (d : Nat) : 6 < 5 * 2^(d+1) := by
  have p : 0 < 2^d := Nat.pow_pos (by decide)
  rw [Nat.pow_succ]
  omega

/-- The two symmetric quadratic coefficients have adjacent difference
2A-B times b-a-1.  Cubic symmetric terms reduce to s times the same factor. -/
theorem pfAdjacentQuadratic (a b A B : Int) :
  (A*(a*a+b*b)+B*a*b) -
  (A*((a+1)*(a+1)+(b-1)*(b-1))+B*(a+1)*(b-1)) =
  (2*A-B)*(b-a-1) := by grind

theorem pfAdjacentCubic (a b U V : Int) :
  (U*(a*a*a+b*b*b)+V*a*b*(a+b)) -
  (U*((a+1)*(a+1)*(a+1)+(b-1)*(b-1)*(b-1))+
      V*(a+1)*(b-1)*(a+b)) = (3*U-V)*(a+b)*(b-a-1) := by grind

#print axioms pfHeightTwoValues
#print axioms pfLeadingTables
#print axioms pfPositive
#print axioms pfAdjacentQuadratic
#print axioms pfAdjacentCubic
