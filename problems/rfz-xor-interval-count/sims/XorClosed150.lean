import XorDirect150

/-! Fixed-operation closed form for three unequal binary prefixes.
    Author: Agent 150, extending the bit-indexed formula of Agent 131.
    No unbounded sum or recursive algorithm appears in the formula. -/
namespace XorClosed150
open XorDirect150

set_option linter.unusedSimpArgs false

def high (a l : Nat) : Nat := a - a % 2^l

def blockPoly (u v w x y z : Nat) : Nat :=
  u*v + u*w + v*w + u*x + v*y + w*z

private theorem low_pos (k : Nat) : 0 < 2^k := Nat.pow_pos (by decide)

private theorem top_reconstruct (a k : Nat) (ha : a < 2^(k+1)) :
    a = (if a.testBit k then 2^k else 0) + a%2^k := by
  by_cases h : a < 2^k
  · simp [Nat.testBit_lt_two_pow h, Nat.mod_eq_of_lt h]
  · have hb := Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt (by omega : 2^k <= a) ha
    simp [hb]
    have hp := low_pos k
    have hsmall : a-2^k < 2^k := by rw [Nat.pow_succ] at ha; omega
    have he : a = 2^k+(a-2^k) := by omega
    have hm : a%2^k = a-2^k := by
      conv => lhs; rw [he, Nat.add_mod_left, Nat.mod_eq_of_lt hsmall]
    omega

private theorem high_step (a k l : Nat) (ha : a < 2^(k+1)) (hl : l <= k) :
    high a l = (if a.testBit k then 2^k else 0) + high (a%2^k) l := by
  unfold high
  have hd : 2^l ∣ 2^k := Nat.pow_dvd_pow 2 hl
  rw [Nat.mod_mod_of_dvd _ hd]
  have he := top_reconstruct a k ha
  have hm := Nat.mod_le (a%2^k) (2^l)
  rw [Nat.mod_mod_of_dvd _ hd] at hm
  omega

private theorem xor3_mod (a b c k : Nat) :
    (a%2^k ^^^ b%2^k ^^^ c%2^k) = (a ^^^ b ^^^ c)%2^k := by
  rw [Nat.xor_mod_two_pow, Nat.xor_mod_two_pow]

-- Simultaneous high-bit decomposition and exact even-parity contribution.
-- u,v,w are the retained weights of bit patterns 011,101,110, respectively.
private theorem high_split_small (a b c l : Nat)
    (ha : a < 2^l) (hb : b < 2^l) (hc : c < 2^l) :
    let x := a%2^l
    let y := b%2^l
    let z := c%2^l
    let u := high (b &&& c) l
    let v := high (a &&& c) l
    let w := high (a &&& b) l
    a = x+v+w ∧ b = y+u+w ∧ c = z+u+v ∧
      F a b c = blockPoly u v w x y z + F x y z := by
  have hu := Nat.and_lt_two_pow b hc
  have hv := Nat.and_lt_two_pow a hc
  have hw := Nat.and_lt_two_pow a hb
  simp [high, blockPoly, Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb,
    Nat.mod_eq_of_lt hc, Nat.mod_eq_of_lt hu, Nat.mod_eq_of_lt hv, Nat.mod_eq_of_lt hw]

theorem high_split (a b c k l : Nat)
    (ha : a < 2^k) (hb : b < 2^k) (hc : c < 2^k)
    (hx : a ^^^ b ^^^ c < 2^l) :
    let x := a%2^l
    let y := b%2^l
    let z := c%2^l
    let u := high (b &&& c) l
    let v := high (a &&& c) l
    let w := high (a &&& b) l
    a = x+v+w ∧ b = y+u+w ∧ c = z+u+v ∧
      F a b c = blockPoly u v w x y z + F x y z := by
  induction k generalizing a b c with
  | zero =>
    have hp : 2^0 <= 2^l := Nat.pow_le_pow_right (by decide) (Nat.zero_le l)
    exact high_split_small a b c l (by omega) (by omega) (by omega)
  | succ k ih =>
    by_cases hl : l <= k
    · have hp := low_pos k
      have hd : 2^l ∣ 2^k := Nat.pow_dvd_pow 2 hl
      have hpow : 2^l <= 2^k := Nat.pow_le_pow_right (by decide) hl
      have ar := Nat.mod_lt a hp
      have br := Nat.mod_lt b hp
      have cr := Nat.mod_lt c hp
      have hxk : a ^^^ b ^^^ c < 2^k := by omega
      have hrem : a%2^k ^^^ b%2^k ^^^ c%2^k < 2^l := by
        rw [xor3_mod, Nat.mod_eq_of_lt hxk]; exact hx
      have hrec := ih (a%2^k) (b%2^k) (c%2^k) ar br cr hrem
      dsimp only at hrec ⊢
      simp only [Nat.mod_mod_of_dvd _ hd] at hrec
      obtain ⟨hra,hrb,hrc,hrF⟩ := hrec
      have ae := top_reconstruct a k ha
      have be := top_reconstruct b k hb
      have ce := top_reconstruct c k hc
      have ustep := high_step (b &&& c) k l (Nat.and_lt_two_pow b hc) hl
      have vstep := high_step (a &&& c) k l (Nat.and_lt_two_pow a hc) hl
      have wstep := high_step (a &&& b) k l (Nat.and_lt_two_pow a hb) hl
      simp only [Nat.testBit_and, Nat.and_mod_two_pow] at ustep vstep wstep
      have ht := Nat.testBit_lt_two_pow hxk
      have hf := top_step a b c k ha hb hc
      simp only [ht, Bool.false_eq_true, ite_false] at hf
      have hma := congrArg (fun x => 2^k*x) hra
      have hmb := congrArg (fun x => 2^k*x) hrb
      have hmc := congrArg (fun x => 2^k*x) hrc
      simp only [Nat.mul_add] at hma hmb hmc
      cases hA : a.testBit k <;> cases hB : b.testBit k <;> cases hC : c.testBit k <;>
        simp [hA,hB,hC] at ht ae be ce ustep vstep wstep hf <;>
        rw [ustep,vstep,wstep] <;> simp only [blockPoly, term,hA,hB,hC] at hf ⊢ <;>
        simp only [Nat.zero_add, Nat.add_zero, Nat.add_mul, Nat.mul_add] at hf ⊢ <;>
        rw [hrF] at hf <;>
        simp only [blockPoly] at hf <;>
        simp only [Nat.mul_comm] at hma hmb hmc hf ⊢ <;>
        omega
    · have hp : 2^(k+1) <= 2^l := Nat.pow_le_pow_right (by decide) (by omega)
      exact high_split_small a b c l (by omega) (by omega) (by omega)

-- A fixed number of bitwise and arithmetic operations: masks above the
-- highest odd-parity bit, plus one explicit terminal contribution.
def closed (a b c : Nat) : Nat :=
  let X := a ^^^ b ^^^ c
  let l := if X = 0 then 0 else X.log2+1
  blockPoly (high (b &&& c) l) (high (a &&& c) l) (high (a &&& b) l)
    (a%2^l) (b%2^l) (c%2^l) + (if X = 0 then 0 else term a b c X.log2)

private theorem terminal_mod (a b c k : Nat) :
    term (a%2^(k+1)) (b%2^(k+1)) (c%2^(k+1)) k = term a b c k := by
  have hd : 2^k ∣ 2^(k+1) := Nat.pow_dvd_pow 2 (by omega)
  simp [term, Nat.testBit_mod_two_pow, Nat.mod_mod_of_dvd _ hd]

theorem closed_formula (a b c : Nat) : F a b c = closed a b c := by
  let k := (max a (max b c)).log2+1
  have hm : max a (max b c) < 2^k := Nat.lt_log2_self
  have ha : a < 2^k := by omega
  have hb : b < 2^k := by omega
  have hc : c < 2^k := by omega
  unfold closed
  dsimp only
  by_cases hx : a ^^^ b ^^^ c = 0
  · simp only [hx, ite_true, Nat.pow_zero, Nat.mod_one]
    have hs := (high_split a b c k 0 ha hb hc (by simp [hx])).2.2.2
    simp only [Nat.pow_zero, Nat.mod_one] at hs
    have hz : F 0 0 0 = 0 := rfl
    rw [hs,hz]
  · simp only [hx, ite_false]
    let e := (a ^^^ b ^^^ c).log2
    have hp : a ^^^ b ^^^ c < 2^(e+1) := Nat.lt_log2_self
    have hl : 2^e <= a ^^^ b ^^^ c := Nat.log2_self_le hx
    have hs := (high_split a b c k (e+1) ha hb hc hp).2.2.2
    let x := a%2^(e+1)
    let y := b%2^(e+1)
    let z := c%2^(e+1)
    have hbit : (x ^^^ y ^^^ z).testBit e = true := by
      dsimp [x,y,z]
      rw [xor3_mod, Nat.mod_eq_of_lt hp]
      exact Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt hl hp
    have ht := top_step x y z e (Nat.mod_lt _ (low_pos _))
      (Nat.mod_lt _ (low_pos _)) (Nat.mod_lt _ (low_pos _))
    simp only [hbit, ite_true, Nat.add_zero] at ht
    have hterm : term x y z e = term a b c e := terminal_mod a b c e
    rw [hterm] at ht
    rw [hs]
    change blockPoly _ _ _ x y z + F x y z = blockPoly _ _ _ x y z + term a b c e
    rw [ht]

-- The exact literal prefix and upper-interval counting statements.
theorem literal_closed (a b c : Nat) :
    triples (List.range a) (List.range b) (List.range c) = closed a b c := by
  rw [literal_prefix_formula, ← formula, closed_formula]

theorem upper_closed (n a b t : Nat) (ha : a <= 2^n) (hb : b <= 2^n) (ht : t <= 2^n) :
    triples (tail n a) (tail n b) (tail n t) = a*b-closed a b (2^n-t) := by
  rw [upper_triple_complement n a b t ha hb ht, closed_formula]

#print axioms high_split
#print axioms closed_formula
#print axioms literal_closed
#print axioms upper_closed
end XorClosed150
