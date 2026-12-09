import Std.Tactic

/-- Integer gain of the triangle leaves at one decorated-cycle hub. -/
def hubGain (a i r q h d t : Int) : Int :=
  let c := 2*a+2-(h+d+1)/2-t
  let u := if c ≤ r then c else r
  let p := 2*a+1-i-r-q
  let k := (c-u)/2
  q+u+(if p ≤ k then p else k)

/-- All admissible patterns of at most two actual deletions. -/
theorem hub_bound (a i r q h d t : Int)
    (ha : 1 ≤ a) (hi : 0 ≤ i) (hr : 0 ≤ r) (hq : 0 ≤ q)
    (hd : 0 ≤ d) (ht : 0 ≤ t) (hdt : d+t ≤ 2)
    (hbudget : i+r+2*q+d ≤ 2)
    (hinc : (q=0 ∧ h=r) ∨ (q=1 ∧ (h=r+1 ∨ h=r+2))) :
    hubGain a i r q h d t ≤ a+1-(if d+t=0 then 0 else 1)
      +(if d+t=1 ∧ r+2*q+d ≥ 2 then 1 else 0) := by
  dsimp [hubGain]
  repeat' first | split | omega

/-- Full central-cycle selection attains the exact target at every hub. -/
theorem hub_full (a i r q h d t : Int)
    (ha : 1 ≤ a) (hi : 0 ≤ i) (hr : 0 ≤ r) (hq : 0 ≤ q)
    (hd : 0 ≤ d) (ht : 0 ≤ t) (hdt : d+t = 2)
    (hbudget : i+r+2*q+d ≤ 2)
    (hinc : (q=0 ∧ h=r) ∨ (q=1 ∧ (h=r+1 ∨ h=r+2))) :
    hubGain a i r q h d t = a := by
  dsimp [hubGain]
  repeat' first | split | omega

theorem root_capacity (p d b : Int) (hp : 4 ≤ p) (hd : 0 ≤ d)
    (hdb : d ≤ 2) (hb : 0 ≤ b) (hbb : b ≤ 2) :
    2*b-d ≤ p-(d+1)/2 := by omega

#print axioms hub_bound
#print axioms hub_full
#print axioms root_capacity
