import Std

namespace TreePathGapAgent2

def dimTerm (r : Int) : Int := if 0 < r then r - 1 else 0
def exteriorTerm (r : Int) : Int := if 0 < r then 1 else 0
def interiorTerm (r : Int) : Int := if r = 0 then 1 else 0

theorem exterior_interior_partition (rs : List Int)
    (hr : ∀ r ∈ rs, 0 ≤ r) :
    (rs.map exteriorTerm).sum + (rs.map interiorTerm).sum = (rs.length : Int) := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
      have hr0 : 0 ≤ r := hr r (by simp)
      have hrt : ∀ x ∈ rs, 0 ≤ x := by
        intro x hx
        exact hr x (by simp [hx])
      have loc : exteriorTerm r + interiorTerm r = 1 := by
        by_cases h : 0 < r
        · have hne : r ≠ 0 := by omega
          simp [exteriorTerm, interiorTerm, h, hne]
        · have hz : r = 0 := by omega
          simp [exteriorTerm, interiorTerm, hz]
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      have htail := ih hrt
      omega

theorem local_excess (r b : Int) (hr : 0 ≤ r) :
    (r + b - 2) - dimTerm r = b - exteriorTerm r - 2 * interiorTerm r := by
  by_cases h : 0 < r
  · have hne : r ≠ 0 := by omega
    simp [dimTerm, exteriorTerm, interiorTerm, h, hne]
    omega
  · have hz : r = 0 := by omega
    simp [dimTerm, exteriorTerm, interiorTerm, hz]

def sum3 : List Int → List Int → List Int → Int
  | b :: bs, e :: es, i :: is => (b - e - 2 * i) + sum3 bs es is
  | _, _, _ => 0

theorem sum3_eq (bs es ins : List Int)
    (hbe : bs.length = es.length) (hbi : bs.length = ins.length) :
    sum3 bs es ins = bs.sum - es.sum - 2 * ins.sum := by
  induction bs generalizing es ins with
  | nil =>
      cases es <;> cases ins <;> simp_all [sum3]
  | cons b bs ih =>
      cases es with
      | nil => simp at hbe
      | cons e es =>
        cases ins with
        | nil => simp at hbi
        | cons i ins =>
          simp only [List.length_cons] at hbe hbi
          simp [sum3, List.sum_cons, ih es ins (by omega) (by omega)]
          omega

theorem degree_sum_identity (bs es ins : List Int)
    (hbe : bs.length = es.length) (hbi : bs.length = ins.length)
    (hb : bs.sum = 2 * (bs.length : Int) - 2)
    (hpartition : es.sum + ins.sum = (bs.length : Int)) :
    sum3 bs es ins = es.sum - 2 := by
  rw [sum3_eq bs es ins hbe hbi]
  omega

def localSum : List Int → List Int → Int
  | r :: rs, b :: bs => ((r + b - 2) - dimTerm r) + localSum rs bs
  | _, _ => 0

theorem localSum_eq_sum3 (rs bs : List Int)
    (hlen : rs.length = bs.length)
    (hr : ∀ r ∈ rs, 0 ≤ r) :
    localSum rs bs = sum3 bs (rs.map exteriorTerm) (rs.map interiorTerm) := by
  induction rs generalizing bs with
  | nil =>
      cases bs <;> simp [localSum, sum3]
  | cons r rs ih =>
      cases bs with
      | nil => simp at hlen
      | cons b bs =>
          simp only [List.length_cons] at hlen
          have hr0 : 0 ≤ r := hr r (by simp)
          have hrt : ∀ x ∈ rs, 0 ≤ x := by
            intro x hx
            exact hr x (by simp [hx])
          have ih' := ih bs (by omega) hrt
          have loc := local_excess r b hr0
          simp [localSum, sum3, loc, ih']

theorem tree_gap_scalar (rs bs : List Int)
    (hlen : rs.length = bs.length)
    (hr : ∀ r ∈ rs, 0 ≤ r)
    (hb : bs.sum = 2 * (bs.length : Int) - 2) :
    sum3 bs (rs.map exteriorTerm) (rs.map interiorTerm) =
      (rs.map exteriorTerm).sum - 2 := by
  have hpart0 := exterior_interior_partition rs hr
  have hpart : (rs.map exteriorTerm).sum + (rs.map interiorTerm).sum = (bs.length : Int) := by
    simpa [hlen] using hpart0
  have hbe : bs.length = (rs.map exteriorTerm).length := by simp [hlen]
  have hbi : bs.length = (rs.map interiorTerm).length := by simp [hlen]
  exact degree_sum_identity bs (rs.map exteriorTerm) (rs.map interiorTerm)
    hbe hbi hb hpart

theorem tree_gap_local_sum (rs bs : List Int)
    (hlen : rs.length = bs.length)
    (hr : ∀ r ∈ rs, 0 ≤ r)
    (hb : bs.sum = 2 * (bs.length : Int) - 2) :
    localSum rs bs = (rs.map exteriorTerm).sum - 2 := by
  rw [localSum_eq_sum3 rs bs hlen hr]
  exact tree_gap_scalar rs bs hlen hr hb

#print axioms TreePathGapAgent2.exterior_interior_partition
#print axioms TreePathGapAgent2.local_excess
#print axioms TreePathGapAgent2.sum3_eq
#print axioms TreePathGapAgent2.degree_sum_identity
#print axioms TreePathGapAgent2.tree_gap_scalar
#print axioms TreePathGapAgent2.tree_gap_local_sum

end TreePathGapAgent2
