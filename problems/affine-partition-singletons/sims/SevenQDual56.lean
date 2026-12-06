import Std

namespace SevenQDual56

/-- The projective-direction mass parameter for a line-free 21-point
    parallel-congruence set in AG(3,7).  Pair/triple incidence identities
    and nonnegative line-pencil excess imply exactly s=4. -/
theorem mass_parameter (a b c x s : Nat)
    (hp : 6*a+5*b+3*c=69)
    (ht : 14*a+15*b+11*c=133+x) (hx : x<=70)
    (hw : 3*a+2*b+c=3+7*s) (hs : 3<=s) :
    s=4 ∧ ((a=6 ∧ b=6 ∧ c=1 ∧ x=52) ∨
             (a=7 ∧ b=3 ∧ c=4 ∧ x=54) ∨
             (a=8 ∧ b=0 ∧ c=7 ∧ x=56)) := by
  have hbound : s<=4 := by omega
  have hs4 : s=4 := by
    have h : s=3 ∨ s=4 := by omega
    rcases h with h | h
    · subst s; omega
    · exact h
  subst s
  have ha : a<=8 := by omega
  have hal : 6<=a := by omega
  have h : a=6 ∨ a=7 ∨ a=8 := by omega
  rcases h with h | h | h <;> omega

/-- In a hypothetical eleven-point blocking set with max four points per
    line, the number of four-secants is forced into 6..8. -/
theorem four_secant_count (a b c : Nat)
    (h1 : c+2*b+3*a=31) (h2 : c+3*b+6*a=55) :
    6<=a ∧ a<=8 := by omega

/-- All four-secants meet pairwise inside the set, each point is on at
    most three. Exact degree and pair counts force two triple centers
    and nine double intersections of exactly six four-secants. -/
theorem pencil_degrees (a n0 n1 n2 n3 : Nat)
    (ha : 6<=a ∧ a<=8) (hn : n0+n1+n2+n3=11)
    (hd : n1+2*n2+3*n3=4*a)
    (hp : (a=6 → n2+3*n3=15) ∧ (a=7 → n2+3*n3=21) ∧
          (a=8 → n2+3*n3=28)) :
    a=6 ∧ n0=0 ∧ n1=0 ∧ n2=9 ∧ n3=2 := by
  obtain ⟨h6,h7,h8⟩ := hp
  have h : a=6 ∨ a=7 ∨ a=8 := by omega
  rcases h with h | h | h
  · have := h6 h; omega
  · have := h7 h; omega
  · have := h8 h; omega

/-- Each of the six four-secants contains one triple center: five
    other-line incidences distributed over exactly four points. -/
theorem pencil_line (d t : Nat) (h1 : d+t=4) (h2 : d+2*t=5) :
    d=3 ∧ t=1 := by omega

/-- After putting the two pencil centers at infinity and independently
    rescaling/ translating the affine axes, each 3-set is {0,1,t}.
    For each t,u in 2..6 there is a nonzero slope m and intercept c
    whose line y=m*x+c misses all nine grid points. -/
def isIn (t : Fin 7) (x : Fin 7) : Bool := x == 0 || x == 1 || x == t

def misses (t u m c : Fin 7) : Bool :=
  (List.finRange 7).all fun x => !(isIn t x && isIn u (m*x+c))

def gridCheck (t u : Fin 7) : Bool :=
  (List.finRange 7).any fun m => m != 0 &&
    (List.finRange 7).any fun c => misses t u m c

theorem grid_exclusion : ∀ t u : Fin 7,
    t.val>=2 → u.val>=2 → gridCheck t u = true := by decide

#print axioms mass_parameter
#print axioms four_secant_count
#print axioms pencil_degrees
#print axioms pencil_line
#print axioms grid_exclusion
end SevenQDual56
