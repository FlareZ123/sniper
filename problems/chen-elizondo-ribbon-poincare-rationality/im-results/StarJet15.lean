import Std
namespace StarJet15
set_option maxHeartbeats 0

def delta1 (a : Nat) : Nat := min (a/2) ((a+1)/3)

theorem first_jet_drops : delta1 62 + 4*(62/6) + 62/63 + 62/125 = 61 := by decide

theorem second_jet_drops : delta1 124 + 4*(124/6) + 124/63 + 124/125 = 122 := by decide

theorem delta1_lower (a : Nat) : a/3 <= delta1 a := by
  unfold delta1
  omega

theorem delta1_upper (a W : Nat) (h : a <= 6*W) : delta1 a <= 2*W := by
  unfold delta1
  omega

theorem even_drop (a : Nat) (ha : a%2=0) : a <= a/3+4*(a/6)+3 := by omega

theorem later_drop (a W U V : Nat) (ha : a%2=0) (h186 : 186<=a)
    (hW : a<=6*W) (hU : 2<=U) (hV : 1<=V) :
    a <= min (2*W) (delta1 a) + 4*min W (a/6) + min U (a/63) + min V (a/125) := by
  have h1 := delta1_lower a
  have h2 := delta1_upper a W hW
  have h3 := even_drop a ha
  omega

theorem tail_drop (a W U V : Nat) (ha : 6*W<=a) (hU : 63*U<=6*W) (hV : 125*V<=6*W) :
    min (2*W) (delta1 a)=2*W ∧ min W (a/6)=W ∧ min U (a/63)=U ∧ min V (a/125)=V := by
  unfold delta1
  omega

theorem large_weights (U V : Nat) :
    63*U <= 6*(125*(U+V+1)) ∧ 125*V <= 6*(125*(U+V+1)) := by omega

-- The exact integer polynomial graph after the affine shift U=m+2,V=n+1.
theorem graph_equiv (m n : Nat) : 2*(n+1)=(m+2)*(m+1) ↔ 2*n=m*(m+3) := by
  simp [Nat.add_mul, Nat.mul_add]
  omega

def g2 (m : Nat) : Nat := m*(m+3)

theorem doubled_gap (m i : Nat) : g2 (m+i+1) = g2 (m+i) + 2*(m+i+2) := by
  unfold g2
  simp [Nat.add_mul, Nat.mul_add]
  omega

theorem gap_grows (m i j : Nat) (hij : i<j) : g2 (m+i) + 2*m <= g2 (m+j) := by
  obtain ⟨k,hk⟩ : ∃ k, j=i+1+k := ⟨j-i-1, by omega⟩
  rw [hk]
  have h0 := doubled_gap m i
  have hmon : g2 (m+i+1) <= g2 (m+(i+1+k)) := by
    unfold g2
    exact Nat.mul_le_mul (by omega) (by omega)
  omega

#print axioms first_jet_drops
#print axioms second_jet_drops
#print axioms delta1_lower
#print axioms delta1_upper
#print axioms even_drop
#print axioms later_drop
#print axioms tail_drop
#print axioms large_weights
#print axioms graph_equiv
#print axioms doubled_gap
#print axioms gap_grows
end StarJet15
