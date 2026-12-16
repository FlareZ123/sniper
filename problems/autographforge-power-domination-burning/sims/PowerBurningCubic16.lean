import PowerBurning16

namespace PowerBurning16

/-- The cube with edge 0--1 subdivided by vertex 8. This cap is planar,
    triangle-free, cubic except at port 8, and every vertex is within 3 of 8. -/
def capEdges : List (Fin 9 × Fin 9) :=
  [(0,2),(0,4),(1,3),(1,5),(2,3),(2,6),(3,7),(4,5),(4,6),(5,7),(6,7),(0,8),(1,8)]

def capAdj (u v : Fin 9) : Prop := (u,v) ∈ capEdges ∨ (v,u) ∈ capEdges

instance (u v : Fin 9) : Decidable (capAdj u v) := by unfold capAdj; infer_instance

theorem cap_port_neighbors (k : Fin 9) : capAdj 8 k ↔ k=0 ∨ k=1 := by
  have h : ∀ k : Fin 9, capAdj 8 k ↔ k=0 ∨ k=1 := by decide
  exact h k

theorem cap_trianglefree : ∀ a b c : Fin 9, capAdj a b → capAdj a c → ¬ capAdj b c := by decide

theorem cap_degree : ∀ a : Fin 9,
    ((List.finRange 9).filter (fun b => decide (capAdj a b))).length = if a=8 then 2 else 3 := by decide

/-- The heap for a rooted tree whose root has three children, and each other
    internal vertex has two children. Vertices 1,2,3 have parent 0. -/
def tParent (j : Nat) : Nat := if j≤3 then 0 else (j-2)/2

def tEdge (a b : Nat) : Prop := (b>0 ∧ tParent b=a) ∨ (a>0 ∧ tParent a=b)

/-- Replace all L leaves of the heap by the cube caps, leaving L-2 single
    internal vertices. Every cap has one bridge at its port. -/
abbrev CubicV (L : Nat) := Sum (Fin (L-2)) (Fin L × Fin 9)

def cubicAdj {L : Nat} : CubicV L → CubicV L → Prop
  | .inl a, .inl b => tEdge a.val b.val
  | .inl a, .inr (i,k) => k=8 ∧ tParent (L-2+i.val)=a.val
  | .inr (i,k), .inl a => k=8 ∧ tParent (L-2+i.val)=a.val
  | .inr (i,k), .inr (j,l) => i=j ∧ capAdj k l

def cubicFort {L : Nat} (i : Fin L) : CubicV L → Prop
  | .inl _ => False
  | .inr (j,k) => i=j ∧ k≠8

def cubicLabel {L : Nat} : CubicV L → Option (Fin L)
  | .inl _ => none
  | .inr (i,_) => some i

theorem cubic_fort {L : Nat} (i : Fin L) : Fort cubicAdj (cubicFort i) := by
  refine ⟨⟨.inr (i,0), by simp [cubicFort]⟩, ?_⟩
  intro u v hu hv ha
  cases v with
  | inl v => simp [cubicFort] at hv
  | inr v =>
    rcases v with ⟨j,k⟩
    simp [cubicFort] at hv
    rcases hv with ⟨hij,hk⟩
    subst j
    cases u with
    | inl u => exact False.elim (hk ha.1)
    | inr u =>
      rcases u with ⟨j,l⟩
      have hji := ha.1
      subst j
      have hl : l=8 := by
        by_cases he : l=8
        · exact he
        · exact False.elim (hu ⟨rfl,he⟩)
      subst l
      have hkk := (cap_port_neighbors k).mp ha.2
      rcases hkk with hkk | hkk
      · subst k
        exact ⟨.inr (i,1),by simp [cubicFort],⟨rfl,(cap_port_neighbors 1).mpr (Or.inr rfl)⟩,by simp⟩
      · subst k
        exact ⟨.inr (i,0),by simp [cubicFort],⟨rfl,(cap_port_neighbors 0).mpr (Or.inl rfl)⟩,by simp⟩

theorem cubic_label {L : Nat} (i : Fin L) (u : CubicV L)
    (h : cubicFort i u ∨ ∃ v, cubicFort i v ∧ cubicAdj u v) : cubicLabel u = some i := by
  rcases h with hf | ⟨v,hv,ha⟩
  · cases u with
    | inl u => simp [cubicFort] at hf
    | inr u => rcases u with ⟨j,k⟩; simp [cubicLabel,hf.1]
  · cases v with
    | inl v => simp [cubicFort] at hv
    | inr v =>
      rcases v with ⟨j,k⟩
      simp [cubicFort] at hv
      rcases hv with ⟨hij,hk⟩
      subst j
      cases u with
      | inl u => exact False.elim (hk ha.1)
      | inr u => rcases u with ⟨j,l⟩; simp [cubicLabel,ha.1]

theorem cubic_power_lower (L : Nat) (S : List (CubicV L))
    (hs : Dominates cubicAdj S) : L ≤ S.length :=
  labeled_fort_bound cubicAdj L cubicFort cubicLabel cubic_fort cubic_label S hs

def cubicRoot (L : Nat) (hL : 3≤L) : CubicV L := .inl ⟨0,by omega⟩

def blockVertex {L : Nat} (j : Fin (2*L-2)) : CubicV L :=
  if h : j.val<L-2 then .inl ⟨j.val,h⟩ else .inr (⟨j.val-(L-2),by omega⟩,8)

theorem tParent_lt (j : Nat) (h : 0<j) : tParent j<j := by
  unfold tParent; split <;> omega

theorem parent_internal {L : Nat} (hL : 3≤L) (j : Fin (2*L-2)) : tParent j.val<L-2 := by
  unfold tParent; have := j.isLt; split <;> omega

theorem block_edge {L : Nat} (hL : 3≤L) (j : Fin (2*L-2)) (hj : 0<j.val) :
    cubicAdj (.inl ⟨tParent j.val,parent_internal hL j⟩) (blockVertex j) := by
  unfold blockVertex
  split
  · rename_i h; exact Or.inl ⟨hj,rfl⟩
  · rename_i h
    have he : L-2+(j.val-(L-2))=j.val := by omega
    change (8 : Fin 9)=8 ∧ tParent (L-2+(j.val-(L-2)))=tParent j.val
    simp [he]

theorem cubic_block_radius (L : Nat) (hL : 3≤L) (h : Nat) :
    ∀ j : Fin (2*L-2), j.val<3*2^h-2 → Reach cubicAdj h (cubicRoot L hL) (blockVertex j) := by
  induction h with
  | zero =>
    intro j hj
    have hj0 : j.val=0 := by simp at hj; omega
    have hs : j.val<L-2 := by omega
    have he : blockVertex j = cubicRoot L hL := by
      have hz : 0 < L-2 := by omega
      simp [blockVertex,cubicRoot,hj0,hz]
    rw [he]; exact Reach.refl _
  | succ h ih =>
    intro j hj
    have hp : 0<2^h := Nat.pow_pos (by decide)
    have he : 2^(h+1)=2*2^h := by rw [Nat.pow_succ]; omega
    by_cases hj0 : j.val=0
    · exact Reach.wait (ih j (by omega))
    · have hlt : tParent j.val<2*L-2 := by have := tParent_lt j.val (by omega); have := j.isLt; omega
      let p : Fin (2*L-2) := ⟨tParent j.val,hlt⟩
      have hpval : p.val=tParent j.val := rfl
      have hsmall : p.val<3*2^h-2 := by
        rw [hpval]; unfold tParent; split <;> omega
      have hpi : p.val<L-2 := parent_internal hL j
      have hr := ih p hsmall
      have hpv : blockVertex p = Sum.inl ⟨tParent j.val,parent_internal hL j⟩ := by simp [blockVertex,hpval,parent_internal hL j]
      rw [hpv] at hr
      exact Reach.step hr (block_edge hL j (by omega))

/-- Each cap vertex is reached within three steps from its port. -/
theorem cap_radius (k : Fin 9) : Reach capAdj 3 8 k := by
  have h : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 ∨ k=5 ∨ k=6 ∨ k=7 ∨ k=8 := by omega
  have h0 : Reach capAdj 1 8 0 := Reach.step (Reach.refl 8) (by decide)
  have h1 : Reach capAdj 1 8 1 := Reach.step (Reach.refl 8) (by decide)
  have h2 : Reach capAdj 2 8 2 := Reach.step h0 (by decide)
  have h3 : Reach capAdj 2 8 3 := Reach.step h1 (by decide)
  have h4 : Reach capAdj 2 8 4 := Reach.step h0 (by decide)
  have h5 : Reach capAdj 2 8 5 := Reach.step h1 (by decide)
  rcases h with h | h | h | h | h | h | h | h | h <;> subst k
  · exact Reach.wait (Reach.wait h0)
  · exact Reach.wait (Reach.wait h1)
  · exact Reach.wait h2
  · exact Reach.wait h3
  · exact Reach.wait h4
  · exact Reach.wait h5
  · exact Reach.step h2 (by decide)
  · exact Reach.step h3 (by decide)
  · exact Reach.wait (Reach.wait (Reach.wait (Reach.refl 8)))

theorem reach_map {V W : Type} {a : V→V→Prop} {b : W→W→Prop} (f : V→W)
    (hf : ∀ u v, a u v → b (f u) (f v)) {t u v} (h : Reach a t u v) : Reach b t (f u) (f v) := by
  induction h with
  | refl v => exact Reach.refl _
  | step h ha ih => exact Reach.step ih (hf _ _ ha)
  | wait h ih => exact Reach.wait ih

theorem reach_append {V : Type} {a : V→V→Prop} {s t : Nat} {u v w : V}
    (h : Reach a s u v) (g : Reach a t v w) : Reach a (s+t) u w := by
  induction g with
  | refl v => exact h
  | step g ha ih => exact Reach.step (ih h) ha
  | wait g ih => exact Reach.wait (ih h)

theorem cubic_radius (d : Nat) (v : CubicV (3*2^d)) :
    Reach cubicAdj (d+4) (cubicRoot (3*2^d) (by have := Nat.pow_pos (n:=d) (by decide : 0<2); omega)) v := by
  let L := 3*2^d
  have hp : 0<2^d := Nat.pow_pos (by decide)
  have hL : 3≤L := by dsimp [L]; omega
  have hpow : 3*2^(d+1)-2=2*L-2 := by rw [Nat.pow_succ]; dsimp [L]; omega
  cases v with
  | inl a =>
    let j : Fin (2*L-2) := ⟨a.val,by have := a.isLt; change a.val<L-2 at this; omega⟩
    have hs : j.val<L-2 := a.isLt
    have hj : j.val<3*2^(d+1)-2 := by rw [hpow]; exact j.isLt
    have hr := cubic_block_radius L hL (d+1) j hj
    have he : blockVertex j = Sum.inl a := by simp [blockVertex,hs]; rfl
    rw [he] at hr
    exact Reach.wait (Reach.wait (Reach.wait hr))
  | inr v =>
    rcases v with ⟨i,k⟩
    let j : Fin (2*L-2) := ⟨L-2+i.val,by have := i.isLt; change i.val<L at this; omega⟩
    have hs : ¬ j.val<L-2 := by dsimp [j]; omega
    have hj : j.val<3*2^(d+1)-2 := by rw [hpow]; exact j.isLt
    have hr := cubic_block_radius L hL (d+1) j hj
    have he : blockVertex j = Sum.inr (i,8) := by
      simp [blockVertex,hs]; apply Fin.ext; change L-2+i.val-(L-2)=i.val; omega
    rw [he] at hr
    have hc : Reach (@cubicAdj L) 3 (.inr (i,8)) (.inr (i,k)) :=
      reach_map (fun x => Sum.inr (i,x)) (fun _ _ h => ⟨rfl,h⟩) (cap_radius k)
    have hh := reach_append hr hc
    exact hh

theorem cubic_burn (d : Nat) : BurnsIn (@cubicAdj (3*2^d)) (d+5) :=
  center_burns cubicAdj (cubicRoot (3*2^d) (by have := Nat.pow_pos (n:=d) (by decide : 0<2); omega)) (d+4) (cubic_radius d)

theorem cubic_source_counterexample : BurnsIn (@cubicAdj 12) 7 ∧
    ∀ S : List (CubicV 12), Dominates cubicAdj S → 12 ≤ S.length := by
  refine ⟨?_,cubic_power_lower 12⟩
  exact cubic_burn 2

#print axioms cap_trianglefree
#print axioms cap_degree
#print axioms cubic_fort
#print axioms cubic_power_lower
#print axioms cubic_radius
#print axioms cubic_burn
#print axioms cubic_source_counterexample
end PowerBurning16
