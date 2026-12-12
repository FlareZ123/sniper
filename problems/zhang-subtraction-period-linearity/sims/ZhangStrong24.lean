import Zhang104
import ZhangChain24

namespace ZhangStrong24

open Zhang104

def natRow (r x : Nat) : Nat := row r (x:Int)

theorem startup_period (r x : Nat) (hr : r < 17) (hx : 616 ≤ x) :
    natRow r x = natRow r (x+14) := by
  unfold natRow
  rw [row_early r (by omega)]
  have hb := startup_cut_bound r hr
  have he : ((x:Int)-(startup r).cut)%14 = (((x+14:Nat):Int)-(startup r).cut)%14 := by omega
  simp only [earlyRow, if_pos hr, startVal,
    if_neg (show ¬(x:Int)<(startup r).cut by omega),
    if_neg (show ¬((x+14:Nat):Int)<(startup r).cut by omega), pv, he]

theorem left_period (r x : Nat) (hr : 17 ≤ r)
    (hx : x+14 < 250+95*((r-17)/5)) :
    natRow r x = natRow r (x+14) := by
  let t := (r-17)/5
  let j := (r-17)%5
  have hre : r=17+5*t+j := by dsimp [t,j]; omega
  have hj : j<5 := by dsimp [j]; omega
  have hrow : row r = glue t j := by rw [hre,row_eq_glue _ _ hj]
  unfold natRow
  rw [hrow,glue_left _ _ _ (by omega),glue_left _ _ _ (by omega)]
  unfold lf
  apply leftLowEq <;> omega

theorem right_period (r x : Nat) (hr : 17 ≤ r)
    (hx : 800+179*((r-17)/5) ≤ x) :
    natRow r x = natRow r (x+14) := by
  let t := (r-17)/5
  let j := (r-17)%5
  have hre : r=17+5*t+j := by dsimp [t,j]; omega
  have hj : j<5 := by dsimp [j]; omega
  have hrow : row r = glue t j := by rw [hre,row_eq_glue _ _ hj]
  unfold natRow
  rw [hrow,glue_right _ _ _ (by omega),glue_right _ _ _ (by omega)]
  unfold rf
  apply rightHighEq <;> omega

theorem middle_chain (T i : Nat) (hi : i ≤ ZhangChain24.L T) :
    natRow (17+5*T) (430+95*T+12*i)=0 ∧
    natRow (17+5*T) (430+95*T+12*i+14)=2 := by
  unfold ZhangChain24.L at hi
  have h := midValues T ((12*i:Nat):Int) (by omega) (by omega) (by omega)
  unfold natRow
  have e0 : ((430+95*T+12*i:Nat):Int)=430+95*(T:Int)+((12*i:Nat):Int) := by omega
  have e1 : ((430+95*T+12*i+14:Nat):Int)=430+95*(T:Int)+((12*i:Nat):Int)+14 := by omega
  rw [e0,e1]
  exact h

theorem all_residue (c : Nat) (hc : 2062≤c) (hm : (c:Int)%14=4)
    (g pi : Nat → Nat) (hg : SG c g) (hpi : pi 0 ≠ pi 2)
    (l p : Nat) (hp : 0<p) (hper : PeriodicFrom (fun n => pi (g n)) l p) :
    (5*((c-809)/179)-9)*c < l+p := by
  let T := (c-809)/179
  have hT : 7≤T := by dsimp [T]; omega
  have htail : 809+179*T≤c := by dsimp [T]; omega
  apply ZhangChain24.bound_from_rows g pi natRow c T l p hT htail hp hper hpi
  · intro r hr x hx
    exact rowCorrect c T (by omega) hm (by omega) g hg r (by omega) x hx
  · intro r hr x hx
    exact startup_period r x hr hx
  · intro r hr x hx
    exact left_period r x hr hx
  · intro r hr x hx
    exact right_period r x hr hx
  · exact middle_chain T

theorem explicit_coefficient (c : Nat) (hc : 2062≤c) (hm : (c:Int)%14=4)
    (g pi : Nat → Nat) (hg : SG c g) (hpi : pi 0 ≠ pi 2)
    (l p : Nat) (hp : 0<p) (hper : PeriodicFrom (fun n => pi (g n)) l p) :
    (5*c-6546)*c < 179*(l+p) :=
  ZhangChain24.asymptotic_coefficient c l p hc (all_residue c hc hm g pi hg hpi l p hp hper)

theorem nim_all_residue (c : Nat) (hc : 2062≤c) (hm : (c:Int)%14=4)
    (g : Nat → Nat) (hg : SG c g) (l p : Nat) (hp : 0<p)
    (hper : PeriodicFrom g l p) :
    (5*((c-809)/179)-9)*c < l+p :=
  all_residue c hc hm g id hg (by decide) l p hp hper

theorem outcome_all_residue (c : Nat) (hc : 2062≤c) (hm : (c:Int)%14=4)
    (g : Nat → Nat) (hg : SG c g) (l p : Nat) (hp : 0<p)
    (hper : PeriodicFrom (fun n => outcome (g n)) l p) :
    (5*((c-809)/179)-9)*c < l+p :=
  all_residue c hc hm g outcome hg (by decide) l p hp hper

#print axioms all_residue
#print axioms explicit_coefficient
#print axioms nim_all_residue
#print axioms outcome_all_residue
end ZhangStrong24
