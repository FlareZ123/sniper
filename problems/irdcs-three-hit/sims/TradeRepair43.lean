import Lean
set_option warningAsError true
set_option maxHeartbeats 0
namespace TradeRepair43

abbrev Vec (A : Type) := A → Int

def zero {A : Type} : Vec A := fun _ => 0
def add {A : Type} (x y : Vec A) : Vec A := fun i => x i + y i
def sub {A : Type} (x y : Vec A) : Vec A := fun i => x i - y i

def pow {A : Type} (T : Vec A → Vec A) : Nat → Vec A → Vec A
  | 0, f => f
  | n+1, f => T (pow T n f)

def series {A : Type} (T : Vec A → Vec A) : Nat → Vec A → Vec A
  | 0, _ => zero
  | n+1, f => add (series T n f) (pow T n f)

/-- Finite geometric inverse, without spectral theory or division. -/
theorem telescope {A : Type} (T : Vec A → Vec A)
    (hz : T zero = zero) (ha : ∀ x y, T (add x y) = add (T x) (T y))
    (n : Nat) (f : Vec A) :
    sub (series T n f) (T (series T n f)) = sub f (pow T n f) := by
  induction n with
  | zero =>
    simp only [series, pow, hz]
    funext i
    simp [sub, zero]
  | succ n ih =>
    simp only [series, pow, ha]
    funext i
    have h := congrFun ih i
    simp only [sub] at h
    simp only [sub, add]
    omega

/-- A nilpotent operator has an exact finite-series right inverse to I-T. -/
theorem nilpotent_inverse {A : Type} (T : Vec A → Vec A)
    (hz : T zero = zero) (ha : ∀ x y, T (add x y) = add (T x) (T y))
    (n : Nat) (f : Vec A) (hn : pow T n f = zero) :
    sub (series T n f) (T (series T n f)) = f := by
  rw [telescope T hz ha n f, hn]
  funext i
  simp [sub, zero]

/-- A row and its evaluated subset sums determine the target and base. -/
theorem row_target_unique (a d x x' d0 d0' s t j : Int)
    (hd : d = d0+s) (hd' : d = d0'+s)
    (ha : a = x-j*d0-t) (ha' : a = x'-j*d0'-t) : d0=d0' ∧ x=x' := by
  have h : d0=d0' := by omega
  subst d0'
  exact ⟨rfl, by omega⟩

/-- Interior trades are strictly backward; a chain of m steps spends m*c. -/
theorem chain_budget (m : Nat) (x : Nat → Int) (c : Int)
    (h : ∀ i, i < m → x (i+1) ≤ x i-c) :
    x m ≤ x 0 - (m : Int)*c := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hp : ∀ i, i < m → x (i+1) ≤ x i-c := by
      intro i hi
      exact h i (by omega)
    have hm := ih hp
    have hs := h m (by omega)
    have he : (↑(m+1) : Int)*c = (m : Int)*c+c := by
      simp [Int.add_mul]
    rw [he]
    omega

/-- If all indices lie in [0,n], a chain cannot spend more than n. -/
theorem chain_impossible (m : Nat) (x : Nat → Int) (c n : Int)
    (h : ∀ i, i < m → x (i+1) ≤ x i-c)
    (h0 : x 0 ≤ n) (hm : 0 ≤ x m) (hg : n < (m : Int)*c) : False := by
  have hb := chain_budget m x c h
  omega

/-- The two outer strips have capacity at most 7/10 for K>=3,H>=4.
Here a=K-1>=2 and b=H+1>=5. Cross multiplied form. -/
theorem outer_capacity (a b : Nat) (ha : 2 ≤ a) (hb : 5 ≤ b) :
    10*(a+b) ≤ 7*(a*b) := by
  have h1 : 2*b ≤ a*b := Nat.mul_le_mul_right b ha
  have h2 : 5*a ≤ b*a := Nat.mul_le_mul_right a hb
  rw [Nat.mul_comm b a] at h2
  omega

/-- New 720-grid certificate strictly improves the old lower bound. -/
theorem dual720_improves :
    (3294897587 : Nat)*143999999991 < 131892801760*3600000928 := by decide

theorem dual720_decimal : (915922 : Nat)*143999999991 < 131892801760*1000000 := by decide

theorem dual1440_improves :
    (131892801760 : Nat)*288000000013 < 263856975898*143999999991 := by decide

theorem dual1440_decimal : (916170 : Nat)*288000000013 < 263856975898*1000000 := by decide

end TradeRepair43
#print axioms TradeRepair43.telescope
#print axioms TradeRepair43.nilpotent_inverse
#print axioms TradeRepair43.row_target_unique
#print axioms TradeRepair43.chain_budget
#print axioms TradeRepair43.chain_impossible
#print axioms TradeRepair43.outer_capacity
#print axioms TradeRepair43.dual720_improves
#print axioms TradeRepair43.dual720_decimal
#print axioms TradeRepair43.dual1440_improves
#print axioms TradeRepair43.dual1440_decimal
