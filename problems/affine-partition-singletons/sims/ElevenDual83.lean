import Std
namespace ElevenDual83

/-- The projective point weights in the extremal e=7 case. The variables
    a,b,c,d,h count intermediate weights 1,2,3,4,5; F counts weight 6.
    I is their sum, and n is the guaranteed singleton-intermediate lines
    per intermediate point, namely 13-I. -/
theorem extremal_distribution (a b c d h F I n : Nat)
    (hI : I = a+b+c+d+h)
    (hW : a+2*b+3*c+4*d+5*h+6*F = 161)
    (hE : 5*a+8*b+9*c+8*d+5*h = 59)
    (hn : n = 13-I)
    (hb : b>0 → 10*n ≤ F)
    (hc : c>0 → 8*n ≤ F)
    (hd : d>0 → 6*n ≤ F)
    (hV : n*(20*b+12*c+6*d+2*h) ≤ 36) :
    a=9 ∧ b=0 ∧ c=1 ∧ d=0 ∧ h=1 ∧ F=24 := by
  have hImax : I ≤ 11 := by omega
  have hFmax : F ≤ 26 := by omega
  have hImin : I ≥ 10 := by
    by_cases hIge : I ≥ 10
    · exact hIge
    · have hb0 : b=0 := by
        by_cases hb0 : b=0
        · exact hb0
        · have := hb (by omega)
          omega
      have hc0 : c=0 := by
        by_cases hc0 : c=0
        · exact hc0
        · have := hc (by omega)
          omega
      have hI9 : I=9 := by
        by_cases hI9 : I=9
        · exact hI9
        · have hd0 : d=0 := by
            by_cases hd0 : d=0
            · exact hd0
            · have := hd (by omega)
              omega
          omega
      omega
  have hI11 : I=11 := by
    by_cases hI11 : I=11
    · exact hI11
    · have hI10 : I=10 := by omega
      have hb0 : b=0 := by
        by_cases hb0 : b=0
        · exact hb0
        · have := hb (by omega)
          omega
      have hc0 : c=0 := by omega
      have hd3 : d=3 := by omega
      have hn3 : n=3 := by omega
      rw [hn3] at hV
      omega
  have hn2 : n=2 := by omega
  rw [hn2] at hV
  omega

/-- The two smaller extremal defects are already impossible from singleton
    intermediate-line cardinalities (not from the t-defect budget). -/
theorem exclude_fifteen (a b c d h F I n : Nat)
    (hI : I=a+b+c+d+h)
    (hW : a+2*b+3*c+4*d+5*h+6*F=161)
    (hE : 5*a+8*b+9*c+8*d+5*h=15)
    (hn : n=13-I) (hh : h>0 → 4*n ≤ F) : False := by
  have hI3 : I=3 := by omega
  have hh0 : h=0 := by
    by_cases h0 : h=0
    · exact h0
    · have := hh (by omega)
      omega
  omega

theorem exclude_thirtyseven (a b c d h F I n : Nat)
    (hI : I=a+b+c+d+h)
    (hW : a+2*b+3*c+4*d+5*h+6*F=161)
    (hE : 5*a+8*b+9*c+8*d+5*h=37)
    (hn : n=13-I)
    (hb : b>0 → 10*n ≤ F)
    (hc : c>0 → 8*n ≤ F)
    (hd : d>0 → 6*n ≤ F) : False := by
  have hb0 : b=0 := by
    by_cases h0 : b=0
    · exact h0
    · have := hb (by omega)
      omega
  have hc0 : c=0 := by
    by_cases h0 : c=0
    · exact h0
    · have := hc (by omega)
      omega
  have hd0 : d=0 := by
    by_cases h0 : d=0
    · exact h0
    · have := hd (by omega)
      omega
  omega

/-- Once there is one weight-three point and one weight-five point, its
    singleton lines and the weight-five singleton lines consume the budget. -/
theorem sole_lines (s k : Nat) (hs : 2 ≤ s) (hk : 2 ≤ k)
    (hV : 12*s+2*k ≤ 36) : s=2 := by omega

/-- A line containing precisely intermediate weights 3 and 1, the rest 0 or 6,
    has six weight-six points and t=3. -/
theorem pair_line (f t : Nat) (hf : f ≤ 10)
    (h : 4+6*f=7+11*t) : f=6 ∧ t=3 := by omega

/-- The degree-seven extremal case cannot obey the projective incidence budget.
    The geometry gives at least nine 3+1 lines after sole_lines. -/
theorem pair_budget (k : Nat) (hk : 9 ≤ k) (hV : 6*k ≤ 36) : False := by omega

/-- The e=7 defect equation before the intermediate-weight exclusions. -/
theorem extremal_defect (E J S : Nat) (hJ : J≤6) (hJe : J%2=0)
    (hSe : S%2=0) (h : 161+E+11*S=11*(14+J)) :
    E=15 ∨ E=37 ∨ (E=59 ∧ J=6 ∧ S=0) := by omega

theorem exclude_eight (W D J S E : Nat) (hW : W=172)
    (hJ : J≤6) (hD : D=W+E) (h : D+11*S=11*(10+J)) : E≤4 := by omega

/-- When e=6 the single extra plane must consume all t-defect. -/
theorem single_extra_plane (S J V : Nat) (hJ : J≤6)
    (hV : V+J=30+S) (hCap : V≤24) : S=0 ∧ J=6 ∧ V=24 := by omega

#print axioms extremal_distribution
#print axioms exclude_fifteen
#print axioms exclude_thirtyseven
#print axioms sole_lines
#print axioms pair_line
#print axioms pair_budget
#print axioms extremal_defect
#print axioms exclude_eight
#print axioms single_extra_plane
end ElevenDual83
