import Std

/- Arithmetic core for the saturated-primary moment obstruction.
   No axioms beyond Lean's standard kernel; the group-ring theorem itself is
   proved in the companion note, not claimed as a Lean theorem here. -/
namespace SaturatedPrimaryAgent19

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

@[simp] theorem choose_zero (n : Nat) : choose n 0 = 1 := by cases n <;> rfl
@[simp] theorem choose_one (n : Nat) : choose n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [choose, ih, Nat.add_comm]

def cap (r b c : Nat) : Nat :=
  ((List.range (c+1)).map fun k => choose c k * choose (r-k+b-1) (b-1)).foldl (· + ·) 0

@[simp] theorem cap_one_zero (r : Nat) : cap r 1 0 = 1 := by
  change 0 + choose 0 0 * choose (r-0+1-1) 0 = 1
  simp
@[simp] theorem cap_one_one (r : Nat) : cap r 1 1 = 2 := by
  change 0 + choose 1 0 * choose (r-0+1-1) 0 + choose 1 1 * choose (r-1+1-1) 0 = 2
  simp
@[simp] theorem cap_one_two (r : Nat) : cap r 1 2 = 4 := by
  change 0 + choose 2 0 * choose (r-0+1-1) 0 + choose 2 1 * choose (r-1+1-1) 0 + choose 2 2 * choose (r-2+1-1) 0 = 4
  simp [choose]
@[simp] theorem cap_two_zero (r : Nat) : cap r 2 0 = r+1 := by
  change 0 + choose 0 0 * choose (r-0+2-1) (2-1) = r+1
  simp

-- Saturation m=q(r+1)+r and a noncentral residue j<r exclude p=r+1.
theorem prime_gap (m q r p j : Nat) (hm : m=q*(r+1)+r)
    (hr : r<p) (hj : j<r) (hmod : m%p=j) : r+1<p := by
  by_cases h : r+1<p
  · exact h
  · have hp : p=r+1 := by omega
    subst p
    rw [hm, Nat.add_mod, Nat.mul_mod_left, Nat.zero_add,
        Nat.mod_mod, Nat.mod_eq_of_lt (by omega : r<r+1)] at hmod
    omega

-- Main universally quantified arithmetic contradiction for j<=4.
-- d is the number of maximum-exponent cyclic factors, b the number of
-- active root clusters (each has multiplicity >=2), c the remaining mass.
theorem small_residue_impossible (r p j d b c : Nat)
    (hj : j ≤ 4) (hjr : j<r) (hgap : r+1<p)
    (hd : 1≤d) (hb : 1≤b) (hbc : c+2*b≤j)
    (hcap : p^d≤cap r b c) : False := by
  have hp : 0<p := by omega
  have hp' : p≤p^d := by
    simpa using Nat.pow_le_pow_right hp hd
  have hc : b=1 ∨ (b=2 ∧ c=0) := by omega
  rcases hc with h | ⟨h,hc⟩
  · subst b
    have hc : c=0 ∨ c=1 ∨ c=2 := by omega
    rcases hc with h | h | h <;> subst c <;> simp at hcap <;> omega
  · subst b; subst c
    simp at hcap
    omega

-- If the exponent-p reduction contains d>=1 coordinates, all active
-- clusters contribute a total residue fixed modulo p; at most p^(b-1)
-- choices remain, times the independent inactive multiplicity choices.
-- This arithmetic consequence excludes a single active cluster whenever
-- the inactive mass c is at most 2 and p>=5, even for p<=r.
theorem single_active_impossible (p d c : Nat)
    (hp : 5≤p) (hd : 1≤d) (hc : c≤2) (h : p^d≤2^c) : False := by
  have hp' : p≤p^d := by
    simpa using Nat.pow_le_pow_right (by omega : 0<p) hd
  have h2 : 2^c≤2^2 := Nat.pow_le_pow_right (by decide : 0<2) hc
  omega

-- Explicit examples where the old cyclic-order-p support inequality
-- did not contradict p^2|N but the new prime-power bound does.
def exampleOK (m r q p j : Nat) : Bool :=
  m == q*(r+1)+r && r<p && j<r && m%p==j &&
  (m-j)%(p*p)==0 && (m-j)%(p*p*p)!=0 &&
  (Int.emod ((-(Int.ofNat q))^j) (Int.ofNat p))!=1 &&
  p≤choose (r+j-1) (j-1) &&
  (List.range (j/2)).all (fun k => p>cap r (k+1) (j-2*(k+1)))

-- Keep kernel computation small: for these exact examples, choose is
-- evaluated only at small lower indices.  `decide`, not `native_decide`.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 5000000 in
example : exampleOK 124 4 24 11 3 = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 5000000 in
example : exampleOK 173 5 28 13 4 = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 5000000 in
example : exampleOK 125 8 13 11 4 = true := by decide

#print axioms prime_gap
#print axioms small_residue_impossible
#print axioms single_active_impossible
end SaturatedPrimaryAgent19
