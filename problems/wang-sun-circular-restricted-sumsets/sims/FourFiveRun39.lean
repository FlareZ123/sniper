import Std

/-! Scoped certificate for the unbounded 4/5-list Wang--Sun companion.
The real transfer/centering proof yields rational-polynomial scalar recurrences.
This file checks their run-parity obstruction over Rat; it does not assert
that the original arbitrary-real list problem is fully formalized. -/
namespace FourFiveRun39

/-- The parity of the number of true flags. -/
def oddFlags : List Bool → Bool
  | [] => false
  | b :: bs => if b then !(oddFlags bs) else oddFlags bs

/-- Each odd A run reflects the neighboring B-run parameter; even A runs
    leave it unchanged. -/
def flips (r : Rat) : List Bool → Rat → Rat
  | [], q => q
  | b :: bs, q => flips r bs (if b then r-q else q)

theorem flips_formula (r q : Rat) (bs : List Bool) :
    flips r bs q = if oddFlags bs then r-q else q := by
  induction bs generalizing q with
  | nil => rfl
  | cons b bs ih =>
    cases b <;> cases hb : oddFlags bs <;>
      simp [flips, oddFlags, ih, hb] <;> grind

/-- A closed chain with an odd number of reflections, starting at an odd B
    run (Q=P), forces the root-variance scalar Z to equal P. -/
theorem closed_A_runs (P Z : Rat) (bs : List Bool)
    (ho : oddFlags bs = true)
    (hc : flips ((P+3*Z)/2) bs P = P) : P=Z := by
  have hf := flips_formula ((P+3*Z)/2) P bs
  rw [ho] at hf
  simp at hf
  grind

/-- The signed alternating sum of integer transition labels. -/
def alt : List Int → Int
  | [] => 0
  | k :: ks => k-alt ks

def oddLength : List Int → Bool
  | [] => false
  | _ :: ks => !(oddLength ks)

/-- Traversal of a B run with p_i^2=P at every cut. Its square-sum term is
    4 P times an integer label (0 or 1 for the geometric application). -/
def brun (Z P : Rat) : List Int → Rat → Rat
  | [], u => u
  | k :: ks, u => brun Z P ks (-15*Z-16*P*(k : Rat)-u)

theorem brun_formula (Z P u : Rat) (ks : List Int) :
    brun Z P ks u =
      if oddLength ks then -15*Z-16*P*(alt ks : Rat)-u
      else u+16*P*(alt ks : Rat) := by
  induction ks generalizing u with
  | nil => simp [brun, oddLength, alt] <;> grind
  | cons k ks ih =>
    cases hk : oddLength ks <;>
      simp [brun, oddLength, alt, ih, hk, Rat.intCast_sub] <;> grind

/-- In a run with equal endpoint squares, the adjacent square sum is either
    zero or four times the common square. -/
theorem square_step (p q P : Rat) (hp : p*p=P) (hq : q*q=P) :
    (p+q)*(p+q)=0 ∨ (p+q)*(p+q)=4*P := by
  have h : (p-q)*(p+q)=0 := by grind
  have hzero := Rat.mul_eq_zero.mp h
  cases hzero with
  | inl he => right; grind
  | inr he => left; grind

/-- With Z=P>0 and endpoint U=-8Z, any odd B run would require
    16 times an integer to equal 1. -/
theorem closed_B_run_impossible (Z : Rat) (hz : 0<Z)
    (ks : List Int) (ho : oddLength ks=true)
    (hc : brun Z Z ks (-8*Z) = -8*Z) : False := by
  have hf := brun_formula Z Z (-8*Z) ks
  rw [ho] at hf
  simp at hf
  have hmul : Z*(16*(alt ks : Rat)-1)=0 := by grind
  rcases Rat.mul_eq_zero.mp hmul with h | h
  · grind
  · have hh : (16 : Rat)*(alt ks : Rat)=1 := by grind
    have hh' : ((16*alt ks : Int) : Rat) = ((1 : Int) : Rat) := by
      simpa only [Rat.intCast_mul, Rat.intCast_ofNat] using hh
    have hi : 16*alt ks=1 := Rat.intCast_inj.mp hh'
    omega

/-- The combined finite-run obstruction; no bound on the number or length
    of the runs is required. -/
theorem run_obstruction (P Z : Rat) (hz : 0<Z)
    (as : List Bool) (bs : List Int)
    (ha : oddFlags as=true) (hb : oddLength bs=true)
    (qa : flips ((P+3*Z)/2) as P=P)
    (ub : brun Z P bs (-6*Z-2*P) = -6*Z-2*P) : False := by
  have hp := closed_A_runs P Z as ha qa
  subst P
  have he : -6*Z-2*Z = -8*Z := by grind
  rw [he] at ub
  exact closed_B_run_impossible Z hz bs hb ub

#print axioms flips_formula
#print axioms closed_A_runs
#print axioms brun_formula
#print axioms square_step
#print axioms closed_B_run_impossible
#print axioms run_obstruction
end FourFiveRun39
