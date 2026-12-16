import Std

namespace DepthFourKempe35

-- Convex concentration of a capped missing-coordinate count.
theorem transfer (a b : Nat) (ha : 1 <= a) (hab : a <= b) :
    (2^a-1)+(2^b-1) <= (2^(a-1)-1)+(2^(b+1)-1) := by
  have h1 : 2^(a-1) <= 2^b := Nat.pow_le_pow_right (by decide) (by omega)
  have h2 : 2^a = 2^(a-1)*2 := by
    rw [← Nat.pow_succ, show (a-1).succ=a by omega]
  rw [h2, Nat.pow_succ]
  have p1 : 0 < 2^(a-1) := Nat.two_pow_pos _
  have p2 : 0 < 2^b := Nat.two_pow_pos _
  omega

theorem excess_superadd (a b : Nat) :
    (2^a-1)+(2^b-1) <= 2^(a+b)-1 := by
  rw [Nat.pow_add]
  have ha := Nat.two_pow_pos a
  have hb := Nat.two_pow_pos b
  have e : 2^a * 2^b = (2^a-1)*(2^b-1)+(2^a-1)+(2^b-1)+1 := by
    have h1 : (2^a-1)+1 = 2^a := by omega
    have h2 : (2^b-1)+1 = 2^b := by omega
    calc
      2^a * 2^b = ((2^a-1)+1)*((2^b-1)+1) := by rw [h1,h2]
      _ = _ := by simp [Nat.add_mul, Nat.mul_add, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  omega

theorem own_increment (a c : Nat) (ha : a <= 1) :
    2^(a+c) <= 2^a + 2*(2^c-1) := by
  have hp := Nat.two_pow_pos c
  have : a = 0 ∨ a = 1 := by omega
  rcases this with h | h <;> subst a <;> simp [Nat.pow_add] <;> omega

-- Unbounded numerical conditions for the three stages of the cube argument.
theorem no_heavy_linear (m : Nat) (hm : 9 <= m) : 3*m+61 < 2^(m-2) := by
  obtain ⟨t, rfl⟩ : ∃ t, m=9+t := ⟨m-9, by omega⟩
  induction t with
  | zero => decide
  | succ t ih =>
    rw [show 9+(t+1)-2=(9+t-2)+1 by omega, Nat.pow_succ]
    omega

theorem no_heavy (k m : Nat) (hm : 9 <= m) (hk : k <= 3*m) :
    k+3*2^(m-2)+61 < 2^m := by
  have h := no_heavy_linear m hm
  have e : 2^m=2^(m-2)*4 := by
    calc
      2^m = 2^(m-2+2) := by rw [show m-2+2=m by omega]
      _ = 2^(m-2)*4 := by rw [Nat.pow_add]
  omega

theorem one_heavy_linear (n : Nat) (hn : 8 <= n) :
    3*(n+1)+13 < 2^(n-1) := by
  obtain ⟨t, rfl⟩ : ∃ t, n=8+t := ⟨n-8, by omega⟩
  induction t with
  | zero => decide
  | succ t ih =>
    rw [show 8+(t+1)-1=(8+t-1)+1 by omega, Nat.pow_succ]
    omega

theorem one_heavy (k n : Nat) (hn : 8 <= n) (hk : k <= 3*(n+1)) :
    k+2^(n-1)+13 < 2^n := by
  have h := one_heavy_linear n hn
  have e : 2^n=2^(n-1)*2 := by
    rw [← Nat.pow_succ, show (n-1).succ=n by omega]
  omega

theorem two_heavy_linear (p : Nat) (hp : 7 <= p) : 4*p+9 < 2^p := by
  obtain ⟨t, rfl⟩ : ∃ t, p=7+t := ⟨p-7, by omega⟩
  induction t with
  | zero => decide
  | succ t ih =>
    rw [show 7+(t+1)=(7+t)+1 by omega, Nat.pow_succ]
    omega

theorem two_heavy (k p : Nat) (hp : 7 <= p) (hk : k <= 3*(p+2)) :
    k+p+3 < 2^p := by
  have h := two_heavy_linear p hp
  omega

-- Large-R leakage and available representative count.
theorem square_step (r : Nat) (hr : 6 <= r) :
    (r+2)*(r+2) <= 2*((r+1)*(r+1)) := by
  obtain ⟨t, rfl⟩ : ∃ t, r=t+6 := ⟨r-6, by omega⟩
  simp [Nat.add_mul, Nat.mul_add]
  omega

theorem square_tail (r : Nat) (hr : 6 <= r) : (r+1)*(r+1) < 2^r := by
  obtain ⟨t, rfl⟩ : ∃ t, r=6+t := ⟨r-6, by omega⟩
  induction t with
  | zero => decide
  | succ t ih =>
    have h := square_step (6+t) (by omega)
    rw [show 6+(t+1)=(6+t)+1 by omega, Nat.pow_succ]
    rw [show 6+t+1+1=6+t+2 by omega]
    omega

theorem leakage_tail (k r u : Nat) (hr : 6 <= r) (hu : u <= r)
    (hR : 2^r <= k+1+r) : r*(u+1) < k := by
  have hs := square_tail r hr
  have h := Nat.mul_le_mul_left r (show u+1<=r+1 by omega)
  have e : (r+1)*(r+1)=r*(r+1)+r+1 := by
    simp [Nat.add_mul, Nat.mul_add, Nat.add_assoc]
  omega

-- The bounded convex maximization for m=7.  Each row has a in {0,1},
-- extra c >= 1, total d=a+c <= cap.  Relax to the larger of the two gains.
def gain (cap c : Nat) : Nat := if c<cap then 2*(2^c-1) else 2^c-1

-- Explicit upper-bound tables, checked entry by entry against every predecessor.
def checkTable (cap : Nat) (t : List Nat) : Bool :=
  t[0]! == 0 && (List.range (t.length-1)).all (fun i =>
    let j := i+1
    (List.range (min cap j)).all (fun z =>
      let c := z+1
      decide (t[j-c]! + gain cap c <= t[j]!)))

theorem small_gain :
    checkTable 5 [0,2,6,14,30,32,36,44,60,62,66,74,90,92,96] = true ∧
    checkTable 4 [0,2,6,14,16,20,28,30] = true := by decide

theorem small_covers : (20+7+96+1 < 2^7) ∧
    (20+5+30+1 < 2^6) ∧ (20+6+60+1 < 2^7) ∧
    (20+7+3 < 2^5) := by decide

-- Bounds for the safe representative reassignment at k=18..30.
def R (k : Nat) : Nat := ((List.range (k+1)).filter (fun r => 2^r <= k+1+r)).foldl max 0

def U (k : Nat) : Nat := ((List.range (k+1)).filter (fun u => 2^u <= k+u)).foldl max 0

def reassignLower (h t : Nat) : Nat := (h-t)/2+(t+2)/3

theorem small_RU : R 18=4 ∧ U 18=4 ∧ R 20=4 ∧ U 20=4 ∧
    R 21=4 ∧ U 21=4 ∧ R 25=4 ∧ U 25=4 ∧
    R 26=5 ∧ U 26=4 ∧ R 27=5 ∧ U 27=5 ∧ R 30=5 ∧ U 30=5 ∧
    R 31=5 ∧ U 31=5 ∧ R 56=5 ∧ U 56=5 ∧ R 57=6 := by decide

theorem reassign_small :
    ((List.range 5).all (fun t => reassignLower 15 t >= 7)) = true ∧
    ((List.range 5).all (fun t => t=3 || reassignLower 14 t >= 7)) = true ∧
    ((List.range 6).all (fun t => reassignLower 22 t >= 10)) = true := by decide

#print axioms transfer
#print axioms excess_superadd
#print axioms own_increment
#print axioms no_heavy
#print axioms one_heavy
#print axioms two_heavy
#print axioms leakage_tail
#print axioms small_gain
#print axioms small_covers
#print axioms small_RU
#print axioms reassign_small
end DepthFourKempe35
