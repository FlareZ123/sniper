import Std
import Lean

/-! Agent 70: exact algebraic components of the shifted-skew path Pfaffian.
The lattice-path bijection, LGV, exterior algebra minor-sum and the general
linear derivative reduction are proved in the companion manuscript. This
file checks the alternating Pfaffian sign recurrence, binomial summation,
and small independent literal shifted-grid enumerations. -/
set_option warningAsError true
namespace ShiftedPfaff70

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def shiftedSum (a b : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => shiftedSum a b n + choose (a+n) b

theorem hockeyStick (a b n : Nat) :
    shiftedSum a b n + choose a (b+1) = choose (a+n) (b+1) := by
  induction n with
  | zero => simp [shiftedSum]
  | succ n ih =>
    change shiftedSum a b n + choose (a+n) b + choose a (b+1) = choose (a+n) b + choose (a+n) (b+1)
    omega

def alt : Nat → Int
  | 0 => 0
  | n+1 => 1-alt n

theorem alt_even (n : Nat) : alt (2*n) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have he : 2*(n+1)=2*n+1+1 := by omega
    rw [he]
    simp [alt, ih]

theorem alt_odd (n : Nat) : alt (2*n+1) = 1 := by
  simp [alt, alt_even]

-- Expansion along the first row for the all-ones-above-diagonal Pfaffian,
-- indexed by half its dimension: the 2m+2 recurrence has 2m+1 terms.
def onesPf : Nat → Int
  | 0 => 1
  | m+1 => alt (2*m+1) * onesPf m

theorem onesPf_one (m : Nat) : onesPf m = 1 := by
  induction m with
  | zero => rfl
  | succ m ih => simp [onesPf, alt_odd, ih]

-- A literal coordinate-grid count independent of the path formula.
def cells (lam mu : List Nat) : List (Nat × Nat) :=
  (lam.zipIdx).flatMap fun (a,i) =>
    (List.range a).filterMap fun j =>
      if mu[i]?.getD 0 ≤ j then some (i,i+j) else none

def weak (xs : List ((Nat × Nat) × Nat)) : Bool :=
  xs.all fun ((i,j),v) =>
    xs.all fun ((k,l),w) => if i ≤ k && j ≤ l then v ≤ w else true

def fillings (t : Nat) : List (Nat × Nat) → List (List ((Nat × Nat) × Nat))
  | [] => [[]]
  | x::xs => (List.range t).flatMap fun v =>
      (fillings t xs).map fun rest => (x,v)::rest

def literalCount (lam mu : List Nat) (t : Nat) : Nat :=
  ((fillings t (cells lam mu)).filter weak).length

def binom (a : Int) (b : Int) : Int :=
  if 0 ≤ b && b ≤ a then Int.ofNat (choose a.toNat b.toNat) else 0

def fixedCol (lam mu : List Nat) (t i j : Nat) : Int :=
  let L : Int := lam[i]?.getD 0
  let M : Int := mu[j]?.getD 0
  binom ((t:Int)-1+L-M+(i:Int)-(j:Int)) (L-M)

def variableCol (lam : List Nat) (i k : Nat) : Int :=
  let L : Int := lam[i]?.getD 0
  binom ((k:Int)+L+(i:Int)-(lam.length:Int)) (L-1)

def pairEntry (lam : List Nat) (N i j : Nat) : Int :=
  ((List.range N).map fun k =>
    ((List.range k).map fun l =>
      variableCol lam i k * variableCol lam j l -
      variableCol lam j k * variableCol lam i l).sum).sum

def sumCol (lam : List Nat) (N i : Nat) : Int :=
  ((List.range N).map (variableCol lam i)).sum

def pf : Nat → List Nat → (Nat → Nat → Int) → Int
  | 0, _, _ => 1
  | _+1, [], _ => 0
  | m+1, i::is, f =>
    ((is.zipIdx).map fun (j,k) =>
      (if k%2=0 then (1:Int) else -1) * f i j *
      pf m ((is.take k) ++ is.drop (k+1)) f).sum

def pfCount (lam mu : List Nat) (t : Nat) : Int :=
  let r := lam.length
  let s := mu.length
  let d := r-s
  let N := t+d-1
  let q := s+d%2
  let f (i j : Nat) : Int :=
    if i < r then
      if j < r then pairEntry lam N i j
      else if j-r < s then fixedCol lam mu t i (j-r)
      else sumCol lam N i
    else 0
  (if (q*(q-1)/2)%2=0 then (1:Int) else -1) *
    pf ((r+q)/2) (List.range (r+q)) f

-- All certificates use kernel reduction, not native_decide.
theorem ex_even : literalCount [3,2,1] [1] 3 = 27 ∧
    pfCount [3,2,1] [1] 3 = 27 := by decide

theorem ex_odd : literalCount [4,2,1] [2,1] 3 = 25 ∧
    pfCount [4,2,1] [2,1] 3 = 25 := by decide

theorem ex_fixed : literalCount [4,2] [2,1] 3 = 14 ∧
    pfCount [4,2] [2,1] 3 = 14 := by decide

theorem ex_straight : literalCount [3,2] [] 3 = 27 ∧
    pfCount [3,2] [] 3 = 27 := by decide

#print axioms hockeyStick
#print axioms alt_even
#print axioms alt_odd
#print axioms onesPf_one
#print axioms ex_even
#print axioms ex_odd
#print axioms ex_fixed
#print axioms ex_straight
end ShiftedPfaff70
