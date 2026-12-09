import Std

/-! Core arithmetic for the exact first split-separation coefficient.
All binomial coefficients below are the Pascal recursion, with no imported
binomial/factorial axioms. The combinatorial identification is in the manuscript. -/
namespace SandwichSplit42

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

@[simp] theorem choose_zero (n : Nat) : choose n 0 = 1 := by cases n <;> rfl
@[simp] theorem choose_one (n : Nat) : choose n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [choose, ih, Nat.add_comm]

theorem choose_pos (n k : Nat) (h : k ≤ n) : 0 < choose n k := by
  induction n generalizing k with
  | zero =>
    have hk : k = 0 := by omega
    subst k
    decide
  | succ n ih =>
    cases k with
    | zero => simp
    | succ k =>
      have hk : k ≤ n := by omega
      have hp := ih k hk
      change 0 < choose n k + choose n (k+1)
      omega

-- A vertical ratio, including zero cases, proved directly from Pascal.
theorem choose_vertical (n k : Nat) :
    (k+1) * choose (n+1) (k+1) = (n+1) * choose n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [choose]
  | succ n ih =>
    cases k with
    | zero => simp
    | succ k =>
      have h1 := ih k
      have h2 := ih (k+1)
      have e1 : choose (n+2) (k+2) = choose (n+1) (k+1) + choose (n+1) (k+2) := rfl
      have e2 : choose (n+1) (k+1) = choose n k + choose n (k+1) := rfl
      grind

-- A horizontal ratio in subtraction-free form.
theorem choose_horizontal (n k : Nat) :
    (k+1) * choose n (k+1) + k * choose n k = n * choose n k := by
  cases n with
  | zero => cases k <;> simp [choose]
  | succ n =>
    cases k with
    | zero => simp
    | succ k =>
      have h1 := choose_vertical n k
      have h2 := choose_vertical n (k+1)
      have e1 : choose (n+1) (k+1) = choose n k + choose n (k+1) := rfl
      grind

def central (a : Nat) := choose (2*a) a

theorem central_pos (a : Nat) : 0 < central a := by
  unfold central
  apply choose_pos
  omega

-- C_(a+1) / C_a = 2(2a+1)/(a+1).
theorem central_ratio (a : Nat) :
    (a+1) * central (a+1) = 2*(2*a+1)*central a := by
  unfold central
  have h1 := choose_vertical (2*a+1) a
  have h2 := choose_horizontal (2*a+1) a
  have h3 := choose_vertical (2*a) a
  rw [show 2*(a+1) = 2*a+2 by omega]
  grind

-- Off-centre mixed-boundary factor.
theorem offset_ratio (a : Nat) :
    (a+2) * choose (2*(a+1)) a = 2*(2*a+1)*central a := by
  have hc := central_ratio a
  have h1 := choose_horizontal (2*(a+1)) a
  unfold central at hc ⊢
  grind

def mixed (a b : Nat) := central a * choose (2*(b+1)) b + central b * choose (2*(a+1)) a

def den (a b : Nat) := (a+2)*(b+2)
def fac (a b : Nat) := (a+2)*2*(2*b+1)+(b+2)*2*(2*a+1)

theorem mixed_scaled (a b : Nat) : den a b * mixed a b = central a * central b * fac a b := by
  have ha := offset_ratio a
  have hb := offset_ratio b
  unfold den mixed fac
  calc
    _ = (a+2)*central a*((b+2)*choose (2*(b+1)) b) + (b+2)*central b*((a+2)*choose (2*(a+1)) a) := by grind
    _ = _ := by rw [ha,hb]; grind

def bef (a b : Nat) := 2*(2*b+1)*(a+1)*fac a (b+1)*den (a+1) b
def aft (a b : Nat) := 2*(2*a+1)*(b+1)*fac (a+1) b*den a (b+1)
def scale (a b : Nat) := (a+1)*(b+1)*den a (b+1)*den (a+1) b

theorem poly_gap (a c : Nat) :
  bef a (a+c+1) = aft a (a+c+1) +
     4*(c+1)*(4*a^4+8*a^3*c+30*a^3+4*a^2*c^2+41*a^2*c+92*a^2+
       11*a*c^2+77*a*c+144*a+12*c^2+63*c+90) := by
  unfold bef aft fac den
  grind

theorem before_scaled (a b : Nat) : scale a b * mixed a (b+1) = central a * central b * bef a b := by
  unfold scale bef
  calc
    _ = (a+1)*(b+1)*den (a+1) b*(den a (b+1)*mixed a (b+1)) := by grind
    _ = (a+1)*den (a+1) b*central a*fac a (b+1)*((b+1)*central (b+1)) := by rw [mixed_scaled]; grind
    _ = _ := by rw [central_ratio]; grind

theorem after_scaled (a b : Nat) : scale a b * mixed (a+1) b = central a * central b * aft a b := by
  unfold scale aft
  calc
    _ = (a+1)*(b+1)*den a (b+1)*(den (a+1) b*mixed (a+1) b) := by grind
    _ = (b+1)*den a (b+1)*central b*fac (a+1) b*((a+1)*central (a+1)) := by rw [mixed_scaled]; grind
    _ = _ := by rw [central_ratio]; grind

theorem mixed_strict (a b : Nat) (hab : a < b) : mixed (a+1) b < mixed a (b+1) := by
  obtain ⟨c,hc⟩ : ∃ c : Nat, b = a+c+1 := ⟨b-a-1, by omega⟩
  have he := poly_gap a c
  rw [← hc] at he
  have hpos : 0 < 4*(c+1)*(4*a^4+8*a^3*c+30*a^3+4*a^2*c^2+41*a^2*c+92*a^2+
       11*a*c^2+77*a*c+144*a+12*c^2+63*c+90) := by
    apply Nat.mul_pos
    · omega
    · omega
  have hlt : aft a b < bef a b := by omega
  have hmul := Nat.mul_lt_mul_of_pos_left hlt (Nat.mul_pos (central_pos a) (central_pos b))
  rw [← after_scaled, ← before_scaled] at hmul
  exact Nat.lt_of_mul_lt_mul_left hmul

theorem central_split_strict (a b : Nat) (hab : a < b) : central (a+1)*central b < central a*central (b+1) := by
  have h1 : (a+1)*2*(2*b+1) = (b+1)*2*(2*a+1) + 2*(b-a) := by
    have hb : b = a + (b-a) := by omega
    calc
      _ = (a+1)*2*(2*(a+(b-a))+1) := by rw [← hb]
      _ = (a+(b-a)+1)*2*(2*a+1)+2*(b-a) := by grind
      _ = _ := by rw [← hb]
  have hp : (b+1)*2*(2*a+1) < (a+1)*2*(2*b+1) := by omega
  have hm := Nat.mul_lt_mul_of_pos_left hp (Nat.mul_pos (central_pos a) (central_pos b))
  have h2 : (a+1)*(b+1)*(central (a+1)*central b) = central a*central b*((b+1)*2*(2*a+1)) := by
    calc
      _ = (b+1)*central b*((a+1)*central (a+1)) := by grind
      _ = _ := by rw [central_ratio]; grind
  have h3 : (a+1)*(b+1)*(central a*central (b+1)) = central a*central b*((a+1)*2*(2*b+1)) := by
    calc
      _ = (a+1)*central a*((b+1)*central (b+1)) := by grind
      _ = _ := by rw [central_ratio]; grind
  rw [← h2,← h3] at hm
  exact Nat.lt_of_mul_lt_mul_left hm

-- Boolean gap lemma, used for h=2.
def countTrue (xs : List Bool) : Nat := xs.count true
def countFalse (xs : List Bool) : Nat := xs.count false

theorem counts_sum (xs : List Bool) : countTrue xs + countFalse xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [countTrue,countFalse] at * <;> omega

theorem mixed_gap (xs : List Bool) (hl : 2 ≤ xs.length)
    (ht : countTrue xs < 2) (hf : countFalse xs < 2) :
    xs = [true,false] ∨ xs = [false,true] := by
  have hs := counts_sum xs
  have hn : xs.length = 2 := by omega
  cases xs with
  | nil => simp at hn
  | cons x xs =>
    cases xs with
    | nil => simp at hn
    | cons y xs =>
      have hz : xs = [] := by apply List.length_eq_zero_iff.mp; simpa using hn
      subst xs
      cases x <;> cases y <;> simp [countTrue,countFalse] at *

#print axioms mixed_strict
#print axioms central_split_strict
#print axioms mixed_gap
end SandwichSplit42
