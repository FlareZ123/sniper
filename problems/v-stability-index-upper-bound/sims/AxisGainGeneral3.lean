import AxisBothSmallQ3
namespace AxisGainGeneral3
open AxisBothSmallQ3

-- At a shared row, the two axis underflows are the two opposite endpoint wraps.
theorem shared_wrap_flags (d z h u v w a b : Int)
    (hd : 0<d) (hu : 0<u ∧ 2*u<d) (hv : 0<v ∧ 2*v<d)
    (hw : 0<w ∧ (2*u≤w ∨ 2*v≤w))
    (hz : 0≤z ∧ z+w<d) (hh : 0≤h ∧ h+w<d)
    (ha : a=0 ∨ a=1) (hb : b=0 ∨ b=1)
    (hl : 0≤z+2*v-d*a ∧ z+2*v-d*a<d)
    (hr : 0≤h+2*u-d*b ∧ h+2*u-d*b<d)
    (he : h+2*u-d*b-(z+2*v-d*a)=u-v) :
    (h+w<v ↔ a=1) ∧ (z+w<u ↔ b=1) := by
  rcases hw.2 with hw1|hw2 <;> rcases ha with rfl|rfl <;> rcases hb with rfl|rfl <;>
    simp_all <;> omega

-- A shared wrap forces the dominant generator to exceed the other by w.
theorem wrap_dominance (d z h u v w : Int)
    (hz : z+w<d) (hh : 0≤h) (he : h-v=z-u-d) : v>u+w := by omega

-- At an ordinary private row, the two-deletion exclusion identifies both wraps.
theorem private_wrap_flags (d r v : Int)
    (hd : 0<d) (hr : 0≤r ∧ r<d) (hv : 0<v ∧ 2*v<d)
    (hw : (if r+v<d then r+v else r+v-d)+2*v<d) :
    (r+v≥d ↔ r+2*v≥d) := by
  split at hw <;> omega

-- At the private endpoint hit, 2v may exceed d; its wrap is still 0 or 1.
theorem endpoint_wrap_flags (d r v : Int)
    (hd : 0<d) (hr : 0≤r ∧ r<d) (hv : 0<v ∧ v<d)
    (hh : r+2*v=d-1 ∨ r+2*v=2*d-1) :
    (r+v≥d ↔ r+2*v≥d) ∧ r+2*v<2*d := by omega

theorem gain_two (g a b : Int) (hg : g=a) (ha : a=b) (hb : b=2) : g=2 := by omega

theorem shared_r_lower (d r z h u v : Int)
    (hz : 0≤z) (hh : 0≤h) (he : 2*r=d+2*z-2*u) (hf : 2*r=d+2*h-2*v) :
    (2*r≥d-2*u) ∧ (2*r≥d-2*v) := by omega

-- Uniform in P and d.  These filters use only the v-side profiles.
def axisStrong (Q : Int) (p : Profile) : Bool :=
  axisFilter Q p && (List.range (2*Q-2).toNat).all (fun (n : Nat) =>
    let t : Int := n
    t==Q-1 || t-caps Q t p.2-(p.1.1*t-(Q-1)+2*Q-1)/(2*Q)-(p.1.2*t-(Q-1)+2*Q-1)/(2*Q)<2)

def highOK (Q a : Int) (L : List (Int×Bool)) (x : Int×Bool) : Bool :=
  if a==1 then true else
    let (t,forced) := x
    (List.range (2*Q+4).toNat).any fun (n : Nat) =>
      let k : Int := (n:Int)-2
      let lo := Q-a*t+2*k*Q
      let hi := 2*Q-2*a-a*t+2*k*Q
      let low : Bool := if forced then lo<Q && Q≤hi else lo<Q && 0<hi
      let high : Bool := !forced && lo<2*Q && Q<hi
      if t<Q then low || (high && (t+Q>2*Q-3 || L.any (fun y => y.1==t+Q))) else low

def survivesStrong (Q : Int) (p : Profile) : Bool :=
  if !axisStrong Q p then false else
    let A0 := allowed Q p.1.1 p.1.2 p.2
    let B0 := allowed Q p.1.2 p.1.1 p.2
    let A := A0.filter (highOK Q p.1.1 A0)
    let B := B0.filter (highOK Q p.1.2 B0)
    !A.isEmpty && !B.isEmpty && !((A++B).all (fun x => x.2 && x.1==(A.head!).1))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem q7_profile_count : (profiles 7).length=152 := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem q7_no_survivor : (profiles 7).all (fun p => !survivesStrong 7 p)=true := by decide

#print axioms shared_wrap_flags
#print axioms wrap_dominance
#print axioms private_wrap_flags
#print axioms endpoint_wrap_flags
#print axioms gain_two
#print axioms shared_r_lower
#print axioms q7_profile_count
#print axioms q7_no_survivor
end AxisGainGeneral3
