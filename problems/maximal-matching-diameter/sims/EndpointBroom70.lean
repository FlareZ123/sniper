import Std

namespace EndpointBroom70

structure Jet where
  n : Int
  q : Int
  deriving DecidableEq, Repr

def add (a b : Jet) : Jet := ⟨a.n+b.n,a.q+b.q⟩
def shift (a : Jet) : Jet := ⟨a.n,a.q+a.n⟩
def scale (k : Int) (a : Jet) : Jet := ⟨k*a.n,k*a.q⟩
def det (a b : Jet) : Int := a.q*b.n-b.q*a.n

def path : Nat → Jet
  | 0 => ⟨1,0⟩
  | 1 => ⟨1,0⟩
  | 2 => ⟨1,1⟩
  | n+3 => shift (add (path (n+1)) (path n))

-- The denominator of every path mean is positive.
theorem path_pos (n : Nat) : 0 < (path n).n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 => decide
    | 1 => decide
    | 2 => decide
    | m+3 =>
      have h1 := ih (m+1) (by omega)
      have h2 := ih m (by omega)
      simp only [path,shift,add]
      omega

-- Algebra of the weighted-mean recurrence, without division.
theorem add_shift_det (a b c : Jet) :
  det (shift (add a b)) (shift (add b c)) =
  det a b + det a c + det b c := by
  simp only [det,shift,add]
  grind

theorem det_chain (a b c : Jet) (hn : 0 < b.n) (ha : 0 < a.n) (hc : 0 < c.n)
    (hab : 0 ≤ det a b) (hbc : 0 ≤ det b c) : 0 ≤ det a c := by
  have h : b.n * det a c = c.n * det a b + a.n * det b c := by
    simp only [det]
    grind
  have h1 : 0 ≤ c.n * det a b := Int.mul_nonneg (by omega) hab
  have h2 : 0 ≤ a.n * det b c := Int.mul_nonneg (by omega) hbc
  have h3 : 0 ≤ b.n * det a c := by omega
  by_cases hh : 0 ≤ det a c
  · exact hh
  · have hh' : det a c < 0 := by omega
    have := Int.mul_neg_of_pos_of_neg hn hh'
    omega

-- Adjacent path means never decrease, and are strictly increasing from n=4.
theorem path_adj (n : Nat) : 0 ≤ det (path (n+1)) (path n) ∧
    (3 ≤ n → 0 < det (path (n+1)) (path n)) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 => decide
    | 1 => decide
    | 2 => decide
    | 3 => decide
    | m+4 =>
      have hab : 0 ≤ det (path (m+3)) (path (m+2)) := (ih (m+2) (by omega)).1
      have hbc : 0 ≤ det (path (m+2)) (path (m+1)) := (ih (m+1) (by omega)).1
      have hac := det_chain (path (m+3)) (path (m+2)) (path (m+1))
        (path_pos _) (path_pos _) (path_pos _) hab hbc
      have eq : det (path (m+4+1)) (path (m+4)) =
          det (path (m+3)) (path (m+2)) + det (path (m+3)) (path (m+1)) +
          det (path (m+2)) (path (m+1)) := by
        change det (shift (add (path (m+3)) (path (m+2))))
          (shift (add (path (m+2)) (path (m+1)))) = _
        exact add_shift_det _ _ _
      have hstrict : 0 < det (path (m+3)) (path (m+2)) +
          det (path (m+2)) (path (m+1)) := by
        by_cases hm : m = 0
        · subst m
          decide
        · have h : 0 < det (path (m+3)) (path (m+2)) :=
            (ih (m+2) (by omega)).2 (by omega)
          omega
      constructor <;> omega

theorem det_chain_strict (a b c : Jet) (hn : 0 < b.n) (ha : 0 < a.n) (hc : 0 < c.n)
    (hab : 0 < det a b) (hbc : 0 ≤ det b c) : 0 < det a c := by
  have h : b.n * det a c = c.n * det a b + a.n * det b c := by
    simp only [det]
    grind
  have h1 := Int.mul_pos hc hab
  have h2 : 0 ≤ a.n * det b c := Int.mul_nonneg (by omega) hbc
  have h3 : 0 < b.n * det a c := by omega
  by_cases hh : 0 < det a c
  · exact hh
  · have hh' : det a c ≤ 0 := by omega
    have := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ b.n) hh'
    omega

-- Strict increase across two path lengths, including n=2 and n=3.
theorem path_two (n : Nat) : 0 < det (path (n+2)) (path n) := by
  cases n with
  | zero => decide
  | succ n =>
    cases n with
    | zero => decide
    | succ n =>
      exact det_chain_strict (path (n+4)) (path (n+3)) (path (n+2))
        (path_pos _) (path_pos _) (path_pos _)
        ((path_adj (n+3)).2 (by omega)) ((path_adj (n+2)).1)

-- The two endpoint-neighbor centers of an (n+4)-vertex diameter spine
-- give remaining path jets a=f_n, b=f_(n-1), c=f_(n-2).
def broom (k l : Int) (a b c : Jet) : Jet :=
  shift (shift (add (add (scale (k+l+1) a) (scale (k+l+2) b)) c))
def both (k l : Int) (a b c : Jet) : Jet :=
  shift (shift (add (add (scale ((k+1)*(l+1)) a) (scale (k+l+2) b)) c))

theorem both_extra (k l : Int) (a b c : Jet) :
  both k l a b c = add (broom k l a b c) (scale (k*l) (shift (shift a))) := by
  simp only [both,broom,add,shift,scale]
  congr 1 <;> grind

theorem both_det (k l : Int) (a b c : Jet) :
  det (both k l a b c) (broom k l a b c) =
    k*l*((k+l+2)*det a b + det a c) := by
  rw [both_extra]
  simp only [broom,add,shift,scale,det]
  grind

-- Arbitrarily many leaves at both centers make the mean strictly larger.
theorem both_strict (k l : Int) (hk : 0 < k) (hl : 0 < l) (n : Nat) :
    0 < det (both k l (path (n+2)) (path (n+1)) (path n))
      (broom k l (path (n+2)) (path (n+1)) (path n)) := by
  rw [both_det]
  have h1 := (path_adj (n+1)).1
  have h2 := path_two n
  have h3 : 0 ≤ (k+l+2)*det (path (n+2)) (path (n+1)) :=
    Int.mul_nonneg (by omega) h1
  exact Int.mul_pos (Int.mul_pos hk hl) (by omega)

#print axioms path_pos
#print axioms add_shift_det
#print axioms det_chain
#print axioms path_adj
#print axioms path_two
#print axioms both_extra
#print axioms both_det
#print axioms both_strict

end EndpointBroom70
