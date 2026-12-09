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

theorem countExactly_all_lucky_eq_one_iff (n : Nat) (prefs occ : List Nat) :
    countExactly n prefs occ prefs.length = 1 ↔
      prefs.Nodup ∧ ∀ p ∈ prefs, p ∉ occ := by
  induction prefs generalizing occ with
  | nil => simp [countExactly]
  | cons p ps ih =>
      by_cases hp : occ.contains p
      · simp [countExactly, hp]
      · have hp' : p ∉ occ := by simpa using hp
        simp [countExactly, hp, ih, hp', List.nodup_cons]

theorem nodup_length_le_of_mem_Icc (n : Nat) (l : List Nat)
    (hn : l.Nodup) (hpos : 0 < n)
    (hb : ∀ x ∈ l, x ∈ Finset.Icc 1 n) : l.length ≤ n := by
  have hsub : l.toFinset ⊆ Finset.Icc 1 n := by
    intro x hx
    have hx' : x ∈ l := by simpa using hx
    exact hb x hx'
  have hcard : l.toFinset.card = l.length := List.toFinset_card_of_nodup hn
  have hle : l.toFinset.card ≤ (Finset.Icc 1 n).card := Finset.card_le_card hsub
  have hIcc : (Finset.Icc 1 n).card = n := by
    simp [Nat.succ_le_iff, hpos]
  omega

theorem not_both_suffix_all_lucky
    (n : Nat) (occ ps : List Nat) (q r : Nat)
    (hOccNodup : occ.Nodup) (hpos : 0 < n)
    (hOccBound : ∀ x ∈ occ, x ∈ Finset.Icc 1 n)
    (hPsBound : ∀ x ∈ ps, x ∈ Finset.Icc 1 n)
    (hLen : occ.length + ps.length + 2 = n + 1)
    (hqBound : q ∈ Finset.Icc 1 n) (hrBound : r ∈ Finset.Icc 1 n)
    (hqOcc : q ∉ occ) (hrOcc : r ∉ occ) (hqr : q ≠ r) :
    ¬ (countExactly n ps (q :: occ) ps.length = 1 ∧
       countExactly n ps (r :: occ) ps.length = 1) := by
  intro hboth
  have hL := (countExactly_all_lucky_eq_one_iff n ps (q :: occ)).1 hboth.1
  have hR := (countExactly_all_lucky_eq_one_iff n ps (r :: occ)).1 hboth.2
  have hQR : (q :: r :: occ).Nodup := by
    simp [List.nodup_cons, hOccNodup, hqOcc, hrOcc, hqr]
  have hdisj : ∀ x ∈ ps, x ∉ q :: r :: occ := by
    intro x hx
    have hxq : x ≠ q := by
      intro heq
      apply hL.2 x hx
      simp [heq]
    have hxr : x ≠ r := by
      intro heq
      apply hR.2 x hx
      simp [heq]
    have hxocc : x ∉ occ := by
      intro hmem
      apply hL.2 x hx
      simp [hmem]
    simp [List.mem_cons, hxq, hxr, hxocc]
  have hCombined : (ps ++ q :: r :: occ).Nodup := by
    rw [List.nodup_append]
    exact ⟨hL.1, hQR, hdisj⟩
  have hBound : ∀ x ∈ ps ++ q :: r :: occ, x ∈ Finset.Icc 1 n := by
    intro x hx
    simp only [List.mem_append, List.mem_cons] at hx
    rcases hx with hx | hx | hx | hx
    · exact hPsBound x hx
    · simpa [hx] using hqBound
    · simpa [hx] using hrBound
    · exact hOccBound x hx
  have hSize : (ps ++ q :: r :: occ).length = n + 1 := by
    simp
    omega
  have hLe := nodup_length_le_of_mem_Icc n (ps ++ q :: r :: occ)
    hCombined hpos hBound
  omega

