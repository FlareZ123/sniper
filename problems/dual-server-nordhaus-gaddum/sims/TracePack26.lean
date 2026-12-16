import Std
import Std.Tactic

namespace TracePack26

/-- If two deficient vertices have two distinct common neighbors, at most
    one of which is red, at least one is a white repair candidate. -/
theorem pairRepair {V : Type} (adj : V → V → Prop) (red blue : V → Prop)
    (x y : V) (hx : ∀ w, adj x w → ¬ blue w)
    (u v : V) (hu : adj x u ∧ adj y u) (hv : adj x v ∧ adj y v)
    (hne : u ≠ v)
    (hred : ∀ p q, red p → red q → adj x p → adj x q →
       adj y p → adj y q → p = q) :
    ∃ w, adj x w ∧ adj y w ∧ ¬ red w ∧ ¬ blue w := by
  classical
  by_cases h : red u
  · have hn : ¬ red v := by
      intro hr
      exact hne (hred u v h hr hu.1 hv.1 hu.2 hv.2)
    exact ⟨v,hv.1,hv.2,hn,hx v hv.1⟩
  · exact ⟨u,hu.1,hu.2,h,hx u hu.1⟩

/-- Five vertices cannot each have exactly one neighbor in a simple graph.
    Here the ten independent edge indicators are represented by naturals. -/
theorem oddFive (a01 a02 a03 a04 a12 a13 a14 a23 a24 a34 : Nat)
    (h0 : a01+a02+a03+a04=1)
    (h1 : a01+a12+a13+a14=1)
    (h2 : a02+a12+a23+a24=1)
    (h3 : a03+a13+a23+a34=1)
    (h4 : a04+a14+a24+a34=1) : False := by omega

/-- Counting closed incidences from five targets to fifteen candidates. -/
theorem fiveCoverageEquality (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9
    c10 c11 c12 c13 c14 : Nat)
    (h0 : c0≤2) (h1 : c1≤2) (h2 : c2≤2) (h3 : c3≤2) (h4 : c4≤2)
    (h5 : c5≤2) (h6 : c6≤2) (h7 : c7≤2) (h8 : c8≤2) (h9 : c9≤2)
    (h10 : c10≤2) (h11 : c11≤2) (h12 : c12≤2) (h13 : c13≤2) (h14 : c14≤2)
    (ht : 30≤c0+c1+c2+c3+c4+c5+c6+c7+c8+c9+c10+c11+c12+c13+c14) :
    c0=2 ∧ c1=2 ∧ c2=2 ∧ c3=2 ∧ c4=2 := by omega

/-- Four covered targets in the all-two case leave at most k-2 pairs. -/
theorem allTwoBudget (k : Nat) (hk0 : 2≤k) (hk1 : k≤4) :
    3+2+(6-k)+1+(k-2)=10 ∧ 2*k-4=2*(k-2) := by omega

/-- Five-target star budget. -/
theorem fiveBudget : 3+2+3+2=10 := by decide

#print axioms pairRepair
#print axioms oddFive
#print axioms fiveCoverageEquality
#print axioms allTwoBudget
#print axioms fiveBudget
end TracePack26
