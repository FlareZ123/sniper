import Std

namespace BinaryCarrier14

-- State: lower holes among d holes after parking, before departure.
-- false = low, true = high.
def step (d l : Nat) (released pref : Bool) : Option (Nat × Bool) :=
  let a := l + (if released then 0 else 1)
  if !pref && a > 0 then some (a-1, false)
  else if a < d+1 then some (a, true) else none

def run (d l : Nat) (releases prefs : List Bool) : Option (Nat × List Bool) :=
  match releases, prefs with
  | [], [] => some (l, [])
  | y::ys, p::ps => do
    let (a, z) ← step d l y p
    let (b, zs) ← run d a ys ps
    pure (b, z::zs)
  | _, _ => none

def words : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).flatMap (fun w => [false::w, true::w])

def boundary (d h : Nat) (pre : List Bool) (outReleases : Nat) (w : List Bool) : Bool :=
  match run d 0 pre (w.take pre.length) with
  | none => false
  | some (l, out) => (run d (l-h) ([false,false] ++ out.take outReleases)
      (w.drop pre.length)).isSome

def coeffs (d h : Nat) (pre : List Bool) (outReleases : Nat) : List Nat :=
  (List.range 7).map fun i => ((words 6).filter fun w =>
    boundary d h pre outReleases w && (w.filter id).length == i).length

theorem large_h0 : coeffs 2 0 [true,false,false] 1 = [1,6,15,16,6,0,0] := by decide
theorem small_h0 : coeffs 3 0 [false,false] 2 = [1,6,15,20,12,2,0] := by decide
theorem large_h1 : coeffs 2 1 [true,false,false] 1 = [1,6,15,20,14,4,0] := by decide
theorem small_h1 : coeffs 3 1 [false,false] 2 = [1,6,15,20,14,6,1] := by decide
theorem large_h2 : coeffs 2 2 [true,false,false] 1 = [1,6,15,20,15,6,1] := by decide
theorem small_h2 : coeffs 3 2 [false,false] 2 = [1,6,15,20,14,6,1] := by decide

theorem high_release (d l : Nat) (p : Bool) (hl : l ≤ d) :
  step d l true p = some (l - (if p then 0 else 1), p || l == 0) := by
  cases p <;> simp [step] <;> try omega
  split <;> simp_all <;> omega

theorem prefix_large_bound (w : List Bool) (l : Nat) (out : List Bool)
    (h : run 2 0 [true,false,false] (w.take 3) = some (l,out)) : l ≤ 2 := by
  cases w with
  | nil => simp [run] at h
  | cons a w =>
    cases w with
    | nil => cases a <;> simp [run,step] at h
    | cons b w =>
      cases w with
      | nil => cases a <;> cases b <;> simp [run,step] at h
      | cons c w => cases a <;> cases b <;> cases c <;> simp [run,step] at h <;> omega

theorem prefix_small_bound (w : List Bool) (l : Nat) (out : List Bool)
    (h : run 3 0 [false,false] (w.take 2) = some (l,out)) : l ≤ 2 := by
  cases w with
  | nil => simp [run] at h
  | cons a w =>
    cases w with
    | nil => cases a <;> simp [run,step] at h
    | cons b w => cases a <;> cases b <;> simp [run,step] at h <;> omega

theorem reversal (j : Nat) : 4*(j+6)+13 < 2^(j+6) := by
  induction j with
  | zero => decide
  | succ j ih =>
    rw [show j+1+6 = (j+6)+1 by omega, Nat.pow_succ]
    omega

#print axioms large_h0
#print axioms small_h0
#print axioms large_h1
#print axioms small_h1
#print axioms large_h2
#print axioms small_h2
#print axioms high_release
#print axioms prefix_large_bound
#print axioms prefix_small_bound
#print axioms reversal

end BinaryCarrier14
