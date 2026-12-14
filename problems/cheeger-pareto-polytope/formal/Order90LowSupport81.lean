import Std

namespace Order90LowSupport81
set_option maxHeartbeats 0

/-- P21 support budget with a unique odd vertex. Positive even entries are
    sorted and padded by zeros. At least two high entries and common sum4
    of the half-values suffice for this exact list. -/
theorem p21_patterns (o a b c d : Int)
    (h : 0≤o ∧ 0≤d ∧ d≤c ∧ c≤b ∧ b≤a ∧ o+a+b+c+d=4)
    (high : (o≥1 ∧ a≥2) ∨ b≥2) :
    (o=1 ∧ a=3 ∧ b=0 ∧ c=0 ∧ d=0) ∨
    (o=2 ∧ a=2 ∧ b=0 ∧ c=0 ∧ d=0) ∨
    (o=1 ∧ a=2 ∧ b=1 ∧ c=0 ∧ d=0) ∨
    (o=0 ∧ a=2 ∧ b=2 ∧ c=0 ∧ d=0) := by omega

/-- For P22 a two-vertex support is impossible; the six patterns result. -/
theorem p22_patterns (o a b c d e : Int)
    (h : 0≤o ∧ 0≤e ∧ e≤d ∧ d≤c ∧ c≤b ∧ b≤a ∧ o+a+b+c+d+e=5)
    (high : (o≥1 ∧ a≥2) ∨ b≥2) (supp : b≥1) :
    (o=0 ∧ a=3 ∧ b=2 ∧ c=0 ∧ d=0 ∧ e=0) ∨
    (o=0 ∧ a=2 ∧ b=2 ∧ c=1 ∧ d=0 ∧ e=0) ∨
    (o=1 ∧ a=3 ∧ b=1 ∧ c=0 ∧ d=0 ∧ e=0) ∨
    (o=1 ∧ a=2 ∧ b=2 ∧ c=0 ∧ d=0 ∧ e=0) ∨
    (o=1 ∧ a=2 ∧ b=1 ∧ c=1 ∧ d=0 ∧ e=0) ∨
    (o=2 ∧ a=2 ∧ b=1 ∧ c=0 ∧ d=0 ∧ e=0) := by
  have ho : o=0 ∨ o=1 ∨ o=2 := by omega
  rcases ho with h0|h1|h2
  · subst o
    have hb : b=2 := by omega
    subst b
    by_cases ha : a=2
    · subst a; exact Or.inr (Or.inl (by omega))
    · exact Or.inl (by omega)
  · subst o
    have ha : a=2 ∨ a=3 := by omega
    rcases ha with ha|ha
    · subst a
      by_cases hb : b=2
      · subst b; exact Or.inr (Or.inr (Or.inr (Or.inl (by omega))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by omega)))))
    · subst a; exact Or.inr (Or.inr (Or.inl (by omega)))
  · subst o
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by omega)))))

/-- With the indicated cut sizes and captured port counts, the five
    nonexceptional R cases in the two-root argument cannot satisfy B. -/
theorem root_cut (R c size captured : Int)
    (h : (R=9 ∧ c≤11 ∧ size=11 ∧ captured≥2) ∨
         (R=11 ∧ c≤11 ∧ size=11 ∧ captured≥3) ∨
         (R=12 ∧ c≤11 ∧ size=11 ∧ captured≥4) ∨
         (R=12 ∧ c≤11 ∧ size=9 ∧ captured≥5) ∨
         (R=13 ∧ c≤11 ∧ size=11 ∧ captured≥4) ∨
         (R=13 ∧ c≤11 ∧ size=7 ∧ captured≥7) ∨
         (R=15 ∧ c≤10 ∧ size=9 ∧ captured≥6)) :
    2*(c+R-2*captured)<3*size := by omega

/-- A root of total ports13 with four matching ports and five in another
    column violates the size-seven star cut. -/
theorem root_star (c cap : Int) (hc : c≤11) (hp : cap≥2) :
    2*(c+13-2*5-2*cap)<3*7 := by omega

/-- If the smaller root has total10, the other root's five-port column
    cannot be high. -/
theorem total_ten (d g : Int) (hd : d≤11) (hg : g=d+2*5-17-2) : g≤2 := by omega

/-- Port capture in two largest components of a matching carrying five
    ports, or in one component carrying at least two. -/
theorem matching_five (a b c : Int) (h : a≥b ∧ b≥c ∧ c≥0) (hs : a+b+c=5) :
    a≥2 ∧ a+b≥4 := by omega

/-- The two low-pair patterns and the three-low pattern violate S. -/
theorem low_pair (d1 d2 r size u : Int)
    (h : (d1=4 ∧ d2=3 ∧ r=1 ∧ size=2 ∧ u≥2) ∨
         (d1=4 ∧ d2=4 ∧ r=2 ∧ size=2 ∧ u≥3)) :
    2*(d1+d2-2+3*r-2*r-2*u)<3*size := by omega

theorem three_low (u : Int) (hu : u≥2) : 2*(6+3-2-2*u)<3*3 := by omega

/-- A high even half-value cannot coexist with a smaller column support
    once the top-two half-value sum is at least three. -/
theorem universal_high (d largest second p : Int)
    (h : largest+second≥3) (hd : d≥2+largest+second) (hp : p≤4) : d>p := by omega

#print axioms p21_patterns
#print axioms p22_patterns
#print axioms root_cut
#print axioms root_star
#print axioms total_ten
#print axioms matching_five
#print axioms low_pair
#print axioms three_low
#print axioms universal_high

end Order90LowSupport81
