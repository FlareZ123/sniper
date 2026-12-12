import Std
namespace ShiftedZariski21

def pos (a : Int) : Int := max a 0

def neg (a : Int) : Int := min a 0

theorem pos_nonneg (a : Int) : 0 ≤ pos a := by unfold pos; omega

theorem neg_nonpos (a : Int) : neg a ≤ 0 := by unfold neg; omega

theorem pos_add_neg (a : Int) : pos a + neg a = a := by unfold pos neg; omega

theorem pos_neg_zero (a : Int) : pos a * neg a = 0 := by
  by_cases h : 0 ≤ a
  · have h' : neg a = 0 := by unfold neg; omega
    simp [h']
  · have h' : pos a = 0 := by unfold pos; omega
    simp [h']

theorem sum_le {A : Type} (l : List A) (f g : A → Int)
    (h : ∀ a ∈ l, f a ≤ g a) : (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun b hb => h b (by simp [hb]))
    simp only [List.map_cons,List.sum_cons]
    omega

@[simp] theorem sum_zero {A : Type} (l : List A) : (l.map (fun _ => (0 : Int))).sum = 0 := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih]

theorem sum_add {A : Type} (l : List A) (f g : A → Int) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_mul_left {A : Type} (l : List A) (f : A → Int) (a : Int) :
    (l.map (fun x => a * f x)).sum = a * (l.map f).sum := by
  induction l with
  | nil => simp
  | cons x l ih => simp [ih,Int.mul_add]

def matVec {k : Nat} (M : Fin k → Fin k → Int) (x : Fin k → Int) (i : Fin k) : Int :=
  ((List.finRange k).map (fun j => M i j * x j)).sum

def dot {k : Nat} (x y : Fin k → Int) : Int :=
  ((List.finRange k).map (fun i => x i * y i)).sum

def quad {k : Nat} (M : Fin k → Fin k → Int) (x : Fin k → Int) : Int :=
  dot x (matVec M x)

theorem matVec_add {k : Nat} (M : Fin k → Fin k → Int) (x y : Fin k → Int) (i : Fin k) :
    matVec M (fun j => x j+y j) i = matVec M x i + matVec M y i := by
  unfold matVec
  simp only [Int.mul_add]
  exact sum_add _ _ _

theorem dot_add {k : Nat} (x y z : Fin k → Int) :
    dot x (fun j => y j+z j) = dot x y + dot x z := by
  unfold dot
  simp only [Int.mul_add]
  exact sum_add _ _ _

theorem cross_nonpos {k : Nat} (M : Fin k → Fin k → Int) (x : Fin k → Int)
    (hoff : ∀ i j, i ≠ j → 0 ≤ M i j) :
    dot (fun i => pos (x i)) (matVec M (fun j => neg (x j))) ≤ 0 := by
  unfold dot matVec
  have hpoint : ∀ i j : Fin k, pos (x i) * (M i j * neg (x j)) ≤ 0 := by
    intro i j
    by_cases h : i = j
    · subst j
      have he : pos (x i) * (M i i * neg (x i)) = M i i * (pos (x i) * neg (x i)) := by ac_rfl
      rw [he,pos_neg_zero,Int.mul_zero]
      omega
    · exact Int.mul_nonpos_of_nonneg_of_nonpos (pos_nonneg _) (Int.mul_nonpos_of_nonneg_of_nonpos (hoff i j h) (neg_nonpos _))
  have he : ∀ i : Fin k, pos (x i) * ((List.finRange k).map (fun j => M i j * neg (x j))).sum ≤ 0 := by
    intro i
    rw [← sum_mul_left]
    have hh := sum_le (List.finRange k) (fun j => pos (x i) * (M i j * neg (x j))) (fun _ => 0) (fun j _ => hpoint i j)
    simpa using hh
  have hh := sum_le (List.finRange k) (fun i => pos (x i) * ((List.finRange k).map (fun j => M i j * neg (x j))).sum) (fun _ => 0) (fun i _ => he i)
  simpa using hh

-- Discrete M-matrix sign theorem. No symmetry or inverse matrix is assumed.
-- Negative definiteness of the actual integral quadratic form suffices.
theorem matrix_sign {k : Nat} (M : Fin k → Fin k → Int) (x : Fin k → Int)
    (hoff : ∀ i j, i ≠ j → 0 ≤ M i j)
    (hdef : ∀ y, (∃ i, y i ≠ 0) → quad M y < 0)
    (hMx : ∀ i, 0 ≤ matVec M x i) : ∀ i, x i ≤ 0 := by
  intro i
  by_cases hi : x i ≤ 0
  · exact hi
  · let xp := fun j => pos (x j)
    let xm := fun j => neg (x j)
    have hxp : xp i ≠ 0 := by dsimp [xp,pos]; omega
    have h1 := hdef xp ⟨i,hxp⟩
    have h2 := cross_nonpos M x hoff
    have hsum : (fun j => xp j + xm j) = x := by funext j; exact pos_add_neg _
    have hvec : matVec M x = fun j => matVec M xp j + matVec M xm j := by
      funext j
      rw [← hsum]
      exact matVec_add M xp xm j
    have h3 : 0 ≤ dot xp (matVec M x) := by
      unfold dot
      have hh := sum_le (List.finRange k) (fun _ => 0) (fun j => xp j * matVec M x j) (fun j _ => Int.mul_nonneg (pos_nonneg _) (hMx j))
      simpa using hh
    rw [hvec,dot_add] at h3
    change quad M xp + dot xp (matVec M xm) ≥ 0 at h3
    change dot xp (matVec M xm) ≤ 0 at h2
    omega

-- Exact bounded fixed-part deduction: hCorr is the uniform negative
-- intersection inequality after subtracting the chosen correction e.
theorem bounded_fixed_part {k : Nat} (M : Fin k → Fin k → Int)
    (n g e : Fin k → Int)
    (hoff : ∀ i j, i ≠ j → 0 ≤ M i j)
    (hdef : ∀ y, (∃ i, y i ≠ 0) → quad M y < 0)
    (hCorr : ∀ i, 0 ≤ matVec M (fun j => n j-g j-e j) i) :
    ∀ i, n i-e i ≤ g i := by
  intro i
  have hh := matrix_sign M (fun j => n j-g j-e j) hoff hdef hCorr i
  omega

theorem truncated_fixed_part (n e g : Int) (hg : 0 ≤ g) (h : n-e ≤ g) : max (n-e) 0 ≤ g := by omega

theorem residual_correction (n e : Int) (hn : 0 ≤ n) (he : 0 ≤ e) :
    n-max (n-e) 0 = min n e ∧ 0 ≤ min n e ∧ min n e ≤ e := by omega

#print axioms matrix_sign
#print axioms bounded_fixed_part
#print axioms truncated_fixed_part
#print axioms residual_correction
end ShiftedZariski21
