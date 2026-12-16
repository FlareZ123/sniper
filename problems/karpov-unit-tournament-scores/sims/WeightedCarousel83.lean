import Std

def skewAlt (z : Nat → Int) (j : Nat) : Nat → Int
  | 0 => 0
  | h+1 => skewAlt z j h + z (j+2*h+2) - z (j+2*h+1)

theorem residue_telescope (r : Nat → Int) (c : Int) (j h : Nat) :
    skewAlt (fun i => r i + r (i+1) - c) j h = r (j+2*h+1) - r (j+1) := by
  induction h with
  | zero => simp [skewAlt]
  | succ h ih =>
    simp only [skewAlt, ih]
    have e1 : j + 2 * (h + 1) + 1 = j + 2*h+2+1 := by omega
    have e2 : j+2*h+1+1 = j+2*h+2 := by omega
    rw [e1,e2]
    omega

theorem residue_period (r : Nat → Int) (c : Int) (j h : Nat)
    (hr : r (j+2*h+1) = r j) :
    skewAlt (fun i => r i + r (i+1) - c) j h = r j - r (j+1) := by
  rw [residue_telescope,hr]

theorem residue_bounds (p q r : Int) (_hp : 0 < p) (_hq : 0 < q)
    (hr : 0 ≤ r ∧ r < p+q) :
    let rr := if r < p then r+q else r-p
    let v := r+rr-(p+q-1)
    ((r-rr = -q ∧ -(p-1) ≤ v ∧ v ≤ p-1) ∨
     (r-rr = p ∧ -(q-1) ≤ v ∧ v ≤ q-1)) := by
  dsimp
  split <;> omega

theorem positive_mass (g t v M : Int) (ht : 0 ≤ t) (hM : -M ≤ v)
    (hg : 2*t*M < g) : 0 < g+2*t*v := by
  have h := Int.mul_le_mul_of_nonneg_left hM (show 0 ≤ 2*t by omega)
  grind

theorem ratio_two (g t : Int) :
    (g+2*t-1)+2*(g-2*t)=3*g-1-2*t ∧
    (g-2*t-1)+2*g=3*g-1-2*t ∧
    (g-1)+2*(g+2*t)=3*g-1+4*t := by omega

def seven : List (List Nat) := [[1,5,6,0,2,3,4],[2,6,4,0,3,1,5],[3,4,5,0,1,2,6]]

def ids : List Nat := [0,1,2,3,4,5,6]

def precedes (b : List Nat) (i j : Nat) : Bool := b.idxOf i < b.idxOf j

def wins (i j : Nat) : Nat := (seven.filter fun b => precedes b i j).length

def checkPair (i j : Nat) : Bool :=
  if i=j then true else
    let expect := if i=0 then j<4 else if j=0 then i>=4
      else if i<4 ∧ j<4 then (j+3-i)%3=1 || (i=3 ∧ j=1)
      else if i>=4 ∧ j>=4 then (j+3-i)%3=1 || (i=6 ∧ j=4)
      else if i<4 then j≠i+3 else i=j+3
    wins i j = if expect then 2 else 1

theorem seven_unit : seven.all (fun b => b.length = 7 && decide b.Nodup && b.all (· < 7)) = true ∧
    ids.all (fun i => ids.all (fun j => checkPair i j)) = true := by decide

def weight (g t : Int) (i : Nat) : Int := if i=0 then g else if i<4 then g+2*t else g-2*t

def centered (g t : Int) (i : Nat) : Int := (ids.map fun j =>
    if i=j then 0 else if wins i j = 2 then weight g t j else -weight g t j).sum

theorem seven_weights (g t : Int) :
    centered g t 0 = 12*t ∧ centered g t 1 = -2*t ∧ centered g t 2 = -2*t ∧
    centered g t 3 = -2*t ∧ centered g t 4 = -2*t ∧ centered g t 5 = -2*t ∧
    centered g t 6 = -2*t := by
  change ((0 : Int) + ((g + 2*t) + ((g + 2*t) + ((g + 2*t) + (-(g - 2*t) + (-(g - 2*t) + (-(g - 2*t) + (0)))))))) = 12*t ∧
    (-g + ((0 : Int) + ((g + 2*t) + (-(g + 2*t) + (-(g - 2*t) + ((g - 2*t) + ((g - 2*t) + (0)))))))) = -2*t ∧
    (-g + (-(g + 2*t) + ((0 : Int) + ((g + 2*t) + ((g - 2*t) + (-(g - 2*t) + ((g - 2*t) + (0)))))))) = -2*t ∧
    (-g + ((g + 2*t) + (-(g + 2*t) + ((0 : Int) + ((g - 2*t) + ((g - 2*t) + (-(g - 2*t) + (0)))))))) = -2*t ∧
    (g + ((g + 2*t) + (-(g + 2*t) + (-(g + 2*t) + ((0 : Int) + ((g - 2*t) + (-(g - 2*t) + (0)))))))) = -2*t ∧
    (g + (-(g + 2*t) + ((g + 2*t) + (-(g + 2*t) + (-(g - 2*t) + ((0 : Int) + ((g - 2*t) + (0)))))))) = -2*t ∧
    (g + (-(g + 2*t) + (-(g + 2*t) + ((g + 2*t) + ((g - 2*t) + (-(g - 2*t) + ((0 : Int) + (0)))))))) = -2*t
  omega

#print axioms residue_telescope
#print axioms residue_period
#print axioms residue_bounds
#print axioms positive_mass
#print axioms ratio_two
#print axioms seven_unit
#print axioms seven_weights
