import Std

namespace SharpFixed81

/-- The arithmetic threshold in quotient/remainder coordinates. -/
def extra (u : Nat) : Nat := if u = 0 then 1 else if u = 1 then 2 else 3

theorem threshold_residual (b k u : Nat) (hb : 2 ≤ b) (hu : u < b) :
    ∃ delta : Nat, b * (2*k + extra u) = 2*(k*b+u)+delta ∧
      b ≤ delta ∧ delta ≤ 3*b-4 ∧
      (u=0 → delta=b) ∧ (u=1 → delta=2*b-2) ∧
      (2≤u → delta=3*b-2*u) := by
  unfold extra
  split <;> rename_i h0
  · subst u
    refine ⟨b, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> try omega
    simp only [Nat.mul_add, Nat.mul_comm b (2*k), Nat.mul_assoc, Nat.add_zero, Nat.mul_one]
  · split <;> rename_i h1
    · subst u
      refine ⟨2*b-2, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> try omega
      simp only [Nat.mul_add, Nat.mul_comm b (2*k), Nat.mul_assoc]
      omega
    · refine ⟨3*b-2*u, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> try omega
      simp only [Nat.mul_add, Nat.mul_comm b (2*k), Nat.mul_assoc]
      omega

/-- The preceding integer threshold has the smaller residual used in the obstruction. -/
theorem predecessor_residual (b k u p delta : Nat)
    (hb : 2≤b) (hu : u<b) (hp : p=2*k+extra u) (hp2 : 2≤p)
    (hd : b*p=2*(k*b+u)+delta) (hdel : b≤delta) :
    b*(p-1)=2*(k*b+u)+(delta-b) := by
  have he : b*p = b*(p-1)+b := by
    have h : p=p-1+1 := by omega
    calc
      b*p = b*(p-1+1) := congrArg (b*·) h
      _ = b*(p-1)+b := by simp [Nat.mul_add]
  omega

/-- In a layer, the literal index identity and sum condition use q = k-j. -/
theorem layer_identity (a i j q b l r : Int)
    (h : i+j+b*l=r+(a-1)*q) :
    i+a*j+b*l=r+(a-1)*(j+q) ∧
    a*i+j+b*l=r+(a-1)*(i+q) ∧
    (j+q)+(i+q)=r+(a+1)*q-b*l := by
  constructor
  · calc
      i+a*j+b*l = (i+j+b*l)+(a-1)*j := by grind
      _ = r+(a-1)*(j+q) := by rw [h, Int.mul_add]; omega
  constructor
  · calc
      a*i+j+b*l = (i+j+b*l)+(a-1)*i := by grind
      _ = r+(a-1)*(i+q) := by rw [h, Int.mul_add]; omega
  · have hh : (a+1)*q=(a-1)*q+2*q := by grind
    omega

/-- Every strictly interior layer has no clipping at either end. -/
theorem internal_layer (d s P r q Q T : Int)
    (hs : 0≤s) (hsd : s≤d) (hd : 0<d) (hr : 0≤r)
    (hq : 1≤q) (hQ : q<Q) (hT : T=2*s+P)
    (hbound : r+d*Q≤T) :
    r+d*q≥s ∧ r+d*q≤s+P := by
  have ha : d*q≥d := by
    simpa using Int.mul_le_mul_of_nonneg_left hq (Int.le_of_lt hd)
  have hb : d*Q-d*q≥d := by
    have h : 1≤Q-q := by omega
    have hm := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt hd)
    simpa [Int.mul_sub] using hm
  omega

/-- At the sharp boundary, the first two layers overlap in at least b-1
indices whenever the residue is not in the short endpoint range. -/
theorem first_overlap (b d s r delta : Int)
    (hb : 2≤b) (hs : b-1≤s) (hsd : s≤d)
    (hr : b-1≤r) (hrd : r<d) (hdelta : b≤delta) :
    min s r - max 1 (r+s-d+1-delta) + 1 ≥ b-1 := by omega

/-- Conjugating the top reflection by the middle one is the bottom reflection. -/
theorem conjugate (r h c : Int) :
    r+h-(r+2*h-(r+h-c))=r-c := by omega

/-- At the sharp boundary the small endpoint intervals cover every residue,
except possibly the single bottom reflection orbit {0,r} in the t=0 case. -/
theorem upper_intervals (b r t c : Int)
    (hb : 2≤b) (hr : 1≤r) (hrb : r≤b-2) (ht : 0≤t)
    (hc : 0≤c) (hcb : c<b) (hn : t≠0 ∨ (c≠0 ∧ c≠r)) :
    (1≤c ∧ c≤r-1) ∨ (r+1-t≤c ∧ c≤b+t-1) ∨
    (r+1-t≤c+b ∧ c+b≤b+t-1) := by omega

/-- At the preceding boundary (delta=2t, r=t) the conjugated upper
internal interval is identical to the bottom internal interval. -/
theorem lower_intervals (t c : Int) :
    (1≤c ∧ c≤t-1) ↔ (t+1-t≤c ∧ c≤2*t-t-1) := by omega

/-- In the other predecessor case (delta=b-2, r=0, t=b-1),
 translating the upper interval by b gives precisely [2,b-2]. -/
theorem lower_other (b c : Int) :
    (1-(b-1)≤c-b ∧ c-b≤(b-2)-(b-1)-1) ↔ (2≤c ∧ c≤b-2) := by omega

end SharpFixed81
#print axioms SharpFixed81.threshold_residual
#print axioms SharpFixed81.predecessor_residual
#print axioms SharpFixed81.layer_identity
#print axioms SharpFixed81.internal_layer
#print axioms SharpFixed81.first_overlap
#print axioms SharpFixed81.conjugate
#print axioms SharpFixed81.upper_intervals
#print axioms SharpFixed81.lower_intervals
#print axioms SharpFixed81.lower_other
