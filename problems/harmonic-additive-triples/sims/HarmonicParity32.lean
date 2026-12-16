import Lean

/- Exact finite dual certificate for harmonic reciprocal triples.
   No floating point arithmetic, external solver, or native_decide. -/
namespace HarmonicParity32

def scale : Int := 1000000

def weight (n : Nat) : Int :=
  match n with
  | 4 => 322134
  | 5 => -157011
  | 6 => 159473
  | 7 => -111855
  | 8 => 64351
  | 9 => -36574
  | 10 => 36573
  | 11 => -18392
  | 12 => 18391
  | 13 => -5572
  | 14 => 5571
  | 15 => 3952
  | 16 => -51923
  | 17 => 59275
  | 18 => -59276
  | 19 => 65123
  | 20 => -65124
  | 23 => 3952
  | 24 => -3953
  | 29 => 2463
  | 30 => -2464
  | _ => 0

def sgn (n : Nat) : Int := if n % 2 = 0 then 1 else -1

def inequality (a b c : Nat) : Prop :=
  (weight a + weight b + weight c) * (a : Int) * (b : Int) * (c : Int) ≤
  scale * (sgn a * (b : Int) * (c : Int) + sgn b * (a : Int) * (c : Int) +
    sgn c * (a : Int) * (b : Int))

instance (a b c : Nat) : Decidable (inequality a b c) := by
  unfold inequality
  infer_instance

def test (a d : Nat) : Bool :=
  if 4 ≤ a ∧ 0 < d ∧ a*a % d = 0 then
    decide (inequality a (a+d) (a+a*a/d))
  else true
def check : Bool := (List.range 31).all (fun a => (List.range a).all (test a))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_check : check = true := by decide

theorem exact_sum : ((List.range 31).map weight).sum = 229114 := by decide

theorem exact_test {a d : Nat} (ha : 4 ≤ a) (ha' : a ≤ 30)
    (hd : 0 < d) (hd' : d < a) (hdiv : a*a % d = 0) :
    inequality a (a+d) (a+a*a/d) := by
  have h := List.all_eq_true.mp exact_check a (List.mem_range.mpr (by omega))
  have h' := List.all_eq_true.mp h d (List.mem_range.mpr hd')
  simpa [test, ha, hd, hdiv] using h'

#print axioms exact_check
#print axioms exact_sum
#print axioms exact_test
end HarmonicParity32
