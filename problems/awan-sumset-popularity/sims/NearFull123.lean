import Std

namespace NearFull123

def absI (x : Int) : Int := max x (-x)
def pos (x : Int) : Int := max x 0

theorem abs_pair_identity (a b : Int) :
    absI (a+b) + absI (a-b) = 2 * (absI a + absI b - min (absI a) (absI b)) := by
  unfold absI
  omega

theorem pos_join_identity (a b : Int) :
    max (max 0 a) (a+b) + max (max 0 b) (a+b) = pos a + pos b + pos (a+b) := by
  unfold pos
  omega

theorem same_sign_abs (a b : Int) (h : (0 ≤ a ∧ 0 ≤ b) ∨ (a ≤ 0 ∧ b ≤ 0)) :
    absI (a+b) = absI a + absI b ∧
    absI (a-b) = absI a + absI b - 2 * min (absI a) (absI b) := by
  unfold absI
  omega

theorem opposite_sign_abs (a b : Int) (h : (a ≤ 0 ∧ 0 ≤ b) ∨ (0 ≤ a ∧ b ≤ 0)) :
    absI (a-b) = absI a + absI b ∧
    absI (a+b) = absI a + absI b - 2 * min (absI a) (absI b) := by
  unfold absI
  omega

theorem pos_pair_identity (a b : Int) :
    pos (a+b) + pos (a-b) = 2*pos a + absI b - min (absI a) (absI b) := by
  unfold pos absI
  omega

theorem pos_double (a : Int) : pos (2*a) = 2*pos a := by
  unfold pos
  omega

theorem abs_pos_relation (a : Int) : absI a = 2*pos a - a := by
  unfold absI pos
  omega

def ws (l : List Int) : Int := (l.map pos).sum

def abss (l : List Int) : Int := (l.map absI).sum

def overlap (l : List (Int × Int)) : Int :=
  (l.map fun z => min (absI z.1) (absI z.2)).sum

theorem abs_weight_sum (l : List Int) : abss l = 2*ws l - l.sum := by
  induction l with
  | nil => simp [abss, ws]
  | cons a l ih =>
    simp only [abss, ws, List.map_cons, List.sum_cons] at ih ⊢
    have h := abs_pos_relation a
    omega

theorem paired_list_weight (l : List (Int × Int)) :
    ws (l.map fun z => z.1+z.2) + ws (l.map fun z => z.1-z.2) =
      2*ws (l.map Prod.fst) + abss (l.map Prod.snd) - overlap l := by
  induction l with
  | nil => simp [ws, abss, overlap]
  | cons z l ih =>
    simp only [ws, abss, overlap, List.map_cons, List.sum_cons] at ih ⊢
    have h := pos_pair_identity z.1 z.2
    omega

theorem zero_sum_weight_pair (l : List (Int × Int))
    (hz : (l.map Prod.snd).sum = 0) :
    ws (l.map fun z => z.1+z.2) + ws (l.map fun z => z.1-z.2) =
      2*ws (l.map Prod.fst) + 2*ws (l.map Prod.snd) - overlap l := by
  have h := paired_list_weight l
  have h2 := abs_weight_sum (l.map Prod.snd)
  omega

theorem four_class_overlap_bound (h A s t u v M : Int)
    (hs : s ≤ h) (ht : t ≤ h) (hu : h-A ≤ u) (hv : h-A ≤ v)
    (id : 2*(u+v) = 2*(s+t)-M) : M ≤ 4*A := by omega

theorem near_full_join_gap (h A j ideal err : Int)
    (hA : 100*A ≤ h) (hp : 0 < h) (_hAn : 0 ≤ A)
    (hi : 2*ideal ≥ 3*(h-5*A)) (he : err ≤ 8*A)
    (hj : ideal - err ≤ j) : h < j := by omega

theorem third_overlap_inactive (h A s t z m1 m2 : Int)
    (hA : 3*A < h) (hs : h-A ≤ s) (ht : h-A ≤ t) (hz : h-A ≤ z)
    (id : m1+m2=s+t+z) : h < m1 ∨ h < m2 := by omega

#print axioms abs_pair_identity
#print axioms pos_join_identity
#print axioms same_sign_abs
#print axioms opposite_sign_abs
#print axioms pos_pair_identity
#print axioms pos_double
#print axioms abs_pos_relation
#print axioms abs_weight_sum
#print axioms paired_list_weight
#print axioms zero_sum_weight_pair
#print axioms four_class_overlap_bound
#print axioms near_full_join_gap
#print axioms third_overlap_inactive
end NearFull123
