import Std

namespace GeneralBlock16

def Locates {V : Type} (arc : V -> V -> Bool) (S : List V) : Prop :=
  forall u v : V, u ≠ v -> u ∉ S -> v ∉ S ->
    exists w : V, w ∈ S /\ arc w u ≠ arc w v

def arc {n b : Nat} (dir : Fin n -> Fin n -> Bool)
    (bits : (Fin n × Fin b) -> Fin n -> Bool)
    (u v : Fin n × Fin b) : Bool :=
  if u.1 = v.1 then false else dir u.1 v.1 && bits u v.1

def edge {n b : Nat} (dir : Fin n -> Fin n -> Bool)
    (bits : (Fin n × Fin b) -> Fin n -> Bool)
    (u v : Fin n × Fin b) : Bool := arc dir bits u v || arc dir bits v u

theorem no_loop {n b : Nat} (dir : Fin n -> Fin n -> Bool)
    (bits : (Fin n × Fin b) -> Fin n -> Bool) (u : Fin n × Fin b) :
    arc dir bits u u = false := by simp [arc]

theorem asym {n b : Nat} (dir : Fin n -> Fin n -> Bool)
    (bits : (Fin n × Fin b) -> Fin n -> Bool)
    (hd : forall i j, i ≠ j -> dir i j = true -> dir j i = false)
    (u v : Fin n × Fin b) (h : arc dir bits u v = true) :
    arc dir bits v u = false := by
  by_cases he : u.1 = v.1
  · simp [arc, he.symm]
  · have hf : dir u.1 v.1 = true := by
      simp [arc, he] at h
      exact h.1
    simp [arc, Ne.symm he, hd _ _ he hf]

theorem twins {n b : Nat} (dir : Fin n -> Fin n -> Bool)
    (bits : (Fin n × Fin b) -> Fin n -> Bool)
    (i : Fin n) (x y : Fin b) (w : Fin n × Fin b) :
    arc dir bits w (i,x) = arc dir bits w (i,y) := by rfl

theorem edge_symm {n b : Nat} (dir : Fin n -> Fin n -> Bool)
    (bits : (Fin n × Fin b) -> Fin n -> Bool) (u v : Fin n × Fin b) :
    edge dir bits u v = edge dir bits v u := by simp [edge, Bool.or_comm]

theorem forward_edge {n b : Nat} (dir : Fin n -> Fin n -> Bool)
    (bits : (Fin n × Fin b) -> Fin n -> Bool) (u v : Fin n × Fin b)
    (hne : u.1 ≠ v.1) (hf : dir u.1 v.1 = true) (hr : dir v.1 u.1 = false) :
    edge dir bits u v = bits u v.1 := by
  simp [edge, arc, hne, Ne.symm hne, hf, hr]

theorem at_most_one_omitted {n b : Nat} (dir : Fin n -> Fin n -> Bool)
    (bits : (Fin n × Fin b) -> Fin n -> Bool) (S : List (Fin n × Fin b))
    (h : Locates (arc dir bits) S) (i : Fin n) (x y : Fin b)
    (hx : (i,x) ∉ S) (hy : (i,y) ∉ S) : x = y := by
  apply Classical.byContradiction; intro hne
  have hn : (i,x) ≠ (i,y) := by simpa using hne
  obtain ⟨w, _, hd⟩ := h (i,x) (i,y) hn hx hy
  exact hd (twins dir bits i x y w)

def selected {n b : Nat} (S : List (Fin n × Fin b)) (i : Fin n) : List (Fin b) :=
  (List.finRange b).filter (fun j => decide ((i,j) ∈ S))

theorem selected_mem {n b : Nat} (S : List (Fin n × Fin b)) (i : Fin n) (j : Fin b) :
    j ∈ selected S i ↔ (i,j) ∈ S := by
  simp [selected, List.mem_finRange]

theorem selected_lower {n b : Nat} (dir : Fin n -> Fin n -> Bool)
    (bits : (Fin n × Fin b) -> Fin n -> Bool) (S : List (Fin n × Fin b))
    (h : Locates (arc dir bits) S) (i : Fin n) : b-1 <= (selected S i).length := by
  by_cases he : ∃ j : Fin b, (i,j) ∉ S
  · obtain ⟨j,hj⟩ := he
    have hsub : List.finRange b ⊆ j :: selected S i := by
      intro k _
      by_cases hk : (i,k) ∈ S
      · exact List.mem_cons.mpr (Or.inr ((selected_mem S i k).mpr hk))
      · exact List.mem_cons.mpr (Or.inl (at_most_one_omitted dir bits S h i k j hk hj))
    have hb := (List.nodup_finRange b).length_le_of_subset hsub
    simp only [List.length_finRange, List.length_cons] at hb
    omega
  · have hsub : List.finRange b ⊆ selected S i := by
      intro k _
      apply (selected_mem S i k).mpr
      apply Classical.byContradiction; intro hk
      exact he ⟨k,hk⟩
    have hb := (List.nodup_finRange b).length_le_of_subset hsub
    simp only [List.length_finRange] at hb
    omega

def blockSelected {n b : Nat} (S : List (Fin n × Fin b)) (i : Fin n) : List (Fin n × Fin b) :=
  (selected S i).map (fun j => (i,j))

theorem blockSelected_mem {n b : Nat} (S : List (Fin n × Fin b)) (i : Fin n) (v : Fin n × Fin b)
    (h : v ∈ blockSelected S i) : v.1 = i /\ v ∈ S := by
  obtain ⟨j,hj,hv⟩ := List.mem_map.mp h
  subst v
  exact ⟨rfl,(selected_mem S i j).mp hj⟩

theorem blockSelected_nodup {n b : Nat} (S : List (Fin n × Fin b)) (i : Fin n) :
    (blockSelected S i).Nodup := by
  have h : (selected S i).Pairwise (fun a b => a ≠ b) :=
    ((List.nodup_iff_pairwise_ne.mp (List.nodup_finRange b))).filter _
  apply List.nodup_iff_pairwise_ne.mpr
  apply List.pairwise_map.mpr
  exact h.imp (fun hne he => hne (congrArg Prod.snd he))

theorem allSelected_nodup {n b : Nat} (S : List (Fin n × Fin b)) :
    ((List.finRange n).flatMap (blockSelected S)).Nodup := by
  apply List.nodup_iff_pairwise_ne.mpr
  apply List.pairwise_flatMap.mpr
  constructor
  · intro i _; exact List.nodup_iff_pairwise_ne.mp (blockSelected_nodup S i)
  · apply (List.nodup_iff_pairwise_ne.mp (List.nodup_finRange n)).imp
    intro i j hne x hx y hy he
    have hxi := (blockSelected_mem S i x hx).1
    have hyj := (blockSelected_mem S j y hy).1
    exact hne (hxi.symm.trans ((congrArg Prod.fst he).trans hyj))

theorem sum_lower {A : Type} (L : List A) (f : A -> Nat) (k : Nat)
    (h : ∀ a ∈ L, k <= f a) : L.length*k <= (L.map f).sum := by
  induction L with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    rw [Nat.add_mul, Nat.one_mul]
    omega

theorem linear_lower {n b : Nat} (dir : Fin n -> Fin n -> Bool)
    (bits : (Fin n × Fin b) -> Fin n -> Bool) (S : List (Fin n × Fin b))
    (h : Locates (arc dir bits) S) : n*(b-1) <= S.length := by
  let L := (List.finRange n).flatMap (blockSelected S)
  have hsub : L ⊆ S := by
    intro v hv
    obtain ⟨i,_,hi⟩ := List.mem_flatMap.mp hv
    exact (blockSelected_mem S i v hi).2
  have hup : L.length <= S.length := (allSelected_nodup S).length_le_of_subset hsub
  have hlo := sum_lower (List.finRange n) (fun i => (blockSelected S i).length) (b-1)
    (fun i _ => by simpa [blockSelected] using selected_lower dir bits S h i)
  simp only [List.length_finRange] at hlo
  have hlen : L.length = ((List.finRange n).map (fun i => (blockSelected S i).length)).sum :=
    List.length_flatMap
  omega

end GeneralBlock16

#print axioms GeneralBlock16.no_loop
#print axioms GeneralBlock16.asym
#print axioms GeneralBlock16.twins
#print axioms GeneralBlock16.edge_symm
#print axioms GeneralBlock16.forward_edge
#print axioms GeneralBlock16.at_most_one_omitted
#print axioms GeneralBlock16.selected_lower
#print axioms GeneralBlock16.allSelected_nodup
#print axioms GeneralBlock16.sum_lower
#print axioms GeneralBlock16.linear_lower
