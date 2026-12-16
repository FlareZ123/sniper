import Std

namespace Q16Affine40

theorem second_piece_large (a b e : Int)
    (ht : a+b=2184) (hi : 8*b ≤ 8*(2048-a)+e)
    (he : e ≤ b) : 1088 ≤ b := by omega

theorem overlap_small (q c e : Int)
    (hq : c ≤ q) (hc : 0 ≤ c)
    (hl : 8*(2184-2048+q-c) ≤ e)
    (hu : 2*e ≤ 2184-c) : q=c ∧ c≤8 := by omega

theorem intersection_impossible (q c e : Int)
    (hq : 128 ≤ q) (hqc : c ≤ q) (hc : 0 ≤ c)
    (hl : 8*(2184-2048+q-c) ≤ e)
    (hu : 2*e ≤ 2184-c) : False := by omega

theorem balanced_sides_large (a b : Int)
    (ht : a+b=2184) (h1 : a-b≤8) (h2 : b-a≤8) :
    1088≤a ∧ 1088≤b := by omega

theorem perfect_code_removed (a b s : Int)
    (ht : a+b=2184) (hs : s≤8) (hm : a-s≤b) :
    952≤2048-a := by omega

#print axioms second_piece_large
#print axioms overlap_small
#print axioms intersection_impossible
#print axioms balanced_sides_large
#print axioms perfect_code_removed
end Q16Affine40
