import Std

/-!
Mod-3 sign coherence for the wheel-contracted prime-block core.

Interpret false as residue 1 mod 3 and true as residue 2 mod 3.
Every edge into the forced set F flips these two colors. A path from a
core row u to a forced vertex y that exits to a target v with 3 | h_v
must end at color 1. Thus the contraction sign (-1)^depth is exactly
the row sign determined by the color of u.

This file formalizes the parity and integer-sum core of that argument.
The number-theoretic hypotheses connecting prime gaps, effective orders,
and mod-3 residues are proved in the accompanying manuscript, not
asserted as a Lean formalization of the full determinant conjecture.
-/

def primeColorAfter (b : Bool) : Nat → Bool
  | 0 => b
  | n + 1 => !(primeColorAfter b n)

def rowSign (b : Bool) : Int := if b then -1 else 1

def pathSign : Nat → Int
  | 0 => 1
  | n + 1 => -pathSign n

theorem primeColorAfter_parity (b : Bool) (n : Nat) :
    primeColorAfter b n = (if n % 2 = 0 then b else !b) := by
  induction n with
  | zero => simp [primeColorAfter]
  | succ n ih =>
      simp only [primeColorAfter]
      rw [ih]
      by_cases h : n % 2 = 0
      · simp [h]
        omega
      · have h' : n % 2 = 1 := by omega
        simp [h']
        omega

theorem row_sign_alternation (b : Bool) (n : Nat) :
    rowSign (primeColorAfter b n) = rowSign b * pathSign n := by
  induction n with
  | zero => simp [primeColorAfter, pathSign]
  | succ n ih =>
      simp only [primeColorAfter, pathSign]
      have hf : rowSign (!primeColorAfter b n) = -rowSign (primeColorAfter b n) := by
        cases primeColorAfter b n <;> simp [rowSign]
      rw [hf, ih]
      simp [Int.mul_neg]

theorem sign_coherence_of_terminal_color (b : Bool) (n : Nat)
    (hend : primeColorAfter b n = false) :
    rowSign b * pathSign n = 1 := by
  have h := row_sign_alternation b n
  rw [hend] at h
  simpa [rowSign] using h.symm

def signedPathSum : List Nat → Int
  | [] => 0
  | n :: ns => pathSign n + signedPathSum ns

theorem sign_coherent_path_sum (b : Bool) (ns : List Nat)
    (hend : ∀ n ∈ ns, primeColorAfter b n = false) :
    rowSign b * signedPathSum ns = ns.length := by
  induction ns with
  | nil => simp [signedPathSum]
  | cons n ns ih =>
      have hn := sign_coherence_of_terminal_color b n (hend n (by simp))
      have htail : ∀ k ∈ ns, primeColorAfter b k = false := by
        intro k hk
        exact hend k (by simp [hk])
      have ht := ih htail
      simp only [signedPathSum, List.length_cons]
      rw [Int.mul_add, hn, ht]
      omega

def contractedColumn (direct : Bool) (ns : List Nat) : Int :=
  (if direct then 1 else 0) + signedPathSum ns

theorem contracted_D_column_exact (b direct : Bool) (ns : List Nat)
    (hdirect : direct = true → b = false)
    (hend : ∀ n ∈ ns, primeColorAfter b n = false) :
    rowSign b * contractedColumn direct ns = (if direct then 1 else 0) + ns.length := by
  have hpaths := sign_coherent_path_sum b ns hend
  unfold contractedColumn
  rw [Int.mul_add, hpaths]
  by_cases hd : direct = true
  · have hb := hdirect hd
    simp [hd, hb, rowSign]
  · simp [hd]

theorem contracted_D_column_nonnegative (b direct : Bool) (ns : List Nat)
    (hdirect : direct = true → b = false)
    (hend : ∀ n ∈ ns, primeColorAfter b n = false) :
    0 ≤ rowSign b * contractedColumn direct ns := by
  rw [contracted_D_column_exact b direct ns hdirect hend]
  omega

theorem even_length_of_closed_flip_path (b : Bool) (n : Nat)
    (hclosed : primeColorAfter b n = b) : n % 2 = 0 := by
  rw [primeColorAfter_parity] at hclosed
  by_cases he : n % 2 = 0
  · exact he
  · have ho : n % 2 = 1 := by omega
    simp [ho] at hclosed

theorem signed_path_target_exact (b c same : Bool) (n : Nat)
    (hexit : primeColorAfter b n = (if same then c else !c)) :
    rowSign b * pathSign n * rowSign c = (if same then 1 else -1) := by
  have h := row_sign_alternation b n
  rw [hexit] at h
  rw [← h]
  cases same <;> cases c <;> simp [rowSign]

def signedExitPathSum : List (Nat × Bool) → Int
  | [] => 0
  | (n, _) :: terms => pathSign n + signedExitPathSum terms

def exitClassSum : List (Nat × Bool) → Int
  | [] => 0
  | (_, same) :: terms => (if same then 1 else -1) + exitClassSum terms

theorem signed_exit_path_sum_exact (b c : Bool) (terms : List (Nat × Bool))
    (hexit : ∀ t ∈ terms, primeColorAfter b t.1 = (if t.2 then c else !c)) :
    rowSign b * signedExitPathSum terms * rowSign c = exitClassSum terms := by
  induction terms with
  | nil => simp [signedExitPathSum, exitClassSum]
  | cons t terms ih =>
      obtain ⟨n, same⟩ := t
      have hn := signed_path_target_exact b c same n (hexit (n, same) (by simp))
      have htail : ∀ t ∈ terms, primeColorAfter b t.1 = (if t.2 then c else !c) := by
        intro q hq
        exact hexit q (by simp [hq])
      have ht := ih htail
      simp only [signedExitPathSum, exitClassSum]
      calc
        rowSign b * (pathSign n + signedExitPathSum terms) * rowSign c
            = rowSign b * pathSign n * rowSign c + rowSign b * signedExitPathSum terms * rowSign c := by
                  rw [Int.mul_add, Int.add_mul]
        _ = (if same then 1 else -1) + exitClassSum terms := by rw [hn, ht]

#print axioms contracted_D_column_exact
#print axioms signed_exit_path_sum_exact
#print axioms even_length_of_closed_flip_path
