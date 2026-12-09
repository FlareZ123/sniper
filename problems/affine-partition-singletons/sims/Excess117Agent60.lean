import Std

/-! Exact integer obligations for the dual-excess and unit-pencil theorem.
    The geometric incidence hypotheses are derived in the accompanying manuscript. -/
namespace Excess117Agent60

theorem excess_le_eight (e D S : Nat)
    (hD : 2*(126+13*e) ≤ D)
    (hdefect : D+13*S+52*e = 936) : e ≤ 8 := by omega

-- ai counts intermediate normals of weight i; F counts weight-seven normals.
def intermediate (a1 a2 a3 a4 a5 a6 : Nat) := a1+a2+a3+a4+a5+a6
def extra (a1 a2 a3 a4 a5 a6 : Nat) := 6*a1+10*a2+12*a3+12*a4+10*a5+6*a6

def fullCount (a b c : Nat) := (230-a-2*b-6*c)/7

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem reduced_profiles : ∀ a b c : Fin 11,
    let F := fullCount a.val b.val c.val
    let I := a.val+b.val+c.val
    let E := 6*I+4*b.val
    a.val+2*b.val+6*c.val+7*F=230 → E≤60 → (460+E)%13=0 →
    (0<c.val → 6*(15-I)≤F) →
    (a.val=4 ∧ b.val=1 ∧ c.val=0 ∧ F=32) ∨
    (a.val=8 ∧ b.val=0 ∧ c.val=2 ∧ F=30) := by decide

set_option maxHeartbeats 4000000 in
theorem extremal_profiles (a1 a2 a3 a4 a5 a6 F : Nat)
    (hW : a1+2*a2+3*a3+4*a4+5*a5+6*a6+7*F=230)
    (hE : extra a1 a2 a3 a4 a5 a6 ≤ 60)
    (hmod : (460 + extra a1 a2 a3 a4 a5 a6) % 13 = 0)
    (hc1 : 0<a1 → 3*(15-intermediate a1 a2 a3 a4 a5 a6) ≤ F)
    (hc2 : 0<a2 → 1*(15-intermediate a1 a2 a3 a4 a5 a6) ≤ F)
    (hc3 : 0<a3 → 12*(15-intermediate a1 a2 a3 a4 a5 a6) ≤ F)
    (hc4 : 0<a4 → 10*(15-intermediate a1 a2 a3 a4 a5 a6) ≤ F)
    (hc5 : 0<a5 → 8*(15-intermediate a1 a2 a3 a4 a5 a6) ≤ F)
    (hc6 : 0<a6 → 6*(15-intermediate a1 a2 a3 a4 a5 a6) ≤ F) :
    (a1=4 ∧ a2=1 ∧ a3=0 ∧ a4=0 ∧ a5=0 ∧ a6=0 ∧ F=32) ∨
    (a1=8 ∧ a2=0 ∧ a3=0 ∧ a4=0 ∧ a5=0 ∧ a6=2 ∧ F=30) := by
  simp only [extra, intermediate] at *
  have hI : a1+a2+a3+a4+a5+a6 ≤ 10 := by omega
  have hF : F ≤ 32 := by omega
  have ha3 : a3=0 := by
    by_cases h : a3=0
    · exact h
    · have h' := hc3 (by omega); omega
  have ha4 : a4=0 := by
    by_cases h : a4=0
    · exact h
    · have h' := hc4 (by omega); omega
  have ha5 : a5=0 := by
    by_cases h : a5=0
    · exact h
    · have h' := hc5 (by omega); omega
  subst a3; subst a4; subst a5
  have hW' : a1+2*a2+6*a6+7*F=230 := by omega
  have hFdef : F=fullCount a1 a2 a6 := by dsimp [fullCount]; omega
  have hE' : 6*(a1+a2+a6)+4*a2≤60 := by omega
  have hmod' : (460+(6*(a1+a2+a6)+4*a2))%13=0 := by
    rw [show 6*(a1+a2+a6)+4*a2=6*a1+10*a2+6*a6 by omega]
    simpa using hmod
  have h6' : 0<a6 → 6*(15-(a1+a2+a6))≤F := by
    intro h; simpa using hc6 h
  rw [hFdef] at hW' h6' ⊢
  have hr := reduced_profiles ⟨a1,by omega⟩ ⟨a2,by omega⟩ ⟨a6,by omega⟩ hW' hE' hmod' h6'
  rcases hr with h | h
  · exact Or.inl ⟨h.1,h.2.1,rfl,rfl,rfl,h.2.2.1,h.2.2.2⟩
  · exact Or.inr ⟨h.1,h.2.1,rfl,rfl,rfl,h.2.2.1,h.2.2.2⟩

-- The first profile has five zero lines through a weight-one normal but
-- only three other weight-one normals, each usable on at most one such line.
theorem profile_one_impossible (z : Nat) (hz : 5 ≤ z) (hp : z ≤ 3) : False := by omega

-- The second profile has 30 weight-seven points, already consumed by five
-- clean lines through a weight-six normal. Its join to the other weight-six
-- normal needs a further seven weight-seven points.
theorem profile_two_impossible (clean full join : Nat)
    (hclean : clean ≥ 5) (hfull : full = 30)
    (hjoin : (7*join+12)%13=9) (hdisjoint : 6*clean+join ≤ full) : False := by omega

-- The first profile's zero lines have one 7, and one other 1.
theorem zero_at_one_profile (n1 n2 n7 : Nat)
    (h1 : 1 ≤ n1) (h1' : n1 ≤ 4) (h2 : n2 ≤ 1)
    (hs : n1+2*n2+7*n7=9) : n1=2 ∧ n2=0 ∧ n7=1 := by
  have h7 : n7=1 := by omega
  omega

-- Exact scalar contradictions if every zero pencil has only nonunit rich planes.
theorem no_unit_min_two (e S : Nat) (he : e≤7)
    (hs : 2+7*(12-e) ≤ S)
    (hD : 2*(126+13*e)+13*S+52*e ≤ 936) : False := by omega

theorem no_unit_min_three (e S : Nat) (he : e≤7)
    (hs : 3+6*(11-e) ≤ S)
    (hD : 2*(126+13*e)+13*S+52*e ≤ 936) : False := by omega

theorem no_unit_min_four (e S : Nat) (he : e≤7)
    (hs : 5*(10-e)+4*(9-e) ≤ S)
    (hD : 2*(126+13*e)+13*S+52*e ≤ 936) : False := by omega

-- If the minimum positive normal weight is four, a zero line pairs 4 and 5.
theorem zero_min_four (a b : Nat) (ha : 4≤a) (hb : 4≤b)
    (h : a+b=9) : (a=4 ∧ b=5) ∨ (a=5 ∧ b=4) := by omega

-- Count of unit lines given r distinct rich lines of mass nine, when all
-- nonunit multiplicities are at least two.
theorem units_lower (r u : Nat) (hu : u≤r) (hm : u+2*(r-u)≤9) : 2*r≤9+u := by omega

theorem r_five (u g : Nat) (hu : 1≤u) (hgood : u≤g) (hg : g≤1) : u=1 ∧ g=1 := by omega

theorem r_six_impossible (u g : Nat) (hu : 12≤9+u) (hgood : u≤g) (hg : g≤2) : False := by omega

-- Every zero pencil must have at least two positive normals (max weight 7),
-- and a minimum positive weight no greater than four.
theorem least_weight_le_four (a b : Nat) (ha : a≤b) (h : a+b≤9) : a≤4 := by omega

#print axioms excess_le_eight
#print axioms reduced_profiles
#print axioms extremal_profiles
#print axioms profile_one_impossible
#print axioms profile_two_impossible
#print axioms zero_at_one_profile
#print axioms no_unit_min_two
#print axioms no_unit_min_three
#print axioms no_unit_min_four
#print axioms zero_min_four
#print axioms units_lower
#print axioms r_five
#print axioms r_six_impossible
#print axioms least_weight_le_four
end Excess117Agent60
