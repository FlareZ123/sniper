import Std

namespace NaplesLuckyPolynomial101

def zeroPoly (n : Nat) : List Nat := List.replicate (n + 1) 0

def onePoly (n : Nat) : List Nat := 1 :: List.replicate n 0

def addPoly : List Nat → List Nat → List Nat
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys => (x + y) :: addPoly xs ys

def shiftPoly (n : Nat) (p : List Nat) : List Nat := 0 :: p.take n

def firstFreeLeft (p : Nat) (occ : List Nat) : Option Nat :=
  if p ≤ 1 then none
  else if occ.contains (p - 1) then firstFreeLeft (p - 1) occ
  else some (p - 1)
termination_by p

def firstFreeRight (n p : Nat) (occ : List Nat) : Option Nat :=
  if p < n then
    if occ.contains (p + 1) then firstFreeRight n (p + 1) occ
    else some (p + 1)
  else none
termination_by n - p

def runPoly (n : Nat) : List Nat → List Nat → List Nat
  | [], _ => onePoly n
  | p :: ps, occ =>
      if occ.contains p then
        let left := match firstFreeLeft p occ with
          | none => zeroPoly n
          | some q => runPoly n ps (q :: occ)
        let right := match firstFreeRight n p occ with
          | none => zeroPoly n
          | some q => runPoly n ps (q :: occ)
        addPoly left right
      else
        shiftPoly n (runPoly n ps (p :: occ))

def countExactly (n : Nat) : List Nat → List Nat → Nat → Nat
  | prefs, occ, k =>
      if k > prefs.length then 0 else
      match prefs with
      | [] => 1
      | p :: ps =>
          if occ.contains p then
            (match firstFreeLeft p occ with
              | none => 0
              | some q => countExactly n ps (q :: occ) k) +
            (match firstFreeRight n p occ with
              | none => 0
              | some q => countExactly n ps (q :: occ) k)
          else if k = 0 then 0
          else
            countExactly n ps (p :: occ) (k - 1)

def countAtLeast (n : Nat) : List Nat → List Nat → Nat → Nat
  | prefs, occ, k =>
      if k > prefs.length then 0 else
      match prefs with
      | [] => 1
      | p :: ps =>
          if occ.contains p then
            (match firstFreeLeft p occ with
              | none => 0
              | some q => countAtLeast n ps (q :: occ) k) +
            (match firstFreeRight n p occ with
              | none => 0
              | some q => countAtLeast n ps (q :: occ) k)
          else
            countAtLeast n ps (p :: occ) (k - 1)

theorem countExactly_le_countAtLeast (n : Nat) (prefs occ : List Nat) (k : Nat) :
    countExactly n prefs occ k ≤ countAtLeast n prefs occ k := by
  induction prefs generalizing occ k with
  | nil =>
      simp [countExactly, countAtLeast]
  | cons p ps ih =>
      by_cases hk : k > ps.length + 1
      · simp [countExactly, countAtLeast, hk]
      · by_cases hp : occ.contains p
        · cases hL : firstFreeLeft p occ <;>
          cases hR : firstFreeRight n p occ <;>
          simp [countExactly, countAtLeast, hk, hp, hL, hR, ih]
        · simp [countExactly, countAtLeast, hk, hp, ih]

theorem countAtLeast_le_pow (n : Nat) (prefs occ : List Nat) (k : Nat)
    (hk : k ≤ prefs.length) :
    countAtLeast n prefs occ k ≤ 2 ^ (prefs.length - k) := by
  induction prefs generalizing occ k with
  | nil =>
      have hk0 : k = 0 := by simp at hk; omega
      subst k
      simp [countAtLeast]
  | cons p ps ih =>
      have hguard : ¬ k > ps.length + 1 := by omega
      by_cases hp : occ.contains p
      · by_cases hk' : k ≤ ps.length
        · cases hL : firstFreeLeft p occ with
          | none =>
              cases hR : firstFreeRight n p occ with
              | none =>
                  simp [countAtLeast, hguard, hp, hL, hR]
              | some qR =>
                  simp [countAtLeast, hguard, hp, hL, hR]
                  have hrec := ih (occ := qR :: occ) (k := k) hk'
                  have hpow : 2 ^ (ps.length - k) ≤ 2 ^ (ps.length + 1 - k) := by
                    have hexp : ps.length + 1 - k = ps.length - k + 1 := by omega
                    rw [hexp, pow_succ]
                    exact Nat.le_mul_of_pos_right _ (by decide)
                  exact le_trans hrec hpow
          | some qL =>
              cases hR : firstFreeRight n p occ with
              | none =>
                  simp [countAtLeast, hguard, hp, hL, hR]
                  have hrec := ih (occ := qL :: occ) (k := k) hk'
                  have hpow : 2 ^ (ps.length - k) ≤ 2 ^ (ps.length + 1 - k) := by
                    have hexp : ps.length + 1 - k = ps.length - k + 1 := by omega
                    rw [hexp, pow_succ]
                    exact Nat.le_mul_of_pos_right _ (by decide)
                  exact le_trans hrec hpow
              | some qR =>
                  simp [countAtLeast, hguard, hp, hL, hR]
                  have hLrec := ih (occ := qL :: occ) (k := k) hk'
                  have hRrec := ih (occ := qR :: occ) (k := k) hk'
                  have hexp : ps.length + 1 - k = ps.length - k + 1 := by omega
                  calc
                    countAtLeast n ps (qL :: occ) k + countAtLeast n ps (qR :: occ) k
                        ≤ 2 ^ (ps.length - k) + 2 ^ (ps.length - k) := Nat.add_le_add hLrec hRrec
                    _ = 2 ^ (ps.length - k + 1) := by simp [pow_succ, Nat.mul_comm]
                    _ = 2 ^ (ps.length + 1 - k) := by rw [hexp]
        · have hkEq : k = ps.length + 1 := by omega
          subst k
          simp [countAtLeast, hp]
      · simp [countAtLeast, hguard, hp]
        have hk' : k - 1 ≤ ps.length := by omega
        have hrec := ih (occ := p :: occ) (k := k - 1) hk'
        by_cases hk0 : k = 0
        · subst k
          have hpow : 2 ^ ps.length ≤ 2 ^ (ps.length + 1) := by
            rw [pow_succ]
            exact Nat.le_mul_of_pos_right _ (by decide)
          exact le_trans hrec hpow
        · have hexp : ps.length - (k - 1) = ps.length + 1 - k := by omega
          simpa [hexp] using hrec

theorem no_zero_lucky_from_empty (n p : Nat) (ps : List Nat) :
    countExactly n (p :: ps) [] 0 = 0 := by
  simp [countExactly]

theorem countExactly_le_pow (n : Nat) (prefs occ : List Nat) (k : Nat)
    (hk : k ≤ prefs.length) :
    countExactly n prefs occ k ≤ 2 ^ (prefs.length - k) := by
  exact Nat.le_trans
    (countExactly_le_countAtLeast n prefs occ k)
    (countAtLeast_le_pow n prefs occ k hk)

def exampleWord : List Nat := [2, 2, 2, 4, 5, 5]

theorem example_coefficients :
    runPoly 6 exampleWord [] = [0, 2, 1, 2, 0, 0, 0] := by
  decide

theorem example_not_log_concave :
    (List.get? (runPoly 6 exampleWord []) 2).getD 0 ^ 2 <
      (List.get? (runPoly 6 exampleWord []) 1).getD 0 *
      (List.get? (runPoly 6 exampleWord []) 3).getD 0 := by
  decide

theorem constant_word_coefficients :
    runPoly 6 [3, 3, 3, 3, 3, 3] [] = [0, 10, 0, 0, 0, 0, 0] := by
  decide

end NaplesLuckyPolynomial101
