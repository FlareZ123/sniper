import Std

set_option maxHeartbeats 2000000

def qb (k : Int) : Int := 1 - 2*(2*k+1) + (k-1)*(2*k+1)*(2*k)

theorem qfactor (k : Int) : qb k + 1 = 2*k*(k+1)*(2*k-3) := by
  unfold qb
  grind

theorem terminal_factor (k c : Int) :
    qb k + c*(2*k+1)*(2*k)*(2*k+2) + 1 =
      2*k*(k+1)*(2*k-3+2*c*(2*k+1)) := by
  unfold qb
  grind

theorem q_lift (h : Int) : (qb (1+5*h) + 5 - 10*h) % 25 = 0 := by
  have he : qb (1+5*h) + 5 - 10*h = 25*h*h*(20*h+10) := by
    unfold qb
    grind
  rw [he]
  have he2 : 25*h*h*(20*h+10) = 25*(h*h*(20*h+10)) := by grind
  rw [he2, Int.mul_emod]
  simp

theorem k_residual (k : Int) (h1 : k % 5 = 1) (h2 : qb k % 25 = 0) : k % 25 = 16 := by
  let h := k / 5
  have hk : k = 1+5*h := by dsimp [h]; omega
  have hq := q_lift h
  rw [← hk] at hq
  omega

def bitVal : List Bool → Nat
  | [] => 0
  | b::bs => 2 * bitVal bs + (if b then 1 else 0)

def powBits (a m : Nat) : List Bool → Nat
  | [] => 1 % m
  | b::bs =>
    let r := powBits a m bs
    if b then (r*r*a) % m else (r*r) % m

theorem powBits_spec (a m : Nat) (bs : List Bool) : powBits a m bs = a^(bitVal bs) % m := by
  induction bs with
  | nil => simp [powBits, bitVal]
  | cons b bs ih =>
    cases b
    · simp only [powBits, bitVal, Bool.false_eq_true, ite_false, Nat.add_zero, ih, Nat.two_mul, Nat.pow_add]
      exact (Nat.mul_mod (a ^ bitVal bs) (a ^ bitVal bs) m).symm
    · simp only [powBits, bitVal, ite_true, ih, Nat.two_mul, Nat.pow_succ, Nat.pow_add]
      let x := a ^ bitVal bs
      change (x % m * (x % m) * a) % m = (x*x*a) % m
      calc
        _ = ((x % m * (x % m)) % m * (a % m)) % m := Nat.mul_mod _ _ _
        _ = ((x*x) % m * (a % m)) % m := by rw [← Nat.mul_mod x x m]
        _ = _ := (Nat.mul_mod (x*x) a m).symm

def witnessBits : List Bool := [true, true, true, true, true, false, true, false, false, false, true, true, true, true, false, false, true, false, false, false, true, false, false, true]
def periodBits : List Bool := [false, true, true, true, true, true, false, true, false, false, false, true, true, true, true, false, false, true, false, false, false, true, false, false, true]

theorem witness_residue : 5^9518175 % 589947991482600 = 578150677081925 := by
  have h : bitVal witnessBits = 9518175 := by decide
  rw [← h, ← powBits_spec]
  decide

theorem witness_period : 5^19036350 % 23597919659304 = 1 := by
  have h : bitVal periodBits = 19036350 := by decide
  rw [← h, ← powBits_spec]
  decide

def shortBits : List Bool := [true, false, true, false, true, false, true, false, true, false, true, false, false, true, true, true, true]
def shortPeriodBits : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, false, true, true, true, true]

theorem short_residue : 5^124245 % 662844727118330262600 = 649587850359216108725 := by
  have h : bitVal shortBits = 124245 := by decide
  rw [← h, ← powBits_spec]
  decide

theorem short_period : 5^248490 % 26513789084733210504 = 1 := by
  have h : bitVal shortPeriodBits = 248490 := by decide
  rw [← h, ← powBits_spec]
  decide

def witnessF (r h C x : Int) : Int :=
  r+5-2*(x-r)+h*(x-r)*(x-r-5)+C*(x-r)*((x-r)*(x-r)-25)

theorem orbit_zero (r h C : Int) : witnessF r h C r = r+5 := by
  unfold witnessF; grind

theorem orbit_one (r h C : Int) : witnessF r h C (r+5) = r-5 := by
  unfold witnessF; grind

theorem orbit_two (r h C : Int) : witnessF r h C (r-5) = r+5*(2*(1+5*h)+1) := by
  unfold witnessF; grind

theorem orbit_three (r h C : Int) :
  let k := 1+5*h
  let B := 2*k+1
  witnessF r h C (r+5*B) = r+5*(qb k+25*C*B*(B-1)*(B+1)) := by
  dsimp [witnessF, qb]
  grind

#print axioms qfactor
#print axioms terminal_factor
#print axioms q_lift
#print axioms k_residual
#print axioms powBits_spec
#print axioms witness_residue
#print axioms witness_period
#print axioms short_residue
#print axioms short_period
#print axioms orbit_zero
#print axioms orbit_one
#print axioms orbit_two
#print axioms orbit_three
