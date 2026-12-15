import Defense120
namespace Defense120

set_option linter.unusedSimpArgs false

def plane (u v : Point) : List Point := [0,u,v,u ^^^ v]
def span3 (u v w : Point) : List Point := plane u v ++ (plane u v).map (fun x => x ^^^ w)
def cube (o u v w : Point) : List Point := (span3 u v w).map (fun x => x ^^^ o)

theorem shift_inj (o x y : Point) (h : x ^^^ o = y ^^^ o) : x = y :=
  (BitVec.xor_left_inj o).mp h

theorem shift_affine (o x y z : Point) : (x ^^^ y ^^^ z) ^^^ o =
    (x ^^^ o) ^^^ (y ^^^ o) ^^^ (z ^^^ o) := by
  calc
    _ = o ^^^ (x ^^^ y ^^^ z) := by ac_rfl
    _ = (o ^^^ x) ^^^ (o ^^^ y) ^^^ (o ^^^ z) := xor_triple _ _ _ _
    _ = _ := by ac_rfl

theorem xor_cancel (x y : Point) : x ^^^ y ^^^ y = x := by
  rw [BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero]

theorem xor_left_comm (x y z : Point) : x ^^^ (y ^^^ z) = y ^^^ (x ^^^ z) := by ac_rfl

theorem plane_xor_closed (u v x y : Point) (hx : x ∈ plane u v) (hy : y ∈ plane u v) :
    x ^^^ y ∈ plane u v := by
  simp [plane] at hx hy ⊢
  rcases hx with rfl | rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl | rfl <;>
    simp [BitVec.xor_self, BitVec.xor_assoc, BitVec.xor_comm, xor_left_comm]

theorem plane_nodup (u v : Point) (hu : u ≠ 0) (hv : v ≠ 0) (huv : u ≠ v) :
    (plane u v).Nodup := by
  have hsum : u ^^^ v ≠ 0 := fun h => huv (BitVec.xor_eq_zero_iff.mp h)
  have hus : u ^^^ v ≠ u := by
    intro h
    have he : u ^^^ v = u ^^^ 0 := by simpa using h
    exact hv ((BitVec.xor_right_inj u).mp he)
  have hvs : u ^^^ v ≠ v := by
    intro h
    have he : u ^^^ v = 0 ^^^ v := by simpa using h
    exact hu ((BitVec.xor_left_inj v).mp he)
  simp only [plane, List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or, List.nodup_nil, and_true]
  exact ⟨⟨Ne.symm hu, Ne.symm hv, Ne.symm hsum⟩,⟨⟨huv,Ne.symm hus⟩,⟨Ne.symm hvs,not_false⟩⟩⟩

theorem span3_nodup (u v w : Point) (hp : (plane u v).Nodup) (hw : w ∉ plane u v) :
    (span3 u v w).Nodup := by
  unfold span3
  refine List.nodup_append.mpr ⟨hp,nodup_map_inj _ (shift_inj w) _ hp,?_⟩
  intro x hx y hy he
  obtain ⟨z,hz,he'⟩ := List.mem_map.mp hy
  have hw' : x ^^^ z = w := by
    rw [he, ← he']
    calc
      (z ^^^ w) ^^^ z = (z ^^^ z) ^^^ w := by ac_rfl
      _ = w := by simp
  exact hw (hw' ▸ plane_xor_closed u v x z hx hz)

theorem exists_outside (f l : List Point) (hf : f.Nodup) (hlen : l.length < f.length) :
    ∃ x ∈ f, x ∉ l := by
  classical
  apply Classical.byContradiction
  intro h
  have hs : f ⊆ l := by
    intro x hx
    apply Classical.byContradiction
    intro hn
    exact h ⟨x,hx,hn⟩
  have hh := hf.length_le_of_subset hs
  omega

theorem perm_of_subset_eq_length (f l : List Point) (hf : f.Nodup) (hl : l.Nodup)
    (hs : l ⊆ f) (hlen : l.length = f.length) : l.Perm f := by
  apply (List.perm_ext_iff_of_nodup hl hf).mpr
  intro x
  refine ⟨fun hx => hs hx,?_⟩
  intro hx
  classical
  apply Classical.byContradiction
  intro hn
  have hh : (x :: l).Nodup := List.nodup_cons.mpr ⟨hn,hl⟩
  have hsub : x :: l ⊆ f := by
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact hx
    · exact hs hy
  have hbad := hh.length_le_of_subset hsub
  simp at hbad
  omega

theorem span3_of_flat_zero (f : List Point) (hf : Flat f) (h0 : 0 ∈ f) :
    ∃ u v w, (span3 u v w).Perm f := by
  have closed : ∀ x ∈ f, ∀ y ∈ f, x ^^^ y ∈ f := by
    intro x hx y hy
    simpa using hf.2.2 x hx y hy 0 h0
  obtain ⟨u,hu,hu'⟩ := exists_outside f [0] hf.2.1 (by simp [hf.1])
  have hun : u ≠ 0 := by simpa using hu'
  obtain ⟨v,hv,hv'⟩ := exists_outside f [0,u] hf.2.1 (by simp [hf.1])
  have hvs : v ≠ 0 ∧ v ≠ u := by simpa using hv'
  have hplane : plane u v ⊆ f := by
    intro x hx
    simp [plane] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · exact h0
    · exact hu
    · exact hv
    · exact closed u hu v hv
  obtain ⟨w,hw,hw'⟩ := exists_outside f (plane u v) hf.2.1 (by simp [plane,hf.1])
  have hnodup := span3_nodup u v w (plane_nodup u v hun hvs.1 (Ne.symm hvs.2)) hw'
  refine ⟨u,v,w,perm_of_subset_eq_length f (span3 u v w) hf.2.1 hnodup ?_ (by simp [span3,plane,hf.1])⟩
  intro x hx
  rcases List.mem_append.mp hx with hx | hx
  · exact hplane hx
  · obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    exact closed y (hplane hy) w hw

theorem flat_has_cube (f : List Point) (hf : Flat f) :
    ∃ o u v w, (cube o u v w).Perm f := by
  obtain ⟨o,ho⟩ := List.exists_mem_of_ne_nil f (by intro h; rw [h] at hf; simp [Flat] at hf)
  let shift : Point → Point := fun x => x ^^^ o
  have hg : Flat (f.map shift) := flat_map shift (shift_inj o) (shift_affine o) hf
  have hzero : (0 : Point) ∈ f.map shift := List.mem_map.mpr ⟨o,ho,by simp [shift]⟩
  obtain ⟨u,v,w,h⟩ := span3_of_flat_zero (f.map shift) hg hzero
  have hm := h.map shift
  have hi : (f.map shift).map shift = f := by
    rw [List.map_map]
    calc
      _ = f.map id := List.map_congr_left (by intro x _; simp [Function.comp_def,shift,xor_cancel])
      _ = _ := List.map_id _
  rw [hi] at hm
  exact ⟨o,u,v,w,hm⟩

#print axioms plane_xor_closed
#print axioms span3_nodup
#print axioms flat_has_cube
end Defense120
