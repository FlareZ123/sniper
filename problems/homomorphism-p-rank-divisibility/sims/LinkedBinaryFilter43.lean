import Std

/- Arithmetic and finite kernels for the linked binary phase filtration.
   The group construction and CRT assembly are in the companion manuscript. -/
namespace LinkedBinaryFilter43

def phase (t r : Nat) : Nat := 2^t - 2^(t-r)

theorem phaseFactor (t r : Nat) (hr : r <= t) :
    phase t r = 2^(t-r) * (2^r - 1) := by
  have h : t - r + r = t := Nat.sub_add_cancel hr
  unfold phase
  rw [Nat.mul_sub, Nat.mul_one, <- Nat.pow_add, h]

theorem earlyPhase (t r s : Nat) (hr : r <= t) (hs : s <= t-r) :
    Dvd.dvd (2^s) (phase t r) := by
  rw [phaseFactor t r hr]
  have hd : Dvd.dvd (2^s) (2^(t-r)) := by
    refine ⟨2^(t-r-s), ?_⟩
    rw [<- Nat.pow_add, Nat.add_sub_of_le hs]
  exact Nat.dvd_trans hd (Nat.dvd_mul_right _ _)

theorem boundaryPhase (s r : Nat) (hs : 0 < s) (hr : 0 < r) :
    phase (s+r-1) r % 2^s = 2^(s-1) := by
  have hsr : r <= s+r-1 := by omega
  rw [phaseFactor _ _ hsr]
  have hsub : s+r-1-r = s-1 := by omega
  rw [hsub]
  have hs' : s = (s-1)+1 := by omega
  have hr' : r = (r-1)+1 := by omega
  have he2 : 2^s = 2^(s-1)*2 := by
    calc
      2^s = 2^((s-1)+1) := congrArg (fun z : Nat => 2^z) hs'
      _ = _ := Nat.pow_succ _ _
  rw [he2, Nat.mul_mod_mul_left]
  have hh : (2^r-1) % 2 = 1 := by
    have he : 2^r = 2^(r-1)*2 := by
      calc
        2^r = 2^((r-1)+1) := congrArg (fun z : Nat => 2^z) hr'
        _ = _ := Nat.pow_succ _ _
    have hp : 0 < 2^(r-1) := Nat.pow_pos (by decide)
    omega
  rw [hh, Nat.mul_one]

-- A padded two-form phase at rank one has the OR parity, so its
-- second difference is precisely the bilinear Boolean product.
theorem rankOneGate : forall (a b c : Bool),
    ((a || b) ^^ a ^^ b ^^ (c && b)) = ((a ^^ c) && b) := by decide

-- At rank two, a two-form phase is the determinant; single forms
-- contribute nothing on the active diagonal.
def det2 (a b c d : Bool) : Bool := (a && d) ^^ (b && c)

theorem rankTwoGate : forall (a a' b b' : Bool),
    det2 a a' b b' = ((a && b') ^^ (a' && b)) := by decide

def sign (b : Bool) : Int := if b then -1 else 1

theorem signXor : forall (a b : Bool), sign (a ^^ b) = sign a * sign b := by decide

def sumCharacter : List Bool -> Int
  | [] => 1
  | a :: xs => sumCharacter xs + sign a * sumCharacter xs

theorem characterOrthogonality (xs : List Bool) :
    sumCharacter xs = if xs.all (!.) then (2 : Int)^xs.length else 0 := by
  induction xs with
  | nil => simp [sumCharacter]
  | cons a xs ih =>
    cases a
    case false =>
      simp [sumCharacter, sign, ih, Int.pow_succ]
      split <;> omega
    case true =>
      simp [sumCharacter, sign, Int.add_right_neg]

theorem twoCharacterOrthogonality (xs ys : List Bool) :
    sumCharacter xs * sumCharacter ys =
      if xs.all (!.) && ys.all (!.) then (2 : Int)^(xs.length+ys.length) else 0 := by
  rw [characterOrthogonality, characterOrthogonality, Int.pow_add]
  cases xs.all (!.) <;> cases ys.all (!.) <;> simp

-- The actual four-term sum for a pair of source vectors and one private
-- multiplier row. This includes dependent pairs, not just rank two.
theorem pairFilter : forall (a a' : Bool),
    sign (det2 a a' false false) + sign (det2 a a' false true) +
    sign (det2 a a' true false) + sign (det2 a a' true true) =
      (if !a && !a' then 4 else 0) := by decide

def bitInt (a : Bool) : Int := if a then 1 else 0

-- Opposite character exponents plus an e* term give zero on the
-- underlying linear reserve and minus twice the desired exponent
-- on its affine translate.
theorem pairedCoset : forall (a e : Bool),
    bitInt (a ^^ e) - bitInt a - bitInt e =
      if e then -2 * bitInt a else 0 := by decide

theorem degreeTwoPhase : forall (a b : Bool),
    bitInt a + bitInt b - bitInt (a ^^ b) = 2 * bitInt (a && b) := by decide

theorem degreeThreePhase : forall (a b c : Bool),
    bitInt a + bitInt b + bitInt c - bitInt (a ^^ b) -
    bitInt (a ^^ c) - bitInt (b ^^ c) + bitInt (a ^^ b ^^ c) =
      4 * bitInt (a && b && c) := by decide

-- Raised ternary precision is enough to recover the literal rank-two
-- coefficient after the rank-one count has already been fixed.
theorem ternaryLift (m a b : Int) (_hm : 0 < m)
    (ha : Dvd.dvd m a) (hh : Dvd.dvd (3*m) (3*a+6*b)) (hodd : m % 2 = 1) : Dvd.dvd m b := by
  obtain ⟨u, hu⟩ := ha
  obtain ⟨v, hv⟩ := hh
  have h : 2*b = m*(v-u) := by
    rw [hu] at hv
    simp only [Int.mul_sub, Int.mul_assoc] at *
    grind
  refine ⟨(v-u)/2, ?_⟩
  have hpar : (v-u) % 2 = 0 := by
    have hp := congrArg (fun x : Int => x % 2) h
    rw [Int.mul_emod m (v-u) 2, hodd] at hp
    omega
  have he : v-u = 2*((v-u)/2) := by omega
  have hh2 : m*(v-u) = 2*(m*((v-u)/2)) := by
    calc
      m*(v-u) = m*(2*((v-u)/2)) := congrArg (fun z : Int => m*z) he
      _ = 2*(m*((v-u)/2)) := by rw [<- Int.mul_assoc, Int.mul_comm m 2, Int.mul_assoc]
  omega

-- These are the two possible normalized quarter-root factors mod 17.
theorem quarterRoot17 : (11 : Fin 17)^8 = 16 /\ (7 : Fin 17)^8 = 16 := by decide

theorem smallOrders : (2 : Fin 5)^2 = 4 /\ (2 : Fin 17)^4 = 16 := by decide

#print axioms phaseFactor
#print axioms earlyPhase
#print axioms boundaryPhase
#print axioms rankOneGate
#print axioms rankTwoGate
#print axioms signXor
#print axioms characterOrthogonality
#print axioms twoCharacterOrthogonality
#print axioms pairFilter
#print axioms pairedCoset
#print axioms degreeTwoPhase
#print axioms degreeThreePhase
#print axioms ternaryLift
#print axioms quarterRoot17
#print axioms smallOrders
end LinkedBinaryFilter43
