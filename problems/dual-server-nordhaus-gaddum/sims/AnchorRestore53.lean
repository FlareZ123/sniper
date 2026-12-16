import Std

namespace AnchorRestore53
abbrev Color := Fin 3
abbrev V (r c m : Nat) := Sum (Fin r) (Sum (Fin c) (Fin m))
def count {n : Nat} (s : Fin n → Bool) : Nat := (List.finRange n).countP s

def valid {α : Type} (A : α → α → Bool) (f : α → Color) : Prop :=
  (∃ x, f x = 1) ∧ (∃ x, f x = 2) ∧
  ∀ x, f x = 0 →
    (∃ y, f y = 1 ∧ A x y = true) ∧
    (∃ y, f y = 2 ∧ A x y = true)

def costK {m : Nat} (f : Fin m → Color) : Nat := count fun i => decide (f i ≠ 0)
def cost {r c m : Nat} (f : V r c m → Color) : Nat :=
  count (fun i : Fin r => decide (f (.inl i) ≠ 0)) +
  count (fun j : Fin c => decide (f (.inr (.inl j)) ≠ 0)) +
  count (fun k : Fin m => decide (f (.inr (.inr k)) ≠ 0))

def restrictK {r c m : Nat} (A : V r c m → V r c m → Bool) : Fin m → Fin m → Bool :=
  fun i j => A (.inr (.inr i)) (.inr (.inr j))

def opposite (z : Color) : Color := if z = 1 then 2 else 1

def restore {r c m : Nat} (f : Fin m → Color) (z : Color) : V r c m → Color
  | .inl _ => opposite z
  | .inr (.inl _) => 0
  | .inr (.inr i) => f i

private theorem countP_all {α : Type} (l : List α) : l.countP (fun _ => true) = l.length := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih]

 theorem restore_valid {r c m : Nat} (A : V r c m → V r c m → Bool)
    (f : Fin m → Color) (u : Fin r) (w : Fin m)
    (hf : valid (restrictK A) f) (hw : f w ≠ 0)
    (hr : ∀ i : Fin c, A (.inr (.inl i)) (.inl u) = true)
    (ht : ∀ i : Fin c, A (.inr (.inl i)) (.inr (.inr w)) = true) :
    valid A (restore f (f w)) := by
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩, hv⟩ := hf
  have hc : ∀ z : Fin 3, z ≠ 0 → z = 1 ∨ z = 2 := by decide
  have hwc := hc (f w) hw
  refine ⟨⟨.inr (.inr a), ha⟩, ⟨.inr (.inr b), hb⟩, ?_⟩
  intro x hx
  cases x with
  | inl i =>
    have hn : opposite (f w) ≠ 0 := by unfold opposite; split <;> decide
    exact (hn hx).elim
  | inr y =>
    cases y with
    | inl i =>
      rcases hwc with h | h
      · exact ⟨⟨.inr (.inr w), h, ht i⟩, ⟨.inl u, by simp [restore, opposite, h], hr i⟩⟩
      · exact ⟨⟨.inl u, by simp [restore, opposite, h], hr i⟩, ⟨.inr (.inr w), h, ht i⟩⟩
    | inr i =>
      obtain ⟨⟨j,hj,hij⟩,⟨k,hk,hik⟩⟩ := hv i hx
      exact ⟨⟨.inr (.inr j),hj,hij⟩,⟨.inr (.inr k),hk,hik⟩⟩

 theorem restore_cost {r c m : Nat} (f : Fin m → Color) (z : Color) :
    cost (r:=r) (c:=c) (restore f z) = r + costK f := by
  have hz : opposite z ≠ 0 := by unfold opposite; split <;> decide
  have h1 : (fun i : Fin r => decide (restore f z (.inl i : V r c m) ≠ 0)) = (fun _ => true) := by
    funext i; simp [restore, hz]
  have h2 : (fun j : Fin c => decide (restore f z (.inr (.inl j) : V r c m) ≠ 0)) = (fun _ => false) := by
    funext i; simp [restore]
  have h3 : (fun k : Fin m => decide (restore f z (.inr (.inr k) : V r c m) ≠ 0)) = (fun k => decide (f k ≠ 0)) := rfl
  unfold cost costK count
  rw [h1,h2,h3,countP_all]
  simp [List.length_finRange]

def comp {r c m : Nat} (A : V r c m → V r c m → Bool) (x y : V r c m) : Bool :=
  if x = y then false else !A x y

def seedH {r c m : Nat} (S : Fin m → Bool) : V r c m → Color
  | .inl _ => 1
  | .inr (.inl _) => 2
  | .inr (.inr i) => if S i then 2 else 0

 theorem seedH_cost {r c m : Nat} (S : Fin m → Bool) :
    cost (r:=r) (c:=c) (seedH S) = r+c+count S := by
  have h1 : (fun i : Fin r => decide (seedH S (.inl i : V r c m) ≠ 0)) = (fun _ => true) := by
    funext i; simp [seedH]
  have h2 : (fun j : Fin c => decide (seedH S (.inr (.inl j) : V r c m) ≠ 0)) = (fun _ => true) := by
    funext i; simp [seedH]
  have h3 : (fun k : Fin m => decide (seedH S (.inr (.inr k) : V r c m) ≠ 0)) = S := by
    funext i; cases e : S i <;> simp [seedH,e]
  unfold cost count
  rw [h1,h2,h3,countP_all,countP_all]
  simp [List.length_finRange]

 theorem common_witness {r c m b : Nat} (A : V r c m → V r c m → Bool)
    (S : Fin m → Bool) (u : Fin r)
    (hblue : (∃ _j : Fin c, True) ∨ ∃ i : Fin m, S i = true)
    (hred : ∀ i : Fin m, ∃ j : Fin r, A (.inr (.inr i)) (.inl j) = false)
    (high : ∀ f, valid (comp A) f → b ≤ cost f)
    (hcost : r+c+count S < b) :
    ∃ i : Fin m, S i = false ∧
      (∀ j : Fin c, A (.inr (.inr i)) (.inr (.inl j)) = true) ∧
      (∀ j : Fin m, S j = true → A (.inr (.inr i)) (.inr (.inr j)) = true) := by
  classical
  apply Classical.byContradiction
  intro hn
  have hvalid : valid (comp A) (seedH S) := by
    refine ⟨⟨.inl u,rfl⟩, ?_, ?_⟩
    · rcases hblue with ⟨j,_⟩ | ⟨i,hi⟩
      · exact ⟨.inr (.inl j),rfl⟩
      · exact ⟨.inr (.inr i),by simp [seedH,hi]⟩
    · intro x hx
      cases x with
      | inl j => simp [seedH] at hx
      | inr z =>
        cases z with
        | inl j => simp [seedH] at hx
        | inr i =>
          have hi : S i = false := by cases e : S i <;> simp [seedH,e] at hx ⊢
          obtain ⟨j,hj⟩ := hred i
          refine ⟨⟨.inl j,rfl,by simp [comp,hj]⟩,?_⟩
          apply Classical.byContradiction
          intro hno
          apply hn
          refine ⟨i,hi,?_,?_⟩
          · intro j
            cases e : A (.inr (.inr i)) (.inr (.inl j))
            · exact (hno ⟨.inr (.inl j),rfl,by simp [comp,e]⟩).elim
            · rfl
          · intro j hj
            cases e : A (.inr (.inr i)) (.inr (.inr j))
            · have hne : i ≠ j := by intro h; subst j; simp_all
              exact (hno ⟨.inr (.inr j),by simp [seedH,hj],by simp [comp,e,hne]⟩).elim
            · rfl
  have h := high _ hvalid
  rw [seedH_cost] at h
  omega

#print axioms restore_valid
#print axioms restore_cost
#print axioms common_witness
end AnchorRestore53
