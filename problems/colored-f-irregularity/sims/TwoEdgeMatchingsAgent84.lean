import Std
namespace TwoEdge

-- All numbers are doubled literal matching-degrees, so there is no division.
def X (n i : Int) : Int := if i = 1 then 2*n*n-2 else 2*i*n*n-n*(n+1)-4*i*i+6*i
def Y0 (n j : Int) : Int := j*(n*(n-1)-2*n+4)+j*(j-1)
def Y (n j : Int) : Int := Y0 n j - (if j=n then 2 else 0)
def Z (n j : Int) : Int := j*n*(n-1)+j*(j-1)

def xr (n i : Int) : Prop := 1 ≤ i ∧ i ≤ n
def zr (n i : Int) : Prop := 1 ≤ i ∧ i ≤ n ∧ i ≠ n-1

private theorem posprod (a b : Int) (ha : 0 < a) (hb : 0 < b) : 0 < a*b := Int.mul_pos ha hb
private theorem nnprod (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a*b := Int.mul_nonneg ha hb

-- Monotonicity even when comparison ranks differ by more than one.
theorem X_mono (n i j : Int) (hn : 10 ≤ n) (hi : xr n i) (hj : xr n j) (hij : i < j) : X n i < X n j := by
  rcases hi with ⟨hi,hin⟩
  rcases hj with ⟨hj,hjn⟩
  have hnj : j ≠ 1 := by omega
  by_cases h : i=1
  · subst i
    simp [X,hnj]
    have hp : 0 ≤ (j-2)*(2*n*n-4*j-2) := by
      apply nnprod <;> try omega
      have h := nnprod n (n-3) (by omega) (by omega)
      grind
    have hq := posprod n (n-1) (by omega) (by omega)
    have hq' := nnprod (n-2) (n-2) (by omega) (by omega)
    grind
  · simp [X,h,hnj]
    have hp : 0 < (j-i)*(2*n*n-4*(i+j)+6) := by
      apply posprod <;> try omega
      have h := nnprod n (n-4) (by omega) (by omega)
      grind
    grind

theorem Y0_mono (n i j : Int) (hn : 10 ≤ n) (hi : 1 ≤ i) (hij : i < j) : Y0 n i < Y0 n j := by
  have hp : 0 < (j-i)*(n*(n-1)-2*n+3+i+j) := by
    apply posprod <;> try omega
    have h := nnprod n (n-3) (by omega) (by omega)
    grind
  unfold Y0
  grind

theorem Y_mono (n i j : Int) (hn : 10 ≤ n) (hi : xr n i) (hj : xr n j) (hij : i < j) : Y n i < Y n j := by
  have hp : 0 < (j-i)*(n*(n-1)-2*n+1+i+j) := by
    apply posprod <;> try omega
    have h := nnprod n (n-3) (by omega) (by omega)
    unfold xr at hi hj
    grind
  have he : Y0 n j - Y0 n i = (j-i)*(n*(n-1)-2*n+1+i+j)+2*(j-i) := by
    unfold Y0
    grind
  unfold Y
  split <;> split <;> omega

theorem Z_mono (n i j : Int) (hn : 10 ≤ n) (hi : 1 ≤ i) (hij : i < j) : Z n i < Z n j := by
  have hp : 0 < (j-i)*(n*(n-1)-1+i+j) := by
    apply posprod <;> try omega
    have h := nnprod n (n-1) (by omega) (by omega)
    grind
  unfold Z
  grind

-- A smaller rank in Y is less than Z at the same rank.
theorem Z_gt_Y (n j : Int) (hn : 10 ≤ n) (hj : xr n j) : Y n j < Z n j := by
  have hp := posprod j (n-2) (by unfold xr at hj; omega) (by omega)
  unfold Y Y0 Z
  split <;> grind

theorem Z_lt_Yplus2 (n j : Int) (hn : 10 ≤ n) (hj : 1 ≤ j) (hjn : j+2 ≤ n) : Z n j < Y n (j+2) := by
  have hp := nnprod (n-j-2) (n-4) (by omega) (by omega)
  unfold Y Y0 Z
  split <;> grind

theorem Z_ne_Yplus1 (n j : Int) (hn : 10 ≤ n) (hj : 1 ≤ j) (hjn : j+2 ≤ n) : Z n j ≠ Y n (j+1) := by
  have hneq : j+1 ≠ n := by omega
  simp [Z,Y,Y0,hneq]
  intro h
  have he : (2*j-n)*(n-3)=4 := by grind
  by_cases hs : 2*j-n ≤ 0
  · have hh := nnprod (n-2*j) (n-3) (by omega) (by omega)
    grind
  · have hh := nnprod (2*j-n-1) (n-3) (by omega) (by omega)
    grind

theorem Y_ne_Z (n i j : Int) (hn : 10 ≤ n) (hi : xr n i) (hj : zr n j) : Y n i ≠ Z n j := by
  rcases hj with ⟨hj,hjn,hj'⟩
  by_cases hs : i ≤ j
  · have h := Z_gt_Y n j hn ⟨hj,hjn⟩
    rcases Int.lt_or_eq_of_le hs with hh|hh
    · have h' := Y_mono n i j hn hi ⟨hj,hjn⟩ hh
      omega
    · subst i; omega
  · have h2 : j+2 ≤ n := by unfold xr at hi; omega
    by_cases h : i=j+1
    · subst i; exact Ne.symm (Z_ne_Yplus1 n j hn hj h2)
    · have h' := Z_lt_Yplus2 n j hn hj h2
      have hi' : j+2 ≤ i := by omega
      rcases Int.lt_or_eq_of_le hi' with hh|hh
      · have ht := Y_mono n (j+2) i hn (by unfold xr; omega) hi hh
        omega
      · subst i; omega

-- Equalities in the two potentially overlapping middle ranks.
theorem X_ne_Ymid (n i : Int) (hn : 10 ≤ n) (hi : 2 ≤ i) (hin : 2*i ≤ n) : X n i ≠ Y n (2*i) := by
  have hi' : i ≠ 1 := by omega
  simp [X,hi',Y,Y0]
  split
  · rename_i h
    intro he
    rw [← h] at he
    grind
  · intro he
    let a := n-2*i
    have ha : 1 ≤ a := by dsimp [a]; omega
    have eq1 : (a-1)*n = 2*a*a := by dsimp [a]; grind
    have eq2 : (a-1)*(n-2*a-2)=2 := by grind
    by_cases h : a ≤ 3
    · have ha' : a=1 ∨ a=2 ∨ a=3 := by omega
      rcases ha' with h|h|h <;> rw [h] at eq2 <;> omega
    · have hs : n-2*a-2 ≤ 0 ∨ 1 ≤ n-2*a-2 := by omega
      rcases hs with hs|hs
      · have hh := nnprod (a-1) (2*a+2-n) (by omega) (by omega)
        grind
      · have hh := nnprod (a-1) (n-2*a-3) (by omega) (by omega)
        grind

theorem X_ne_Zmid (n i : Int) (hn : 10 ≤ n) (hi : 2 ≤ i) : X n i ≠ Z n (2*i-1) := by
  have hi' : i ≠ 1 := by omega
  simp [X,Z,hi']
  intro he
  have eq1 : (i-1)*(4*i-2-n)=1 := by grind
  by_cases hs : 4*i-2-n ≤ 0
  · have h := nnprod (i-1) (n+2-4*i) (by omega) (by omega)
    grind
  · by_cases hi2 : i=2
    · subst i; omega
    · have h := nnprod (i-1) (4*i-3-n) (by omega) (by omega)
      grind


theorem X_ge (n i j : Int) (hn : 10 ≤ n) (hi : xr n i) (hj : xr n j) (hij : i ≤ j) : X n i ≤ X n j := by
  rcases Int.lt_or_eq_of_le hij with h|h
  · have := X_mono n i j hn hi hj h; omega
  · subst i; omega

theorem Y_ge (n i j : Int) (hn : 10 ≤ n) (hi : xr n i) (hj : xr n j) (hij : i ≤ j) : Y n i ≤ Y n j := by
  rcases Int.lt_or_eq_of_le hij with h|h
  · have := Y_mono n i j hn hi hj h; omega
  · subst i; omega

theorem Z_ge (n i j : Int) (hn : 10 ≤ n) (hi : 1 ≤ i) (hij : i ≤ j) : Z n i ≤ Z n j := by
  rcases Int.lt_or_eq_of_le hij with h|h
  · have := Z_mono n i j hn hi h; omega
  · subst i; omega

private theorem Ylo_X (n i : Int) (hn : 10 ≤ n) (hi : 2 ≤ i) (hin : 2*i-1 ≤ n) : Y n (2*i-1) < X n i := by
  have hi' : i ≠ 1 := by omega
  have h := nnprod (n-2*i+1) (3*i-2) (by omega) (by omega)
  have h' := posprod (2*i-3) (i-1) (by omega) (by omega)
  simp [X,hi',Y,Y0]
  split <;> grind

private theorem Xlt_Yhi (n i : Int) (hn : 10 ≤ n) (hi : 2 ≤ i) (hin : 2*i+1 ≤ n) : X n i < Y n (2*i+1) := by
  have hi' : i ≠ 1 := by omega
  have h := nnprod (n-2*i-1) (n-i) (by omega) (by omega)
  have h' := nnprod i i (by omega) (by omega)
  simp [X,hi',Y,Y0]
  split <;> grind

private theorem Ymax_boundary (n k : Int) (hk : 6 ≤ k) (hr : n=2*k-2 ∨ n=2*k-3) : Y n n < X n k := by
  have hne : k ≠ 1 := by omega
  simp [X,hne,Y,Y0]
  rcases hr with h|h
  · rw [h]
    have hp := posprod (k-2) (4*k-5) (by omega) (by omega)
    grind
  · rw [h]
    have hp := posprod (2*k-3) (3*k-8) (by omega) (by omega)
    grind

private theorem Ymax_lt_X (n i : Int) (hn : 10 ≤ n) (hi : xr n i) (hin : n < 2*i-1) : Y n n < X n i := by
  let k := (n+3)/2
  have hk : 6 ≤ k := by dsimp [k]; omega
  have hk' : k ≤ i := by dsimp [k]; omega
  have hkr : xr n k := by unfold xr; dsimp [k]; omega
  have hm := X_ge n k i hn hkr hi hk'
  have hr : n=2*k-2 ∨ n=2*k-3 := by dsimp [k]; omega
  have hh := Ymax_boundary n k hk hr
  omega

private theorem Xone_Y (n : Int) (hn : 10 ≤ n) : Y n 2 < X n 1 ∧ X n 1 < Y n 3 := by
  have h2 : (2:Int) ≠ n := by omega
  have h3 : (3:Int) ≠ n := by omega
  have hp := posprod (n-5) (n-4) (by omega) (by omega)
  simp [X,Y,Y0,h2,h3]
  grind

theorem X_ne_Y (n i j : Int) (hn : 10 ≤ n) (hi : xr n i) (hj : xr n j) : X n i ≠ Y n j := by
  by_cases hone : i=1
  · subst i
    obtain ⟨hl,hu⟩ := Xone_Y n hn
    by_cases h : j ≤ 2
    · have h' := Y_ge n j 2 hn hj (by unfold xr; omega) h
      omega
    · have h' := Y_ge n 3 j hn (by unfold xr; omega) hj (by omega)
      omega
  have hi2 : 2 ≤ i := by unfold xr at hi; omega
  by_cases hs : 2*i-1 ≤ n
  · have hlo := Ylo_X n i hn hi2 hs
    by_cases h : j ≤ 2*i-1
    · have h' := Y_ge n j (2*i-1) hn hj (by unfold xr; omega) h
      omega
    · by_cases hmid : j=2*i
      · subst j; exact X_ne_Ymid n i hn hi2 (by unfold xr at hj; omega)
      · have hh : 2*i+1 ≤ j := by omega
        have hh' : 2*i+1 ≤ n := by unfold xr at hj; omega
        have hu := Xlt_Yhi n i hn hi2 hh'
        have h' := Y_ge n (2*i+1) j hn (by unfold xr; omega) hj hh
        omega
  · have hh := Ymax_lt_X n i hn hi (by omega)
    have h' := Y_ge n j n hn hj (by unfold xr; omega) (by unfold xr at hj; omega)
    omega

private theorem Zlo_X (n i : Int) (hn : 10 ≤ n) (hi : 2 ≤ i) (hin : 2*i-1 ≤ n) : Z n (2*i-2) < X n i := by
  have hi' : i ≠ 1 := by omega
  have h := nnprod (n-2*i+1) (6*i-5) (by omega) (by omega)
  have h' := nnprod (n-2*i+1) (n-2*i+1) (by omega) (by omega)
  simp [X,hi',Z]
  grind

private theorem Xlt_Zhi (n i : Int) (hn : 10 ≤ n) (hi : 2 ≤ i) (hin : 2*i ≤ n) : X n i < Z n (2*i) := by
  have hi' : i ≠ 1 := by omega
  have h := nnprod (n-2*i) (n+1) (by omega) (by omega)
  have h' := posprod i (4*i-3) (by omega) (by omega)
  simp [X,hi',Z]
  grind

private theorem XZ_boundary (n i : Int) (hn : 10 ≤ n) (hi : 2 ≤ i) (hn' : n=2*i-2) : Z n (n-1) < X n i ∧ X n i < Z n n := by
  have hi' : i ≠ 1 := by omega
  have h := posprod (i-1) (i-1) (by omega) (by omega)
  simp [X,hi',Z]
  rw [hn']
  have hh : 6 ≤ i := by omega
  grind

private theorem Zmax_boundary (n k : Int) (hk : 7 ≤ k) (hr : n=2*k-4 ∨ n=2*k-3) : Z n n < X n k := by
  have hne : k ≠ 1 := by omega
  simp [X,hne,Z]
  rcases hr with h|h
  · rw [h]
    have hp := posprod k (4*k-21) (by omega) (by omega)
    grind
  · rw [h]
    have hp := posprod (k-3) (2*k-3) (by omega) (by omega)
    grind

private theorem Zmax_lt_X (n i : Int) (hn : 10 ≤ n) (hi : xr n i) (hin : n ≤ 2*i-3) : Z n n < X n i := by
  let k := (n+4)/2
  have hk : 7 ≤ k := by dsimp [k]; omega
  have hk' : k ≤ i := by dsimp [k]; omega
  have hkr : xr n k := by unfold xr; dsimp [k]; omega
  have hm := X_ge n k i hn hkr hi hk'
  have hr : n=2*k-4 ∨ n=2*k-3 := by dsimp [k]; omega
  have hh := Zmax_boundary n k hk hr
  omega

private theorem Xone_Z (n : Int) (hn : 10 ≤ n) : Z n 2 < X n 1 ∧ X n 1 < Z n 3 := by
  have hp := nnprod n (n-3) (by omega) (by omega)
  simp [X,Z]
  grind

theorem X_ne_Z (n i j : Int) (hn : 10 ≤ n) (hi : xr n i) (hj : zr n j) : X n i ≠ Z n j := by
  rcases hj with ⟨hj,hjn,hj'⟩
  by_cases hone : i=1
  · subst i
    obtain ⟨hl,hu⟩ := Xone_Z n hn
    by_cases h : j ≤ 2
    · have h' := Z_ge n j 2 hn hj h
      omega
    · have h' := Z_ge n 3 j hn (by omega) (by omega)
      omega
  have hi2 : 2 ≤ i := by unfold xr at hi; omega
  by_cases hs : 2*i-1 ≤ n
  · have hlo := Zlo_X n i hn hi2 hs
    by_cases h : j ≤ 2*i-2
    · have h' := Z_ge n j (2*i-2) hn hj h
      omega
    · by_cases hmid : j=2*i-1
      · subst j; exact X_ne_Zmid n i hn hi2
      · have hh : 2*i ≤ j := by omega
        have hu := Xlt_Zhi n i hn hi2 (by omega)
        have h' := Z_ge n (2*i) j hn (by omega) hh
        omega
  · by_cases h : n=2*i-2
    · obtain ⟨hl,hu⟩ := XZ_boundary n i hn hi2 h
      by_cases hjn' : j=n
      · subst j; omega
      · have h' := Z_ge n j (n-1) hn hj (by omega)
        omega
    · have hh := Zmax_lt_X n i hn hi (by omega)
      have h' := Z_ge n j n hn hj hjn
      omega

theorem X_positive (n i : Int) (hn : 10 ≤ n) (hi : xr n i) : 0 < X n i := by
  have h := X_ge n 1 i hn (by unfold xr; omega) hi (by unfold xr at hi; omega)
  have hh := posprod n (n-1) (by omega) (by omega)
  have h0 : 0 < X n 1 := by simp [X]; grind
  omega

theorem Y_positive (n i : Int) (hn : 10 ≤ n) (hi : xr n i) : 0 < Y n i := by
  have h := Y_ge n 1 i hn (by unfold xr; omega) hi (by unfold xr at hi; omega)
  have hh := nnprod n (n-3) (by omega) (by omega)
  have hne : (1:Int) ≠ n := by omega
  have h0 : 0 < Y n 1 := by simp [Y,Y0,hne]; grind
  omega

theorem Z_positive (n i : Int) (hn : 10 ≤ n) (hi : zr n i) : 0 < Z n i := by
  have h := Z_ge n 1 i hn (by omega) (by unfold zr at hi; omega)
  have hh := posprod n (n-1) (by omega) (by omega)
  have h0 : 0 < Z n 1 := by simp [Z]; grind
  omega

-- A single theorem packages the positive, pairwise distinct arithmetic degrees.
inductive Part where | x | y | z deriving DecidableEq

def rankOK (n : Int) (p : Part) (i : Int) : Prop := match p with
  | .x => xr n i
  | .y => xr n i
  | .z => zr n i

def value (n : Int) (p : Part) (i : Int) : Int := match p with
  | .x => X n i
  | .y => Y n i
  | .z => Z n i

theorem three_part_injective (n : Int) (hn : 10 ≤ n) (p q : Part) (i j : Int)
    (hi : rankOK n p i) (hj : rankOK n q j)
    (he : value n p i = value n q j) : p=q ∧ i=j := by
  cases p <;> cases q <;> simp only [rankOK,value] at hi hj he
  · by_cases h : i<j
    · have := X_mono n i j hn hi hj h; omega
    · by_cases h' : j<i
      · have := X_mono n j i hn hj hi h'; omega
      · exact ⟨rfl,by omega⟩
  · exact False.elim (X_ne_Y n i j hn hi hj he)
  · exact False.elim (X_ne_Z n i j hn hi hj he)
  · exact False.elim (X_ne_Y n j i hn hj hi he.symm)
  · by_cases h : i<j
    · have := Y_mono n i j hn hi hj h; omega
    · by_cases h' : j<i
      · have := Y_mono n j i hn hj hi h'; omega
      · exact ⟨rfl,by omega⟩
  · exact False.elim (Y_ne_Z n i j hn hi hj he)
  · exact False.elim (X_ne_Z n j i hn hj hi he.symm)
  · exact False.elim (Y_ne_Z n j i hn hj hi he.symm)
  · by_cases h : i<j
    · have := Z_mono n i j hn hi.1 h; omega
    · by_cases h' : j<i
      · have := Z_mono n j i hn hj.1 h'; omega
      · exact ⟨rfl,by omega⟩

theorem three_part_positive (n : Int) (hn : 10 ≤ n) (p : Part) (i : Int) (hi : rankOK n p i) : 0 < value n p i := by
  cases p
  · exact X_positive n i hn hi
  · exact Y_positive n i hn hi
  · exact Z_positive n i hn hi

#print axioms three_part_injective
#print axioms three_part_positive
-- Identical edge-type construction, doubled matching-degrees.
def base (n j : Int) : Int := j*(n*(n+3)-2)-j*j-(2*n+1)*j+2

def validOffset (n j o : Int) : Prop := 1 ≤ j ∧ j ≤ n ∧
  (o=0 ∨ (2≤j ∧ o=2) ∨ (j=n-1 ∧ o=2*(n-2)) ∨ (j=n ∧ o=2*(n-1)))

theorem base_gap (n i j : Int) (hn : 4 ≤ n) (hi : 1 ≤ i) (hj : j ≤ n) (hij : i < j) :
    2*(n-1) < base n j - base n i := by
  have h := posprod n (n-3) (by omega) (by omega)
  have hc : 2*(n-1) < n*(n+3)-2-i-j-(2*n+1) := by grind
  have hp := nnprod (j-i-1) (n*(n+3)-2-i-j-(2*n+1)) (by omega) (by omega)
  unfold base
  grind

theorem offset_bounds (n j o : Int) (hn : 4 ≤ n) (h : validOffset n j o) : 0 ≤ o ∧ o ≤ 2*(n-1) := by
  rcases h with ⟨_,_,h|h|h|h⟩ <;> omega

theorem same_type_injective (n i j a b : Int) (hn : 4 ≤ n)
    (ha : validOffset n i a) (hb : validOffset n j b)
    (he : base n i + a = base n j + b) : i=j ∧ a=b := by
  obtain ⟨ha0,ha1⟩ := offset_bounds n i a hn ha
  obtain ⟨hb0,hb1⟩ := offset_bounds n j b hn hb
  by_cases h : i<j
  · have := base_gap n i j hn ha.1 hb.2.1 h
    omega
  · by_cases h' : j<i
    · have := base_gap n j i hn hb.1 ha.2.1 h'
      omega
    · have heq : i=j := by omega
      subst j
      exact ⟨rfl,by omega⟩

theorem same_type_positive (n j o : Int) (hn : 4 ≤ n) (hj : validOffset n j o) : 0 < base n j + o := by
  obtain ⟨ho,_⟩ := offset_bounds n j o hn hj
  have h := posprod n (n-1) (by omega) (by omega)
  have h0 : 0 < base n 1 := by unfold base; grind
  by_cases h1 : j=1
  · subst j; omega
  · have := base_gap n 1 j hn (by omega) hj.2.1 (by have := hj.1; omega)
    omega

#print axioms same_type_injective
#print axioms same_type_positive
end TwoEdge
