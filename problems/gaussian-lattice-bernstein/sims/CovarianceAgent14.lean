import Std

namespace CovarianceAgent14
structure Sample where
  w : Int
  x : Int
  y : Int

def W : List Sample → Int
  | [] => 0
  | a::l => a.w + W l

def X : List Sample → Int
  | [] => 0
  | a::l => a.w*a.x + X l

def Y : List Sample → Int
  | [] => 0
  | a::l => a.w*a.y + Y l

def XY : List Sample → Int
  | [] => 0
  | a::l => a.w*a.x*a.y + XY l

def row (a : Sample) : List Sample → Int
  | [] => 0
  | b::l => a.w*b.w*(a.x-b.x)*(a.y-b.y) + row a l

def pairs : List Sample → Int
  | [] => 0
  | a::l => row a l + pairs l

theorem row_identity (a : Sample) (l : List Sample) :
    row a l = a.w*(a.x*a.y*W l-a.x*Y l-a.y*X l+XY l) := by
  induction l with
  | nil => simp [row,W,X,Y,XY]
  | cons b l ih =>
    simp only [row,W,X,Y,XY,ih]
    grind

theorem covariance_identity (l : List Sample) :
    W l * XY l - X l * Y l = pairs l := by
  induction l with
  | nil => simp [W,X,Y,XY,pairs]
  | cons a l ih =>
    simp only [W,X,Y,XY,pairs,row_identity]
    grind

theorem row_nonpos (a : Sample) (l : List Sample) (ha : 0 ≤ a.w)
    (hw : ∀ b ∈ l, 0 ≤ b.w)
    (ho : ∀ b ∈ l, (a.x-b.x)*(a.y-b.y) ≤ 0) : row a l ≤ 0 := by
  induction l with
  | nil => simp [row]
  | cons b l ih =>
    have hb := hw b (by simp)
    have hab := ho b (by simp)
    have hmul := Int.mul_nonpos_of_nonneg_of_nonpos (Int.mul_nonneg ha hb) hab
    have htail := ih (fun c hc => hw c (by simp [hc])) (fun c hc => ho c (by simp [hc]))
    simp only [row]
    rw [Int.mul_assoc (a.w*b.w)]
    omega

theorem covariance_nonpos (l : List Sample)
    (hw : ∀ a ∈ l, 0 ≤ a.w)
    (ho : ∀ a ∈ l, ∀ b ∈ l, (a.x-b.x)*(a.y-b.y) ≤ 0) :
    W l*XY l-X l*Y l ≤ 0 := by
  rw [covariance_identity]
  induction l with
  | nil => simp [pairs]
  | cons a l ih =>
    have ha := hw a (by simp)
    have hrow := row_nonpos a l ha (fun b hb => hw b (by simp [hb])) (fun b hb => ho a (by simp) b (by simp [hb]))
    have htail := ih (fun b hb => hw b (by simp [hb])) (fun b hb c hc => ho b (by simp [hb]) c (by simp [hc]))
    simp only [pairs]
    omega

#print axioms row_identity
#print axioms covariance_identity
#print axioms row_nonpos
#print axioms covariance_nonpos
end CovarianceAgent14
