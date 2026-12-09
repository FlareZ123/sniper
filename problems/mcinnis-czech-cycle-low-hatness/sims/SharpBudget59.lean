import Std

/- Arithmetic obstruction to unequal binary label partitions at saturation.
   Variables L,R are signed sums over low labels (with multiplicity), and
   X,Y are signed sums over endpoint palettes. -/
theorem binary_balance (q p h X Y L R : Int)
    (_hq : 2 < q) (_hp : 0 < p) (hh : 0 < h)
    (hb : q * h = 2 * p)
    (hl : (q - 2) * L = p * X)
    (hr : (q - 2) * R = p * Y)
    (hw : h * X * Y = L * Y + R * X) : X = 0 ∨ Y = 0 := by
  have h1 : (q - 2) * (h * X * Y) = (2 * p) * X * Y := by
    rw [hw, Int.mul_add, ← Int.mul_assoc, hl, ← Int.mul_assoc, hr]
    calc
      p * X * Y + p * Y * X = p * X * Y + p * X * Y := by congr 1 <;> ac_rfl
      _ = 2 * p * X * Y := by rw [Int.two_mul, Int.add_mul, Int.add_mul]
  have h2 : q * (h * X * Y) = (2 * p) * X * Y := by
    rw [← Int.mul_assoc, ← Int.mul_assoc, hb]
  have h3 : 2 * (h * X * Y) = 0 := by
    rw [Int.sub_mul] at h1
    omega
  have hz : h * X * Y = 0 := by omega
  rcases Int.mul_eq_zero.mp hz with h' | hy
  · rcases Int.mul_eq_zero.mp h' with hh' | hx
    · omega
    · exact Or.inl hx
  · exact Or.inr hy

/- A low-count margin cannot be too large, and an odd omission budget forces
   a nontrivial arithmetic threshold. The hypothesis 2*ell > h comes from
   the mean low count h/2. -/
theorem odd_threshold (q p h ell M : Nat)
    (hq : 4 ≤ q) (hb : q * h = 2 * p)
    (hm : (q-1) * ell + M = p)
    (hlarge : h < 2 * ell) : q - 1 ≤ h := by
  have hq' : q - 1 + 1 = q := by omega
  have h1 : (q-1) * (h+1) ≤ (q-1) * (2*ell) :=
    Nat.mul_le_mul_left _ (by omega)
  have h2 : (q-1) * (2*ell) ≤ 2*p := by
    rw [Nat.mul_left_comm]
    exact Nat.mul_le_mul_left _ (by omega)
  have h3 : (q-1)*h+h=q*h := by
    rw [← Nat.succ_mul]
    congr 1
  rw [Nat.mul_add, Nat.mul_one] at h1
  omega

theorem odd_threshold_strict (q p h ell M : Nat)
    (hq : 4 ≤ q) (hb : q * h = 2 * p)
    (hm : (q-1) * ell + M = p) (hmpos : 0 < M)
    (hlarge : h < 2 * ell) : q - 1 < h := by
  have hq' : q - 1 + 1 = q := by omega
  have h1 : (q-1) * (h+1) ≤ (q-1) * (2*ell) :=
    Nat.mul_le_mul_left _ (by omega)
  have h2 : (q-1) * (2*ell) < 2*p := by
    rw [Nat.mul_left_comm]
    exact Nat.mul_lt_mul_of_pos_left (by omega) (by decide)
  have h3 : (q-1)*h+h=q*h := by
    rw [← Nat.succ_mul]
    congr 1
  rw [Nat.mul_add, Nat.mul_one] at h1
  omega

/- Literal six-vertex unrestricted hat game: A=12 colors, B,Z=4,
   C,D,Y=3. Central profiles indexed by a low B label and a low Z label
   in {0,1,2}; Z label 3 is always mid. Omit exactly 6 of 12 guesses. -/
namespace Six
abbrev A := Fin 4 × Fin 3
abbrev Q := Fin 4
abbrev T := Fin 3

def bit (b : Q) : T := ⟨b.val % 2, by omega⟩
def mate (b : Q) : Q := ⟨if b.val % 2 = 0 then b.val+1 else b.val-1, by
  have hb := b.isLt
  split <;> omega⟩
def bguess (a : A) (c : T) : Q := if c = bit a.1 then mate a.1 else a.1
def zguess (a : A) (y : T) : Q := if y = 0 then 3 else ⟨a.2.val, by omega⟩
def cguess (b : Q) (d : T) : T := if d = 2 then 2 else bit b
-- On the surviving binary path D--Y, D guesses 0 when Y=1, 1 when Y=2.
def dguess (c y : T) : T := if c ≠ 2 then 2 else if y = 1 then 0 else 1
-- Y guesses 2 when D=0 and 1 when D=1, so at least one endpoint wins.
def yguess (d : T) (z : Q) : T := if z ≠ 3 then 0 else if d = 0 then 2 else 1

def omitted (a : A) (b z : Q) : Bool :=
  decide (b = a.1 ∨ z.val = a.2.val ∨ (b = mate a.1 ∧ z = 3))

def aguess (a : A) (b z : Q) : Bool := !(omitted a b z)

def colors : List A := (List.finRange 4).flatMap (fun b => (List.finRange 3).map (fun r => (b,r)))

theorem six_exact_budget : ∀ b z : Q, (colors.filter (fun a => aguess a b z)).length = 6 := by decide

theorem six_literal_game : ∀ (a1 : Q) (a2 : T) (b z : Q) (c d y : T),
    aguess (a1,a2) b z = true ∨ bguess (a1,a2) c = b ∨ cguess b d = c ∨
    dguess c y = d ∨ yguess d z = y ∨ zguess (a1,a2) y = z := by decide
end Six

#print axioms binary_balance
#print axioms odd_threshold
#print axioms odd_threshold_strict
#print axioms Six.six_exact_budget
#print axioms Six.six_literal_game

/- A second sharp game: central palette 6, neighbor palettes 4, four
   inward ternary vertices, central guess budget 3. No replication of a
   four-color central game can have this central palette size. -/
namespace Half
abbrev Q := Fin 4
abbrev T := Fin 3
abbrev A := Fin 6

def profile (a : A) : Q × Q × Q × Q :=
  match a.val with
  | 0 => (0,0,3,3)
  | 1 => (0,1,3,2)
  | 2 => (1,0,2,3)
  | 3 => (1,1,2,2)
  | 4 => (2,2,3,3)
  | _ => (3,3,2,2)

def bit (b : Q) : T := ⟨b.val % 2, by omega⟩
def bguess (a : A) (c : T) : Q :=
  let (l,_,u,_) := profile a
  if c = bit l then u else l
def zguess (a : A) (y : T) : Q :=
  let (_,r,_,v) := profile a
  if y = bit r then v else r
def cguess (b : Q) (d : T) : T := if d = 2 then 2 else bit b
def yguess (x : T) (z : Q) : T := if x = 2 then 2 else bit z
def dguess (c x : T) : T := if c ≠ 2 then 2 else if x = 0 then 0 else 1
def xguess (d y : T) : T := if y ≠ 2 then 2 else if d = 0 then 1 else 0
def aguess (a : A) (b z : Q) : Bool :=
  let (l,r,u,v) := profile a
  !(decide (b = l ∨ z = r ∨ (b = u ∧ z = v)))

theorem half_exact_budget : ∀ b z : Q,
    ((List.finRange 6).filter (fun a => aguess a b z)).length = 3 := by decide

theorem half_literal_game : ∀ (a : A) (b z : Q) (c d x y : T),
    aguess a b z = true ∨ bguess a c = b ∨ cguess b d = c ∨
    dguess c x = d ∨ xguess d y = x ∨ yguess x z = y ∨ zguess a y = z := by decide
end Half

#print axioms Half.half_exact_budget
#print axioms Half.half_literal_game
