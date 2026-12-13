import Std

namespace AcmeDeficit

-- The number of pairings of 2m objects is the odd double factorial.
def oddDF : Nat → Nat
  | 0 => 1
  | m + 1 => oddDF m * (2*m+1)

-- A tail of the same product, starting at index a.
def oddTail (a : Nat) : Nat → Nat
  | 0 => 1
  | j + 1 => oddTail a j * (2*(a+j)+1)

theorem oddDF_pos (m : Nat) : 0 < oddDF m := by
  induction m with
  | zero => simp [oddDF]
  | succ m ih =>
    rw [oddDF]
    exact Nat.mul_pos ih (by omega)

theorem oddDF_split (a j : Nat) : oddDF (a+j) = oddDF a * oddTail a j := by
  induction j with
  | zero => simp [oddTail]
  | succ j ih =>
    rw [Nat.add_succ, oddDF, ih, oddTail, Nat.mul_assoc]

theorem oddDF_le_pow (m B : Nat) (h : 2*m ≤ B) : oddDF m ≤ B^m := by
  induction m with
  | zero => simp [oddDF]
  | succ m ih =>
    rw [oddDF, Nat.pow_succ]
    exact Nat.mul_le_mul (ih (by omega)) (by omega)

theorem oddTail_lower (a j : Nat) : (2*a+1)^j ≤ oddTail a j := by
  induction j with
  | zero => simp [oddTail]
  | succ j ih =>
    rw [Nat.pow_succ, oddTail]
    exact Nat.mul_le_mul ih (by omega)

def mass : List (Nat × Nat) → Nat
  | [] => 0
  | (k,m)::xs => k*m + mass xs

def pairs : List (Nat × Nat) → Nat
  | [] => 0
  | (_,m)::xs => m + pairs xs

def factCount : List (Nat × Nat) → Nat
  | [] => 1
  | (k,m)::xs => k^m * oddDF m * factCount xs

theorem pairs_le_half_mass (xs : List (Nat × Nat))
    (hk : ∀ p ∈ xs, 2 ≤ p.1) : 2*pairs xs ≤ mass xs := by
  induction xs with
  | nil => simp [pairs,mass]
  | cons p xs ih =>
    rcases p with ⟨k,m⟩
    have h1 : 2 ≤ k := hk (k,m) (by simp)
    have h2 : 2*pairs xs ≤ mass xs := ih (by
      intro p hp
      exact hk p (by simp [hp]))
    have h3 : 2*m ≤ k*m := Nat.mul_le_mul_right m h1
    simp only [pairs,mass]
    omega

theorem block_bound (k m B : Nat) (h : 2*(k*m) ≤ B) :
    k^m * oddDF m ≤ B^m := by
  have hdf := oddDF_le_pow m (2*m) (by omega)
  calc
    k^m * oddDF m ≤ k^m * (2*m)^m := Nat.mul_le_mul_left _ hdf
    _ = (k*(2*m))^m := by exact (Nat.mul_pow k (2*m) m).symm
    _ ≤ B^m := by
      apply Nat.pow_le_pow_left
      simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h

theorem profile_bound_aux (xs : List (Nat × Nat)) (B : Nat)
    (h : 2*mass xs ≤ B) : factCount xs ≤ B^(pairs xs) := by
  induction xs with
  | nil => simp [factCount,pairs]
  | cons p xs ih =>
    rcases p with ⟨k,m⟩
    simp only [factCount,mass,pairs] at *
    rw [Nat.pow_add]
    exact Nat.mul_le_mul (block_bound k m B (by omega)) (ih (by omega))

theorem residual_deficit_bound (xs : List (Nat × Nat))
    (hk : ∀ p ∈ xs, 2 ≤ p.1) :
    factCount xs ≤ (2*mass xs)^(mass xs/2) := by
  have h := pairs_le_half_mass xs hk
  have hb := profile_bound_aux xs (2*mass xs) (by omega)
  by_cases hm : mass xs = 0
  · have hp : pairs xs = 0 := by omega
    simpa [hm,hp] using hb
  · have he : pairs xs ≤ mass xs / 2 := by omega
    exact Nat.le_trans hb (Nat.pow_le_pow_right (by omega) he)

#print axioms oddDF_pos
#print axioms oddDF_split
#print axioms oddDF_le_pow
#print axioms oddTail_lower
#print axioms pairs_le_half_mass
#print axioms block_bound
#print axioms profile_bound_aux
#print axioms residual_deficit_bound
end AcmeDeficit
