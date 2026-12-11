import Std

/-! Literal finite simple graph verification for Wang (2023), Q3.
The lobe coordinates are cyclic positions of the missing-edge cycle.
No external graph or arithmetic axioms are introduced. -/
namespace Wang28

-- A finite universe is a duplicate-free list containing every element.
structure Graph (V : Type) [DecidableEq V] where
  verts : List V
  allVerts : forall v, v ∈ verts
  vertsNodup : verts.Nodup
  nbr : V -> List V
  nbrNodup : forall v, (nbr v).Nodup
  loopless : forall v, v ∉ nbr v
  symmetric : forall v w, w ∈ nbr v -> v ∈ nbr w

def Graph.regular {V : Type} [DecidableEq V] (G : Graph V) (r : Nat) : Prop :=
  forall v, (G.nbr v).length = r

def Graph.perfectMatching {V : Type} [DecidableEq V] (G : Graph V) : Prop :=
  Exists fun mate : V -> V => forall v, mate v ∈ G.nbr v ∧ mate (mate v) = v

def Graph.factor {V : Type} [DecidableEq V] (G H : Graph V) : Prop :=
  forall v w, w ∈ H.nbr v -> w ∈ G.nbr v

-- Pairing parity on an arbitrary finite invariant set, without finset/mathlib.
theorem pairing_even {V : Type} [DecidableEq V] (p : V -> V)
    (inv : forall x, p (p x) = x) (noFix : forall x, p x ≠ x)
    (l : List V) (nd : l.Nodup) (closed : forall x, x ∈ l -> p x ∈ l) :
    l.length % 2 = 0 := by
  have aux : forall k (l : List V), l.length = k -> l.Nodup ->
      (forall x, x ∈ l -> p x ∈ l) -> l.length % 2 = 0 := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro l len nd cls
      cases l with
      | nil => simp
      | cons a t =>
        have ndt := (List.nodup_cons.mp nd).2
        have ha := (List.nodup_cons.mp nd).1
        have hpa : p a ∈ t := by
          have h := cls a (by simp)
          simpa [noFix a] using h
        let t' := t.erase (p a)
        have lt' : t'.length = t.length - 1 := List.length_erase_of_mem hpa
        have hlt : t'.length < k := by simp at len; omega
        have hnd : t'.Nodup := ndt.erase _
        have hcl : forall x, x ∈ t' -> p x ∈ t' := by
          intro x hx
          have hx' := (ndt.mem_erase_iff.mp hx)
          have hxa : x ≠ a := by intro h; subst x; exact ha hx'.2
          have hpxa : p x ≠ a := by
            intro h
            have := congrArg p h
            rw [inv x] at this
            exact hx'.1 this
          have hpxpa : p x ≠ p a := by
            intro h
            have := congrArg p h
            rw [inv x, inv a] at this
            exact hxa this
          apply ndt.mem_erase_iff.mpr
          refine ⟨hpxpa, ?_⟩
          have h := cls x (by simp [hx'.2])
          simpa [hpxa] using h
        have h := ih t'.length hlt t' rfl hnd hcl
        have hpos : 0 < t.length := List.length_pos_iff.mpr (by intro h; simp [h] at hpa)
        simp at len |-
        omega
  exact aux l.length l rfl nd closed

-- Removing a duplicate-free list from another duplicate-free list.
def eraseMany {V : Type} [DecidableEq V] (u : List V) : List V -> List V
  | [] => u
  | x :: xs => eraseMany (u.erase x) xs

theorem eraseMany_nodup {V : Type} [DecidableEq V] (u s : List V)
    (nd : u.Nodup) : (eraseMany u s).Nodup := by
  induction s generalizing u with
  | nil => exact nd
  | cons a s ih => exact ih _ (nd.erase a)

theorem mem_eraseMany {V : Type} [DecidableEq V] (u s : List V)
    (nd : u.Nodup) (x : V) : x ∈ eraseMany u s ↔ x ∈ u ∧ x ∉ s := by
  induction s generalizing u with
  | nil => simp [eraseMany]
  | cons a s ih =>
    rw [eraseMany, ih _ (nd.erase a), nd.mem_erase_iff]
    simp only [List.mem_cons, not_or]
    constructor
    . intro h; exact ⟨h.1.2,h.1.1,h.2⟩
    . intro h; exact ⟨⟨h.2.1,h.1⟩,h.2.2⟩

theorem length_eraseMany {V : Type} [DecidableEq V] (u s : List V)
    (nd : u.Nodup) (ns : s.Nodup) (hs : forall x, x ∈ s -> x ∈ u) :
    (eraseMany u s).length + s.length = u.length := by
  induction s generalizing u with
  | nil => simp [eraseMany]
  | cons a s ih =>
    have hma : a ∈ u := hs a (by simp)
    have hna := (List.nodup_cons.mp ns).1
    have hns := (List.nodup_cons.mp ns).2
    have hsub : forall x, x ∈ s -> x ∈ u.erase a := by
      intro x hx
      apply nd.mem_erase_iff.mpr
      exact ⟨(by intro e; subst x; exact hna hx), hs x (by simp [hx])⟩
    have h := ih (u.erase a) (nd.erase a) hns hsub
    have hlen := List.length_erase_of_mem hma
    have hpos : 0 < u.length := List.length_pos_iff.mpr (by intro h; simp [h] at hma)
    simp only [eraseMany, List.length_cons]
    omega

-- Elementary finite lists and injectivity facts used for all graph orders.
theorem nodup_map_inj {A B : Type} (f : A -> B) (hf : forall a b, f a = f b -> a=b)
    (l : List A) (nd : l.Nodup) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih (List.nodup_cons.mp nd).2⟩
    intro hm
    rcases List.mem_map.mp hm with ⟨b,hb,eq⟩
    have := hf b a eq
    subst b
    exact (List.nodup_cons.mp nd).1 hb

theorem nodup_append_disjoint {A : Type} (u v : List A) (nu : u.Nodup) (nv : v.Nodup)
    (disj : forall x, x ∈ u -> x ∉ v) : (u++v).Nodup := by
  induction u with
  | nil => exact nv
  | cons a u ih =>
    simp only [List.cons_append, List.nodup_cons]
    refine ⟨?_, ih (List.nodup_cons.mp nu).2 ?_⟩
    . intro hm
      rcases List.mem_append.mp hm with h | h
      . exact (List.nodup_cons.mp nu).1 h
      . exact disj a (by simp) h
    . intro x hx
      exact disj x (by simp [hx])

abbrev Local (q : Nat) := Fin (2*q+1)
abbrev Lobe := Fin 3
abbrev Vertex (q : Nat) := Option (Prod Lobe (Local q))

def next (q : Nat) (x : Local q) : Local q :=
  ⟨if x.val < 2*q then x.val+1 else 0, by split <;> omega⟩

def prev (q : Nat) (x : Local q) : Local q :=
  ⟨if x.val = 0 then 2*q else x.val-1, by split <;> omega⟩

theorem next_prev (q : Nat) (x : Local q) : next q (prev q x) = x := by
  apply Fin.ext
  have hx := x.isLt
  simp only [next,prev,Fin.val_mk]
  split <;> split <;> omega

theorem prev_next (q : Nat) (x : Local q) : prev q (next q x) = x := by
  apply Fin.ext
  have hx := x.isLt
  simp only [next,prev,Fin.val_mk]
  split <;> split <;> omega

theorem next_ne (q : Nat) (hq : 1 <= q) (x : Local q) : next q x ≠ x := by
  intro h
  have hx := x.isLt
  have he := congrArg Fin.val h
  simp only [next,Fin.val_mk] at he
  split at he <;> omega

theorem prev_ne (q : Nat) (hq : 1 <= q) (x : Local q) : prev q x ≠ x := by
  intro h
  have hn := next_ne q hq x
  have h' := congrArg (next q) h
  rw [next_prev] at h'
  exact hn h'.symm

theorem next_ne_prev (q : Nat) (hq : 1 <= q) (x : Local q) : next q x ≠ prev q x := by
  intro h
  have hx := x.isLt
  have he := congrArg Fin.val h
  simp only [next,prev,Fin.val_mk] at he
  split at he <;> split at he <;> omega

-- In lobe zero remove the missing-cycle edges (1,2),(3,4).
-- In the other lobes remove all pairs (1,2),...,(2q-1,2q).
def cut (q : Nat) (i : Lobe) : Nat := if i.val = 0 then 4 else 2*q

theorem cut_even (q : Nat) (i : Lobe) : cut q i % 2 = 0 := by
  unfold cut
  split <;> omega

theorem cut_le (q : Nat) (hq : 2 <= q) (i : Lobe) : cut q i <= 2*q := by
  unfold cut
  split <;> omega

def port (q : Nat) (i : Lobe) (x : Local q) : Prop := x.val = 0 ∨ cut q i < x.val

instance (q : Nat) (i : Lobe) (x : Local q) : Decidable (port q i x) := by unfold port; infer_instance

def removedNext (q : Nat) (i : Lobe) (x : Local q) : Prop :=
  x.val % 2 = 1 ∧ x.val < cut q i

instance (q : Nat) (i : Lobe) (x : Local q) : Decidable (removedNext q i x) := by unfold removedNext; infer_instance

-- The forbidden list consists of x and its still-missing cycle neighbors.
def forbidden (q : Nat) (i : Lobe) (x : Local q) : List (Local q) :=
  [x] ++ (if removedNext q i (prev q x) then [] else [prev q x]) ++
  (if removedNext q i x then [] else [next q x])

theorem mem_forbidden (q : Nat) (i : Lobe) (x y : Local q) :
    y ∈ forbidden q i x ↔ y=x ∨
      (y=prev q x ∧ ¬ removedNext q i (prev q x)) ∨
      (y=next q x ∧ ¬ removedNext q i x) := by
  unfold forbidden
  by_cases ha : removedNext q i (prev q x) <;>
    by_cases hb : removedNext q i x <;> simp [ha,hb]

-- Symmetric missing edges, including the loop exclusion.
theorem forbidden_symm (q : Nat) (i : Lobe) (x y : Local q) :
    y ∈ forbidden q i x -> x ∈ forbidden q i y := by
  rw [mem_forbidden,mem_forbidden]
  intro h
  rcases h with h | h | h
  . exact Or.inl h.symm
  . rcases h with ⟨rfl,hn⟩
    exact Or.inr (Or.inr ⟨(next_prev q x).symm,hn⟩)
  . rcases h with ⟨rfl,hn⟩
    apply Or.inr; apply Or.inl
    rw [prev_next]
    exact ⟨rfl,hn⟩

theorem forbidden_nodup (q : Nat) (hq : 1 <= q) (i : Lobe) (x : Local q) :
    (forbidden q i x).Nodup := by
  have h1 := next_ne q hq x
  have h2 := prev_ne q hq x
  have h3 := next_ne_prev q hq x
  unfold forbidden
  by_cases ha : removedNext q i (prev q x) <;>
    by_cases hb : removedNext q i x <;> simp [ha,hb,Ne.symm h1,Ne.symm h2,Ne.symm h3]

theorem removed_prev_iff (q : Nat) (hq : 2 <= q) (i : Lobe) (x : Local q) :
    removedNext q i (prev q x) ↔
      0 < x.val ∧ x.val <= cut q i ∧ x.val % 2 = 0 := by
  have hc := cut_le q hq i
  have he := cut_even q i
  have hx := x.isLt
  simp only [removedNext,prev,Fin.val_mk]
  split <;> omega

theorem forbidden_length (q : Nat) (hq : 2 <= q) (i : Lobe) (x : Local q) :
    (forbidden q i x).length = if port q i x then 3 else 2 := by
  have hc := cut_le q hq i
  have he := cut_even q i
  have hx := x.isLt
  unfold forbidden
  rw [List.length_append,List.length_append]
  by_cases ha : removedNext q i (prev q x) <;>
    by_cases hb : removedNext q i x <;>
    by_cases hp : port q i x <;> simp [ha,hb,hp] <;>
    rw [removed_prev_iff q hq] at ha <;>
    unfold removedNext at hb <;> unfold port at hp <;> omega

def insideNbr (q : Nat) (i : Lobe) (x : Local q) : List (Local q) :=
  eraseMany (List.finRange (2*q+1)) (forbidden q i x)

theorem mem_insideNbr (q : Nat) (i : Lobe) (x y : Local q) :
    y ∈ insideNbr q i x ↔ y ∉ forbidden q i x := by
  rw [insideNbr,mem_eraseMany _ _ (List.nodup_finRange _)]; simp

theorem insideNbr_nodup (q : Nat) (i : Lobe) (x : Local q) :
    (insideNbr q i x).Nodup := eraseMany_nodup _ _ (List.nodup_finRange _)

theorem insideNbr_length (q : Nat) (hq : 2 <= q) (i : Lobe) (x : Local q) :
    (insideNbr q i x).length + (if port q i x then 1 else 0) = 2*q-1 := by
  have h := length_eraseMany (List.finRange (2*q+1)) (forbidden q i x)
    (List.nodup_finRange _) (forbidden_nodup q (by omega) i x)
    (fun z _ => List.mem_finRange z)
  rw [List.length_finRange,forbidden_length q hq] at h
  change (insideNbr q i x).length + _ = _
  change (insideNbr q i x).length + (if port q i x then 3 else 2) = 2*q+1 at h
  by_cases hp : port q i x <;> simp [hp] at h |- <;> omega

def zeroLocal (q : Nat) : Local q := ⟨0, by omega⟩

def tailPort (q : Nat) (hq : 2 <= q) (x : Fin (2*q-4)) : Local q :=
  ⟨5+x.val, by have := x.isLt; omega⟩

def hubLobe (q : Nat) (i : Lobe) (x : Local q) : Vertex q := some (i,x)

def allLocal (q : Nat) (i : Lobe) : List (Vertex q) :=
  (List.finRange (2*q+1)).map (hubLobe q i)

theorem hubLobe_inj (q : Nat) (i : Lobe) (x y : Local q) :
    hubLobe q i x = hubLobe q i y -> x=y := by simp [hubLobe]

theorem mem_allLocal (q : Nat) (i : Lobe) (v : Vertex q) :
    v ∈ allLocal q i ↔ Exists fun x : Local q => v = hubLobe q i x := by
  simp [allLocal,List.mem_map,eq_comm]

theorem allLocal_nodup (q : Nat) (i : Lobe) : (allLocal q i).Nodup :=
  nodup_map_inj _ (hubLobe_inj q i) _ (List.nodup_finRange _)

theorem allLocal_disj (q : Nat) (i j : Lobe) (h : i ≠ j) (v : Vertex q)
    (hv : v ∈ allLocal q i) : v ∉ allLocal q j := by
  rw [mem_allLocal] at hv
  intro hw
  rw [mem_allLocal] at hw
  rcases hv with ⟨x,rfl⟩
  rcases hw with ⟨y,he⟩
  simp [hubLobe] at he
  exact h he.1

def vertices (q : Nat) : List (Vertex q) :=
  none :: (allLocal q 0 ++ allLocal q 1 ++ allLocal q 2)

theorem fin3_cases (i : Lobe) : i=0 ∨ i=1 ∨ i=2 := by
  have h := i.isLt
  by_cases h0 : i.val=0
  . exact Or.inl (Fin.ext h0)
  by_cases h1 : i.val=1
  . exact Or.inr (Or.inl (Fin.ext h1))
  exact Or.inr (Or.inr (Fin.ext (by omega)))

theorem all_vertices (q : Nat) (v : Vertex q) : v ∈ vertices q := by
  cases v with
  | none => simp [vertices]
  | some p =>
    rcases p with ⟨i,x⟩
    rcases fin3_cases i with h | h | h <;> subst i <;>
      simp [vertices,mem_allLocal,hubLobe]

theorem vertices_nodup (q : Nat) : (vertices q).Nodup := by
  unfold vertices
  rw [List.nodup_cons]
  refine ⟨?_, ?_⟩
  . simp [mem_allLocal,hubLobe]
  . apply nodup_append_disjoint
    . exact nodup_append_disjoint _ _ (allLocal_nodup q 0) (allLocal_nodup q 1) (allLocal_disj q 0 1 (by decide))
    . exact allLocal_nodup q 2
    . intro v hv
      rcases List.mem_append.mp hv with h | h
      . exact allLocal_disj q 0 2 (by decide) v h
      . exact allLocal_disj q 1 2 (by decide) v h

theorem vertex_count (q : Nat) : (vertices q).length = 3*(2*q+1)+1 := by
  simp [vertices,allLocal]; omega

def firstPorts (q : Nat) (hq : 2 <= q) : List (Local q) :=
  zeroLocal q :: (List.finRange (2*q-4)).map (tailPort q hq)

theorem firstPorts_mem (q : Nat) (hq : 2 <= q) (x : Local q) :
    x ∈ firstPorts q hq ↔ port q 0 x := by
  simp only [firstPorts,List.mem_cons,List.mem_map,List.mem_finRange,true_and,port,cut]
  change (x=zeroLocal q ∨ (Exists fun y : Fin (2*q-4) => tailPort q hq y=x)) ↔ x.val=0 ∨ 4<x.val
  constructor
  . intro h
    rcases h with h | ⟨y,h⟩
    . left; subst x; rfl
    . right; have he := congrArg Fin.val h; simp only [tailPort,Fin.val_mk] at he; omega
  . intro h
    rcases h with h | h
    . left; exact Fin.ext h
    . right
      have hx := x.isLt
      refine ⟨⟨x.val-5, by omega⟩, ?_⟩
      apply Fin.ext
      simp only [tailPort,Fin.val_mk]
      omega

theorem firstPorts_nodup (q : Nat) (hq : 2 <= q) : (firstPorts q hq).Nodup := by
  unfold firstPorts
  rw [List.nodup_cons]
  refine ⟨?_, ?_⟩
  . intro h
    rcases List.mem_map.mp h with ⟨x,hx,he⟩
    have he' := congrArg Fin.val he
    simp only [tailPort,zeroLocal,Fin.val_mk] at he'
    omega
  . apply nodup_map_inj
    . intro x y he
      have he' := congrArg Fin.val he
      simp only [tailPort,Fin.val_mk] at he'
      exact Fin.ext (by omega)
    . exact List.nodup_finRange _

theorem firstPorts_length (q : Nat) (hq : 2 <= q) : (firstPorts q hq).length = 2*q-3 := by
  simp [firstPorts]; omega

def hubNbr (q : Nat) (hq : 2 <= q) : List (Vertex q) :=
  (firstPorts q hq).map (hubLobe q 0) ++ [hubLobe q 1 (zeroLocal q), hubLobe q 2 (zeroLocal q)]

theorem mem_hubNbr (q : Nat) (hq : 2 <= q) (i : Lobe) (x : Local q) :
    hubLobe q i x ∈ hubNbr q hq ↔ port q i x := by
  rcases fin3_cases i with h | h | h <;> subst i
  . simp [hubNbr,hubLobe,List.mem_map,firstPorts_mem]
  . simp [hubNbr,hubLobe,port,cut]
    constructor
    . intro hx; subst x; left; rfl
    . intro hx
      rcases hx with hz | hb
      . exact hz
      . have := x.isLt; omega
  . simp [hubNbr,hubLobe,port,cut]
    constructor
    . intro hx; subst x; left; rfl
    . intro hx
      rcases hx with hz | hb
      . exact hz
      . have := x.isLt; omega

theorem hubNbr_nodup (q : Nat) (hq : 2 <= q) : (hubNbr q hq).Nodup := by
  unfold hubNbr
  apply nodup_append_disjoint
  . exact nodup_map_inj _ (hubLobe_inj q 0) _ (firstPorts_nodup q hq)
  . simp [hubLobe]
  . intro v hv
    rcases List.mem_map.mp hv with ⟨x,_,rfl⟩
    simp [hubLobe]

theorem hubNbr_length (q : Nat) (hq : 2 <= q) : (hubNbr q hq).length = 2*q-1 := by
  simp [hubNbr,firstPorts_length q hq]; omega

def nbr (q : Nat) (hq : 2 <= q) (v : Vertex q) : List (Vertex q) :=
  match v with
  | none => hubNbr q hq
  | some (i,x) => (insideNbr q i x).map (hubLobe q i) ++ if port q i x then [none] else []

theorem mem_nbr_hub (q : Nat) (hq : 2 <= q) (i : Lobe) (x : Local q) :
    hubLobe q i x ∈ nbr q hq none ↔ port q i x := mem_hubNbr q hq i x

theorem mem_nbr_to_hub (q : Nat) (hq : 2 <= q) (i : Lobe) (x : Local q) :
    none ∈ nbr q hq (hubLobe q i x) ↔ port q i x := by
  by_cases h : port q i x <;> simp [nbr,hubLobe,h]

theorem mem_nbr_inside (q : Nat) (hq : 2 <= q) (i j : Lobe) (x y : Local q) :
    hubLobe q j y ∈ nbr q hq (hubLobe q i x) ↔ i=j ∧ y ∈ insideNbr q i x := by
  by_cases h : port q i x <;> simp [nbr,hubLobe,h,List.mem_map,eq_comm, and_comm] <;>
    constructor <;> intro h
  all_goals first
    | rcases h with ⟨a,⟨rfl,he⟩,ha⟩; exact ⟨he,ha⟩
    | exact ⟨y,⟨rfl,h.1⟩,h.2⟩

theorem nbr_nodup (q : Nat) (hq : 2 <= q) (v : Vertex q) : (nbr q hq v).Nodup := by
  cases v with
  | none => exact hubNbr_nodup q hq
  | some v =>
    rcases v with ⟨i,x⟩
    change ((insideNbr q i x).map (hubLobe q i) ++ _).Nodup
    apply nodup_append_disjoint
    . exact nodup_map_inj _ (hubLobe_inj q i) _ (insideNbr_nodup q i x)
    . by_cases h : port q i x <;> simp [h]
    . intro y hy
      rcases List.mem_map.mp hy with ⟨z,_,rfl⟩
      by_cases h : port q i x <;> simp [hubLobe,h]

theorem nbr_loopless (q : Nat) (hq : 2 <= q) (v : Vertex q) : v ∉ nbr q hq v := by
  cases v with
  | none => simp [nbr,hubNbr,hubLobe]
  | some v =>
    rcases v with ⟨i,x⟩
    change hubLobe q i x ∉ nbr q hq (hubLobe q i x)
    rw [mem_nbr_inside,mem_insideNbr,mem_forbidden]
    simp

theorem nbr_symmetric (q : Nat) (hq : 2 <= q) (v w : Vertex q) :
    w ∈ nbr q hq v -> v ∈ nbr q hq w := by
  cases v <;> cases w
  . exact id
  . rename_i p; rcases p with ⟨i,x⟩
    change hubLobe q i x ∈ nbr q hq none -> none ∈ nbr q hq (hubLobe q i x)
    rw [mem_nbr_hub,mem_nbr_to_hub]; exact id
  . rename_i p; rcases p with ⟨i,x⟩
    change none ∈ nbr q hq (hubLobe q i x) -> hubLobe q i x ∈ nbr q hq none
    rw [mem_nbr_hub,mem_nbr_to_hub]; exact id
  . rename_i p p'; rcases p with ⟨i,x⟩; rcases p' with ⟨j,y⟩
    change hubLobe q j y ∈ nbr q hq (hubLobe q i x) -> hubLobe q i x ∈ nbr q hq (hubLobe q j y)
    rw [mem_nbr_inside,mem_nbr_inside]
    rintro ⟨rfl,hy⟩
    refine ⟨rfl,?_⟩
    rw [mem_insideNbr] at hy |-
    exact fun h => hy (forbidden_symm q i y x h)

theorem nbr_length (q : Nat) (hq : 2 <= q) (v : Vertex q) : (nbr q hq v).length = 2*q-1 := by
  cases v with
  | none => exact hubNbr_length q hq
  | some p =>
    rcases p with ⟨i,x⟩
    have h := insideNbr_length q hq i x
    by_cases hp : port q i x <;> simpa [nbr,hp] using h

def construction (q : Nat) (hq : 2 <= q) : Graph (Vertex q) :=
  { verts := vertices q, allVerts := all_vertices q, vertsNodup := vertices_nodup q,
    nbr := nbr q hq, nbrNodup := nbr_nodup q hq,
    loopless := nbr_loopless q hq, symmetric := nbr_symmetric q hq }

theorem construction_regular (q : Nat) (hq : 2 <= q) : (construction q hq).regular (2*q-1) := nbr_length q hq

theorem construction_noPerfectMatching (q : Nat) (hq : 2 <= q) :
    Not (construction q hq).perfectMatching := by
  intro h
  rcases h with ⟨mate,hm⟩
  have inv : forall v, mate (mate v) = v := fun v => (hm v).2
  have noFix : forall v, mate v ≠ v := by
    intro v hv
    have h := (hm v).1
    rw [hv] at h
    exact (construction q hq).loopless v h
  cases hh : mate none with
  | none => exact noFix none hh
  | some p =>
    rcases p with ⟨i,x⟩
    let j : Lobe := if i=0 then 1 else 0
    have hij : i ≠ j := by
      unfold j
      by_cases h : i=0 <;> simp [h]
    have closed : forall v, v ∈ allLocal q j -> mate v ∈ allLocal q j := by
      intro v hv
      rcases (mem_allLocal q j v).mp hv with ⟨y,rfl⟩
      have hn := (hm (hubLobe q j y)).1
      change mate (hubLobe q j y) ∈ nbr q hq (hubLobe q j y) at hn
      cases hm' : mate (hubLobe q j y) with
      | none =>
        have he := inv (hubLobe q j y)
        rw [hm',hh] at he
        simp [hubLobe] at he
        exact False.elim (hij he.1)
      | some z =>
        rcases z with ⟨k,t⟩
        rw [hm'] at hn
        change hubLobe q k t ∈ nbr q hq (hubLobe q j y) at hn
        have he := (mem_nbr_inside q hq j k y t).mp hn
        have hjk := he.1
        subst k
        exact (mem_allLocal q j _).mpr ⟨t,rfl⟩
    have ev := pairing_even mate inv noFix (allLocal q j) (allLocal_nodup q j) closed
    simp [allLocal] at ev

-- Cyclic step adjacency, for distinct steps at most q in a cycle of length 2q+1.
def shiftPlus (q s : Nat) (hs : s <= 2*q) (x : Local q) : Local q :=
  ⟨if x.val+s < 2*q+1 then x.val+s else x.val+s-(2*q+1), by have := x.isLt; split <;> omega⟩

def shiftMinus (q s : Nat) (hs : s <= 2*q) (x : Local q) : Local q :=
  ⟨if s <= x.val then x.val-s else x.val+(2*q+1)-s, by have := x.isLt; split <;> omega⟩

theorem shiftPlus_val (q s : Nat) (hs : s <= 2*q) (x : Local q) :
  (shiftPlus q s hs x).val = (if x.val+s < 2*q+1 then x.val+s else x.val+s-(2*q+1)) := rfl

theorem shiftMinus_val (q s : Nat) (hs : s <= 2*q) (x : Local q) :
  (shiftMinus q s hs x).val = (if s <= x.val then x.val-s else x.val+(2*q+1)-s) := rfl

def stepRel (q s : Nat) (x y : Local q) : Prop :=
  y.val=x.val+s ∨ x.val=y.val+s ∨ y.val+(2*q+1-s)=x.val ∨ x.val+(2*q+1-s)=y.val

theorem stepRel_symm (q s : Nat) (x y : Local q) : stepRel q s x y -> stepRel q s y x := by
  unfold stepRel; omega

theorem stepRel_ne (q s : Nat) (hs : 1 <= s) (h : s <= q) (x y : Local q) :
  stepRel q s x y -> x ≠ y := by
  intro hr he; subst y; unfold stepRel at hr; omega

theorem stepRel_disj (q s t : Nat) (hs : 1 <= s) (hst : s<t) (ht : t<=q)
    (x y : Local q) : stepRel q s x y -> ¬ stepRel q t x y := by
  unfold stepRel; omega

theorem stepRel_plus (q s : Nat) (hs : s<=2*q) (x : Local q) :
  stepRel q s x (shiftPlus q s hs x) := by
  unfold stepRel; rw [shiftPlus_val]; split <;> omega

theorem stepRel_minus (q s : Nat) (hs : s<=2*q) (x : Local q) :
  stepRel q s x (shiftMinus q s hs x) := by
  unfold stepRel; rw [shiftMinus_val]; split <;> omega

theorem stepRel_iff (q s : Nat) (hs : 1<=s) (h : s<=q) (x y : Local q) :
  stepRel q s x y ↔ y=shiftPlus q s (by omega) x ∨ y=shiftMinus q s (by omega) x := by
  constructor
  . intro hr
    unfold stepRel at hr
    have hx := x.isLt; have hy := y.isLt
    rcases hr with a|a|a|a
    . left; apply Fin.ext; rw [shiftPlus_val]; split <;> omega
    . right; apply Fin.ext; rw [shiftMinus_val]; split <;> omega
    . left; apply Fin.ext; rw [shiftPlus_val]; split <;> omega
    . right; apply Fin.ext; rw [shiftMinus_val]; split <;> omega
  . rintro (rfl|rfl)
    . exact stepRel_plus q s (by omega) x
    . exact stepRel_minus q s (by omega) x

theorem shift_distinct (q s : Nat) (hs : 1<=s) (h : s<=q) (x : Local q) :
  shiftPlus q s (by omega) x ≠ shiftMinus q s (by omega) x := by
  intro he
  have hv := congrArg Fin.val he
  rw [shiftPlus_val,shiftMinus_val] at hv
  split at hv <;> split at hv <;> omega

def cycleNbr (q s : Nat) (h : s<=q) (x : Local q) : List (Local q) :=
  [shiftPlus q s (by omega) x, shiftMinus q s (by omega) x]

theorem mem_cycleNbr (q s : Nat) (hs : 1<=s) (h : s<=q) (x y : Local q) :
  y ∈ cycleNbr q s h x ↔ stepRel q s x y := by
  rw [stepRel_iff q s hs h x y]; simp [cycleNbr]

theorem cycleNbr_nodup (q s : Nat) (hs : 1<=s) (h : s<=q) (x : Local q) :
  (cycleNbr q s h x).Nodup := by
  simp [cycleNbr,shift_distinct q s hs h x]

theorem step_one_next (q : Nat) (hq : 1<=q) (x : Local q) : next q x = shiftPlus q 1 (by omega) x := by
  apply Fin.ext; unfold next; rw [shiftPlus_val]; simp only; have hx := x.isLt; split <;> split <;> omega

theorem step_one_prev (q : Nat) (hq : 1<=q) (x : Local q) : prev q x = shiftMinus q 1 (by omega) x := by
  apply Fin.ext; unfold prev; rw [shiftMinus_val]; simp only; have hx := x.isLt; split <;> split <;> omega

theorem allowed_step (q s : Nat) (hs : 2<=s) (h : s<=q) (i : Lobe) (x y : Local q)
    (hr : stepRel q s x y) : y ∈ insideNbr q i x := by
  apply (mem_insideNbr q i x y).mpr
  intro hf
  rcases (mem_forbidden q i x y).mp hf with he|⟨he,_⟩|⟨he,_⟩
  . exact stepRel_ne q s (by omega) h x y hr he.symm
  . have hf' : stepRel q 1 x y := by rw [he,step_one_prev q (by omega)]; exact stepRel_minus q 1 (by omega) x
    exact stepRel_disj q 1 s (by omega) (by omega) h x y hf' hr
  . have hf' : stepRel q 1 x y := by rw [he,step_one_next q (by omega)]; exact stepRel_plus q 1 (by omega) x
    exact stepRel_disj q 1 s (by omega) (by omega) h x y hf' hr

-- A matching of all nonzero local vertices, with edge lengths q.
def opposite (q : Nat) (x : Local q) : Local q :=
  ⟨if x.val=0 then 0 else if x.val<=q then x.val+q else x.val-q, by have := x.isLt; split <;> (try split) <;> omega⟩

theorem opposite_val (q : Nat) (x : Local q) :
  (opposite q x).val = (if x.val=0 then 0 else if x.val<=q then x.val+q else x.val-q) := rfl

theorem opposite_nonzero (q : Nat) (x : Local q) (hx : x.val ≠ 0) :
  (opposite q x).val ≠ 0 := by
  rw [opposite_val,ite_eq_right hx]; split <;> omega

theorem opposite_inv (q : Nat) (x : Local q) : opposite q (opposite q x)=x := by
  apply Fin.ext; rw [opposite_val,opposite_val]; have hx := x.isLt
  by_cases h : x.val=0
  . simp [h]
  . rw [ite_eq_right h]; split <;> split <;> (try split) <;> omega

theorem opposite_step (q : Nat) (x : Local q) (hx : x.val ≠ 0) : stepRel q q x (opposite q x) := by
  unfold stepRel; rw [opposite_val,ite_eq_right hx]; split <;> omega

def cubicNbr (q : Nat) (hq : 3<=q) (v : Vertex q) : List (Vertex q) :=
  match v with
  | none => [hubLobe q 0 (zeroLocal q), hubLobe q 1 (zeroLocal q), hubLobe q 2 (zeroLocal q)]
  | some (i,x) => (cycleNbr q 2 (by omega) x).map (hubLobe q i) ++
    if x.val=0 then [none] else [hubLobe q i (opposite q x)]

theorem mem_cubic_hub (q : Nat) (hq : 3<=q) (i : Lobe) (x : Local q) :
  hubLobe q i x ∈ cubicNbr q hq none ↔ x.val=0 := by
  rcases fin3_cases i with h|h|h <;> subst i <;> simp [cubicNbr,hubLobe,zeroLocal]

theorem mem_cubic_to_hub (q : Nat) (hq : 3<=q) (i : Lobe) (x : Local q) :
  none ∈ cubicNbr q hq (hubLobe q i x) ↔ x.val=0 := by
  by_cases h : x.val=0 <;> simp [cubicNbr,hubLobe,h]

theorem mem_cubic_inside (q : Nat) (hq : 3<=q) (i j : Lobe) (x y : Local q) :
  hubLobe q j y ∈ cubicNbr q hq (hubLobe q i x) ↔
  i=j ∧ (stepRel q 2 x y ∨ (x.val ≠ 0 ∧ y=opposite q x)) := by
  change hubLobe q j y ∈ ((cycleNbr q 2 (by omega) x).map (hubLobe q i) ++
    if x.val=0 then [none] else [hubLobe q i (opposite q x)]) ↔ _
  have hm : hubLobe q j y ∈ (cycleNbr q 2 (by omega) x).map (hubLobe q i) ↔ i=j ∧ stepRel q 2 x y := by
    rw [List.mem_map]; constructor
    . rintro ⟨z,hz,he⟩
      simp [hubLobe] at he
      rcases he with ⟨rfl,rfl⟩; exact ⟨rfl,(mem_cycleNbr q 2 (by omega) (by omega) x _).mp hz⟩
    . rintro ⟨rfl,hr⟩; exact ⟨y,(mem_cycleNbr q 2 (by omega) (by omega) x y).mpr hr,rfl⟩
  rw [List.mem_append,hm]
  by_cases h : x.val=0 <;> simp [h,hubLobe,eq_comm]
  constructor
  . rintro (⟨he,hp⟩|⟨he,hp⟩)
    . exact ⟨he,Or.inl hp⟩
    . exact ⟨he,Or.inr hp⟩
  . rintro ⟨he,hp|hp⟩
    . exact Or.inl ⟨he,hp⟩
    . exact Or.inr ⟨he,hp⟩

theorem cubicNbr_nodup (q : Nat) (hq : 3<=q) (v : Vertex q) : (cubicNbr q hq v).Nodup := by
  cases v with
  | none => simp [cubicNbr,hubLobe]
  | some p =>
    rcases p with ⟨i,x⟩
    change ((cycleNbr q 2 (by omega) x).map (hubLobe q i) ++ if x.val=0 then [none] else [hubLobe q i (opposite q x)]).Nodup
    apply nodup_append_disjoint
    . exact nodup_map_inj _ (hubLobe_inj q i) _ (cycleNbr_nodup q 2 (by omega) (by omega) x)
    . split <;> simp
    . intro v hv
      rcases List.mem_map.mp hv with ⟨y,hy,rfl⟩
      by_cases hx : x.val=0
      . simp [hx,hubLobe]
      . simp only [hx,ite_false,List.mem_singleton]
        intro he
        have he' := hubLobe_inj q i y (opposite q x) he
        subst y
        exact stepRel_disj q 2 q (by omega) (by omega) (by omega) x (opposite q x)
          ((mem_cycleNbr q 2 (by omega) (by omega) x _).mp hy) (opposite_step q x hx)

theorem cubicNbr_length (q : Nat) (hq : 3<=q) (v : Vertex q) : (cubicNbr q hq v).length=3 := by
  cases v with
  | none => rfl
  | some p => rcases p with ⟨i,x⟩; by_cases h : x.val=0 <;> simp [cubicNbr,cycleNbr,h]

theorem cubicNbr_symmetric (q : Nat) (hq : 3<=q) (v w : Vertex q) :
  w ∈ cubicNbr q hq v -> v ∈ cubicNbr q hq w := by
  cases v <;> cases w
  . exact id
  . rename_i p; rcases p with ⟨i,x⟩
    change hubLobe q i x ∈ cubicNbr q hq none -> none ∈ cubicNbr q hq (hubLobe q i x)
    rw [mem_cubic_hub,mem_cubic_to_hub]; exact id
  . rename_i p; rcases p with ⟨i,x⟩
    change none ∈ cubicNbr q hq (hubLobe q i x) -> hubLobe q i x ∈ cubicNbr q hq none
    rw [mem_cubic_to_hub,mem_cubic_hub]; exact id
  . rename_i p p'; rcases p with ⟨i,x⟩; rcases p' with ⟨j,y⟩
    change hubLobe q j y ∈ cubicNbr q hq (hubLobe q i x) -> hubLobe q i x ∈ cubicNbr q hq (hubLobe q j y)
    rw [mem_cubic_inside,mem_cubic_inside]
    rintro ⟨rfl,hr|⟨hx,rfl⟩⟩
    . exact ⟨rfl,Or.inl (stepRel_symm q 2 x y hr)⟩
    . exact ⟨rfl,Or.inr ⟨opposite_nonzero q x hx,(opposite_inv q x).symm⟩⟩

theorem cubicNbr_subset (q : Nat) (hq : 3<=q) (v w : Vertex q) :
  w ∈ cubicNbr q hq v -> w ∈ nbr q (by omega) v := by
  cases v <;> cases w
  . simp [cubicNbr,hubLobe]
  . rename_i p; rcases p with ⟨i,x⟩
    change hubLobe q i x ∈ cubicNbr q hq none -> hubLobe q i x ∈ nbr q (by omega) none
    rw [mem_cubic_hub,mem_nbr_hub,port]; exact Or.inl
  . rename_i p; rcases p with ⟨i,x⟩
    change none ∈ cubicNbr q hq (hubLobe q i x) -> none ∈ nbr q (by omega) (hubLobe q i x)
    rw [mem_cubic_to_hub,mem_nbr_to_hub,port]; exact Or.inl
  . rename_i p p'; rcases p with ⟨i,x⟩; rcases p' with ⟨j,y⟩
    change hubLobe q j y ∈ cubicNbr q hq (hubLobe q i x) -> hubLobe q j y ∈ nbr q (by omega) (hubLobe q i x)
    rw [mem_cubic_inside,mem_nbr_inside]
    rintro ⟨rfl,hr|⟨hx,rfl⟩⟩
    . exact ⟨rfl,allowed_step q 2 (by omega) (by omega) i x y hr⟩
    . exact ⟨rfl,allowed_step q q (by omega) (by omega) i x _ (opposite_step q x hx)⟩

def cubicFactor (q : Nat) (hq : 3<=q) : Graph (Vertex q) :=
  { verts := vertices q, allVerts := all_vertices q, vertsNodup := vertices_nodup q,
    nbr := cubicNbr q hq, nbrNodup := cubicNbr_nodup q hq,
    loopless := fun v h => nbr_loopless q (by omega) v (cubicNbr_subset q hq v v h),
    symmetric := cubicNbr_symmetric q hq }

theorem cubic_factor (q : Nat) (hq : 3<=q) :
  (construction q (by omega)).factor (cubicFactor q hq) ∧ (cubicFactor q hq).regular 3 :=
  ⟨cubicNbr_subset q hq,cubicNbr_length q hq⟩

-- A step-s two-factor on the lobes, before inserting the isolated hub.
def lobeCycleNbr (q s : Nat) (hs : s<=q) (v : Vertex q) : List (Vertex q) :=
  match v with
  | none => []
  | some (i,x) => (cycleNbr q s hs x).map (hubLobe q i)

theorem lobeCycle_mem (q s : Nat) (hs : 1<=s) (h : s<=q) (i j : Lobe) (x y : Local q) :
  hubLobe q j y ∈ lobeCycleNbr q s h (hubLobe q i x) ↔ i=j ∧ stepRel q s x y := by
  change hubLobe q j y ∈ (cycleNbr q s h x).map (hubLobe q i) ↔ _
  rw [List.mem_map]; constructor
  . rintro ⟨z,hz,he⟩
    simp [hubLobe] at he
    rcases he with ⟨rfl,rfl⟩; exact ⟨rfl,(mem_cycleNbr q s hs h x _).mp hz⟩
  . rintro ⟨rfl,hr⟩; exact ⟨y,(mem_cycleNbr q s hs h x y).mpr hr,rfl⟩

theorem lobeCycle_no_hub (q s : Nat) (h : s<=q) (v : Vertex q) : none ∉ lobeCycleNbr q s h v := by
  cases v with
  | none => simp [lobeCycleNbr]
  | some p => rcases p with ⟨i,x⟩; simp [lobeCycleNbr,hubLobe]

def lobeCycleGraph (q s : Nat) (hs : 1<=s) (h : s<=q) : Graph (Vertex q) :=
  { verts := vertices q, allVerts := all_vertices q, vertsNodup := vertices_nodup q,
    nbr := lobeCycleNbr q s h,
    nbrNodup := by
      intro v; cases v with
      | none => simp [lobeCycleNbr]
      | some p =>
        rcases p with ⟨i,x⟩
        exact nodup_map_inj _ (hubLobe_inj q i) _ (cycleNbr_nodup q s hs h x),
    loopless := by
      intro v; cases v with
      | none => simp [lobeCycleNbr]
      | some p =>
        rcases p with ⟨i,x⟩
        change hubLobe q i x ∉ lobeCycleNbr q s h (hubLobe q i x)
        rw [lobeCycle_mem q s hs h i i x x]
        intro hh; exact stepRel_ne q s hs h x x hh.2 rfl,
    symmetric := by
      intro v w; cases v <;> cases w
      . exact id
      . simp [lobeCycleNbr]
      . exact fun hh => False.elim (lobeCycle_no_hub q s h _ hh)
      . rename_i p p'; rcases p with ⟨i,x⟩; rcases p' with ⟨j,y⟩
        change hubLobe q j y ∈ lobeCycleNbr q s h (hubLobe q i x) ->
          hubLobe q i x ∈ lobeCycleNbr q s h (hubLobe q j y)
        rw [lobeCycle_mem q s hs h,lobeCycle_mem q s hs h]
        rintro ⟨rfl,hr⟩; exact ⟨rfl,stepRel_symm q s x y hr⟩ }

theorem lobeCycle_degree (q s : Nat) (hs : 1<=s) (h : s<=q) (v : Vertex q) (hv : v ≠ none) :
  ((lobeCycleGraph q s hs h).nbr v).length=2 := by
  cases v with
  | none => exact False.elim (hv rfl)
  | some p => rcases p with ⟨i,x⟩; simp [lobeCycleGraph,lobeCycleNbr,cycleNbr]

theorem lobeCycle_factor (q s : Nat) (hs : 2<=s) (h : s<=q) :
  (construction q (by omega)).factor (lobeCycleGraph q s (by omega) h) := by
  intro v w; cases v <;> cases w
  . simp [lobeCycleGraph,lobeCycleNbr]
  . simp [lobeCycleGraph,lobeCycleNbr]
  . rename_i p; intro hh; exact False.elim (lobeCycle_no_hub q s h (some p) hh)
  . rename_i p p'; rcases p with ⟨i,x⟩; rcases p' with ⟨j,y⟩
    change hubLobe q j y ∈ lobeCycleNbr q s h (hubLobe q i x) ->
      hubLobe q j y ∈ nbr q (by omega) (hubLobe q i x)
    rw [lobeCycle_mem q s (by omega) h,mem_nbr_inside]
    rintro ⟨rfl,hr⟩; exact ⟨rfl,allowed_step q s hs h i x y hr⟩

-- Insert an isolated vertex into a cycle edge, without changing other degrees.
def spliceNbr {V : Type} [DecidableEq V] (B : Graph V) (w a b : V) (v : V) : List V :=
  if v=w then [a,b] else if v=a then (B.nbr a).erase b ++ [w]
  else if v=b then (B.nbr b).erase a ++ [w] else B.nbr v

def addedEdge {V : Type} (w a b v u : V) : Prop :=
  (v=w ∧ (u=a ∨ u=b)) ∨ (u=w ∧ (v=a ∨ v=b))

def removedEdge {V : Type} (a b v u : V) : Prop :=
  (v=a ∧ u=b) ∨ (v=b ∧ u=a)

theorem splice_mem {V : Type} [DecidableEq V] (B : Graph V) (w a b : V)
    (hwa : w ≠ a) (hwb : w ≠ b) (hab : a ≠ b) (hw : B.nbr w = []) (v u : V) :
  u ∈ spliceNbr B w a b v ↔ addedEdge w a b v u ∨ (u ∈ B.nbr v ∧ ¬ removedEdge a b v u) := by
  have haw := Ne.symm hwa; have hbw := Ne.symm hwb; have hba := Ne.symm hab
  by_cases hvw : v=w
  . subst v; simp [spliceNbr,addedEdge,removedEdge,hwa,hwb,hw]
  . by_cases hva : v=a
    . subst v
      rw [spliceNbr,ite_eq_right haw,ite_eq_left rfl,List.mem_append,(B.nbrNodup a).mem_erase_iff]
      by_cases huw : u=w
      . subst u; simp [addedEdge,removedEdge,haw,hwa,hwb,hab]
      . by_cases hub : u=b
        . subst u; simp [addedEdge,removedEdge,haw,hbw,hab]
        . simp [addedEdge,removedEdge,haw,hab,huw,hub]
    . by_cases hvb : v=b
      . subst v
        rw [spliceNbr,ite_eq_right hbw,ite_eq_right hba,ite_eq_left rfl,List.mem_append,(B.nbrNodup b).mem_erase_iff]
        by_cases huw : u=w
        . subst u; simp [addedEdge,removedEdge,hbw,hwa,hwb,hba]
        . by_cases hua : u=a
          . subst u; simp [addedEdge,removedEdge,hbw,haw,hba]
          . simp [addedEdge,removedEdge,hbw,hba,huw,hua]
      . simp [spliceNbr,addedEdge,removedEdge,hvw,hva,hvb]

theorem splice_nodup {V : Type} [DecidableEq V] (B : Graph V) (w a b : V)
    (_hwa : w ≠ a) (_hwb : w ≠ b) (hab : a ≠ b) (hw : B.nbr w = []) (v : V) :
  (spliceNbr B w a b v).Nodup := by
  have noW : forall x, w ∉ B.nbr x := by
    intro x h; have h' := B.symmetric x w h; simp [hw] at h'
  unfold spliceNbr
  split
  . simp [hab]
  . split
    . apply nodup_append_disjoint _ _ ((B.nbrNodup a).erase b) (by simp)
      intro x hx hh; have he : x=w := by simpa using hh
      subst x; exact noW a ((B.nbrNodup a).mem_erase_iff.mp hx).2
    . split
      . apply nodup_append_disjoint _ _ ((B.nbrNodup b).erase a) (by simp)
        intro x hx hh; have he : x=w := by simpa using hh
        subst x; exact noW b ((B.nbrNodup b).mem_erase_iff.mp hx).2
      . exact B.nbrNodup v

def spliceGraph {V : Type} [DecidableEq V] (B : Graph V) (w a b : V)
    (hwa : w ≠ a) (hwb : w ≠ b) (hab : a ≠ b) (hw : B.nbr w = []) : Graph V :=
  { B with
    nbr := spliceNbr B w a b,
    nbrNodup := splice_nodup B w a b hwa hwb hab hw,
    loopless := by
      intro v hh; rcases (splice_mem B w a b hwa hwb hab hw v v).mp hh with h|h
      . unfold addedEdge at h
        rcases h with ⟨rfl,h|h⟩|⟨rfl,h|h⟩
        all_goals first | exact hwa h | exact hwb h
      . exact B.loopless v h.1,
    symmetric := by
      intro v u hh
      apply (splice_mem B w a b hwa hwb hab hw u v).mpr
      rcases (splice_mem B w a b hwa hwb hab hw v u).mp hh with h|⟨he,hd⟩
      . exact Or.inl (h.elim Or.inr Or.inl)
      . refine Or.inr ⟨B.symmetric v u he,?_⟩
        intro h; apply hd; rcases h with ⟨h1,h2⟩|⟨h1,h2⟩
        . exact Or.inr ⟨h2,h1⟩
        . exact Or.inl ⟨h2,h1⟩ }

theorem splice_regular {V : Type} [DecidableEq V] (B : Graph V) (w a b : V)
    (hwa : w ≠ a) (hwb : w ≠ b) (hab : a ≠ b) (hw : B.nbr w=[])
    (edge : b ∈ B.nbr a) (deg : forall v, v ≠ w -> (B.nbr v).length=2) :
  (spliceGraph B w a b hwa hwb hab hw).regular 2 := by
  intro v; change (spliceNbr B w a b v).length=2
  by_cases hvw : v=w
  . simp [spliceNbr,hvw]
  . by_cases hva : v=a
    . subst v; simp [spliceNbr,Ne.symm hwa,List.length_erase_of_mem edge,deg a (Ne.symm hwa)]
    . by_cases hvb : v=b
      . subst v
        have e := B.symmetric a b edge
        simp [spliceNbr,Ne.symm hwb,Ne.symm hab,List.length_erase_of_mem e,deg b (Ne.symm hwb)]
      . simp [spliceNbr,hvw,hva,hvb,deg v hvw]

theorem splice_factor {V : Type} [DecidableEq V] (G B : Graph V) (w a b : V)
    (hwa : w ≠ a) (hwb : w ≠ b) (hab : a ≠ b) (hw : B.nbr w=[])
    (sub : G.factor B) (ha : a ∈ G.nbr w) (hb : b ∈ G.nbr w) :
  G.factor (spliceGraph B w a b hwa hwb hab hw) := by
  intro v u hh
  rcases (splice_mem B w a b hwa hwb hab hw v u).mp hh with h|h
  . unfold addedEdge at h
    rcases h with ⟨rfl,rfl|rfl⟩|⟨rfl,rfl|rfl⟩
    . exact ha
    . exact hb
    . exact G.symmetric _ _ ha
    . exact G.symmetric _ _ hb
  . exact sub v u h.1

-- Use distinct cyclic steps and disjoint hub ports for two explicit 2-factors.
def portA (q a : Nat) (ha : a<2*q+1) : Vertex q := hubLobe q 0 ⟨a,ha⟩

theorem portA_ne_none (q a : Nat) (ha : a<2*q+1) : none ≠ portA q a ha := by simp [portA,hubLobe]

theorem portA_ne (q a b : Nat) (ha : a<2*q+1) (hb : b<2*q+1) (h : a ≠ b) : portA q a ha ≠ portA q b hb := by
  simp [portA,hubLobe,Fin.ext_iff,h]

def splicedFactor (q s a b : Nat) (hs : 2<=s) (h : s<=q) (ha : a<2*q+1) (hb : b<2*q+1) (hne : a ≠ b) : Graph (Vertex q) :=
  spliceGraph (lobeCycleGraph q s (by omega) h) none (portA q a ha) (portA q b hb)
    (portA_ne_none q a ha) (portA_ne_none q b hb) (portA_ne q a b ha hb hne) rfl

theorem spliced_mem (q s a b : Nat) (hs : 2<=s) (h : s<=q) (ha : a<2*q+1) (hb : b<2*q+1) (hne : a ≠ b) (v u : Vertex q) :
  u ∈ (splicedFactor q s a b hs h ha hb hne).nbr v ↔
  addedEdge none (portA q a ha) (portA q b hb) v u ∨
    (u ∈ lobeCycleNbr q s h v ∧ ¬ removedEdge (portA q a ha) (portA q b hb) v u) :=
  splice_mem (lobeCycleGraph q s (by omega) h) none (portA q a ha) (portA q b hb)
    (portA_ne_none q a ha) (portA_ne_none q b hb) (portA_ne q a b ha hb hne) rfl v u

theorem spliced_factor (q s a b : Nat) (hs : 2<=s) (h : s<=q) (ha : a<2*q+1) (hb : b<2*q+1) (hne : a ≠ b)
    (hpa : 4<a) (hpb : 4<b) (hstep : b=a+s) :
  (construction q (by omega)).factor (splicedFactor q s a b hs h ha hb hne) ∧
  (splicedFactor q s a b hs h ha hb hne).regular 2 := by
  constructor
  . apply splice_factor
    . exact lobeCycle_factor q s hs h
    . exact (mem_nbr_hub q (by omega) 0 ⟨a,ha⟩).mpr (Or.inr (by simpa [cut] using hpa))
    . exact (mem_nbr_hub q (by omega) 0 ⟨b,hb⟩).mpr (Or.inr (by simpa [cut] using hpb))
  . apply splice_regular
    . exact (lobeCycle_mem q s (by omega) h 0 0 ⟨a,ha⟩ ⟨b,hb⟩).mpr ⟨rfl,Or.inl hstep⟩
    . exact lobeCycle_degree q s (by omega) h

def Graph.disjoint {V : Type} [DecidableEq V] (H J : Graph V) : Prop :=
  forall v u, u ∈ H.nbr v -> u ∉ J.nbr v

theorem Graph.disjoint_symm {V : Type} [DecidableEq V] (H J : Graph V) (h : H.disjoint J) : J.disjoint H := by
  intro v u hj hh; exact h v u hh hj

theorem cubic_disjoint_spliced (q s a b : Nat) (hs : 3<=s) (h : s<q) (ha : a<2*q+1) (hb : b<2*q+1) (hne : a ≠ b)
    (hpa : 0<a) (hpb : 0<b) :
  (cubicFactor q (by omega)).disjoint (splicedFactor q s a b (by omega) (by omega) ha hb hne) := by
  intro v u hv hu
  change u ∈ cubicNbr q (by omega) v at hv
  rcases (spliced_mem q s a b (by omega) (by omega) ha hb hne v u).mp hu with he|⟨hl,_⟩
  . unfold addedEdge at he
    rcases he with ⟨rfl,rfl|rfl⟩|⟨rfl,rfl|rfl⟩
    . exact (by omega : a ≠ 0) ((mem_cubic_hub q (by omega) 0 ⟨a,ha⟩).mp hv)
    . exact (by omega : b ≠ 0) ((mem_cubic_hub q (by omega) 0 ⟨b,hb⟩).mp hv)
    . exact (by omega : a ≠ 0) ((mem_cubic_to_hub q (by omega) 0 ⟨a,ha⟩).mp hv)
    . exact (by omega : b ≠ 0) ((mem_cubic_to_hub q (by omega) 0 ⟨b,hb⟩).mp hv)
  . cases v with
    | none => simp [lobeCycleNbr] at hl
    | some p =>
      cases u with
      | none => exact lobeCycle_no_hub q s (by omega) (some p) hl
      | some p' =>
        rcases p with ⟨i,x⟩; rcases p' with ⟨j,y⟩
        change hubLobe q j y ∈ cubicNbr q (by omega) (hubLobe q i x) at hv
        change hubLobe q j y ∈ lobeCycleNbr q s (by omega) (hubLobe q i x) at hl
        obtain ⟨_,hc⟩ := (mem_cubic_inside q (by omega) i j x y).mp hv
        obtain ⟨_,hl⟩ := (lobeCycle_mem q s (by omega) (by omega) i j x y).mp hl
        rcases hc with h2|⟨hx,rfl⟩
        . exact stepRel_disj q 2 s (by omega) (by omega) (by omega) x y h2 hl
        . exact stepRel_disj q s q (by omega) h (by omega) x _ hl (opposite_step q x hx)

theorem spliced_disjoint (q s t a b c d : Nat) (hs : 2<=s) (hst : s<t) (ht : t<=q)
    (ha : a<2*q+1) (hb : b<2*q+1) (hc : c<2*q+1) (hd : d<2*q+1)
    (hab : a ≠ b) (hcd : c ≠ d) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) :
  (splicedFactor q s a b hs (by omega) ha hb hab).disjoint
    (splicedFactor q t c d (by omega) ht hc hd hcd) := by
  intro v u hv hu
  rcases (spliced_mem q s a b hs (by omega) ha hb hab v u).mp hv with h1|⟨h1,_⟩ <;>
    rcases (spliced_mem q t c d (by omega) ht hc hd hcd v u).mp hu with h2|⟨h2,_⟩
  . unfold addedEdge at h1 h2
    rcases h1 with ⟨rfl,rfl|rfl⟩|⟨rfl,rfl|rfl⟩ <;>
      simp [portA,hubLobe,Fin.ext_iff,hac,had,hbc,hbd] at h2
  . unfold addedEdge at h1
    rcases h1 with ⟨rfl,rfl|rfl⟩|⟨rfl,rfl|rfl⟩
    . simp [lobeCycleNbr] at h2
    . simp [lobeCycleNbr] at h2
    . exact lobeCycle_no_hub q t ht _ h2
    . exact lobeCycle_no_hub q t ht _ h2
  . unfold addedEdge at h2
    rcases h2 with ⟨rfl,rfl|rfl⟩|⟨rfl,rfl|rfl⟩
    . simp [lobeCycleNbr] at h1
    . simp [lobeCycleNbr] at h1
    . exact lobeCycle_no_hub q s (by omega) _ h1
    . exact lobeCycle_no_hub q s (by omega) _ h1
  . cases v with
    | none => simp [lobeCycleNbr] at h1
    | some p =>
      cases u with
      | none => exact lobeCycle_no_hub q s (by omega) (some p) h1
      | some p' =>
        rcases p with ⟨i,x⟩; rcases p' with ⟨j,y⟩
        change hubLobe q j y ∈ lobeCycleNbr q s (by omega) (hubLobe q i x) at h1
        change hubLobe q j y ∈ lobeCycleNbr q t ht (hubLobe q i x) at h2
        exact stepRel_disj q s t (by omega) hst ht x y
          ((lobeCycle_mem q s (by omega) (by omega) i j x y).mp h1).2
          ((lobeCycle_mem q t (by omega) ht i j x y).mp h2).2

def factorJ (q : Nat) (hq : 5<=q) : Graph (Vertex q) := splicedFactor q 3 5 8 (by omega) (by omega) (by omega) (by omega) (by decide)
def factorK (q : Nat) (hq : 5<=q) : Graph (Vertex q) := splicedFactor q 4 6 10 (by omega) (by omega) (by omega) (by omega) (by decide)

theorem factorJ_ok (q : Nat) (hq : 5<=q) : (construction q (by omega)).factor (factorJ q hq) ∧ (factorJ q hq).regular 2 :=
  spliced_factor q 3 5 8 (by omega) (by omega) (by omega) (by omega) (by decide) (by decide) (by decide) (by decide)

theorem factorK_ok (q : Nat) (hq : 5<=q) : (construction q (by omega)).factor (factorK q hq) ∧ (factorK q hq).regular 2 :=
  spliced_factor q 4 6 10 (by omega) (by omega) (by omega) (by omega) (by decide) (by decide) (by decide) (by decide)

theorem factors_disjoint (q : Nat) (hq : 5<=q) :
  (cubicFactor q (by omega)).disjoint (factorJ q hq) ∧
  (cubicFactor q (by omega)).disjoint (factorK q hq) ∧
  (factorJ q hq).disjoint (factorK q hq) := by
  refine ⟨?_,?_,?_⟩
  . exact cubic_disjoint_spliced q 3 5 8 (by omega) (by omega) (by omega) (by omega) (by decide) (by decide) (by decide)
  . exact cubic_disjoint_spliced q 4 6 10 (by omega) (by omega) (by omega) (by omega) (by decide) (by decide) (by decide)
  . exact spliced_disjoint q 3 4 5 8 6 10 (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by omega)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

-- Degree seven is the only exceptional value: two small, exact 2-factors.
def code4 (v : Vertex 4) : Nat := match v with
  | none => 0
  | some (i,x) => 1+9*i.val+x.val

def decode4 (n : Nat) : Vertex 4 := if n=0 then none else
  some (⟨(n-1)/9%3,by omega⟩,⟨(n-1)%9,by omega⟩)

def tableJ4 : List (List Nat) := [[6, 9], [6, 7], [3, 5], [2, 8], [7, 9], [2, 8], [0, 1], [1, 4], [3, 5], [0, 4], [14, 15], [14, 17], [17, 18], [16, 18], [10, 11], [10, 16], [13, 15], [11, 12], [12, 13], [23, 24], [23, 26], [26, 27], [25, 27], [19, 20], [19, 25], [22, 24], [20, 21], [21, 22]]
def tableK4 : List (List Nat) := [[7, 8], [4, 5], [7, 8], [6, 9], [1, 5], [1, 4], [3, 9], [0, 2], [0, 2], [3, 6], [13, 16], [12, 16], [11, 15], [10, 14], [13, 17], [12, 18], [10, 11], [14, 18], [15, 17], [22, 25], [21, 25], [20, 24], [19, 23], [22, 26], [21, 27], [19, 20], [23, 27], [24, 26]]

def tableNbr4 (t : List (List Nat)) (v : Vertex 4) : List (Vertex 4) := (t[code4 v]?.getD []).map decode4

def tableValid4 (t : List (List Nat)) : Prop :=
  ∀ v ∈ vertices 4, (tableNbr4 t v).Nodup ∧ v ∉ tableNbr4 t v ∧
    (tableNbr4 t v).length=2 ∧ ∀ u ∈ tableNbr4 t v,
    v ∈ tableNbr4 t u ∧ u ∈ nbr 4 (by decide) v ∧ u ∉ cubicNbr 4 (by decide) v

def tableValidBool4 (t : List (List Nat)) : Bool :=
  (vertices 4).all fun v => decide ((tableNbr4 t v).Nodup ∧ v ∉ tableNbr4 t v ∧
    (tableNbr4 t v).length=2) && (tableNbr4 t v).all fun u =>
    decide (v ∈ tableNbr4 t u ∧ u ∈ nbr 4 (by decide) v ∧ u ∉ cubicNbr 4 (by decide) v)

theorem tableValidBool4_sound (t : List (List Nat)) (h : tableValidBool4 t = true) : tableValid4 t := by
  intro v hv
  have h' := (List.all_eq_true.mp h) v hv
  simp only [Bool.and_eq_true,decide_eq_true_eq] at h'
  exact ⟨h'.1.1,h'.1.2.1,h'.1.2.2,fun u hu => of_decide_eq_true ((List.all_eq_true.mp h'.2) u hu)⟩

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem tableJ4_valid : tableValid4 tableJ4 := tableValidBool4_sound _ (by decide)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem tableK4_valid : tableValid4 tableK4 := tableValidBool4_sound _ (by decide)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem tableJK4_disjoint : ∀ v ∈ vertices 4, ∀ u ∈ tableNbr4 tableJ4 v, u ∉ tableNbr4 tableK4 v := by decide

def tableGraph4 (t : List (List Nat)) (h : tableValid4 t) : Graph (Vertex 4) :=
  { verts := vertices 4, allVerts := all_vertices 4, vertsNodup := vertices_nodup 4,
    nbr := tableNbr4 t,
    nbrNodup := fun v => (h v (all_vertices 4 v)).1,
    loopless := fun v => (h v (all_vertices 4 v)).2.1,
    symmetric := fun v u hu => ((h v (all_vertices 4 v)).2.2.2 u hu).1 }

theorem tableGraph4_ok (t : List (List Nat)) (h : tableValid4 t) :
  (construction 4 (by decide)).factor (tableGraph4 t h) ∧
  (tableGraph4 t h).regular 2 ∧ (cubicFactor 4 (by decide)).disjoint (tableGraph4 t h) := by
  refine ⟨?_,?_,?_⟩
  . intro v u hu; exact ((h v (all_vertices 4 v)).2.2.2 u hu).2.1
  . intro v; exact (h v (all_vertices 4 v)).2.2.1
  . intro v u hc ht; exact ((h v (all_vertices 4 v)).2.2.2 u ht).2.2 hc

theorem exists_three_factors (q : Nat) (hq : 4<=q) :
  ∃ H J K : Graph (Vertex q),
    (construction q (by omega)).factor H ∧ (construction q (by omega)).factor J ∧
    (construction q (by omega)).factor K ∧ H.regular 3 ∧ J.regular 2 ∧ K.regular 2 ∧
    H.disjoint J ∧ H.disjoint K ∧ J.disjoint K := by
  by_cases he : q=4
  . subst q
    have H := cubic_factor 4 (by decide)
    have J := tableGraph4_ok tableJ4 tableJ4_valid
    have K := tableGraph4_ok tableK4 tableK4_valid
    exact ⟨cubicFactor 4 (by decide),tableGraph4 tableJ4 tableJ4_valid,tableGraph4 tableK4 tableK4_valid,
      H.1,J.1,K.1,H.2,J.2.1,K.2.1,J.2.2,K.2.2,fun v u => tableJK4_disjoint v (all_vertices 4 v) u⟩
  . have h5 : 5<=q := by omega
    have H := cubic_factor q (by omega)
    have J := factorJ_ok q h5
    have K := factorK_ok q h5
    have D := factors_disjoint q h5
    exact ⟨cubicFactor q (by omega),factorJ q h5,factorK q h5,H.1,J.1,K.1,H.2,J.2,K.2,D.1,D.2.1,D.2.2⟩

-- Actual nonzero symmetric edge labeling with every vertex sum the same mod k.
def Graph.hasSum {V : Type} [DecidableEq V] (G : Graph V) (k x : Nat) : Prop :=
  Exists fun label : V -> V -> Nat =>
    (forall v u, u ∈ G.nbr v -> 0<label v u ∧ label v u<k ∧ label v u=label u v) ∧
    (forall v, ((G.nbr v).map (label v)).sum % k = x)

def Graph.fullSpectrum {V : Type} [DecidableEq V] (G : Graph V) : Prop :=
  forall k x : Nat, 3<=k -> x<k -> G.hasSum k x

-- Scalar argument from the original author, Agent 1, MagicSpectrum1.lean.
-- It is copied here to make this independent graph formalization self-contained.
theorem split_sum (k y : Nat) (hk : 3 ≤ k) (hy : 2 ≤ y) (hu : y ≤ 2*(k-1)) :
    Exists fun b : Nat => Exists fun c : Nat => 0<b ∧ b<k ∧ 0<c ∧ c<k ∧ b+c=y := by
  by_cases h : y ≤ k
  . exact ⟨1, y-1, by omega, by omega, by omega, by omega, by omega⟩
  . exact ⟨k-1, y-(k-1), by omega, by omega, by omega, by omega, by omega⟩

theorem scalar_three_two_two (k x : Nat) (hk : 3 ≤ k) (hx : x<k) :
    Exists fun a : Nat => Exists fun b : Nat => Exists fun c : Nat =>
      0<a ∧ a<k ∧ 0<b ∧ b<k ∧ 0<c ∧ c<k ∧
      Exists fun q : Nat => 3*a+2*b+2*c=x+q*k := by
  by_cases hodd : x%2=1
  . let y := (x+2*k-3)/2
    have hl : 2 ≤ y := by dsimp [y]; omega
    have hu : y ≤ 2*(k-1) := by dsimp [y]; omega
    obtain ⟨b,c,hb,hbk,hc,hck,hy⟩ := split_sum k y hk hl hu
    refine ⟨1,b,c,by omega,by omega,hb,hbk,hc,hck,2,?_⟩
    dsimp [y] at hy
    omega
  . by_cases hkodd : k%2=1
    . let y := (x+3*k-3)/2
      have hl : 2 ≤ y := by dsimp [y]; omega
      have hu : y ≤ 2*(k-1) := by dsimp [y]; omega
      obtain ⟨b,c,hb,hbk,hc,hck,hy⟩ := split_sum k y hk hl hu
      refine ⟨1,b,c,by omega,by omega,hb,hbk,hc,hck,3,?_⟩
      dsimp [y] at hy
      omega
    . let y := (x+3*k-6)/2
      have hl : 2 ≤ y := by dsimp [y]; omega
      have hu : y ≤ 2*(k-1) := by dsimp [y]; omega
      obtain ⟨b,c,hb,hbk,hc,hck,hy⟩ := split_sum k y hk hl hu
      refine ⟨2,b,c,by omega,by omega,hb,hbk,hc,hck,3,?_⟩
      dsimp [y] at hy
      omega

theorem sum_map_const {V : Type} (l : List V) (c : Nat) : (l.map (fun _ => c)).sum = l.length*c := by
  induction l with
  | nil => simp
  | cons a t ih => simp [ih,Nat.add_mul,Nat.add_comm]

theorem sum_map_of_constant {V : Type} (l : List V) (f : V -> Nat) (c : Nat)
  (h : forall v, v ∈ l -> f v=c) : (l.map f).sum=l.length*c := by
  rw [List.map_congr_left h, sum_map_const]

theorem factorLabeling {V : Type} [DecidableEq V] (G H J K : Graph V) (r : Nat) (hr : 7<=r)
    (reg : G.regular r) (subH : G.factor H) (subJ : G.factor J) (subK : G.factor K)
    (degH : H.regular 3) (degJ : J.regular 2) (degK : K.regular 2)
    (dHJ : H.disjoint J) (dHK : H.disjoint K) (dJK : J.disjoint K) : G.fullSpectrum := by
  intro k x hk hx
  let shift := r-7
  let y := (x+k-shift%k)%k
  have hy : y<k := Nat.mod_lt _ (by omega)
  obtain ⟨a,b,c,ha,hak,hb,hbk,hc,hck,m,eq⟩ := scalar_three_two_two k y hk hy
  let lab : V -> V -> Nat := fun v u => if u ∈ H.nbr v then a else if u ∈ J.nbr v then b else if u ∈ K.nbr v then c else 1
  refine ⟨lab,?_,?_⟩
  . intro v u _
    have symmH : u ∈ H.nbr v ↔ v ∈ H.nbr u := ⟨H.symmetric v u,H.symmetric u v⟩
    have symmJ : u ∈ J.nbr v ↔ v ∈ J.nbr u := ⟨J.symmetric v u,J.symmetric u v⟩
    have symmK : u ∈ K.nbr v ↔ v ∈ K.nbr u := ⟨K.symmetric v u,K.symmetric u v⟩
    by_cases hH : u ∈ H.nbr v
    . have hH' := symmH.mp hH
      simp [lab,hH,hH',ha,hak]
    . have hH' : v ∉ H.nbr u := fun h => hH (symmH.mpr h)
      by_cases hJ : u ∈ J.nbr v
      . have hJ' := symmJ.mp hJ
        simp [lab,hH,hH',hJ,hJ',hb,hbk]
      . have hJ' : v ∉ J.nbr u := fun h => hJ (symmJ.mpr h)
        by_cases hK : u ∈ K.nbr v
        . have hK' := symmK.mp hK
          simp [lab,hH,hH',hJ,hJ',hK,hK',hc,hck]
        . have hK' : v ∉ K.nbr u := fun h => hK (symmK.mpr h)
          simp [lab,hH,hH',hJ,hJ',hK,hK']; omega
  . intro v
    let parts := H.nbr v ++ J.nbr v ++ K.nbr v
    have partsND : parts.Nodup := by
      apply nodup_append_disjoint
      . exact nodup_append_disjoint _ _ (H.nbrNodup v) (J.nbrNodup v) (dHJ v)
      . exact K.nbrNodup v
      . intro u hu; rcases List.mem_append.mp hu with h|h
        . exact dHK v u h
        . exact dJK v u h
    have partsSub : forall u, u ∈ parts -> u ∈ G.nbr v := by
      intro u hu
      rcases List.mem_append.mp hu with h|h
      . rcases List.mem_append.mp h with h|h
        . exact subH v u h
        . exact subJ v u h
      . exact subK v u h
    have partsLen : parts.length=7 := by simp [parts,degH v,degJ v,degK v]
    let rem := eraseMany (G.nbr v) parts
    have remND := eraseMany_nodup (G.nbr v) parts (G.nbrNodup v)
    have remMem : forall u, u ∈ rem ↔ u ∈ G.nbr v ∧ u ∉ parts := fun u => mem_eraseMany (G.nbr v) parts (G.nbrNodup v) u
    have remLen : rem.length=shift := by
      have he := length_eraseMany (G.nbr v) parts (G.nbrNodup v) partsND partsSub
      rw [reg v,partsLen] at he
      change rem.length + 7 = r at he
      dsimp [shift]; omega
    have concatND : (parts ++ rem).Nodup := nodup_append_disjoint _ _ partsND remND (fun u hp hm => ((remMem u).mp hm).2 hp)
    have perm : (G.nbr v).Perm (parts ++ rem) := (List.perm_ext_iff_of_nodup (G.nbrNodup v) concatND).mpr (by
      intro u; rw [List.mem_append,remMem]; constructor
      . intro hu; by_cases h : u ∈ parts
        . exact Or.inl h
        . exact Or.inr ⟨hu,h⟩
      . rintro (h|h); exact partsSub u h; exact h.1)
    have sH : ((H.nbr v).map (lab v)).sum=3*a := by
      rw [sum_map_of_constant _ _ a (fun u h => by simp [lab,h]),degH v]
    have sJ : ((J.nbr v).map (lab v)).sum=2*b := by
      rw [sum_map_of_constant _ _ b (fun u h => by simp [lab,h,(H.disjoint_symm J dHJ) v u h]),degJ v]
    have sK : ((K.nbr v).map (lab v)).sum=2*c := by
      rw [sum_map_of_constant _ _ c (fun u h => by simp [lab,h,(H.disjoint_symm K dHK) v u h,(J.disjoint_symm K dJK) v u h]),degK v]
    have sRem : (rem.map (lab v)).sum=shift := by
      have hR : forall u, u ∈ rem -> lab v u=1 := by
        intro u hu
        have hn := ((remMem u).mp hu).2
        have nh : u ∉ H.nbr v := fun h => hn (List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inl h))))
        have nj : u ∉ J.nbr v := fun h => hn (List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inr h))))
        have nk : u ∉ K.nbr v := fun h => hn (List.mem_append.mpr (Or.inr h))
        simp [lab,nh,nj,nk]
      rw [sum_map_of_constant _ _ 1 hR,remLen,Nat.mul_one]
    rw [(perm.map (lab v)).sum_nat]
    simp only [parts,List.map_append,List.sum_append,sH,sJ,sK,sRem]
    have eq' : 3*a+2*b+2*c+shift=y+shift+m*k := by omega
    rw [eq',Nat.add_mul_mod_self_right]
    have hs : shift%k<k := Nat.mod_lt _ (by omega)
    dsimp [y]
    rw [Nat.mod_add_mod]
    have he : x+k-shift%k+shift = x+k+k*(shift/k) := by have := Nat.mod_add_div shift k; omega
    rw [he,Nat.add_mul_mod_self_left]
    simp [Nat.mod_eq_of_lt hx]

theorem construction_fullSpectrum (q : Nat) (hq : 4<=q) : (construction q (by omega)).fullSpectrum := by
  obtain ⟨H,J,K,hH,hJ,hK,dH,dJ,dK,hHJ,hHK,hJK⟩ := exists_three_factors q hq
  exact factorLabeling _ H J K (2*q-1) (by omega) (construction_regular q (by omega)) hH hJ hK dH dJ dK hHJ hHK hJK

-- Connectivity follows directly from the dense lobes, not a numerical test.
inductive Graph.Reaches {V : Type} [DecidableEq V] (G : Graph V) : V -> V -> Prop where
  | refl (v : V) : G.Reaches v v
  | step {v u w : V} : G.Reaches v u -> w ∈ G.nbr u -> G.Reaches v w

theorem Graph.Reaches.trans {V : Type} [DecidableEq V] {G : Graph V} {v u w : V}
    (h : G.Reaches v u) (h' : G.Reaches u w) : G.Reaches v w := by
  induction h' with
  | refl => exact h
  | step _ e ih => exact Graph.Reaches.step ih e

theorem Graph.Reaches.symm {V : Type} [DecidableEq V] {G : Graph V} {v u : V}
    (h : G.Reaches v u) : G.Reaches u v := by
  induction h with
  | refl => exact Graph.Reaches.refl _
  | step _ e ih => exact (Graph.Reaches.step (Graph.Reaches.refl _) (G.symmetric _ _ e)).trans ih

def Graph.connected {V : Type} [DecidableEq V] (G : Graph V) : Prop := forall v u, G.Reaches v u

theorem inside_notStepOne (q : Nat) (hq : 1<=q) (i : Lobe) (x y : Local q)
    (hne : x ≠ y) (hn : ¬ stepRel q 1 x y) : y ∈ insideNbr q i x := by
  apply (mem_insideNbr q i x y).mpr
  intro hf
  rcases (mem_forbidden q i x y).mp hf with h|⟨h,_⟩|⟨h,_⟩
  . exact hne h.symm
  . apply hn; rw [h,step_one_prev q hq]; exact stepRel_minus q 1 (by omega) x
  . apply hn; rw [h,step_one_next q hq]; exact stepRel_plus q 1 (by omega) x

theorem construction_reaches_hub (q : Nat) (hq : 3<=q) (v : Vertex q) :
  (construction q (by omega)).Reaches none v := by
  cases v with
  | none => exact Graph.Reaches.refl _
  | some p =>
    rcases p with ⟨i,x⟩
    let G := construction q (by omega)
    let z := zeroLocal q
    have e0 : hubLobe q i z ∈ G.nbr none := (mem_nbr_hub q (by omega) i z).mpr (Or.inl rfl)
    have r0 : G.Reaches none (hubLobe q i z) := Graph.Reaches.step (Graph.Reaches.refl _) e0
    by_cases h : x=z
    . subst x; exact r0
    . by_cases hx : stepRel q 1 z x
      . let y : Local q := ⟨3,by omega⟩
        have e1 : hubLobe q i y ∈ G.nbr (hubLobe q i z) := by
          apply (mem_nbr_inside q (by omega) i i z y).mpr
          refine ⟨rfl,inside_notStepOne q (by omega) i z y ?_ ?_⟩
          . intro he; have he' := congrArg Fin.val he; dsimp [z,y,zeroLocal] at he'; omega
          . unfold stepRel; dsimp [z,y,zeroLocal]; omega
        have e2 : hubLobe q i x ∈ G.nbr (hubLobe q i y) := by
          apply (mem_nbr_inside q (by omega) i i y x).mpr
          refine ⟨rfl,inside_notStepOne q (by omega) i y x ?_ ?_⟩
          . intro he; have he' := congrArg Fin.val he
            unfold stepRel at hx; dsimp [z,y,zeroLocal] at hx he'; omega
          . unfold stepRel at hx |-; dsimp [z,y,zeroLocal] at hx |-; have := x.isLt; omega
        exact Graph.Reaches.step (Graph.Reaches.step r0 e1) e2
      . have e : hubLobe q i x ∈ G.nbr (hubLobe q i z) :=
          (mem_nbr_inside q (by omega) i i z x).mpr ⟨rfl,inside_notStepOne q (by omega) i z x (Ne.symm h) hx⟩
        exact Graph.Reaches.step r0 e

theorem construction_connected (q : Nat) (hq : 3<=q) : (construction q (by omega)).connected := by
  intro v u; exact (construction_reaches_hub q hq v).symm.trans (construction_reaches_hub q hq u)

/-- Literal source conclusion: for every odd r >= 7, one finite connected simple
    r-regular graph of order 3r+7 has no perfect matching and realizes every
    target residue at every modulus k >= 3 by a nonzero undirected edge labeling.
    No Hall, Tutte, or graph-factor existence theorem is an input. -/
theorem wang_Q3 (r : Nat) (hr : 7<=r) (ho : r%2=1) :
    Exists fun q : Nat => Exists fun G : Graph (Vertex q) =>
      G.verts.length=3*r+7 ∧ G.regular r ∧ G.connected ∧ ¬ G.perfectMatching ∧ G.fullSpectrum := by
  let q := (r+1)/2
  have hq : 4<=q := by dsimp [q]; omega
  have he : 2*q-1=r := by dsimp [q]; omega
  let G := construction q (by omega)
  refine ⟨q,G,?_,?_,construction_connected q (by omega),construction_noPerfectMatching q (by omega),construction_fullSpectrum q hq⟩
  . change (vertices q).length=3*r+7; rw [vertex_count]; omega
  . rw [<-he]; exact construction_regular q (by omega)

#print axioms pairing_even
#print axioms construction_regular
#print axioms construction_noPerfectMatching
#print axioms construction_connected
#print axioms exists_three_factors
#print axioms factorLabeling
#print axioms construction_fullSpectrum
#print axioms wang_Q3
end Wang28
