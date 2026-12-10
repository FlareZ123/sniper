import Std

namespace PathSevenAgent19
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C := Fin 12
abbrev End := C → List C
abbrev Rule := C → C → List C
abbrev Rel := List Nat

def L0 : Rel := [3814,3548,3001,1907,3694,3533,2971,1847,1774,3293,2491,887]
def L1 : Rel := [3854,3853,251,247,4064,4048,191,127,3824,3568,2831,1807]
def L2 : Rel := [3852,3852,243,243,4032,4032,63,63,3312,3312,783,783]
def R0 : Rel := [3546,3813,1913,2998,3757,3422,2967,1899,2797,1502,2487,1659]
def R1 : Rel := [3854,253,251,3847,239,4048,4016,127,3599,3568,3056,1807]
def R2 : Rel := [3846,249,249,3846,111,3984,3984,111,1551,2544,2544,1551]

def mem (R : Rel) (c a : C) : Bool := (R[c.val]!).testBit a.val

def ep (R : Rel) : End := fun c => (List.finRange 12).filter (fun a => decide (a≠c) && !mem R c a)
def tr (X Y : Rel) : Rule := fun a c => (List.finRange 12).filter (fun b => decide (b≠c) && mem X b a && !mem Y c b)
def mid : Rule := fun b d => (List.finRange 12).filter (fun c => mem L2 c b && mem R2 c d)

theorem capL0 : ∀ c, (ep L0 c).length ≤ 3 := by decide
theorem capR0 : ∀ c, (ep R0 c).length ≤ 3 := by decide
theorem capL1 : ∀ a c, (tr L0 L1 a c).length ≤ 3 := by decide
theorem capL2 : ∀ a c, (tr L1 L2 a c).length ≤ 3 := by decide
theorem capR1 : ∀ a c, (tr R0 R1 a c).length ≤ 3 := by decide
theorem capR2 : ∀ a c, (tr R1 R2 a c).length ≤ 3 := by decide
theorem capMid : ∀ a c, (mid a c).length ≤ 3 := by decide

theorem ep_miss (X : Rel) (a c : C) (h : a≠c) (hm : a∉ep X c) : mem X c a=true := by
  by_cases hb : mem X c a=true
  · exact hb
  · exfalso; apply hm; simp [ep,h,hb]

theorem tr_miss (X Y : Rel) (a b c : C) (h : b≠c) (hp : mem X b a=true) (hm : b∉tr X Y a c) : mem Y c b=true := by
  by_cases hb : mem Y c b=true
  · exact hb
  · exfalso; apply hm; simp [tr,h,hp,hb]

theorem path7_wins (a b c d e f g : C) (hab : a≠b) (hbc : b≠c) (hcd : c≠d)
    (hde : d≠e) (hef : e≠f) (hfg : f≠g) :
    a∈ep L0 b ∨ b∈tr L0 L1 a c ∨ c∈tr L1 L2 b d ∨ d∈mid c e ∨
    e∈tr R1 R2 f d ∨ f∈tr R0 R1 g e ∨ g∈ep R0 f := by
  apply Classical.byContradiction
  intro hn
  have h1 : a∉ep L0 b := fun h => hn (Or.inl h)
  have h2 : b∉tr L0 L1 a c := fun h => hn (Or.inr (Or.inl h))
  have h3 : c∉tr L1 L2 b d := fun h => hn (Or.inr (Or.inr (Or.inl h)))
  have h4 : d∉mid c e := fun h => hn (Or.inr (Or.inr (Or.inr (Or.inl h))))
  have h5 : e∉tr R1 R2 f d := fun h => hn (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))
  have h6 : f∉tr R0 R1 g e := fun h => hn (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))
  have h7 : g∉ep R0 f := fun h => hn (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))))
  have hl0 := ep_miss L0 a b hab h1
  have hl1 := tr_miss L0 L1 a b c hbc hl0 h2
  have hl2 := tr_miss L1 L2 b c d hcd hl1 h3
  have hr0 := ep_miss R0 g f hfg.symm h7
  have hr1 := tr_miss R0 R1 g f e hef.symm hr0 h6
  have hr2 := tr_miss R1 R2 f e d hde.symm hr1 h5
  apply h4
  simp [mid,hl2,hr2]

#print axioms capL0
#print axioms capR0
#print axioms capL1
#print axioms capL2
#print axioms capR1
#print axioms capR2
#print axioms capMid
#print axioms path7_wins
end PathSevenAgent19
