import Std

namespace ArrivalQuota15

/-- Prefix envelope for a block of current size `s`, prefix length `r`,
    initial prefix count `f`, and number `a` of arrivals. -/
def envelope (r s f a : Nat) : Nat := min r (min s (f + a))

 theorem initial (r s f : Nat) (hr : f ≤ r) (hs : f ≤ s) :
    envelope r s f 0 = f := by
  simp [envelope, Nat.min_eq_right hr, Nat.min_eq_right hs]

 theorem arrival (r s f a : Nat) :
    min r (envelope r s f a + 1) = envelope r (s + 1) f (a + 1) := by
  simp only [envelope]
  omega

 theorem departure (r s f a : Nat) (hs : 0 < s) :
    min (s - 1) (envelope r s f a) = envelope r (s - 1) f a := by
  simp only [envelope]
  omega

 theorem arrival_bound (r s f a g g' : Nat)
    (hg : g ≤ envelope r s f a) (hcap : g' ≤ r) (hadd : g' ≤ g + 1) :
    g' ≤ envelope r (s + 1) f (a + 1) := by
  simp only [envelope] at *
  omega

 theorem departure_bound (r s f a g g' : Nat)
    (hg : g ≤ envelope r s f a) (hcap : g' ≤ s - 1) (hdel : g' ≤ g) :
    g' ≤ envelope r (s - 1) f a := by
  simp only [envelope] at *
  omega

 theorem internal_bound (r s f a g g' : Nat)
    (hg : g ≤ envelope r s f a) (hm : g' ≤ g) :
    g' ≤ envelope r s f a := Nat.le_trans hm hg

 theorem quota_iff (r s f a b : Nat) (hr : b ≤ r) (hs : b ≤ s) :
    b ≤ envelope r s f a ↔ b - f ≤ a := by
  simp only [envelope]
  omega

/-- A trace of changes in a block; a departure is only legal if its count
    is positive.  Each step is represented by its exact greedy prefix update. -/
inductive Change where
  | add | del | slide
  deriving DecidableEq

def countAfter (s : Nat) (c : Change) : Nat :=
  match c with | .add => s+1 | .del => s-1 | .slide => s

def arrivalAfter (a : Nat) (c : Change) : Nat :=
  match c with | .add => a+1 | _ => a

def greedyAfter (r s g : Nat) (c : Change) : Nat :=
  match c with | .add => min r (g+1) | .del => min (s-1) g | .slide => g

def run (r : Nat) : Nat × Nat × Nat → List Change → Nat × Nat × Nat
  | (s,a,g), [] => (s,a,g)
  | (s,a,g), c::cs => run r (countAfter s c, arrivalAfter a c, greedyAfter r s g c) cs

 theorem trace_envelope (r f s a : Nat) (cs : List Change) :
    let t := run r (s,a,envelope r s f a) cs
    t.2.2 = envelope r t.1 f t.2.1 := by
  induction cs generalizing s a with
  | nil => rfl
  | cons c cs ih =>
    cases c with
    | add =>
      simp only [run, countAfter, arrivalAfter, greedyAfter]
      rw [arrival]
      exact ih (s+1) (a+1)
    | del =>
      simp only [run, countAfter, arrivalAfter, greedyAfter]
      have h : min (s - 1) (envelope r s f a) = envelope r (s-1) f a := by
        simp only [envelope]; omega
      rw [h]
      exact ih (s-1) a
    | slide =>
      simp only [run, countAfter, arrivalAfter, greedyAfter]
      exact ih s a

#print axioms initial
#print axioms arrival
#print axioms departure
#print axioms arrival_bound
#print axioms departure_bound
#print axioms internal_bound
#print axioms quota_iff
#print axioms trace_envelope

end ArrivalQuota15
