import Std

namespace Q12A21Central

-- All executable definitions use Nat arithmetic; no native_decide.
def zeroCount (p : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, n => (if n % p = 0 then 1 else 0) + zeroCount p k (n/p)

def zeroAtLeast (p : Nat) : Nat → Nat → Nat → Bool
  | _, _, 0 => true
  | 0, _, _+1 => false
  | k+1, n, z+1 =>
    if n%p=0 then zeroAtLeast p k (n/p) z else zeroAtLeast p k (n/p) (z+1)

def highDigit (p n : Nat) : Nat → Nat
  | 0 => 0
  | d+1 => if 2*(n/p^d%p) ≥ p then d+1 else highDigit p n d

def carryCount (p : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | d+1, n, c =>
    let c' := if 2*(n%p)+c ≥ p then 1 else 0
    c'+carryCount p d (n/p) c'

-- A zero base-p digit can never produce a doubling carry.
theorem carry_zero_bound (p D n c : Nat) (hp : 2 ≤ p) (hc : c ≤ 1) :
    carryCount p D n c + zeroCount p D n ≤ D := by
  induction D generalizing n c with
  | zero => simp [carryCount, zeroCount]
  | succ D ih =>
    simp only [carryCount, zeroCount]
    split <;> rename_i hh
    · have hne : n%p ≠ 0 := by intro hz; rw [hz] at hh; omega
      simp [hne]
      have h := ih (n/p) 1 (by decide)
      omega
    · by_cases hz : n%p=0
      · simp [hz]
        have h := ih (n/p) 0 (by decide)
        omega
      · simp [hz]
        have h := ih (n/p) 0 (by decide)
        omega

theorem zeros_mono (p n k D : Nat) (h : k ≤ D) : zeroCount p k n ≤ zeroCount p D n := by
  induction k generalizing n D with
  | zero => simp [zeroCount]
  | succ k ih =>
    cases D with
    | zero => omega
    | succ D =>
      simp only [zeroCount]
      have H := ih (n/p) D (by omega)
      omega

theorem enough_zeros (p k n z : Nat) : zeroAtLeast p k n z = true → z ≤ zeroCount p k n := by
  induction k generalizing n z with
  | zero => cases z <;> simp [zeroAtLeast, zeroCount]
  | succ k ih =>
    cases z with
    | zero => simp
    | succ z =>
      simp only [zeroAtLeast, zeroCount]
      split <;> rename_i hh
      · intro H
        have J := ih (n/p) z H
        omega
      · intro H
        have J := ih (n/p) (z+1) H
        omega

theorem zeros_mod_pow (p n k : Nat) : zeroCount p k (n % p^k) = zeroCount p k n := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih =>
    simp only [zeroCount, Nat.pow_succ]
    simp only [Nat.mod_mul_left_mod, Nat.mod_mul_left_div_self, ih]

theorem high_witness (p n D : Nat) :
    highDigit p n D = 0 ∨
    (highDigit p n D ≤ D ∧ p ≤ 2*(n / p^(highDigit p n D-1) % p)) := by
  induction D with
  | zero => simp [highDigit]
  | succ D ih =>
    simp only [highDigit]
    split <;> rename_i hh
    · right; simp [hh]
    · rcases ih with H | ⟨H,J⟩
      · exact Or.inl H
      · exact Or.inr ⟨by omega,J⟩

-- The mathematical group-ring proof establishes these necessary conditions.
-- D is any genuine digit-length upper bound, not a fixed/truncated sample.
def CarryNecessary (p n D : Nat) : Prop :=
  ∀ h : Nat, h<D → p ≤ 2*(n/p^h%p) → h < carryCount p D n 0

def Necessary (n : Nat) : Prop :=
  (∀ p : Nat, p ∈ [3,5,7,11,13] → ∀ D, n < p^D → CarryNecessary p n D) ∧
  (∀ h : Nat, 3 ≤ 2*(n/3^h%3) → n%3=2)

def primePass (p n D : Nat) : Bool :=
  highDigit p n D ≤ carryCount p D n 0

theorem prime_pass_sound {p n D : Nat} (H : CarryNecessary p n D) :
    primePass p n D = true := by
  unfold primePass
  apply decide_eq_true
  rcases high_witness p n D with hh | ⟨hh,hp⟩
  · omega
  · by_cases hz : highDigit p n D=0
    · omega
    · have hk := H (highDigit p n D-1) (by omega) hp
      omega

def test (n D h : Nat) : Bool :=
  if h=0 then true else
  if n%3≠2 then false else
  if zeroAtLeast 3 (min 64 D) (n % 3^(min 64 D)) (D+1-h) then false else
  primePass 3 n D

theorem test_sound {n D h : Nat} (H : Necessary n) (hb : n < 3^D)
    (hh : h=0 ∨ (h≤D ∧ 3≤2*(n/3^(h-1)%3))) : test n D h = true := by
  rcases hh with hz | ⟨hd,hp⟩
  · simp [test,hz]
  · by_cases hz : h=0
    · simp [test,hz]
    · have N := H.1 3 (by decide) D hb
      have hc := N (h-1) (by omega) hp
      have hm := H.2 (h-1) hp
      have hn : zeroAtLeast 3 (min 64 D) (n%3^(min 64 D)) (D+1-h) = false := by
        cases hB : zeroAtLeast 3 (min 64 D) (n%3^(min 64 D)) (D+1-h) with
        | false => rfl
        | true =>
          have E := enough_zeros 3 (min 64 D) (n%3^(min 64 D)) (D+1-h) hB
          rw [zeros_mod_pow] at E
          have M := zeros_mono 3 n (min 64 D) D (Nat.min_le_right ..)
          have C := carry_zero_bound 3 D n 0 (by decide) (by decide)
          omega
      simp [test,hz,hm,hn,prime_pass_sound N]

def other (n : Nat) : Bool := [5,7,11,13].all (fun p => primePass p n (n.log2+1))
def allowed (n : Nat) : Bool := [2,3,4,5,8,9,11,23,32,39].contains n

theorem other_sound {n : Nat} (H : Necessary n) : other n = true := by
  apply List.all_eq_true.mpr
  intro p hp
  have Hp : 2 ≤ p := by simp at hp; omega
  have Hm : p ∈ [3,5,7,11,13] := by simp at hp ⊢; omega
  have hpow : n < 2^(n.log2+1) := by
    by_cases hz : n=0
    · simp [hz]
    · exact (Nat.log2_lt hz).mp (by omega)
  exact prime_pass_sound (H.1 p Hm (n.log2+1) (Nat.lt_of_lt_of_le hpow (Nat.pow_le_pow_left Hp _)))

-- Shared high digit for a whole interval; the cap is checked arithmetically.
def groupCap (a D h : Nat) : Nat :=
  if h=0 then 0 else min (3^D-1) ((a/3^(h-1)+1)*3^(h-1)-1)

theorem shared_high {a n D h : Nat} (ha : a ≤ n) (hn : n ≤ groupCap a D h)
    (hz : h≠0) (hh : h≤D ∧ 3≤2*(a/3^(h-1)%3)) :
    h≤D ∧ 3≤2*(n/3^(h-1)%3) := by
  have hp : 0 < 3^(h-1) := Nat.pow_pos (by decide)
  have cap : n ≤ (a/3^(h-1)+1)*3^(h-1)-1 := by
    exact Nat.le_trans hn (by simp [groupCap,hz]; exact Nat.min_le_right ..)
  have lo : (a/3^(h-1))*3^(h-1) ≤ n := Nat.le_trans (Nat.div_mul_le_self ..) ha
  have hi : n < (a/3^(h-1)+1)*3^(h-1) := by
    have Hpos : 0 < (a/3^(h-1)+1)*3^(h-1) := Nat.mul_pos (Nat.succ_pos _) hp
    omega
  have he := Nat.div_eq_of_lt_le lo hi
  exact ⟨hh.1,by rw [he]; exact hh.2⟩

def checkOne (a D h cap b : Nat) : Bool :=
  let n := a+b-1
  let hh := if h>0 ∧ n≤cap then h else highDigit 3 n D
  !(test n D hh && other n) || allowed n

def checkLoop (a D h cap : Nat) : Nat → Nat → Bool
  | 0, _ => true
  | f+1, b => checkOne a D h cap b && checkLoop a D h cap f (2*b)

theorem loop_sound {a D h cap f b j : Nat} (H : checkLoop a D h cap f b = true)
    (hj : j<f) : checkOne a D h cap (b*2^j) = true := by
  induction f generalizing b j with
  | zero => omega
  | succ f ih =>
    simp only [checkLoop,Bool.and_eq_true] at H
    cases j with
    | zero => simpa using H.1
    | succ j =>
      have hh := ih H.2 (by omega : j<f)
      simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm,Nat.pow_succ] using hh

def rowD (L : Nat) : Nat := ((L+1)*631+999)/1000

def checkRow (L : Nat) : Bool :=
  let D := rowD L
  let a := 2^L
  let h := highDigit 3 a D
  decide (2*a ≤ 3^D) && checkLoop a D h (groupCap a D h) (L+1) 1

theorem shape_from_row {L j : Nat} (H : checkRow L = true) (hj : j≤L)
    (N : Necessary (2^L+2^j-1)) : allowed (2^L+2^j-1) = true := by
  unfold checkRow at H
  simp only [Bool.and_eq_true, decide_eq_true_eq] at H
  let a := 2^L
  let D := rowD L
  let h := highDigit 3 a D
  let n := a+2^j-1
  have ha : a≤n := by dsimp [n]; have p : 0<2^j := Nat.pow_pos (by decide); omega
  have hb : n<3^D := by
    have J : 2^j≤a := Nat.pow_le_pow_right (by decide) hj
    have p : 0<a := Nat.pow_pos (by decide)
    dsimp [n,D,a] at *
    omega
  have E := loop_sound H.2 (by omega : j<L+1)
  simp only [Nat.one_mul] at E
  change checkOne a D h (groupCap a D h) (2^j) = true at E
  unfold checkOne at E
  change (!(test n D (if h>0 ∧ n≤groupCap a D h then h else highDigit 3 n D) && other n) || allowed n) = true at E
  have TT : test n D (if h>0 ∧ n≤groupCap a D h then h else highDigit 3 n D) = true := by
    apply test_sound N hb
    split <;> rename_i hh
    · right
      rcases high_witness 3 a D with hz | hv
      · change h=0 at hz; omega
      · exact shared_high ha hh.2 (by omega) hv
    · exact high_witness 3 n D
  rw [TT,other_sound N] at E
  simpa using E

-- The generated chunk modules prove these row ranges using only `by decide`.
def RowOK (lo hi : Nat) : Prop := ∀ L, lo≤L → L<hi → checkRow L = true

theorem row_single {n : Nat} (h : checkRow n = true) : RowOK n (n+1) := by
  intro L lo hi
  have e : L=n := by omega
  simpa [e] using h

theorem row_join {lo mid hi : Nat} (a : RowOK lo mid) (b : RowOK mid hi) : RowOK lo hi := by
  intro L hlo hhi
  by_cases H : L<mid
  · exact a L hlo H
  · exact b L (by omega) hhi

#print axioms carry_zero_bound
#print axioms zeros_mod_pow
#print axioms enough_zeros
#print axioms test_sound
#print axioms shape_from_row
end Q12A21Central
