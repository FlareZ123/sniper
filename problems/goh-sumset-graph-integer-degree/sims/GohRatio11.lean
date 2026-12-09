import Std

namespace GohRatio11

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem general_square (m s : Int) :
    2400 * (600*m*m - 469*m*s + 92*s*s) =
      (1200*m-469*s)*(1200*m-469*s)+839*s*s := by
  grind

theorem elementary_square (m s : Int) :
    81*(6*s*s - 44*m*s + 81*m*m) = (81*m-22*s)*(81*m-22*s)+2*s*s := by
  grind

theorem square_nonnegative (a : Int) : 0 ≤ a*a := by
  by_cases h : 0 ≤ a
  · exact Int.mul_nonneg h h
  · have h2 : a ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos h2 h2

theorem general_positive (m s : Int) (hs : 0 < s) :
    0 < 600*m*m - 469*m*s + 92*s*s := by
  have h := general_square m s
  have h1 : 0 ≤ (1200*m-469*s)*(1200*m-469*s) := square_nonnegative _
  have h2 : 0 < s*s := Int.mul_pos hs hs
  grind

theorem general_ratio (m n s d h N : Int)
    (hm : 2 ≤ m) (hs : 0 < s) (hh : 0 < h) (hd : 0 ≤ d)
    (hk : 2*m+n-1 ≤ s) (hc : d ≤ h*n) (hN : h*s+d ≤ N) :
    200*m*d < 23*N*s := by
  have hg := general_positive m s hs
  have hbase : 0 < h*s*s := Int.mul_pos (Int.mul_pos hh hs) hs
  by_cases hb : 200*m ≤ 23*s
  · have h1 := Int.mul_le_mul_of_nonneg_right hb hd
    have h2 := Int.mul_le_mul_of_nonneg_right hN (Int.le_of_lt hs)
    grind
  · have ha : 0 ≤ 200*m-23*s := by omega
    have hn : 2*n ≤ 2*s-3*m := by omega
    have hnd := Int.mul_le_mul_of_nonneg_left hn (Int.le_of_lt hh)
    have he : 2*d ≤ h*(2*s-3*m) := by grind
    have hmult := Int.mul_le_mul_of_nonneg_left he ha
    have hp := Int.mul_pos hh hg
    have h2 := Int.mul_le_mul_of_nonneg_right hN (Int.le_of_lt hs)
    grind

theorem elementary_poly (m s : Int) (hs : 0 < s) (hm : 0 ≤ m) (hms : 2*m ≤ s) :
    0 < 6*s*s*s - 44*m*s*s + 101*m*m*s - 60*m*m*m := by
  by_cases h : 3*m ≤ s
  · have h1 := elementary_square m s
    have h2 := square_nonnegative (81*m-22*s)
    have h3 := Int.mul_pos hs hs
    have h4 : 0 < 6*s*s - 44*m*s + 81*m*m := by grind
    have h5 := Int.mul_pos hs h4
    have h6 := Int.mul_nonneg (Int.mul_nonneg hm hm) (show 0 ≤ s-3*m by omega)
    grind
  · let y := 3*m-s
    have hy : 0 ≤ y := by dsimp [y]; omega
    have hys : 2*y ≤ s := by dsimp [y]; omega
    have h1 : 0 < s*s*s := Int.mul_pos (Int.mul_pos hs hs) hs
    have h2 := Int.mul_nonneg (Int.mul_nonneg (Int.le_of_lt hs) (Int.le_of_lt hs)) hy
    have h3 := Int.mul_nonneg (Int.mul_nonneg hy hy) (show 0 ≤ 123*s-60*y by omega)
    have he : 27*(6*s*s*s - 44*m*s*s + 101*m*m*s - 60*m*m*m) =
        9*s*s*s+30*s*s*y+y*y*(123*s-60*y) := by dsimp [y]; grind
    grind

theorem elementary_ratio (m n s d q : Int)
    (hm : 3 ≤ m) (hn : 1 ≤ n) (hs : 0 < s) (hd : 0 ≤ d)
    (hk : 2*m+n-1 ≤ s) (hi : m*n ≤ s*(n-d)) (hq : s+d ≤ q) :
    12*m*d < q*s := by
  have hms : 2*m ≤ s := by omega
  have hbase := Int.mul_pos hs hs
  by_cases hb : 12*m ≤ s
  · have h1 := Int.mul_le_mul_of_nonneg_right hb hd
    have h2 := Int.mul_le_mul_of_nonneg_right hq (Int.le_of_lt hs)
    grind
  · have ha : 0 ≤ 12*m-s := by omega
    have hsn : 0 ≤ s-m := by omega
    have hn3 : 3*n ≤ 3*s-5*m := by omega
    have h1 := Int.mul_le_mul_of_nonneg_left hn3 hsn
    have h2 : 3*s*d ≤ (s-m)*(3*s-5*m) := by grind
    have h3 := Int.mul_le_mul_of_nonneg_left h2 ha
    have h4 := elementary_poly m s hs (by omega) hms
    have h5 := Int.mul_le_mul_of_nonneg_right hq (Int.le_of_lt hs)
    have h6 : (12*m-s)*d < s*s := by
      by_cases hh : s*s ≤ (12*m-s)*d
      · have hm2 := Int.mul_le_mul_of_nonneg_left hh (show 0 ≤ 3*s by omega)
        grind
      · omega
    grind

-- Each row contains (q, b, c, lower bound on s, upper bound on d).
abbrev Row := Nat × Nat × Nat × Nat × Nat

def rows (N : Nat) : List Row :=
  ((List.range (N+1)).filter (fun q => q ≥ 2 && N % q == 0)).flatMap fun q =>
    let h := N/q
    (List.range q).flatMap fun b =>
      (List.range q).filterMap fun c =>
        let s := 2*b+c-1
        if b ≥ 1 && c ≥ 1 && s < q then
          let d := min (h*c-1) (h*(q-s))
          some (q,b,c,s,if q == 5 && b == 1 && c == 2 then min h d else d)
        else none

def bound3 (N : Nat) : Bool :=
  (rows N).all fun (_,b,_,s,d) => 6*b*d ≤ (N-3)*s

def bound4 (N : Nat) : Bool :=
  (rows N).all fun (_,b,_,s,d) => 8*b*d ≤ (N-4)*s

def bound12 (N : Nat) : Bool :=
  (rows N).all fun (_,b,_,s,d) => 12*b*d ≤ N*s

def equal3 (N : Nat) : List Row :=
  (rows N).filter fun (_,b,_,s,d) => 6*b*d == (N-3)*s

def equal4 (N : Nat) : List Row :=
  (rows N).filter fun (_,b,_,s,d) => 8*b*d == (N-4)*s

theorem small3_bound : [3,6,9,12,15].all bound3 = true := by decide

theorem small3_equal :
    (equal3 6 == [(3,1,1,2,1),(6,1,3,4,2)] &&
     equal3 9 == [(3,1,1,2,2)] &&
     equal3 12 == [(3,1,1,2,3)] &&
     equal3 15 == [(3,1,1,2,4)]) = true := by decide

theorem small4_bound : [16,20,28,32,40,44].all bound4 = true := by decide

theorem small4_equal :
    [16,20,28,32,40,44].all (fun N => equal4 N == [(4,1,1,2,N/4-1)]) = true := by decide

theorem small12_bound : [4,8].all bound12 = true := by decide

-- In the order-five quotient every two distinct nonzero indices have
-- a forbidden sum (including doubles), after one is scaled to 1.
theorem five_two : ∀ b : Fin 5, b.val ≠ 0 → b.val ≠ 1 →
    (1+1)%5 ∈ [0,1,b.val] ∨ (b.val+b.val)%5 ∈ [0,1,b.val] ∨
    (1+b.val)%5 ∈ [0,1,b.val] := by decide

#print axioms general_square
#print axioms elementary_square
#print axioms square_nonnegative
#print axioms general_positive
#print axioms general_ratio
#print axioms elementary_poly
#print axioms elementary_ratio
#print axioms small3_bound
#print axioms small3_equal
#print axioms small4_bound
#print axioms small4_equal
#print axioms small12_bound
#print axioms five_two

end GohRatio11
