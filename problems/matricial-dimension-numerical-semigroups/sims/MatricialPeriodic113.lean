import Std

set_option warningAsError true
set_option maxHeartbeats 1000000

namespace MatricialPeriodic113

section Abstract
variable {R : Type} (mul : R → R → R)
variable (assoc : ∀ x y z, mul (mul x y) z = mul x (mul y z))
variable (comm : ∀ x y, mul x y = mul y x)
variable (pwr : Nat → R) (addlaw : ∀ m n, pwr (m+n) = mul (pwr m) (pwr n))

-- A repeated orbit state gives eventual periodicity, with no bound on
-- the finite ring size in the certificate language.
include addlaw in
theorem repeat_tail (i p : Nat) (h : pwr i = pwr (i+p)) (n : Nat) (hn : i ≤ n) :
    pwr (n+p) = pwr n := by
  have hk : n = i+(n-i) := by omega
  calc
    pwr (n+p) = pwr ((i+p)+(n-i)) := by congr 1; omega
    _ = mul (pwr (i+p)) (pwr (n-i)) := addlaw _ _
    _ = mul (pwr i) (pwr (n-i)) := by rw [← h]
    _ = pwr (i+(n-i)) := (addlaw _ _).symm
    _ = pwr n := by rw [← hk]

theorem repeat_multiple (N p : Nat) (h : ∀ n, N ≤ n → pwr (n+p) = pwr n)
    (n : Nat) (hn : N ≤ n) (k : Nat) : pwr (n+k*p) = pwr n := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_mul, ← Nat.add_assoc]
    rw [h _ (by omega), ih]

-- The idempotent and its inverse partner are actual high powers.
-- This is the finite first-order witness used for infinite gap residues.
include addlaw in
theorem periodic_witness (N p : Nat) (hp : 0 < p)
    (h : ∀ n, N ≤ n → pwr (n+p) = pwr n) :
    ∃ L K : Nat, N ≤ L ∧ N ≤ K ∧
      mul (pwr L) (pwr L) = pwr L ∧
      mul (pwr K) (pwr L) = pwr K ∧
      mul (mul (pwr L) (pwr 1)) (pwr K) = pwr L := by
  let L := (N+1)*p
  let K := L-1
  have hL : N+1 ≤ L := by
    change N+1 ≤ (N+1)*p
    exact Nat.le_mul_of_pos_right (N+1) hp
  have hK : K+1 = L := by dsimp [K]; omega
  have hl : N ≤ L := by omega
  have hk : N ≤ K := by omega
  have hLL : pwr (L+L) = pwr L := repeat_multiple pwr N p h L hl (N+1)
  have hKL : pwr (K+L) = pwr K := repeat_multiple pwr N p h K hk (N+1)
  refine ⟨L,K,hl,hk,?_,?_,?_⟩
  · rw [← addlaw]; exact hLL
  · rw [← addlaw]; exact hKL
  · rw [← addlaw, ← addlaw]
    have he : L+1+K=L+L := by omega
    rw [he]; exact hLL

-- The algebraic exclusion certificate needs only closure of H under mul.
include assoc comm addlaw in
theorem strip_one (e u : R) (g n : Nat)
    (hInv : mul (mul e (pwr g)) u = e) :
    mul (mul e (pwr (n+g))) u = mul e (pwr n) := by
  rw [addlaw,comm (pwr n) (pwr g), ← assoc, assoc (mul e (pwr g))]
  rw [comm (pwr n) u, ← assoc, hInv]

include assoc comm addlaw in
theorem strip_all (H : R → Prop) (closed : ∀ x y, H x → H y → H (mul x y))
    (e u : R) (g r : Nat) (hu : H u) (hInv : mul (mul e (pwr g)) u = e)
    (k : Nat) (hk : H (mul e (pwr (r+g*k)))) : H (mul e (pwr r)) := by
  induction k with
  | zero => simpa using hk
  | succ k ih =>
    have hnew := closed _ _ hk hu
    rw [Nat.mul_succ, ← Nat.add_assoc, strip_one mul assoc comm pwr addlaw e u g _ hInv] at hnew
    exact ih hnew

include assoc comm addlaw in
theorem excluded_residue (H : R → Prop) (closed : ∀ x y, H x → H y → H (mul x y))
    (e u : R) (g r : Nat) (he : H e) (hu : H u)
    (hInv : mul (mul e (pwr g)) u = e) (hgap : ¬ H (mul e (pwr r)))
    (k : Nat) : ¬ H (pwr (r+g*k)) := by
  intro hk
  exact hgap (strip_all mul assoc comm pwr addlaw H closed e u g r hu hInv k (closed _ _ he hk))

end Abstract
end MatricialPeriodic113

#print axioms MatricialPeriodic113.repeat_tail
#print axioms MatricialPeriodic113.repeat_multiple
#print axioms MatricialPeriodic113.periodic_witness
#print axioms MatricialPeriodic113.strip_one
#print axioms MatricialPeriodic113.strip_all
#print axioms MatricialPeriodic113.excluded_residue
