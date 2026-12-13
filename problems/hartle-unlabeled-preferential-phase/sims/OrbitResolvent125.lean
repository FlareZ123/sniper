import Std

namespace OrbitResolvent125

def rateUnit : Nat := 10000000000
def valueUnit : Nat := 10000000000000000000000

def ceilDiv (n d : Nat) : Nat := (n+d-1)/d

theorem floor_bound (n d : Nat) : (n/d)*d ≤ n := Nat.div_mul_le_self n d

theorem ceil_bound (n d : Nat) (hd : 0 < d) : n ≤ ceilDiv n d*d := by
  unfold ceilDiv
  have h1 := Nat.mod_add_div (n+d-1) d
  have h2 := Nat.mod_lt (n+d-1) hd
  rw [Nat.mul_comm d] at h1
  omega

-- A local certificate in scaled cross-multiplied form.  For any true
-- nonnegative rational numerator X and exact positive denominator D,
-- certified integer numerator bounds imply the output bounds.
theorem local_rounding (L H D : Nat) (X : Rat) (hd : 0 < D)
    (hl : (L : Rat) ≤ X) (hh : X ≤ (H : Rat)) :
    ((L/D : Nat) : Rat)*(D : Rat) ≤ X ∧
      X ≤ ((ceilDiv H D : Nat) : Rat)*(D : Rat) := by
  have h1 := floor_bound L D
  have h2 := ceil_bound H D hd
  have h1' : (((L/D)*D : Nat) : Rat) ≤ (L : Rat) := by exact_mod_cast h1
  have h2' : (H : Rat) ≤ ((ceilDiv H D*D : Nat) : Rat) := by exact_mod_cast h2
  rw [Rat.natCast_mul] at h1' h2'
  exact ⟨Rat.le_trans h1' hl, Rat.le_trans hh h2'⟩

-- A pair of certified integer endpoints in valueUnit units.
abbrev Pair := Nat × Nat

def zeroPair : Pair := (0,0)

-- Decreasing j, appending at the front. cur[0] is the already computed
-- j+1 value, prev[j-1] is the previous u row when u,j>0.
def rowLoop (A B u : Nat) (prev : List Pair) : Nat -> List Pair -> List Pair
  | 0, cur => cur
  | j+1, cur =>
    let den := B+(u+1)*rateUnit+A+(if j>0 then A else 0)
    let start := if u=0 && j=1 then B*valueUnit else 0
    let p := if u>0 && j>0 then prev[j-1]?.getD zeroPair else zeroPair
    let q := cur.headD zeroPair
    let c := u*rateUnit+A
    let lo := start+c*p.1+A*q.1
    let hi := start+c*p.2+A*q.2
    rowLoop A B u prev j ((lo/den,ceilDiv hi den)::cur)

def row (A B u : Nat) (prev : List Pair) : List Pair :=
  rowLoop A B u prev (u+2) [zeroPair]

def sumRows (A B : Nat) : Nat -> List Pair × Pair
  | 0 => ([],zeroPair)
  | u+1 =>
    let (prev,z) := sumRows A B u
    let cur := row A B u prev
    let q0 := cur.headD zeroPair
    (cur,(z.1+q0.1,z.2+q0.2))

def interval (A B M : Nat) : Pair :=
  let z := (sumRows A B (M+1)).2
  (z.1,z.2+ceilDiv (valueUnit*A^(M+2)) ((A+B)^(M+2)))

def positiveSign (A B M : Nat) : Prop :=
  A*valueUnit < B*valueUnit+A*(interval A B M).1

def negativeSign (A B M : Nat) : Prop :=
  B*valueUnit+A*(interval A B M).2 < A*valueUnit

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem alpha_left : negativeSign 10000000000 9038008905 56 := by
  unfold negativeSign
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem alpha_right : positiveSign 10000000000 9038008906 56 := by
  unfold positiveSign
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem delta_left : positiveSign 11151294296 10000000000 56 := by
  unfold positiveSign
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem delta_right : negativeSign 11151294297 10000000000 56 := by
  unfold negativeSign
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem source_shift_supercritical : negativeSign 11983100000 10000000000 56 := by
  unfold negativeSign
  decide +kernel

#print axioms floor_bound
#print axioms ceil_bound
#print axioms local_rounding
#print axioms alpha_left
#print axioms alpha_right
#print axioms delta_left
#print axioms delta_right
#print axioms source_shift_supercritical

end OrbitResolvent125
