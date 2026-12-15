import Std

set_option exponentiation.threshold 400
set_option linter.unusedSimpArgs false

namespace Hamp41Agent104

/-- Integer coordinates of a standard affine-simplex vertex. -/
def e (i k : Nat) : Int := if i=k then 1 else 0

/-- Nonzero oriented simplex roots have unique endpoints. -/
theorem root_unique (i j a b : Nat) (_hij : i≠j) (hab : a≠b)
    (h : ∀ k, e i k-e j k=e a k-e b k) : i=a ∧ j=b := by
  have ha : a=i := by
    by_cases hai : a=i
    · exact hai
    · have hi := h i
      simp [e,_root_.Ne.symm _hij,hai] at hi
      split at hi <;> omega
  subst a
  refine ⟨rfl,?_⟩
  by_cases hbj : b=j
  · exact hbj.symm
  · have hj := h j
    simp [e,_hij,hbj] at hj

/-- Sums of two simplex vertices determine the unordered multiset. -/
theorem sum_unique (i j a b : Nat)
    (h : ∀ k, e i k+e j k=e a k+e b k) :
    (i=a ∧ j=b) ∨ (i=b ∧ j=a) := by
  have hi := h i
  have hj := h j
  have ha := h a
  have hb := h b
  unfold e at hi hj ha hb
  by_cases hia : i=a
  · subst a
    left
    refine ⟨rfl,?_⟩
    by_cases hjb : j=b
    · exact hjb
    · have h' := h j
      simp [e,Ne.symm hjb] at h'
      omega
  · by_cases hib : i=b
    · subst b
      right
      refine ⟨rfl,?_⟩
      by_cases hja : j=a
      · exact hja
      · have h' := h j
        simp [e,Ne.symm hja] at h'
        omega
    · simp [Ne.symm hia,Ne.symm hib] at hi
      split at hi <;> omega

/-- An integral vector cannot be the midpoint of distinct simplex vertices. -/
theorem integral_no_midpoint (v : Nat→Int) (i j : Nat) (hij : i≠j) :
    ¬ (∀ k, 2*v k=e i k+e j k) := by
  intro h
  have hi := h i
  simp [e,Ne.symm hij] at hi
  omega

/-- Negative index in a nonvertex three-term representation is unique. -/
theorem negative_unique (i a b j c d : Nat) (hib : i≠b) (hab : a≠b)
    (_hjd : j≠d) (_hcd : c≠d)
    (h : ∀ k, e i k+e a k-e b k=e j k+e c k-e d k) : b=d := by
  have hb := h b
  simp [e,hib,hab] at hb
  by_cases hbd : b=d
  · exact hbd
  · simp [Ne.symm hbd] at hb
    split at hb <;> split at hb <;> omega

/-- Positive multiset is unique once the negative index is fixed. -/
theorem old_rep_unique (i a b j c d : Nat) (hib : i≠b) (hab : a≠b)
    (_hjd : j≠d) (_hcd : c≠d)
    (h : ∀ k, e i k+e a k-e b k=e j k+e c k-e d k) :
    b=d ∧ ((i=j ∧ a=c) ∨ (i=c ∧ a=j)) := by
  have hbd := negative_unique i a b j c d hib hab _hjd _hcd h
  subst d
  refine ⟨rfl,sum_unique i a j c ?_⟩
  intro k
  have hk := h k
  omega

/-- The extra-point parity obstruction: three cross-star collisions cannot
    occur for two integral nonvertices. This is the loss-6 improvement. -/
theorem integral_cross_obstruction (v w : Nat→Int) (i j a b : Nat)
    (_hij : i≠j) (hab : a≠b)
    (hs : ∀ k, v k+w k=e i k+e j k)
    (hd : ∀ k, v k-w k=e a k-e b k) : v=e a ∧ w=e b := by
  have ha : a=i ∨ a=j := by
    by_cases hai : a=i
    · exact Or.inl hai
    · by_cases haj : a=j
      · exact Or.inr haj
      · have h1 := hs a
        have h2 := hd a
        simp [e,Ne.symm hai,Ne.symm haj,Ne.symm hab] at h1 h2
        omega
  have hb : b=i ∨ b=j := by
    by_cases hbi : b=i
    · exact Or.inl hbi
    · by_cases hbj : b=j
      · exact Or.inr hbj
      · have h1 := hs b
        have h2 := hd b
        simp [e,Ne.symm hbi,Ne.symm hbj,hab] at h1 h2
        omega
  have he : ∀ k, e i k+e j k=e a k+e b k := by
    intro k
    rcases ha with h|h <;> rcases hb with g|g
    · exact False.elim (hab (h.trans g.symm))
    · simp [h,g]
    · simp [h,g,Int.add_comm]
    · exact False.elim (hab (h.trans g.symm))
  constructor <;> funext k
  · have h1 := hs k
    have h2 := hd k
    rw [he k] at h1
    omega
  · have h1 := hs k
    have h2 := hd k
    rw [he k] at h1
    omega

/-- Numeric combination of star losses, for all simplex sizes. -/
theorem loss_six (a b c : Nat) (ha : a≤2) (hb : b≤2) (hc : c≤3)
    (h : a=2 → b=2 → c≤2) : a+b+c≤6 := by
  by_cases h1 : a=2 <;> by_cases h2 : b=2
  · have h3 := h h1 h2
    omega
  all_goals omega

theorem simplex_count (q a b c : Nat) (hq : 6≤q)
    (ha : a≤2) (hb : b≤2) (hc : c≤3) (h : a=2→b=2→c≤2) :
    q≤2*q-(a+b+c) := by
  have h6 := loss_six a b c ha hb hc h
  omega

/-- Adjacent predicted indices leave the extra index strictly between them. -/
theorem nontriangular (m k : Nat) (hm : 7≤m) (hk : 1<k) :
    m*(m-1)-1 ≠ k*(k-1)+3 := by
  intro h
  by_cases hkm : k<m
  · have h1 : k≤m-1 := by omega
    have h2 : k-1≤m-2 := by omega
    have h3 : k*(k-1)≤(m-1)*(m-2) := Nat.mul_le_mul h1 h2
    have h4 : m*(m-1)=(m-1)*(m-2)+2*(m-1) := by
      have he : m=(m-2)+2 := by omega
      calc
        m*(m-1)=((m-2)+2)*(m-1) := congrArg (fun z => z*(m-1)) he
        _=(m-1)*(m-2)+2*(m-1) := by rw [Nat.add_mul,Nat.mul_comm (m-2)]

    omega
  · have h1 : m≤k := by omega
    have h2 : m-1≤k-1 := by omega
    have h3 := Nat.mul_le_mul h1 h2
    omega

/-- Explicit constants for the m=7 finite witness. -/
theorem witness_constants :
    (2:Nat)^310 > 288*((2:Nat)^292+1+35*210^2) ∧
    (2:Nat)^310 > 5040*(1+210+1+1) ∧
    (2:Nat)^310 > 96*(1+35*210^2) ∧
    21^4 < (2:Nat)^18 ∧ 15*(2:Nat)^288 < (2:Nat)^292 := by decide

/-- The coefficient comparison after cancelling the common factorial. -/
theorem leading_ratio (m : Nat) (hm : 7≤m) : 3<m-3 := by omega

/-- The explicit witness comparisons, expressed entirely with integer counts.
    The four hypotheses are the scaled combinatorial bounds of section 5. -/
theorem explicit_divot41 (n left mid right : Nat) (hn : 2^310≤n)
    (hl : n^6≤72*left + (36+72*35*210^2)*n^5)
    (hm : 96*mid≤n^6+96*2^292*n^5)
    (hp : n^6≤96*mid+(36+96*35*210^2)*n^5)
    (hr : n^7≤5040*right+(42+5040*210)*n^6) :
    0<mid ∧ mid<left ∧ mid<right := by
  have hn0 : 0<n := by omega
  have h5 : 0<n^5 := Nat.pow_pos hn0
  have h6 : 0<n^6 := Nat.pow_pos hn0
  have h65 : n^6=n*n^5 := by rw [Nat.pow_succ,Nat.mul_comm]
  have h76 : n^7=n*n^6 := by rw [Nat.pow_succ,Nat.mul_comm]
  have hL : 288*2^292+144+288*35*210^2<n := by omega
  have hP : 36+96*35*210^2<n := by omega
  have hR : 5040*(1+210+1+1)<n := by omega
  have hBn : 2^292≤n := by omega
  have hA := Nat.mul_lt_mul_of_pos_right hL h5
  have hB := Nat.mul_lt_mul_of_pos_right hP h5
  have hC := Nat.mul_lt_mul_of_pos_right hR h6
  have hD := Nat.mul_le_mul_right (n^5) hBn
  rw [← h65] at hA hB hD
  rw [← h76] at hC
  constructor
  · omega
  constructor
  · omega
  · omega

#print axioms root_unique
#print axioms sum_unique
#print axioms integral_no_midpoint
#print axioms negative_unique
#print axioms old_rep_unique
#print axioms integral_cross_obstruction
#print axioms loss_six
#print axioms simplex_count
#print axioms nontriangular
#print axioms witness_constants
#print axioms leading_ratio
#print axioms explicit_divot41
end Hamp41Agent104
