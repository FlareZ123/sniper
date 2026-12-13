import Std

namespace PQThreeStem52

def Edge (a ea ha b hb : Nat) : Prop := a < b ∧ b ≤ ea ∧ ha < hb

theorem crossing_forces {a b c d ea eb ha hb hc hd : Nat}
    (ab : a < b) (bc : b < c) (cd : c < d)
    (ac : Edge a ea ha c hc) (bd : Edge b eb hb d hd) :
    Edge a ea ha b hb ∨ Edge b eb hb c hc := by
  unfold Edge at *
  omega

theorem covering_height {a ea ha v hv : Nat}
    (av : a < v) (reach : v ≤ ea) (nonedge : ¬ Edge a ea ha v hv) :
    hv ≤ ha := by
  unfold Edge at *
  omega

theorem nested_outer_pinned {x innerMin yp yq hx innerHigh theta : Nat}
    (left : x < innerMin) (span : innerMin ≤ max yp yq)
    (cover : innerHigh < hx) (high : theta < innerHigh) :
    (x ≤ yp ∧ theta < hx) ∨ (x ≤ yq ∧ theta < hx) := by
  omega

theorem third_color (a b c : Fin 3) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    a.val + b.val + c.val = 3 := by
  have h1 : a.val ≠ b.val := fun h => ab (Fin.ext h)
  have h2 : a.val ≠ c.val := fun h => ac (Fin.ext h)
  have h3 : b.val ≠ c.val := fun h => bc (Fin.ext h)
  omega

theorem future_stem_reaches {v s endpoint stemHeight lambda hv : Nat}
    (vs : v ≤ s) (se : s ≤ endpoint) (height : stemHeight ≤ lambda)
    (below : lambda < hv) : v ≤ endpoint ∧ stemHeight < hv := by omega

theorem suffix_witness {v endpoint y h theta hv : Nat}
    (maximum : endpoint = y) (reach : v ≤ y)
    (unread : h ≤ theta) (high : theta < hv) :
    v ≤ endpoint ∧ h < hv := by omega

theorem forgotten_stays {v yp yq yp' yq' : Nat}
    (forgotten : max yp yq < v) (p : yp' ≤ yp) (q : yq' ≤ yq) :
    max yp' yq' < v := by omega

theorem cross_height_only_forward {u v ev hu hv : Nat}
    (height : hu < hv) : ¬ Edge v ev hv u hu := by
  unfold Edge
  omega

theorem minimum_hit {u m endpoint v : Nat}
    (umin : u < m) (minv : m ≤ v) (hit : v ≤ endpoint) :
    u < m ∧ m ≤ endpoint := by omega

theorem common_cut_pair {u v eu hu hv cut : Nat}
    (uv : u < v) (vc : v ≤ cut) (reach : cut ≤ eu) :
    Edge u eu hu v hv ↔ hu < hv := by
  unfold Edge
  omega

#print axioms crossing_forces
#print axioms covering_height
#print axioms nested_outer_pinned
#print axioms third_color
#print axioms future_stem_reaches
#print axioms suffix_witness
#print axioms forgotten_stays
#print axioms cross_height_only_forward
#print axioms minimum_hit
#print axioms common_cut_pair
end PQThreeStem52
