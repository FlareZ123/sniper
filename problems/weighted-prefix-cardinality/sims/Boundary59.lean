import Std
namespace Boundary59
def mass (xs : List (Nat × Nat)) : Nat := (xs.map (fun x => x.1 + x.2)).sum
theorem pair_le_mass (xs : List (Nat × Nat)) (x : Nat × Nat)
    (hx : x ∈ xs) : x.1 + x.2 ≤ mass xs := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.mem_cons] at hx
    simp only [mass, List.map_cons, List.sum_cons]
    rcases hx with rfl | hy
    · omega
    · have h := ih hy
      unfold mass at h
      omega
theorem all_below (xs : List (Nat × Nat)) (h : Nat)
    (hm : mass xs < h) : ∀ x ∈ xs, x.1 + x.2 < h := by
  intro x hx
  have := pair_le_mass xs x hx
  omega
theorem mass_zero (xs : List (Nat × Nat)) (hm : mass xs = 0) :
    ∀ x ∈ xs, x = (0,0) := by
  intro x hx
  have hb := pair_le_mass xs x hx
  cases x with
  | mk a b =>
    simp at hb ⊢
    omega
theorem mass_saturated (xs : List (Nat × Nat)) (x : Nat × Nat)
    (hx : x ∈ xs) (hm : mass xs = x.1 + x.2) :
    ∃ ys zs, xs = ys ++ x :: zs ∧ mass ys = 0 ∧ mass zs = 0 := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hy
    · refine ⟨[],ys,by simp,by simp [mass],?_⟩
      simp only [mass, List.map_cons,List.sum_cons] at hm
      unfold mass
      omega
    · have h := pair_le_mass ys x hy
      have hy0 : y.1 + y.2 = 0 := by
        simp only [mass,List.map_cons,List.sum_cons] at hm
        unfold mass at h
        omega
      have hm' : mass ys = x.1 + x.2 := by
        simp only [mass,List.map_cons,List.sum_cons] at hm ⊢
        omega
      obtain ⟨u,v,he,hu,hv⟩ := ih hy hm'
      refine ⟨y::u,v,by simp [he],?_,hv⟩
      simp only [mass,List.map_cons,List.sum_cons] at hu ⊢
      omega
theorem unique_obstruction (xs : List (Nat × Nat)) (h l r : Nat)
    (hm : mass xs ≤ h) (hlr : l+r=h)
    (hu : ∀ x ∈ xs, h ≤ x.1+x.2 → x=(l,r))
    (hb : ∃ x ∈ xs, h ≤ x.1+x.2) :
    ∃ ys zs, xs = ys ++ (l,r) :: zs ∧
      (∀ y ∈ ys, y=(0,0)) ∧ (∀ z ∈ zs, z=(0,0)) := by
  obtain ⟨x,hx,hx'⟩ := hb
  have hle := pair_le_mass xs x hx
  have hmass : mass xs = x.1+x.2 := by omega
  obtain ⟨ys,zs,he,hy,hz⟩ := mass_saturated xs x hx hmass
  rw [hu x hx hx'] at he
  exact ⟨ys,zs,he,mass_zero ys hy,mass_zero zs hz⟩
#print axioms all_below
#print axioms mass_saturated
#print axioms unique_obstruction
end Boundary59
