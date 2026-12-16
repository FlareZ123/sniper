import Std

set_option warningAsError true
set_option maxHeartbeats 0

namespace FirstReturn33

def Primitive (w : List Int) : Prop :=
  w ≠ [] ∧ w.sum = 0 ∧
  ∀ u v : List Int, u ≠ [] → v ≠ [] → w = u ++ v → u.sum ≠ 0

theorem primitive_prefix (u v t : List Int)
    (hu : Primitive u) (hv : Primitive v) (h : v = u ++ t) : u = v := by
  by_cases ht : t = []
  · subst t; simpa using h.symm
  · exact False.elim (hv.2.2 u t hu.1 ht h hu.2.1)

theorem loop_split (w : List Int) (hn : w ≠ []) (hs : w.sum = 0)
    (hp : ¬ Primitive w) :
    ∃ u v : List Int, u ≠ [] ∧ v ≠ [] ∧ w = u ++ v ∧ u.sum = 0 ∧ v.sum = 0 := by
  classical
  apply Classical.byContradiction
  intro h
  apply hp
  refine ⟨hn,hs,?_⟩
  intro u v hu hv he hz
  apply h
  have hsum : u.sum + v.sum = 0 := by rw [he, List.sum_append] at hs; exact hs
  exact ⟨u,v,hu,hv,he,hz,by omega⟩

theorem decompose (w : List Int) (hs : w.sum = 0) :
    ∃ parts : List (List Int), parts.flatten = w ∧ ∀ u ∈ parts, Primitive u := by
  classical
  by_cases hn : w = []
  · subst w; exact ⟨[],rfl,by simp⟩
  by_cases hp : Primitive w
  · exact ⟨[w],by simp,by simpa⟩
  obtain ⟨u,v,hu,hv,he,hzu,hzv⟩ := loop_split w hn hs hp
  have hlu : u.length < w.length := by
    rw [he,List.length_append]
    have : 0 < v.length := List.length_pos_iff.mpr hv
    omega
  have hlv : v.length < w.length := by
    rw [he,List.length_append]
    have : 0 < u.length := List.length_pos_iff.mpr hu
    omega
  obtain ⟨us,hus,hpu⟩ := decompose u hzu
  obtain ⟨vs,hvs,hpv⟩ := decompose v hzv
  refine ⟨us++vs,?_,?_⟩
  · simpa [List.flatten_append,hus,hvs] using he.symm
  · intro x hx
    rcases List.mem_append.mp hx with hx|hx
    · exact hpu x hx
    · exact hpv x hx
termination_by w.length

theorem unique_decomposition (xs ys : List (List Int))
    (hx : ∀ u ∈ xs, Primitive u) (hy : ∀ u ∈ ys, Primitive u)
    (h : xs.flatten = ys.flatten) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons y ys =>
      have hz : (y::ys).flatten = [] := h.symm
      exact False.elim ((hy y (by simp)).1 ((List.flatten_eq_nil_iff.mp hz) y (by simp)))
  | cons x xs ih =>
    cases ys with
    | nil =>
      have hz : (x::xs).flatten = [] := h
      exact False.elim ((hx x (by simp)).1 ((List.flatten_eq_nil_iff.mp hz) x (by simp)))
    | cons y ys =>
      simp only [List.flatten_cons] at h
      have hxy : x = y := by
        rcases List.append_eq_append_iff.mp h with ⟨t,ht,_⟩|⟨t,ht,_⟩
        · exact primitive_prefix x y t (hx x (by simp)) (hy y (by simp)) ht
        · exact (primitive_prefix y x t (hy y (by simp)) (hx x (by simp)) ht).symm
      subst y
      have htail : xs.flatten = ys.flatten := (List.append_inj h rfl).2
      have ht := ih ys (fun u hu => hx u (by simp [hu])) (fun u hu => hy u (by simp [hu])) htail
      simp [ht]

theorem rotation_charge (increments : List Nat) (s : Nat)
    (h : ∀ x ∈ increments, x ≤ s) :
    increments.sum ≤ s * (increments.filter (· > 0)).length := by
  induction increments with
  | nil => simp
  | cons x xs ih =>
    have hxs : ∀ y ∈ xs, y ≤ s := fun y hy => h y (by simp [hy])
    have hx : x ≤ s := h x (by simp)
    specialize ih hxs
    by_cases hz : x = 0
    · subst x; simpa using ih
    · have hp : x > 0 := by omega
      change x + xs.sum ≤ s * (List.filter (fun x => decide (x > 0)) (x::xs)).length
      rw [List.filter_cons_of_pos (by simpa using hp)]
      simp only [List.length_cons,Nat.mul_succ]
      omega

theorem count_weight_bound (r s A B g : Nat)
    (hg : s*A-r*B ≤ s*g) :
    s*A-r*B ≤ (r+s)*g := by
  have hle : s*g ≤ (r+s)*g := Nat.mul_le_mul_right g (by omega)
  omega

theorem pow_stock (j : Nat) : ((List.range (j+1)).map (fun i => 2^i)).sum = 2^(j+1)-1 := by
  induction j with
  | zero => decide
  | succ j ih =>
    rw [show j+1+1 = (j+1)+1 by omega,List.range_succ,List.map_append,List.sum_append]
    simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,Nat.add_zero,ih]
    rw [Nat.pow_succ]
    have hp : 0 < 2^(j+1) := Nat.pow_pos (by decide)
    omega

#print axioms primitive_prefix
#print axioms loop_split
#print axioms decompose
#print axioms unique_decomposition
#print axioms rotation_charge
#print axioms count_weight_bound
#print axioms pow_stock
end FirstReturn33
