import finite37
namespace ZL37

def bit (b : Bool) : Nat := if b then 1 else 0

def pairs6 : List (Fin 6 × Fin 6) :=
  [(0,1),(0,2),(0,3),(0,4),(0,5),(1,2),(1,3),(1,4),(1,5),
   (2,3),(2,4),(2,5),(3,4),(3,5),(4,5)]

def rowSize6 (B : Matrix m 6) (i : Fin m) : Nat := ((List.finRange 6).map (fun j => bit (B i j))).sum

def rowPair6 (B : Matrix m 6) (i : Fin m) : Nat := (pairs6.map (fun p => bit (B i p.1 && B i p.2))).sum

private theorem sumBit {α : Type} (l : List α) (f : α → Bool) :
    (l.map (fun x => bit (f x))).sum = (l.filter f).length := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons,ih]
    cases h : f x <;> simp [bit,h,Nat.add_comm]

private theorem sumNle {α : Type} (l : List α) (f g : α → Nat)
    (h : ∀ x ∈ l, f x ≤ g x) : (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons]
    exact Nat.add_le_add (h x (by simp)) (ih fun y hy => h y (by simp [hy]))

private theorem sumNadd {α : Type} (l : List α) (f g : α → Nat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

private theorem sumNconst {α : Type} (l : List α) (c : Nat) : (l.map (fun _ => c)).sum = c * l.length := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [ih,Nat.mul_succ,Nat.add_comm]

private theorem sumNmul {α : Type} (l : List α) (c : Nat) (f : α → Nat) :
    (l.map (fun x => c * f x)).sum = c * (l.map f).sum := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [ih,Nat.mul_add]

private theorem sumNswap {α β : Type} (l : List α) (r : List β) (f : α → β → Nat) :
    (l.map (fun x => (r.map (fun y => f x y)).sum)).sum =
    (r.map (fun y => (l.map (fun x => f x y)).sum)).sum := by
  induction l with
  | nil => simp [sumNconst]
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons] at *
    rw [ih, ← sumNadd]

theorem row_budget (B : Matrix m 6) (i : Fin m) : 2 * rowSize6 B i ≤ 3 + rowPair6 B i := by
  cases h0 : B i 0 <;> cases h1 : B i 1 <;> cases h2 : B i 2 <;>
  cases h3 : B i 3 <;> cases h4 : B i 4 <;> cases h5 : B i 5 <;>
  simp [rowSize6, rowPair6, pairs6, List.finRange_succ, bit, h0,h1,h2,h3,h4,h5]

private theorem covered_once (B : Matrix m 6) (hB : RectangleFree B) (j q : Fin 6) (hjq : j ≠ q) :
    ((List.finRange m).map (fun i => bit (B i j && B i q))).sum ≤ 1 := by
  rw [sumBit]
  let L := (List.finRange m).filter (fun i => B i j && B i q)
  change L.length ≤ 1
  have hn : L.Nodup := by
    dsimp [L]
    exact List.Pairwise.filter _ (List.nodup_finRange m)
  cases he : L with
  | nil => simp
  | cons i l =>
    have hi : B i j = true ∧ B i q = true := by
      have hm : i ∈ L := by simp [he]
      simpa [L,List.mem_filter] using hm
    have hl : l = [] := by
      cases hll : l with
      | nil => rfl
      | cons p l' =>
        have hp : B p j = true ∧ B p q = true := by
          have hm : p ∈ L := by simp [he,hll]
          simpa [L,List.mem_filter] using hm
        have hip : i ≠ p := by
          have hnod : (¬ i = p ∧ ¬ i ∈ l') ∧ ¬ p ∈ l' ∧ l'.Nodup := by simpa [he,hll] using hn
          exact hnod.1.1
        exact False.elim (hB i p j q hip hjq ⟨hi.1,hi.2,hp.1,hp.2⟩)
    simp [hl]

theorem base_budget6 (B : Matrix m 6) (hB : RectangleFree B) : 2 * baseCount B ≤ 3*m+15 := by
  have hb : baseCount B = ((List.finRange m).map (rowSize6 B)).sum := by
    unfold baseCount rowSize6
    congr 1
    apply List.map_congr_left
    intro i hi
    exact (sumBit _ _).symm
  rw [hb, ← sumNmul]
  have h := sumNle (List.finRange m) (fun i => 2 * rowSize6 B i) (fun i => 3 + rowPair6 B i) (fun i _ => row_budget B i)
  rw [sumNadd, sumNconst,List.length_finRange] at h
  apply Nat.le_trans h
  apply Nat.add_le_add_left
  unfold rowPair6
  rw [sumNswap]
  have h' := sumNle pairs6 (fun p => ((List.finRange m).map (fun i => bit (B i p.1 && B i p.2))).sum) (fun _ => 1) (by
    intro p hp
    apply covered_once B hB p.1 p.2
    have hh : ∀ p ∈ pairs6, p.1 ≠ p.2 := by decide
    exact hh p hp)
  simpa [sumNconst,pairs6] using h'

theorem base_max12 : ∀ B : Matrix 12 6, RectangleFree B → baseCount B ≤ baseCount B12 := by
  intro B hB
  have h := base_budget6 B hB
  rw [lower12.2.1]
  omega

theorem base_max14 : ∀ B : Matrix 14 6, RectangleFree B → baseCount B ≤ baseCount B14 := by
  intro B hB
  have h := base_budget6 B hB
  rw [lower14.2.1]
  omega

#print axioms row_budget
#print axioms base_budget6
#print axioms base_max12
#print axioms base_max14
end ZL37
