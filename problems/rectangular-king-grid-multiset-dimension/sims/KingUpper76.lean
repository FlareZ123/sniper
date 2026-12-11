import Std

set_option linter.unusedVariables false
set_option maxHeartbeats 0
namespace KingUpper76

-- A signed-coordinate version of Chebyshev distance; no Nat subtraction.
def dist (x y a b : Int) : Int := max (max (x-a) (a-x)) (max (y-b) (b-y))

theorem perm2_cases {a b c d : Int} (h : [a,b].Perm [c,d]) :
    (a=c ∧ b=d) ∨ (a=d ∧ b=c) := by
  have ha : a ∈ [c,d] := h.mem_iff.mp (by simp)
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
  rcases ha with ha|ha
  · subst c
    have hb := h.cons_inv
    exact Or.inl ⟨rfl, by simpa [List.perm_singleton] using hb⟩
  · subst d
    have hh : [a,b].Perm [a,c] := h.trans (List.Perm.swap a c [])
    have hb := hh.cons_inv
    exact Or.inr ⟨rfl, by simpa [List.perm_singleton] using hb⟩

theorem perm3_cases {a b c d e f : Int} (h : [a,b,c].Perm [d,e,f]) :
    (a=d ∧ b=e ∧ c=f) ∨ (a=d ∧ b=f ∧ c=e) ∨
    (a=e ∧ b=d ∧ c=f) ∨ (a=e ∧ b=f ∧ c=d) ∨
    (a=f ∧ b=d ∧ c=e) ∨ (a=f ∧ b=e ∧ c=d) := by
  have ha : a ∈ [d,e,f] := h.mem_iff.mp (by simp)
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
  rcases ha with ha|ha|ha
  · subst d
    rcases perm2_cases h.cons_inv with hh|hh
    · exact Or.inl ⟨rfl, hh.1, hh.2⟩
    · exact Or.inr (Or.inl ⟨rfl, hh.1, hh.2⟩)
  · subst e
    have hh : [a,b,c].Perm [a,d,f] := h.trans (List.Perm.swap a d [f])
    rcases perm2_cases hh.cons_inv with hh|hh
    · exact Or.inr (Or.inr (Or.inl ⟨rfl, hh.1, hh.2⟩))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, hh.1, hh.2⟩)))
  · subst f
    have hp : [d,e,a].Perm [a,d,e] :=
      (List.Perm.cons d (List.Perm.swap a e [])).trans (List.Perm.swap a d [e])
    have hh : [a,b,c].Perm [a,d,e] := h.trans hp
    rcases perm2_cases hh.cons_inv with hh|hh
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, hh.1, hh.2⟩))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, hh.1, hh.2⟩))))

-- A branch-based proof for the ordinary alternating pair.  The integer
-- formulas literally are max(i,y) and max(j,L-y) for rows 0 and L.
theorem alternating_pair (L g i j y z : Int)
    (hL : L = g ∨ L = g+1) (hg : g % 2 = 1)
    (hi : 0 ≤ i) (hj : 0 ≤ j) (hs : i+j=g)
    (hy : 0 ≤ y ∧ y ≤ L) (hz : 0 ≤ z ∧ z ≤ L)
    (h : [max i y, max j (L-y)].Perm [max i z, max j (L-z)]) : y=z := by
  have hp := perm2_cases h
  rcases hp with hp|hp <;> rcases hL with hL|hL <;> omega

-- Double endpoint for even L (odd graph height), positive horizontal radius.
-- This is the literal three-entry profile: |L-1-y| may be replaced by
-- L-1-y because the radius is >=1 and 0<=y<=L.
theorem double_end (L i d y z : Int)
    (hL : L % 2 = 0) (hi : 0 ≤ i) (hd : 1 ≤ d)
    (hs : i+d ≤ L-1) (hy : 0 ≤ y ∧ y ≤ L) (hz : 0 ≤ z ∧ z ≤ L)
    (h : [max i y, max d (L-y), max d (L-1-y)].Perm
         [max i z, max d (L-z), max d (L-1-z)]) : y=z := by
  have hp := perm3_cases h
  rcases hp with hp|hp|hp|hp|hp|hp <;> omega

-- The literal staircase profile, including the exceptional y=L,d=1.
theorem staircase_end (L i d y z : Int)
    (hL : L % 2 = 1) (hL5 : 5 ≤ L) (hi : 0 ≤ i) (hd : 1 ≤ d)
    (hs : i+d ≤ L-1) (hy : 0 ≤ y ∧ y ≤ L) (hz : 0 ≤ z ∧ z ≤ L)
    (h : [max i y, max d (L-y), max (d-1) (max (L-1-y) (y-(L-1)))].Perm
         [max i z, max d (L-z), max (d-1) (max (L-1-z) (z-(L-1)))]) : y=z := by
  have hp := perm3_cases h
  rcases hp with hp|hp|hp|hp|hp|hp <;> omega

-- Literal odd-remainder terminal square; rows above the square remain
-- distinct.  This includes x=0 and x=t.
theorem odd_remainder_local (L t x y z : Int)
    (ht : 1 ≤ t) (hodd : t % 2 = 1) (htL : t ≤ L)
    (hx : 0 ≤ x ∧ x ≤ t) (hy : 0 ≤ y ∧ y ≤ L) (hz : 0 ≤ z ∧ z ≤ L)
    (h : [dist x y 0 0, dist x y t t].Perm [dist x z 0 0, dist x z t t]) : y=z := by
  have hp := perm2_cases h
  simp only [dist] at hp
  rcases hp with hp|hp <;> omega

-- At the final column of the double-end pattern, the exceptional last
-- two rows contain different maxima and a zero; the literal formula
-- includes that exceptional row rather than dropping the absolute value.
theorem double_end_last (L t y z : Int)
    (ht : 1 ≤ t) (htL : t ≤ L-1)
    (hy : 0 ≤ y ∧ y ≤ L) (hz : 0 ≤ z ∧ z ≤ L)
    (h : [dist t y 0 0, dist t y t L, dist t y t (L-1)].Perm
         [dist t z 0 0, dist t z t L, dist t z t (L-1)]) : y=z := by
  have hp := perm3_cases h
  simp only [dist] at hp
  rcases hp with hp|hp|hp|hp|hp|hp <;> omega

theorem staircase_last (L t y z : Int)
    (hL : 5 ≤ L) (ht : 2 ≤ t) (htL : t ≤ L-1)
    (hy : 0 ≤ y ∧ y ≤ L) (hz : 0 ≤ z ∧ z ≤ L)
    (h : [dist t y 0 0, dist t y t L, dist t y (t-1) (L-1)].Perm
         [dist t z 0 0, dist t z t L, dist t z (t-1) (L-1)]) : y=z := by
  have hp := perm3_cases h
  simp only [dist] at hp
  rcases hp with hp|hp|hp|hp|hp|hp <;> omega

-- Zero-remainder pattern, including the three special final columns.
theorem zero_remainder_local (L x y z : Int)
    (hL : 5 ≤ L) (hodd : L % 2 = 1)
    (hx : 0 ≤ x ∧ x ≤ L) (hy : 0 ≤ y ∧ y ≤ L) (hz : 0 ≤ z ∧ z ≤ L)
    (h : [dist x y 0 0, dist x y L L, dist x y (L-2) (L-1)].Perm
         [dist x z 0 0, dist x z L L, dist x z (L-2) (L-1)]) : y=z := by
  have hp := perm3_cases h
  simp only [dist] at hp
  rcases hp with hp|hp|hp|hp|hp|hp <;> omega

#print axioms odd_remainder_local
#print axioms double_end_last
#print axioms staircase_last
#print axioms zero_remainder_local
#print axioms double_end
#print axioms staircase_end
#print axioms perm2_cases
#print axioms perm3_cases
#print axioms alternating_pair

end KingUpper76

set_option maxHeartbeats 2000000
set_option linter.unusedVariables false
namespace KingUpper76

theorem perm_sum {l r : List Int} (h : l.Perm r) : l.sum=r.sum := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [List.sum_cons, ih]
  | swap a b l => simp only [List.sum_cons]; omega
  | trans _ _ ih ih' => exact ih.trans ih'

theorem cancelSecond {a A j c C d D : Int}
    (h : [a,j,c,d].Perm [A,j,C,D]) : [a,c,d].Perm [A,C,D] := by
  have h1 : [j,a,c,d].Perm [a,j,c,d] := List.Perm.swap a j [c,d]
  have h2 : [A,j,C,D].Perm [j,A,C,D] := List.Perm.swap j A [C,D]
  exact ((h1.trans h).trans h2).cons_inv

-- Simplified signed-coordinate profiles for the odd remainder mark.
theorem odd_prefix_ordered (L g i j t y z : Int)
    (hL : L=g ∨ L=g+1) (hg : g%2=1) (hi : 1≤i) (hj : 1≤j)
    (hij : i+j=g) (ht : 1≤t) (hy : 0≤y ∧ y≤L) (hz : 0≤z ∧ z≤L)
    (hyz : y≤z)
    (h : [max i y, max j (L-y), max (i+t) (y-t)].Perm
         [max i z, max j (L-z), max (i+t) (z-t)]) : y=z := by
  by_cases hzi : z≤i
  · have hs := perm_sum h
    simp only [List.sum_cons,List.sum_nil] at hs
    have hAy : max i y=i := by omega
    have hAz : max i z=i := by omega
    have hCy : max j (L-y)=L-y := by rcases hL with hL|hL <;> omega
    have hCz : max j (L-z)=L-z := by rcases hL with hL|hL <;> omega
    have hDy : max (i+t) (y-t)=i+t := by omega
    have hDz : max (i+t) (z-t)=i+t := by omega
    rw [hAy,hAz,hCy,hCz,hDy,hDz] at hs
    omega
  by_cases hyi : i<y
  · have hs := perm_sum h
    simp only [List.sum_cons,List.sum_nil] at hs
    have hAy : max i y=y := by omega
    have hAz : max i z=z := by omega
    have hCy : max j (L-y)=j := by rcases hL with hL|hL <;> omega
    have hCz : max j (L-z)=j := by rcases hL with hL|hL <;> omega
    rw [hAy,hAz,hCy,hCz] at hs
    omega
  have hAy : max i y=i := by omega
  have hCz : max j (L-z)=j := by rcases hL with hL|hL <;> omega
  by_cases hij' : i<j
  · have hm : max i y ∈ [max i z,max j (L-z),max (i+t) (z-t)] := h.mem_iff.mp (by simp)
    simp only [List.mem_cons,List.not_mem_nil,or_false,hAy,hCz] at hm
    omega
  · have hm : max j (L-z) ∈ [max i y,max j (L-y),max (i+t) (y-t)] := h.mem_iff.mpr (by simp)
    simp only [List.mem_cons,List.not_mem_nil,or_false,hAy,hCz] at hm
    have hy' : y=i := by rcases hL with hL|hL <;> omega
    have hCy : max j (L-y)=j := by omega
    have hAz : max i z=z := by omega
    have hDy : max (i+t) (y-t)=i+t := by omega
    have hs := perm_sum h
    simp only [List.sum_cons,List.sum_nil,hAy,hAz,hCy,hCz,hDy] at hs
    omega

theorem odd_remainder_prefix (L g i t y z : Int)
    (hL : L = g ∨ L = g+1) (hg : g % 2 = 1)
    (hi : 1 ≤ i ∧ i < g) (ht : 1 ≤ t ∧ t < g) (htodd : t % 2 = 1)
    (hy : 0 ≤ y ∧ y ≤ L) (hz : 0 ≤ z ∧ z ≤ L)
    (h : [dist (-i) y 0 0, dist (-i) y (-g) L, dist (-i) y t t].Perm
         [dist (-i) z 0 0, dist (-i) z (-g) L, dist (-i) z t t]) : y=z := by
  have hform (u : Int) (hu : 0≤u ∧ u≤L) :
      [dist (-i) u 0 0, dist (-i) u (-g) L, dist (-i) u t t] =
      [max i u,max (g-i) (L-u),max (i+t) (u-t)] := by
    simp only [dist,List.cons.injEq, and_true]
    constructor
    · omega
    constructor <;> omega
  rw [hform y hy,hform z hz] at h
  by_cases ho : y≤z
  · exact odd_prefix_ordered L g i (g-i) t y z hL hg (by omega) (by omega) (by omega) (by omega) hy hz ho h
  · exact (odd_prefix_ordered L g i (g-i) t z y hL hg (by omega) (by omega) (by omega) (by omega) hz hy (by omega) h.symm).symm

#print axioms perm_sum
#print axioms cancelSecond
#print axioms odd_remainder_prefix
end KingUpper76

set_option maxHeartbeats 2000000
set_option linter.unusedVariables false
namespace KingUpper76
-- Ordered rows in the double-end preceding interval, with the exact
-- horizontal thresholds i,j=g-i,d=i+t already substituted.
theorem double_prefix_ordered (L g i j d y z : Int)
    (hL : L=g+1) (hg : g % 2=1) (hi : 1≤i) (hj : 1≤j)
    (hij : i+j=g) (hd : i+1≤d)
    (hy : 0≤y ∧ y≤L) (hz : 0≤z ∧ z≤L) (hyz : y≤z)
    (h : [max i y, max j (L-y), max d (L-y), max d (L-1-y)].Perm
         [max i z, max j (L-z), max d (L-z), max d (L-1-z)]) : y=z := by
  by_cases hzI : z≤i
  · have hs := perm_sum h
    simp only [List.sum_cons,List.sum_nil] at hs
    have hAy : max i y=i := by omega
    have hAz : max i z=i := by omega
    have hCy : max j (L-y)=L-y := by omega
    have hCz : max j (L-z)=L-z := by omega
    rw [hAy,hAz,hCy,hCz] at hs
    omega
  by_cases hyI : i<y
  · have hyA : max i y=y := by omega
    have hzA : max i z=z := by omega
    have hyC : max j (L-y)=j := by omega
    have hzC : max j (L-z)=j := by omega
    rw [hyA,hzA,hyC,hzC] at h
    have h3 := cancelSecond h
    by_cases hdL : d≤L-1
    · have h0y : max 0 y=y := by omega
      have h0z : max 0 z=z := by omega
      apply double_end L 0 d y z (by omega) (by omega) (by omega) (by omega) hy hz
      simpa only [h0y,h0z] using h3
    · have hs := perm_sum h3
      simp only [List.sum_cons,List.sum_nil] at hs
      omega
  · have hyA : max i y=i := by omega
    have hzC : max j (L-z)=j := by omega
    by_cases hij' : i<j
    · have hm : max i y ∈ [max i z, max j (L-z), max d (L-z), max d (L-1-z)] :=
        h.mem_iff.mp (by simp)
      simp only [List.mem_cons, List.not_mem_nil, or_false,hyA,hzC] at hm
      omega
    · have hm : max j (L-z) ∈ [max i y, max j (L-y), max d (L-y), max d (L-1-y)] :=
        h.mem_iff.mpr (by simp)
      simp only [List.mem_cons, List.not_mem_nil, or_false,hyA,hzC] at hm
      omega

theorem double_end_prefix (L g i t y z : Int)
    (hL : L = g+1) (hg : g % 2 = 1)
    (hi : 1 ≤ i ∧ i < g) (ht : 1 ≤ t ∧ t ≤ g)
    (hy : 0 ≤ y ∧ y ≤ L) (hz : 0 ≤ z ∧ z ≤ L)
    (h : [dist (-i) y 0 0, dist (-i) y (-g) L,
          dist (-i) y t L, dist (-i) y t (L-1)].Perm
         [dist (-i) z 0 0, dist (-i) z (-g) L,
          dist (-i) z t L, dist (-i) z t (L-1)]) : y=z := by
  have hform (u : Int) (hu : 0≤u ∧ u≤L) :
      [dist (-i) u 0 0, dist (-i) u (-g) L,
          dist (-i) u t L, dist (-i) u t (L-1)] =
      [max i u,max (g-i) (L-u),max (i+t) (L-u),max (i+t) (L-1-u)] := by
    simp only [dist,List.cons.injEq, and_true]
    constructor
    · omega
    constructor
    · omega
    constructor <;> omega
  rw [hform y hy,hform z hz] at h
  by_cases ho : y≤z
  · exact double_prefix_ordered L g i (g-i) (i+t) y z hL hg (by omega) (by omega) (by omega) (by omega) hy hz ho h
  · exact (double_prefix_ordered L g i (g-i) (i+t) z y hL hg (by omega) (by omega) (by omega) (by omega) hz hy (by omega) h.symm).symm

#print axioms double_prefix_ordered
#print axioms double_end_prefix
end KingUpper76

set_option maxHeartbeats 2000000
set_option linter.unusedVariables false
namespace KingUpper76

-- At the column preceding a staircase terminal pair, both terminal
-- distances are clipped at a radius >= 2. Hence the absolute value in
-- the final term can be replaced by its downward signed difference.
theorem staircase_prefix_ordered (L i j d y z : Int)
    (hL : 5≤L) (hg : L%2=1) (hi : 1≤i) (hj : 1≤j)
    (hij : i+j=L) (hd : i+2≤d)
    (hy : 0≤y ∧ y≤L) (hz : 0≤z ∧ z≤L) (hyz : y≤z)
    (h : [max i y, max j (L-y), max d (L-y), max (d-1) (L-1-y)].Perm
         [max i z, max j (L-z), max d (L-z), max (d-1) (L-1-z)]) : y=z := by
  by_cases hzI : z≤i
  · have hs := perm_sum h
    simp only [List.sum_cons,List.sum_nil] at hs
    have hAy : max i y=i := by omega
    have hAz : max i z=i := by omega
    have hCy : max j (L-y)=L-y := by omega
    have hCz : max j (L-z)=L-z := by omega
    rw [hAy,hAz,hCy,hCz] at hs
    omega
  by_cases hyI : i<y
  · have hyA : max i y=y := by omega
    have hzA : max i z=z := by omega
    have hyC : max j (L-y)=j := by omega
    have hzC : max j (L-z)=j := by omega
    rw [hyA,hzA,hyC,hzC] at h
    have h3 := cancelSecond h
    by_cases hdL : d≤L-1
    · have h0y : max 0 y=y := by omega
      have h0z : max 0 z=z := by omega
      have hfy : max (d-1) (max (L-1-y) (y-(L-1))) = max (d-1) (L-1-y) := by omega
      have hfz : max (d-1) (max (L-1-z) (z-(L-1))) = max (d-1) (L-1-z) := by omega
      apply staircase_end L 0 d y z hg hL (by omega) (by omega) (by omega) hy hz
      simpa only [h0y,h0z,hfy,hfz] using h3
    · have hs := perm_sum h3
      simp only [List.sum_cons,List.sum_nil] at hs
      omega
  · have hyA : max i y=i := by omega
    have hzC : max j (L-z)=j := by omega
    by_cases hij' : i<j
    · have hm : max i y ∈ [max i z, max j (L-z), max d (L-z), max (d-1) (L-1-z)] :=
        h.mem_iff.mp (by simp)
      simp only [List.mem_cons, List.not_mem_nil, or_false,hyA,hzC] at hm
      omega
    · have hm : max j (L-z) ∈ [max i y, max j (L-y), max d (L-y), max (d-1) (L-1-y)] :=
        h.mem_iff.mpr (by simp)
      simp only [List.mem_cons, List.not_mem_nil, or_false,hyA,hzC] at hm
      have hy' : y=i := by omega
      have hyC : max j (L-y)=j := by omega
      have hzA : max i z=z := by omega
      have hDy : max d (L-y)=d := by omega
      have hDz : max d (L-z)=d := by omega
      have hEy : max (d-1) (L-1-y)=d-1 := by omega
      have hEz : max (d-1) (L-1-z)=d-1 := by omega
      have hs := perm_sum h
      simp only [List.sum_cons,List.sum_nil,hyA,hzA,hyC,hzC,hDy,hDz,hEy,hEz] at hs
      omega

theorem staircase_prefix (L i t y z : Int)
    (hL : 5≤L) (hg : L % 2 = 1)
    (hi : 1 ≤ i ∧ i < L) (ht : 2 ≤ t ∧ t < L)
    (hy : 0 ≤ y ∧ y ≤ L) (hz : 0 ≤ z ∧ z ≤ L)
    (h : [dist (-i) y 0 0, dist (-i) y (-L) L,
          dist (-i) y t L, dist (-i) y (t-1) (L-1)].Perm
         [dist (-i) z 0 0, dist (-i) z (-L) L,
          dist (-i) z t L, dist (-i) z (t-1) (L-1)]) : y=z := by
  have hform (u : Int) (hu : 0≤u ∧ u≤L) :
      [dist (-i) u 0 0, dist (-i) u (-L) L,
          dist (-i) u t L, dist (-i) u (t-1) (L-1)] =
      [max i u,max (L-i) (L-u),max (i+t) (L-u),max (i+t-1) (L-1-u)] := by
    simp only [dist,List.cons.injEq, and_true]
    constructor
    · omega
    constructor
    · omega
    constructor <;> omega
  rw [hform y hy,hform z hz] at h
  by_cases ho : y≤z
  · exact staircase_prefix_ordered L i (L-i) (i+t) y z hL hg (by omega) (by omega) (by omega) (by omega) hy hz ho h
  · exact (staircase_prefix_ordered L i (L-i) (i+t) z y hL hg (by omega) (by omega) (by omega) (by omega) hz hy (by omega) h.symm).symm

-- Reconnect the interior terminal lemmas to literal Chebyshev distance.
theorem double_end_local (L t x y z : Int)
    (hL : L%2=0) (ht : 1≤t ∧ t≤L-1) (hx : 0≤x ∧ x<t)
    (hy : 0≤y ∧ y≤L) (hz : 0≤z ∧ z≤L)
    (h : [dist x y 0 0, dist x y t L, dist x y t (L-1)].Perm
         [dist x z 0 0, dist x z t L, dist x z t (L-1)]) : y=z := by
  have hform (u:Int) (hu : 0≤u ∧ u≤L) :
      [dist x u 0 0, dist x u t L, dist x u t (L-1)] =
      [max x u,max (t-x) (L-u),max (t-x) (L-1-u)] := by
    simp only [dist,List.cons.injEq,and_true]
    constructor
    · omega
    constructor <;> omega
  rw [hform y hy,hform z hz] at h
  exact double_end L x (t-x) y z hL (by omega) (by omega) (by omega) hy hz h

theorem staircase_local (L t x y z : Int)
    (hL : 5≤L) (hg : L%2=1) (ht : 2≤t ∧ t<L) (hx : 0≤x ∧ x<t)
    (hy : 0≤y ∧ y≤L) (hz : 0≤z ∧ z≤L)
    (h : [dist x y 0 0, dist x y t L, dist x y (t-1) (L-1)].Perm
         [dist x z 0 0, dist x z t L, dist x z (t-1) (L-1)]) : y=z := by
  have hform (u:Int) (hu : 0≤u ∧ u≤L) :
      [dist x u 0 0, dist x u t L, dist x u (t-1) (L-1)] =
      [max x u,max (t-x) (L-u),max (t-x-1) (max (L-1-u) (u-(L-1)))] := by
    simp only [dist,List.cons.injEq,and_true]
    constructor
    · omega
    constructor <;> omega
  rw [hform y hy,hform z hz] at h
  exact staircase_end L x (t-x) y z hg hL (by omega) (by omega) (by omega) hy hz h

#print axioms staircase_prefix_ordered
#print axioms staircase_prefix
#print axioms double_end_local
#print axioms staircase_local
end KingUpper76

set_option maxHeartbeats 2000000
set_option linter.unusedVariables false
namespace KingUpper76
abbrev Point := Int × Int

def box (B L : Int) (p : Point) : Prop := 0 ≤ p.1 ∧ p.1 ≤ B ∧ 0 ≤ p.2 ∧ p.2 ≤ L

def profile (s : List Point) (p : Point) : List Int := s.map (fun q => dist p.1 p.2 q.1 q.2)

def resolves (B L : Int) (s : List Point) : Prop :=
  ∀ p q, box B L p → box B L q → p ≠ q → ¬ (profile s p).Perm (profile s q)

def locallyResolves (B L : Int) (s : List Point) : Prop :=
  ∀ x y z, box B L (x,y) → box B L (x,z) → y ≠ z →
    ¬ (profile s (x,y)).Perm (profile s (x,z))

-- Cancel every landmark whose two distance contributions coincide.  This
-- formalizes the multiset cancellation needed throughout the local proof.
theorem cancel_blind (s : List Point) (p q : Point) (active : Point → Bool)
    (hb : ∀ a ∈ s, active a = false → dist p.1 p.2 a.1 a.2 = dist q.1 q.2 a.1 a.2)
    (h : (profile s p).Perm (profile s q)) :
    (profile (s.filter active) p).Perm (profile (s.filter active) q) := by
  have ha := List.filter_append_perm active s
  have hp := ha.map (fun a => dist p.1 p.2 a.1 a.2)
  have hq := ha.map (fun a => dist q.1 q.2 a.1 a.2)
  simp only [profile] at h ⊢
  simp only [List.map_append] at hp hq
  have hb' : (s.filter (fun a => !active a)).map (fun a => dist p.1 p.2 a.1 a.2) =
      (s.filter (fun a => !active a)).map (fun a => dist q.1 q.2 a.1 a.2) := by
    apply List.map_congr_left
    intro a ha
    have he := List.mem_filter.mp ha
    apply hb a he.1
    cases hact : active a <;> simp_all
  have hh := hp.trans (h.trans hq.symm)
  rw [hb'] at hh
  exact (List.perm_append_right_iff _).mp hh

theorem blind_row (L x y z a b : Int) (hy : 0≤y ∧ y≤L) (hz : 0≤z ∧ z≤L)
    (hb : 0≤b ∧ b≤L) (hh : L≤max (x-a) (a-x)) : dist x y a b = dist x z a b := by
  simp only [dist]; omega

-- A horizontal shell outside the vertical diameter counts the two
-- corresponding columns, with no row dependence, including empty columns.
def columnCount (s : List Point) (a : Int) : Nat := (s.map Prod.fst).count a

theorem far_shell_count (s : List Point) (L x y R : Int)
    (hL : 0≤L) (hy : 0≤y ∧ y≤L) (hR : L<R)
    (hb : ∀ a ∈ s, 0≤a.2 ∧ a.2≤L) :
    (profile s (x,y)).count R = columnCount s (x-R)+columnCount s (x+R) := by
  induction s with
  | nil => simp [profile,columnCount]
  | cons a s ih =>
    have ha := hb a (by simp)
    have hs : ∀ b∈s, 0≤b.2 ∧ b.2≤L := fun b h => hb b (by simp [h])
    have hi := ih hs
    have he : dist x y a.1 a.2 = R ↔ a.1=x-R ∨ a.1=x+R := by
      simp only [dist]; omega
    simp only [profile,columnCount,List.map_cons,List.count_cons] at hi ⊢
    by_cases h1 : a.1=x-R
    · have h2 : a.1≠x+R := by omega
      have hd := he.mpr (Or.inl h1)
      rw [hd]; simp only [beq_self_eq_true, ite_true]
      have hn : (a.1 == x+R) = false := by simp [h2]
      have heq : (a.1 == x-R) = true := by simp [h1]
      rw [hn,heq]; simp; omega
    · by_cases h2 : a.1=x+R
      · have hd := he.mpr (Or.inr h2)
        rw [hd]; simp only [beq_self_eq_true, ite_true]
        have hn : (a.1 == x-R) = false := by simp [h1]
        have heq : (a.1 == x+R) = true := by simp [h2]
        rw [hn,heq]; simp; omega
      · have hd : dist x y a.1 a.2≠R := fun h => (he.mp h).elim h1 h2
        simp [h1,h2,hd]; omega

theorem columnCount_outside (s : List Point) (B L a : Int)
    (hb : ∀ q ∈ s, box B L q) (ha : a<0 ∨ B<a) : columnCount s a=0 := by
  unfold columnCount
  apply List.count_eq_zero.mpr
  intro h
  obtain ⟨q,hq,he⟩ := List.mem_map.mp h
  have hbox := hb q hq
  simp only [box] at hbox
  omega

def rad (B x : Int) : Int := max x (B-x)

theorem radius_bound (B L : Int) (p q : Point) (hp : box B L p) (hq : box B L q)
    (hr : L≤rad B p.1) : dist p.1 p.2 q.1 q.2≤rad B p.1 := by
  simp only [box] at hp hq
  simp only [dist,rad] at hr ⊢
  omega

theorem radius_present (s : List Point) (B L : Int) (p : Point)
    (hp : box B L p) (hb : ∀ q ∈ s, box B L q)
    (h0 : ∃ q ∈ s, q.1=0) (hB : ∃ q ∈ s, q.1=B)
    (hr : L≤rad B p.1) : rad B p.1 ∈ profile s p := by
  simp only [profile]
  by_cases hx : p.1≤B-p.1
  · obtain ⟨q,hq,he⟩ := hB
    apply List.mem_map.mpr
    refine ⟨q,hq,?_⟩
    have hbox := hb q hq
    have hu := radius_bound B L p q hp hbox hr
    simp only [rad,dist,box] at hu hp hbox hr ⊢
    omega
  · obtain ⟨q,hq,he⟩ := h0
    apply List.mem_map.mpr
    refine ⟨q,hq,?_⟩
    have hbox := hb q hq
    have hu := radius_bound B L p q hp hbox hr
    simp only [rad,dist,box] at hu hp hbox hr ⊢
    omega

theorem radius_eq_of_perm (s : List Point) (B L : Int) (p q : Point)
    (hp : box B L p) (hq : box B L q) (hb : ∀ a ∈ s, box B L a)
    (h0 : ∃ a ∈ s, a.1=0) (hB : ∃ a ∈ s, a.1=B)
    (hrp : L≤rad B p.1) (hrq : L≤rad B q.1)
    (h : (profile s p).Perm (profile s q)) : rad B p.1=rad B q.1 := by
  have hm := h.mem_iff.mp (radius_present s B L p hp hb h0 hB hrp)
  have hn := h.mem_iff.mpr (radius_present s B L q hq hb h0 hB hrq)
  obtain ⟨a,ha,he⟩ := List.mem_map.mp hm
  obtain ⟨b,hb',hf⟩ := List.mem_map.mp hn
  have hle := radius_bound B L q a hq (hb a ha) hrq
  have hge := radius_bound B L p b hp (hb b hb') hrp
  omega

-- All cross-column equalities must be reflected after radius recovery.
-- At a reflected pair x<B-x, the first asymmetric column s0 gives a shell
-- radius R=B-x-s0>L with an unequal count.  No finite grid search enters.
theorem asymmetric_shell_separates (s : List Point) (B L x y z s0 : Int)
    (hp : box B L (x,y)) (hq : box B L (B-x,z))
    (hb : ∀ a∈s, box B L a) (hL : 0≤L)
    (hx : x<B-x) (hR : L<B-x-s0)
    (hs : ∀ a<s0, columnCount s a=columnCount s (B-a))
    (hasym : columnCount s s0≠columnCount s (B-s0)) :
    ¬ (profile s (x,y)).Perm (profile s (B-x,z)) := by
  intro h
  have hc := h.count_eq (B-x-s0)
  have hb' : ∀ a∈s, 0≤a.2 ∧ a.2≤L := by
    intro a ha; exact (hb a ha).2.2
  rw [far_shell_count s L x y (B-x-s0) hL ⟨hp.2.2.1,hp.2.2.2⟩ hR hb',
      far_shell_count s L (B-x) z (B-x-s0) hL ⟨hq.2.2.1,hq.2.2.2⟩ hR hb'] at hc
  have he : x-(B-x-s0)=2*x-B+s0 := by omega
  have hf : x+(B-x-s0)=B-s0 := by omega
  have hg : B-x-(B-x-s0)=s0 := by omega
  have hh : B-x+(B-x-s0)=B-(2*x-B+s0) := by omega
  rw [he,hf,hg,hh,hs (2*x-B+s0) (by omega)] at hc
  omega

-- A fully unbounded local-to-global gluing criterion.  The integer bound
-- B>=2L is enough for radius recovery, and floor(B/2)-s0>=L is enough for
-- the strict far shell at every pair of distinct reflected columns.
theorem global_from_local (s : List Point) (B L s0 : Int)
    (hL : 0≤L) (hB0 : 2*L≤B) (hb : ∀ a∈s, box B L a)
    (h0 : ∃ a∈s, a.1=0) (hB : ∃ a∈s, a.1=B)
    (hlocal : locallyResolves B L s)
    (hs : ∀ a<s0, columnCount s a=columnCount s (B-a))
    (hasym : columnCount s s0≠columnCount s (B-s0))
    (hfar : ∀ x, 0≤x → x<B-x → L<B-x-s0) : resolves B L s := by
  intro p q hp hq hne h
  have hrp : L≤rad B p.1 := by unfold rad; omega
  have hrq : L≤rad B q.1 := by unfold rad; omega
  have he := radius_eq_of_perm s B L p q hp hq hb h0 hB hrp hrq h
  have hx : p.1=q.1 ∨ p.1+q.1=B := by unfold rad at he; omega
  rcases p with ⟨x,y⟩; rcases q with ⟨X,z⟩
  change x=X ∨ x+X=B at hx
  rcases hx with hx|hx
  · subst X
    apply hlocal x y z hp hq (by intro h'; subst z; exact hne rfl) h
  · by_cases hlt : x<X
    · have hX : X=B-x := by omega
      subst X
      exact asymmetric_shell_separates s B L x y z s0 hp hq hb hL hlt (hfar x hp.1 hlt) hs hasym h
    · by_cases heq : x=X
      · subst X
        apply hlocal x y z hp hq (by intro h'; subst z; exact hne rfl) h
      · have hX : x=B-X := by omega
        subst x
        exact asymmetric_shell_separates s B L X z y s0 hq hp hb hL (by omega)
          (hfar X hq.1 (by omega)) hs hasym h.symm

#print axioms cancel_blind
#print axioms blind_row
#print axioms far_shell_count
#print axioms columnCount_outside
#print axioms radius_present
#print axioms radius_eq_of_perm
#print axioms asymmetric_shell_separates
#print axioms global_from_local
end KingUpper76
