import NBEvenCap18Metric

/-! Small-core arithmetic, and scalar interpolation error. -/
namespace NBEvenCap18Metric

def A4 : Rat := 53/38
def sc (b : Nat) : Rat := 3*h b-((A4-3/2)*(b:Rat)/2+3-A4)
def bf (b : Nat) : Rat := 1/2-2/(b:Rat)
def theta : Rat := (sc 4-sc 18)/7
def thetaL : Rat := (sc 4-sc 18-bf 18)/7
def zeta : Rat := 1/2-2/B

theorem small_envelopes : 0 ≤ thetaL ∧ thetaL ≤ theta ∧
  degrees.all (fun b => decide (
    sc 18+theta*(9-(b:Rat)/2) ≤ sc b ∧
    sc 18+bf 18+thetaL*(9-(b:Rat)/2) ≤ sc b+bf b ∧
    1/1250+17/1000*(9-(b:Rat)/2) ≤ gap b)) = true := by decide +kernel

theorem small_constants : 27/1000 ≤ totalRho ∧
  (lowKs++highKs).all (fun K => decide (13*rho K ≤ negConst K)) = true := by decide +kernel

def qmin (t e p : Nat) : Nat := max (e-p-t*(t-1)/2) (19-t-p)
def lowerP (t e p : Nat) : Rat :=
  let k := min 2 (t-1)
  let j := 9*t-e
  (t:Rat)*sc 18+(k:Rat)*bf 18+theta*(j:Rat)-(theta-thetaL)*(min (7*k) j:Rat)+(15/38)*(qmin t e p:Rat)
def lowerQ (t e p : Nat) : Rat :=
  (t:Rat)/1250+17/1000*(9*t-e:Nat)+ (qmin t e p:Rat)/12+(t:Rat)*27/1000-virtualCost*(p:Rat)-zeta
def req (p : Nat) : Rat :=
  if p=0 then 3*rootMax-(3-A4) else if p=1 then alpha4+13/25 else alpha4-sigma*((p:Rat)-1)
def smallCheck (t : Nat) : Bool :=
  (List.range (7*t-6)).all (fun i =>
    let e := i+2*t+7
    (List.range (min 13 e+1)).all (fun p => decide (req p ≤ max (lowerP t e p) (lowerQ t e p))))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small_profiles : ([2,3,4,5,6,7,8,9,10,11,12,13] : List Nat).all smallCheck = true := by decide +kernel

theorem interpolation_scale (R a : Rat) (hR : 0 < R) (ha : 0 < a) : 0 ≤ (R-a)^2 ∧
  4*a*R ≤ (R+a)^2 := by
  have hs : 0 ≤ (R-a)^2 := by
    by_cases h : 0 ≤ R-a
    · have h' := Rat.mul_nonneg h h
      grind
    · have h' := Rat.mul_nonneg (show 0 ≤ a-R by grind) (show 0 ≤ a-R by grind)
      grind
  constructor <;> grind

#print axioms small_envelopes
#print axioms small_constants
#print axioms small_profiles
#print axioms interpolation_scale
end NBEvenCap18Metric
