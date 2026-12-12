import Std

namespace AnchorUnequal35

/-- Carry excess of ceil((z-delta)/d) after removing integral periods. -/
def excess (d delta r s : Int) : Int :=
  (if r+s > delta then 1 else 0) + (if r+s > d+delta then 1 else 0)
    - (if r > delta then 1 else 0) - (if s > delta then 1 else 0)

def bad (delta r s : Int) : Prop :=
  0 < r ∧ r <= delta ∧ 0 < s ∧ s <= delta ∧ delta < r+s

theorem excess_nonpos (d delta r s : Int)
    (_hd : 0 < delta ∧ 2*delta < d) (hr : 0 <= r ∧ r < d)
    (hs : 0 <= s ∧ s < d) (hn : ¬bad delta r s) : excess d delta r s <= 0 := by
  unfold excess
  unfold bad at hn
  split <;> split <;> split <;> split <;> omega

theorem excess_bad (d delta r s : Int)
    (hd : 0 < delta ∧ 2*delta < d) (h : bad delta r s) : excess d delta r s = 1 := by
  unfold excess
  unfold bad at h
  split <;> split <;> split <;> split <;> omega

theorem excess_strict (d delta r s : Int)
    (hd : delta>0) (hr : r > delta) (hs : s > delta) (h : r+s < d) : excess d delta r s = -1 := by
  unfold excess
  split <;> split <;> omega

/-- Abstract unequal-grid cross-row cancellation. x,y are the low-arm
    displacements; R,S are the high-arm residues. The small-residue
    hypotheses come from the respective integral lattice spacings U,V. -/
theorem opposite_cross (d U V x y R S A B : Int)
    (hUV : 0 < U ∧ U <= V ∧ V < 2*U)
    (hx : 0 <= x ∧ 2*x < d) (hy : 0 <= y ∧ 2*y < d)
    (hR : 0 <= R ∧ R < d) (hS : 0 <= S ∧ S < d)
    (hA : 3*U <= A ∧ 2*A < d) (hB : 3*V <= B ∧ 2*B < d)
    (hxSmall : x <= U → x=0 ∨ x=U)
    (hySmall : y <= V → y=0 ∨ y=V)
    (hSSmall : S <= U → S=0 ∨ (U=V ∧ S=V))
    (hR0 : x=0 → R=0) (hR1 : x=U → R=A)
    (hS0 : y=0 → S=0) (hS1 : y=V → S=B) :
    excess d U x S + excess d V R y <= 0 := by
  have hdU : 0 < U ∧ 2*U < d := by omega
  have hdV : 0 < V ∧ 2*V < d := by omega
  by_cases h1 : bad U x S
  · have hh := h1
    unfold bad at hh
    have ex : x=U := by rcases hxSmall hh.2.1 with h|h <;> omega
    have ev : U=V ∧ S=V := by
      rcases hSSmall hh.2.2.2.1 with h|h
      · omega
      · exact h
    have eR : R=A := hR1 ex
    have ey : y>V := by
      by_cases h : y>V
      · exact h
      · have hh' : y <= V := by omega
        rcases hySmall hh' with e|e
        · have := hS0 e; omega
        · have := hS1 e; omega
    have e1 := excess_bad d U x S hdU h1
    have e2 : excess d V R y = -1 := by
      apply excess_strict <;> omega
    omega
  · by_cases h2 : bad V R y
    · have hh := h2
      unfold bad at hh
      have ey : y=V := by rcases hySmall hh.2.2.2.1 with h|h <;> omega
      have eS : S=B := hS1 ey
      have ex : x>U := by
        by_cases h : x>U
        · exact h
        · have hh' : x <= U := by omega
          rcases hxSmall hh' with e|e
          · have := hR0 e; omega
          · have := hR1 e; omega
      have e1 : excess d U x S = -1 := by
        apply excess_strict <;> omega
      have e2 := excess_bad d V R y hdV h2
      omega
    · have e1 := excess_nonpos d U x S hdU (by omega) hS h1
      have e2 := excess_nonpos d V R y hdV hR (by omega) h2
      omega

/-- Weighted tail comparison: p,q are the two private mass gains. -/
theorem tail_comparison (U V X Y p q : Int)
    (_hU : U>0) (_hV : V>0) (hX : X>3*V) (hY : Y>3*U)
    (hp : p >= 2*X-4*U) (hq : q >= 2*Y-4*V) :
    p+q > X+Y-U-V-2 := by omega

/-- Weighted vertical comparison after the floor-count estimates.
    e1,e2 are additional nonnegative rational gains, cleared to integers
    by a common denominator D. C1,C2 are the loss terms. -/
theorem vertical_comparison (D p q C1 C2 e1 e2 DU DV DX DY : Int)
    (hD : D>0)
    (hp : p >= DY+e1-C1) (hq : q >= DX+e2-C2)
    (he : e1+e2 > C1+C2-DU-DV) :
    p+q > DX+DY-DU-DV-2*D := by omega

/-- Earlier socle power when the two orders are unequal. -/
theorem power_budget (P Q a b nU nV c1 c2 : Int)
    (hu : 2*nU=2*P-a-1) (hv : 2*nV=2*Q-b-1)
    (h1 : 2*c1=b+1) (h2 : 2*c2=a+1) :
    nU+nV-4+c1+c2+3=P+Q-1 := by omega

end AnchorUnequal35

#print axioms AnchorUnequal35.excess_nonpos
#print axioms AnchorUnequal35.excess_bad
#print axioms AnchorUnequal35.excess_strict
#print axioms AnchorUnequal35.opposite_cross
#print axioms AnchorUnequal35.tail_comparison
#print axioms AnchorUnequal35.vertical_comparison
#print axioms AnchorUnequal35.power_budget
