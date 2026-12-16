import Std

namespace Linear35

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fact n

def fall (n k : Nat) : Nat := (List.range k).foldl (fun x i => x * (n-i)) 1

def choose (n k : Nat) : Nat := if k ≤ n then fall n k / fact k else 0

theorem pow_le_two_fact (n : Nat) : 2^n ≤ 2*fact n := by
  induction n with
  | zero => decide
  | succ n ih =>
    by_cases h : n = 0
    · subst n; decide
    · calc
        2^(n+1) = 2^n*2 := Nat.pow_succ ..
        _ ≤ (2*fact n)*2 := Nat.mul_le_mul_right 2 ih
        _ ≤ (2*fact n)*(n+1) := Nat.mul_le_mul_left _ (by omega)
        _ = 2*fact (n+1) := by simp [fact, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

theorem step_square (b : Nat) (hb : 2 ≤ b) : 16*(b+1)^2 ≤ 46*b^2 := by
  have h : 2*(b+1) ≤ 3*b := by omega
  have hh := Nat.mul_le_mul h h
  have h4 : 4*(b+1)^2 ≤ 9*b^2 := by
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hh
  omega

theorem all_large (n : Nat) : (n+12)^2 * 16^(n+12) ≤ 46^(n+10) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have hb := step_square (n+12) (by omega)
    have hh := Nat.mul_le_mul_right (16^(n+12)) hb
    calc
      (n+1+12)^2*16^(n+1+12) = (16*(n+12+1)^2)*16^(n+12) := by
        rw [show n+1+12 = n+12+1 by omega, Nat.pow_succ 16 (n+12)]
        ac_rfl
      _ ≤ (46*(n+12)^2)*16^(n+12) := hh
      _ = 46*((n+12)^2*16^(n+12)) := by ac_rfl
      _ ≤ 46*46^(n+10) := Nat.mul_le_mul_left 46 ih
      _ = 46^(n+1+10) := by
        have h : n+1+10 = n+10+1 := by omega
        calc
          46*46^(n+10) = 46^(n+10)*46 := Nat.mul_comm ..
          _ = 46^(n+10+1) := (Nat.pow_succ 46 (n+10)).symm
          _ = 46^(n+1+10) := congrArg (fun x : Nat => 46^x) h.symm

def rowStep (B : Nat) (v : List Nat) : List Nat :=
  (List.range (B+1)).map fun b =>
    (List.range (b+1)).foldl (fun s k => s + choose b k * 2^(k/2) * v[b-k]!) 0

def rows (B J : Nat) : List (List Nat) :=
  ((List.range J).foldl (fun (v, acc) _ =>
    let next := rowStep B (rowStep B v)
    (next, next :: acc)) ((1 :: List.replicate B 0), [])).2.reverse

def evenPays (B h d j z : Nat) : Bool := decide (4*z ≤ 2^(j+d-1)*fall h (B-d))

def oddPays (B h d j : Nat) : Bool :=
  if d < 3 then false else
    decide (choose (2*j+B-2) B * fall h (d-2) +
            choose (2*j+B-2) (B-1) * fall h (d-1) ≤
            fall h (d-1) * fall h (d-2))

def verify (B : Nat) (ends : List Nat) : Bool :=
  let h := 47*B
  let rs := rows B (ends.foldl max 0)
  ends.length == B && (List.range B).all (fun k =>
    let d := k+1
    let J := ends[k]!
    2*B ≤ J &&
      (List.range J).all (fun i => evenPays B h d (i+1) rs[i]![B]! || oddPays B h d (i+1)) &&
      evenPays B h d J rs[J-1]![B]!)

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem finite5 : verify 5 [10,10,10,17,28] = true := by decide
theorem finite6 : verify 6 [12,12,12,12,24,34] = true := by decide
theorem finite7 : verify 7 [14,14,14,14,19,31,41] = true := by decide
theorem finite8 : verify 8 [16,16,16,16,16,27,38,49] = true := by decide
theorem finite9 : verify 9 [18,18,18,18,18,20,34,46,56] = true := by decide
theorem finite10 : verify 10 [20,20,20,20,20,20,29,42,53,64] = true := by decide
theorem finite11 : verify 11 [22,22,22,22,22,22,22,38,50,61,72] = true := by decide

#print axioms pow_le_two_fact
#print axioms all_large
#print axioms finite5
#print axioms finite6
#print axioms finite7
#print axioms finite8
#print axioms finite9
#print axioms finite10
#print axioms finite11

end Linear35
