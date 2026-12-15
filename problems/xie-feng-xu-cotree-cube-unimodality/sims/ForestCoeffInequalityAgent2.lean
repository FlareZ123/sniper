import Std

/-
Coefficient-level formalization of the leaf-deletion identity
  P_F = P_A + z P_B + z (I_B - I_C),
where P_G = (1+3z) I'_G - |V(G)| I_G.
The graph-theoretic hypotheses are discharged in the accompanying manuscript
by the leaf recurrence and the induced-subforest inclusion C <= B.
-/

def shiftCoeff (p : Nat -> Int) : Nat -> Int
  | 0 => 0
  | k + 1 => p k

def shiftedDerivativeDefect (n : Nat) (p : Nat -> Int) (k : Nat) : Int :=
  ((k + 1 : Nat) : Int) * p (k + 1) +
    (3 * (k : Int) - (n : Int)) * p k

theorem leafDeletion_defect_identity
    (n : Nat) (hn : 2 <= n)
    (f a b c : Nat -> Int)
    (hf : forall k, f k = a k + shiftCoeff b k)
    (ha : forall k, a k = b k + shiftCoeff c k) :
    forall k,
      shiftedDerivativeDefect n f k =
        shiftedDerivativeDefect (n - 1) a k +
          shiftCoeff (shiftedDerivativeDefect (n - 2) b) k +
          shiftCoeff (fun i => b i - c i) k := by
  intro k
  cases k with
  | zero =>
      have hf0 := hf 0
      have hf1 := hf 1
      have ha0 := ha 0
      simp [shiftedDerivativeDefect, shiftCoeff] at hf0 hf1 ha0
      simp [shiftedDerivativeDefect, shiftCoeff, hf0, hf1, ha0]
      omega
  | succ k =>
      have hf1 := hf (k + 1)
      have hf2 := hf (k + 2)
      have ha1 := ha (k + 1)
      simp [shiftCoeff] at hf1 hf2 ha1
      simp [shiftedDerivativeDefect, shiftCoeff, hf1, hf2, ha1,
        Nat.cast_add, Nat.cast_one]
      omega

theorem leafDeletion_nonneg
    (n : Nat) (hn : 2 <= n)
    (f a b c : Nat -> Int)
    (hf : forall k, f k = a k + shiftCoeff b k)
    (ha : forall k, a k = b k + shiftCoeff c k)
    (hA : forall k, 0 <= shiftedDerivativeDefect (n - 1) a k)
    (hB : forall k, 0 <= shiftedDerivativeDefect (n - 2) b k)
    (hCB : forall k, c k <= b k) :
    forall k, 0 <= shiftedDerivativeDefect n f k := by
  intro k
  rw [leafDeletion_defect_identity n hn f a b c hf ha k]
  cases k with
  | zero =>
      simpa [shiftCoeff] using hA 0
  | succ k =>
      have h1 := hA (k + 1)
      have h2 := hB k
      have h3 := hCB k
      simp [shiftCoeff]
      omega
