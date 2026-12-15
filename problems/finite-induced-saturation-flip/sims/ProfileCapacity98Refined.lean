import Std

namespace ProfileCapacity98Refined

theorem triangle_free_excludes_common_neighbor {V : Type}
    (adj : V → V → Prop)
    (triangleFree : ∀ a b c, adj a b → adj b c → adj c a → False)
    {x y p : V}
    (hxy : adj x y) (hyp : adj y p) (hpx : adj p x) : False := by
  exact triangleFree x y p hxy hyp hpx

theorem plus_layer_one_capacity {q d : Nat}
    (hq : 5 ≤ q) (hd : d ≤ q - 3) :
    (if d = q - 3 then q - d else if d = q - 2 then d else 0) ≤ 3 := by
  by_cases h : d = q - 3
  · simp [h]
    omega
  · have h' : d ≠ q - 2 := by omega
    simp [h, h']

theorem profile_count_from_three_occurrences {appearances profiles : Nat}
    (h : appearances ≤ 3 * profiles) :
    (appearances + 2) / 3 ≤ profiles := by
  omega

end ProfileCapacity98Refined
