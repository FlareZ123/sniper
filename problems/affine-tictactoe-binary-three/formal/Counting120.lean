import Weak120
namespace Defense120
set_option linter.unusedSimpArgs false

-- All elements of a finite binary vector space, without repetition.
def vectors (n : Nat) : List (BitVec n) := (List.finRange (2^n)).map BitVec.ofFin

theorem vectors_mem (x : BitVec n) : x ∈ vectors n :=
  List.mem_map.mpr ⟨x.toFin,List.mem_finRange _,BitVec.ofFin_toFin x⟩

theorem vectors_nodup (n : Nat) : (vectors n).Nodup := by
  unfold vectors
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp (l := List.finRange (2^n)) (R := fun a b => a ≠ b) _ (List.nodup_finRange _)
  intro x y h he
  exact h (congrArg BitVec.toFin he)

theorem vectors_length (n : Nat) : (vectors n).length = 2^n := by simp [vectors]

theorem count_one_of_nodup {α : Type} [BEq α] [LawfulBEq α] (l : List α) (x : α)
    (hn : l.Nodup) (hx : x ∈ l) : l.count x = 1 := by
  induction l with
  | nil => simp at hx
  | cons a l ih =>
    obtain ⟨hna,hnl⟩ := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hx with rfl | hx
    · have hzero : l.count x = 0 := List.count_eq_zero.mpr hna
      simp [List.count_cons,hzero]
    · have hne : a ≠ x := fun h => hna (h.symm ▸ hx)
      simp [List.count_cons,hne,ih hnl hx]

theorem sum_map_add_nat {α : Type} (l : List α) (f g : α → Nat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_map_mono {α : Type} (l : List α) (f g : α → Nat) (h : ∀ x ∈ l, f x ≤ g x) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons x l ih =>
    simp only [List.map_cons,List.sum_cons]
    have h1 := h x (by simp)
    have h2 := ih (fun x hx => h x (by simp [hx]))
    omega

theorem sum_map_constant {α : Type} (l : List α) (n : Nat) :
    (l.map fun _ => n).sum = l.length * n := by
  induction l with
  | nil => simp
  | cons x l ih => simp [ih,Nat.add_mul,Nat.add_comm]

theorem sum_indicator {β : Type} [BEq β] [LawfulBEq β] (ys : List β) (x : β) :
    (ys.map (fun y => if y == x then 1 else 0)).sum = ys.count x := by
  induction ys with
  | nil => rfl
  | cons y ys ih => simp only [List.map_cons,List.sum_cons,List.count_cons,ih]; omega

theorem sum_map_count {α β : Type} [BEq β] [LawfulBEq β] (l : List α) (ys : List β)
    (f : α → β) (hy : ys.Nodup) (hf : ∀ x ∈ l, f x ∈ ys) :
    (ys.map (fun y => (l.map f).count y)).sum = l.length := by
  induction l with
  | nil => simp [sum_map_constant]
  | cons x l ih =>
    have hmem := hf x (by simp)
    have hone := count_one_of_nodup ys (f x) hy hmem
    have he : (ys.map (fun y => if f x == y then 1 else 0)).sum = 1 := by
      have heq : ∀ y : β, (f x == y) = (y == f x) := by
        intro y
        by_cases h : f x = y
        · subst y; simp
        · have h1 : (f x == y) = false := beq_eq_false_iff_ne.mpr h
          have h2 : (y == f x) = false := beq_eq_false_iff_ne.mpr (Ne.symm h)
          rw [h1,h2]
      simpa only [heq] using (sum_indicator ys (f x)).trans hone
    simp only [List.map_cons,List.count_cons]
    rw [sum_map_add_nat,ih (fun a ha => hf a (by simp [ha])),he]
    simp

theorem nodup_flatMap_disj {α β : Type} (l : List α) (f : α → List β)
    (hn : ∀ x ∈ l, (f x).Nodup)
    (hd : l.Pairwise (fun x y => ∀ z ∈ f x, z ∉ f y)) : (l.flatMap f).Nodup := by
  induction l with
  | nil => simp
  | cons x l ih =>
    rw [List.flatMap_cons,List.nodup_append]
    obtain ⟨hx,ht⟩ := List.pairwise_cons.mp hd
    refine ⟨hn x (by simp),ih (fun y hy => hn y (by simp [hy])) ht,?_⟩
    intro u hu v hv he
    obtain ⟨y,hy,hvy⟩ := List.mem_flatMap.mp hv
    exact hx y hy u hu (he ▸ hvy)

theorem length_flatMap_constant {α β : Type} (l : List α) (f : α → List β) (k : Nat)
    (h : ∀ x ∈ l, (f x).length = k) : (l.flatMap f).length = l.length*k := by
  rw [List.length_flatMap]
  have he : l.map (fun x => (f x).length) = l.map (fun _ => k) := List.map_congr_left h
  rw [he,sum_map_constant]

#print axioms sum_map_count
#print axioms nodup_flatMap_disj
end Defense120
