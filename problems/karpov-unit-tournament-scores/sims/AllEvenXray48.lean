import Std

namespace AllEvenXray48

-- Half-open row intervals [0,A) and [A+G,H+G).
def inY (H A G y : Int) : Prop :=
  (0 ≤ y ∧ y < A) ∨ (A+G ≤ y ∧ y < H+G)

-- Existence of all preimages and correct range, plus the pointwise equation.
def Good (H A G e : Int) (Y S : Int → Int) : Prop :=
  (∀ j, 0 ≤ j ∧ j < H →
    inY H A G (Y j) ∧ (0 ≤ S j ∧ S j < H) ∧ j+Y j=e+2*S j) ∧
  (∀ y, inY H A G y → ∃ j, (0 ≤ j ∧ j < H) ∧ Y j=y) ∧
  (∀ s, 0 ≤ s ∧ s < H → ∃ j, (0 ≤ j ∧ j < H) ∧ S j=s)

-- Inverse reflection exchanges low/high widths and e,f.
def reflectY (H G : Int) (Y : Int → Int) (j : Int) : Int := H+G-1-Y (H-1-j)
def reflectS (H : Int) (S : Int → Int) (j : Int) : Int := H-1-S (H-1-j)

theorem reflect (H A e f : Int) (_hA : 0 ≤ A) (_hH : A ≤ H) (Y S : Int → Int)
    (h : Good H (H-A) (e+f) f Y S) :
    Good H A (e+f) e (reflectY H (e+f) Y) (reflectS H S) := by
  obtain ⟨hr,hy,hs⟩ := h
  constructor
  · intro j hj
    have hJ : 0 ≤ H-1-j ∧ H-1-j < H := by omega
    have hh := hr (H-1-j) hJ
    simp only [inY] at hh
    simp only [inY,reflectY,reflectS]
    omega
  constructor
  · intro y hy'
    have hY : inY H (H-A) (e+f) (H+(e+f)-1-y) := by
      unfold inY at *; omega
    obtain ⟨j,hj,hjY⟩ := hy (H+(e+f)-1-y) hY
    refine ⟨H-1-j, ?_⟩
    have hz : H-1-(H-1-j)=j := by omega
    simp only [reflectY,hz,hjY]
    omega
  · intro s hs'
    have hS : 0 ≤ H-1-s ∧ H-1-s < H := by omega
    obtain ⟨j,hj,hjS⟩ := hs (H-1-s) hS
    refine ⟨H-1-j, ?_⟩
    have hz : H-1-(H-1-j)=j := by omega
    simp only [reflectS,hz,hjS]
    omega

-- Insert high block of length e and low block of length A; reduce e to e-f.
def extendY (A e f : Int) (Y : Int → Int) (j : Int) : Int :=
  if j < e then e+2*A+j
  else if j < e+A then j-e
  else A+e+f+Y (j-e-A)

def extendS (A e : Int) (S : Int → Int) (j : Int) : Int :=
  if j < e then A+j
  else if j < e+A then j-e
  else A+e+S (j-e-A)

theorem extend (H A D e f : Int) (hA : 0 ≤ A) (hD : 0 ≤ D)
    (hH : D ≤ H) (he : 0 ≤ e) (hf : 0 ≤ f) (hsub : D+f=A)
    (Y S : Int → Int) (h : Good H D e (e-f) Y S) :
    Good (H+e+A) A (e+f) e (extendY A e f Y) (extendS A e S) := by
  obtain ⟨hr,hy,hs⟩ := h
  constructor
  · intro j hj
    by_cases h1 : j < e
    · simp [extendY,extendS,h1,inY]
      omega
    by_cases h2 : j < e+A
    · simp [extendY,extendS,h1,h2,inY]
      omega
    · have hJ : 0 ≤ j-e-A ∧ j-e-A < H := by omega
      have hh := hr (j-e-A) hJ
      simp only [inY] at hh
      simp [extendY,extendS,h1,h2,inY]
      omega
  constructor
  · intro y hy'
    unfold inY at hy'
    by_cases h1 : y < A
    · refine ⟨e+y, ?_⟩
      have hn : ¬e+y < e := by omega
      have hp : e+y < e+A := by omega
      simp [extendY,hn,hp]
      omega
    by_cases h2 : y < e+2*A
    · have hY : inY H D e (y-(A+e+f)) := by unfold inY; omega
      obtain ⟨j,hj,hjY⟩ := hy (y-(A+e+f)) hY
      refine ⟨e+A+j, ?_⟩
      have hn : ¬e+A+j < e := by omega
      have hn2 : ¬e+A+j < e+A := by omega
      have hz : e+A+j-e-A=j := by omega
      simp [extendY,hn,hn2,hz,hjY]
      omega
    by_cases h3 : y < 2*e+2*A
    · refine ⟨y-(e+2*A), ?_⟩
      have hp : y-(e+2*A) < e := by omega
      simp [extendY,hp]
      omega
    · have hY : inY H D e (y-(A+e+f)) := by unfold inY; omega
      obtain ⟨j,hj,hjY⟩ := hy (y-(A+e+f)) hY
      refine ⟨e+A+j, ?_⟩
      have hn : ¬e+A+j < e := by omega
      have hn2 : ¬e+A+j < e+A := by omega
      have hz : e+A+j-e-A=j := by omega
      simp [extendY,hn,hn2,hz,hjY]
      omega
  · intro s hs'
    by_cases h1 : s<A
    · refine ⟨e+s, ?_⟩
      have hn : ¬e+s<e := by omega
      have hp : e+s<e+A := by omega
      simp [extendS,hn,hp]
      omega
    by_cases h2 : s<e+A
    · refine ⟨s-A, ?_⟩
      have hp : s-A<e := by omega
      simp [extendS,hp]
      omega
    · have hS : 0 ≤ s-e-A ∧ s-e-A < H := by omega
      obtain ⟨j,hj,hjS⟩ := hs (s-e-A) hS
      refine ⟨e+A+j, ?_⟩
      have hn : ¬e+A+j < e := by omega
      have hn2 : ¬e+A+j < e+A := by omega
      have hz : e+A+j-e-A=j := by omega
      simp [extendS,hn,hn2,hz,hjS]
      omega

-- Ordered induction step; reflection handles the reverse ordering.
theorem ordered_step (k e f : Int) (hk : 0 ≤ k) (hf : 0 ≤ f) (hef : f ≤ e)
    (Y S : Int → Int) (h : Good (k*e) (k*f) e (e-f) Y S) :
    ∃ Y' S', Good ((k+1)*(e+f)) ((k+1)*f) (e+f) e Y' S' := by
  have hD : 0 ≤ k*f := Int.mul_nonneg hk hf
  have hA : 0 ≤ (k+1)*f := Int.mul_nonneg (by omega) hf
  have hH : k*f ≤ k*e := Int.mul_le_mul_of_nonneg_left hef hk
  have hsub : k*f+f=(k+1)*f := by simp [Int.add_mul]
  have he : 0 ≤ e := by omega
  have hh := extend (k*e) ((k+1)*f) (k*f) e f hA hD hH he hf hsub Y S h
  refine ⟨extendY ((k+1)*f) e f Y,extendS ((k+1)*f) e S,?_⟩
  have hEq : (k+1)*(e+f)=k*e+e+(k+1)*f := by
    simp only [Int.add_mul,Int.mul_add,Int.one_mul]
  rw [hEq]
  exact hh

-- k is arbitrary, not merely one less than a power of two.
theorem middle_exists (k : Nat) (e f : Int) (he : 0 ≤ e) (hf : 0 ≤ f) :
    ∃ Y S : Int → Int, Good ((k:Int)*(e+f)) ((k:Int)*f) (e+f) e Y S := by
  induction k generalizing e f with
  | zero =>
    refine ⟨fun _ => 0, fun _ => 0, ?_⟩
    simp [Good,inY]
    constructor
    · intro y hy; omega
    · intro s hs hn; omega
  | succ k ih =>
    have hk : 0 ≤ (k:Int) := by omega
    by_cases hef : f ≤ e
    · obtain ⟨Y,S,h⟩ := ih (e-f) f (by omega) hf
      have hz : e-f+f=e := by omega
      rw [hz] at h
      obtain ⟨Y',S',hh⟩ := ordered_step (k:Int) e f hk hf hef Y S h
      exact ⟨Y',S',by simpa only [Int.natCast_succ] using hh⟩
    · obtain ⟨Y,S,h⟩ := ih (f-e) e (by omega) he
      have hz : f-e+e=f := by omega
      rw [hz] at h
      obtain ⟨Y',S',hh⟩ := ordered_step (k:Int) f e hk he (by omega) Y S h
      let K : Int := (k:Int)+1
      let H := K*(e+f)
      let A := K*f
      have hA : 0 ≤ A := Int.mul_nonneg (by omega) hf
      have hH : A ≤ H := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      have hLow : H-A=K*e := by simp only [H,A,Int.mul_add]; omega
      have hGap : f+e=e+f := by omega
      rw [hGap] at hh
      have hh' : Good H (H-A) (e+f) f Y' S' := by rw [hLow]; exact hh
      have hh'' := reflect H A e f hA hH Y' S' hh'
      exact ⟨reflectY H (e+f) Y',reflectS H S',by simpa only [H,A,K,Int.natCast_succ] using hh''⟩

#print axioms reflect
#print axioms extend
#print axioms ordered_step
#print axioms middle_exists
end AllEvenXray48
