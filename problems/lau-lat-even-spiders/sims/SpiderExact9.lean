import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace SpiderExact9

theorem perm_sum {xs ys : List Nat} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l => simp [Nat.add_left_comm]
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem lower_sorted (xs : List Nat) (low : Nat)
    (hs : xs.Pairwise (· < ·)) (hp : ∀ x ∈ xs, low ≤ x) :
    xs.length * (2*low + xs.length) ≤ 2*xs.sum + xs.length := by
  induction xs generalizing low with
  | nil => simp
  | cons x xs ih =>
    have hx := hp x (by simp)
    have ht := (List.pairwise_cons.mp hs).2
    have hb : ∀ y ∈ xs, low+1 ≤ y := by
      intro y hy
      have := (List.pairwise_cons.mp hs).1 y hy
      omega
    have hi := ih (low+1) ht hb
    simp only [List.length_cons, List.sum_cons, Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul] at hi ⊢
    omega

theorem lower_distinct (xs : List Nat) (hd : xs.Nodup) (hp : ∀ x ∈ xs, 0 < x) :
    xs.length * (xs.length+1) ≤ 2*xs.sum := by
  let ys := xs.mergeSort (fun a b => decide (a ≤ b))
  have hperm : ys.Perm xs := List.mergeSort_perm _ _
  have hn := hperm.nodup_iff.mpr hd
  have hle : ys.Pairwise (· ≤ ·) := by
    have h := List.pairwise_mergeSort (le := fun (a b : Nat) => decide (a ≤ b))
      (by intro a b c hab hbc; simp at *; omega)
      (by intro a b; simp; omega) xs
    simpa [ys] using h
  have hlt : ys.Pairwise (· < ·) := (hle.and hn).imp (by intro a b h; exact Nat.lt_of_le_of_ne h.1 h.2)
  have hpos : ∀ x ∈ ys, 1 ≤ x := fun x hx => hp x (hperm.mem_iff.mp hx)
  have h := lower_sorted ys 1 hlt hpos
  rw [hperm.length_eq, perm_sum hperm] at h
  simp only [Nat.mul_add, Nat.mul_one] at h ⊢
  omega

theorem range_sum (N : Nat) : 2*(List.range' 1 N).sum = N*(N+1) := by
  induction N with
  | zero => rfl
  | succ n ih =>
    rw [List.range'_1_concat, List.sum_append]
    simp only [List.sum_cons, List.sum_nil, Nat.add_zero, Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul] at ih ⊢
    omega

theorem sub_lower {xs ys : List Nat} {N : Nat} (hp : ys.Perm (List.range' 1 N))
    (hs : xs.Sublist ys) : xs.length*(xs.length+1) ≤ 2*xs.sum := by
  apply lower_distinct xs (hs.nodup (hp.nodup_iff.mpr (List.nodup_range' 1)))
  intro x hx
  have hr := List.mem_range'.mp (hp.mem_iff.mp (hs.subset hx))
  obtain ⟨i,hi,he⟩ := hr
  omega

theorem prefix_lower {xs rest : List Nat} {N : Nat}
    (hp : (xs ++ rest).Perm (List.range' 1 N)) :
    xs.length*(xs.length+1) ≤ 2*xs.sum := sub_lower hp (List.sublist_append_left xs rest)

theorem sum_maps2 {α : Type} (ls : List α) (f g : α → Nat) (c : Nat)
    (h : ∀ l ∈ ls, f l + g l = c) : (ls.map f).sum + (ls.map g).sum = ls.length*c := by
  induction ls with
  | nil => simp
  | cons a ls ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem sum_maps3 {α : Type} (ls : List α) (f g j : α → Nat) (c : Nat)
    (h : ∀ l ∈ ls, f l + g l + j l = c) :
    (ls.map f).sum + (ls.map g).sum + (ls.map j).sum = ls.length*c := by
  induction ls with
  | nil => simp
  | cons a ls ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

structure Leg3 where
  e1 : Nat
  e2 : Nat
  e3 : Nat
  v1 : Nat
  v2 : Nat
  v3 : Nat
  deriving DecidableEq, Repr
structure Leg4 where
  e1 : Nat
  e2 : Nat
  e3 : Nat
  e4 : Nat
  v1 : Nat
  v2 : Nat
  v3 : Nat
  v4 : Nat
  deriving DecidableEq, Repr

def labels3 (h : Nat) (ls : List Leg3) :=
  [h] ++ ls.map Leg3.e1 ++ ls.map Leg3.v1 ++ ls.map Leg3.v3 ++
  ls.map Leg3.e2 ++ ls.map Leg3.e3 ++ ls.map Leg3.v2

def labels4 (h : Nat) (ls : List Leg4) :=
  [h] ++ ls.map Leg4.e1 ++ ls.map Leg4.v3 ++ ls.map Leg4.e3 ++ ls.map Leg4.v1 ++
  ls.map Leg4.v2 ++ ls.map Leg4.e2 ++ ls.map Leg4.e4 ++ ls.map Leg4.v4

def Two3 (k h A B : Nat) (ls : List Leg3) : Prop :=
  ls.length = k ∧ A ≠ B ∧ (labels3 h ls).Perm (List.range' 1 (6*k+1)) ∧
  h + (ls.map Leg3.e1).sum = A ∧
  ∀ l ∈ ls, l.e1 + l.e2 + l.v1 = B ∧ l.e2 + l.e3 + l.v2 = A ∧ l.e3 + l.v3 = B

def Two4 (k h A B : Nat) (ls : List Leg4) : Prop :=
  ls.length = k ∧ A ≠ B ∧ (labels4 h ls).Perm (List.range' 1 (8*k+1)) ∧
  h + (ls.map Leg4.e1).sum = A ∧
  ∀ l ∈ ls, l.e1 + l.e2 + l.v1 = B ∧ l.e2 + l.e3 + l.v2 = A ∧
    l.e3 + l.e4 + l.v3 = B ∧ l.e4 + l.v4 = A

def ins (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y::ys => if x ≤ y then x::y::ys else y::ins x ys

def sortN : List Nat → List Nat
  | [] => []
  | x::xs => ins x (sortN xs)

theorem ins_perm (x : Nat) (l : List Nat) : (ins x l).Perm (x::l) := by
  induction l with
  | nil => exact List.Perm.refl _
  | cons y ys ih =>
    simp only [ins]
    split
    · exact List.Perm.refl _
    · exact (List.Perm.cons y ih).trans (List.Perm.swap x y ys)

theorem sort_perm (l : List Nat) : (sortN l).Perm l := by
  induction l with
  | nil => exact List.Perm.refl _
  | cons x xs ih => exact (ins_perm x (sortN xs)).trans (List.Perm.cons x ih)

theorem perm_of_sort {xs ys : List Nat}
    (h : sortN xs = ys) : xs.Perm ys := by
  rw [← h]
  exact (sort_perm xs).symm

theorem intro3 (k h A B : Nat) (ls : List Leg3)
    (hl : ls.length = k) (hne : A ≠ B)
    (hp : sortN (labels3 h ls) = List.range' 1 (6*k+1))
    (hh : h + (ls.map Leg3.e1).sum = A)
    (hv : (ls.all (fun l => decide (l.e1+l.e2+l.v1=B ∧ l.e2+l.e3+l.v2=A ∧ l.e3+l.v3=B))) = true) :
    Two3 k h A B ls := by
  refine ⟨hl,hne,perm_of_sort hp,hh,?_⟩
  intro l hm
  have := List.all_eq_true.mp hv l hm
  simpa using this

theorem intro4 (k h A B : Nat) (ls : List Leg4)
    (hl : ls.length = k) (hne : A ≠ B)
    (hp : sortN (labels4 h ls) = List.range' 1 (8*k+1))
    (hh : h + (ls.map Leg4.e1).sum = A)
    (hv : (ls.all (fun l => decide (l.e1+l.e2+l.v1=B ∧ l.e2+l.e3+l.v2=A ∧ l.e3+l.e4+l.v3=B ∧ l.e4+l.v4=A))) = true) :
    Two4 k h A B ls := by
  refine ⟨hl,hne,perm_of_sort hp,hh,?_⟩
  intro l hm
  have := List.all_eq_true.mp hv l hm
  simpa using this

theorem no_two3 (k h A B : Nat) (ls : List Leg3) (hk : 25 ≤ k) : ¬ Two3 k h A B ls := by
  intro ht
  rcases ht with ⟨hl,_,hp,hh,hv⟩
  have hroot := prefix_lower (xs := [h] ++ ls.map Leg3.e1)
    (rest := ls.map Leg3.v1 ++ ls.map Leg3.v3 ++ ls.map Leg3.e2 ++ ls.map Leg3.e3 ++ ls.map Leg3.v2)
    (by simpa [labels3,List.append_assoc] using hp)
  have hother := prefix_lower (xs := [h] ++ ls.map Leg3.e1 ++ ls.map Leg3.v1 ++ ls.map Leg3.v3)
    (rest := ls.map Leg3.e2 ++ ls.map Leg3.e3 ++ ls.map Leg3.v2)
    (by simpa [labels3,List.append_assoc] using hp)
  have htotal := range_sum (6*k+1)
  rw [← perm_sum hp] at htotal
  have hm := sum_maps3 ls Leg3.e2 Leg3.e3 Leg3.v2 A (fun l hl => (hv l hl).2.1)
  simp only [labels3,List.sum_append,List.sum_cons,List.sum_nil,Nat.add_zero] at htotal
  simp only [List.length_append,List.length_cons,List.length_nil,List.length_map,hl,List.sum_append,List.sum_cons,List.sum_nil,Nat.add_zero] at hroot hother
  rw [hl] at hm
  have hmid : 2*(k*A) ≤ k*(27*k+9) := by grind
  have hmid' : 2*A ≤ 27*k+9 := by
    apply Nat.le_of_mul_le_mul_left (c := k) _ (by omega : 0 < k)
    simpa [Nat.mul_left_comm] using hmid
  have hk2 := Nat.mul_le_mul_right k hk
  grind

theorem no_two4 (k h A B : Nat) (ls : List Leg4) (hk : 24 ≤ k) : ¬ Two4 k h A B ls := by
  intro ht
  rcases ht with ⟨hl,_,hp,hh,hv⟩
  have hs1 := sum_maps3 ls Leg4.e1 Leg4.e2 Leg4.v1 B (fun l hl => (hv l hl).1)
  have hs2 := sum_maps3 ls Leg4.e2 Leg4.e3 Leg4.v2 A (fun l hl => (hv l hl).2.1)
  have hs3 := sum_maps3 ls Leg4.e3 Leg4.e4 Leg4.v3 B (fun l hl => (hv l hl).2.2.1)
  have hs4 := sum_maps2 ls Leg4.e4 Leg4.v4 A (fun l hl => (hv l hl).2.2.2)
  rw [hl] at hs1 hs2 hs3 hs4
  have htotal := range_sum (8*k+1)
  rw [← perm_sum hp] at htotal
  simp only [labels4,List.sum_append,List.sum_cons,List.sum_nil,Nat.add_zero] at htotal
  have p0 := prefix_lower (xs := [h])
    (rest := ls.map Leg4.e1 ++ ls.map Leg4.v3 ++ ls.map Leg4.e3 ++ ls.map Leg4.v1 ++ ls.map Leg4.v2 ++ ls.map Leg4.e2 ++ ls.map Leg4.e4 ++ ls.map Leg4.v4)
    (by simpa [labels4,List.append_assoc] using hp)
  have p1 := prefix_lower (xs := [h] ++ ls.map Leg4.e1)
    (rest := ls.map Leg4.v3 ++ ls.map Leg4.e3 ++ ls.map Leg4.v1 ++ ls.map Leg4.v2 ++ ls.map Leg4.e2 ++ ls.map Leg4.e4 ++ ls.map Leg4.v4)
    (by simpa [labels4,List.append_assoc] using hp)
  have p2 := prefix_lower (xs := [h] ++ ls.map Leg4.e1 ++ ls.map Leg4.v3)
    (rest := ls.map Leg4.e3 ++ ls.map Leg4.v1 ++ ls.map Leg4.v2 ++ ls.map Leg4.e2 ++ ls.map Leg4.e4 ++ ls.map Leg4.v4)
    (by simpa [labels4,List.append_assoc] using hp)
  have p3 := prefix_lower (xs := [h] ++ ls.map Leg4.e1 ++ ls.map Leg4.v3 ++ ls.map Leg4.e3 ++ ls.map Leg4.v1)
    (rest := ls.map Leg4.v2 ++ ls.map Leg4.e2 ++ ls.map Leg4.e4 ++ ls.map Leg4.v4)
    (by simpa [labels4,List.append_assoc] using hp)
  have p4 := prefix_lower (xs := [h] ++ ls.map Leg4.e1 ++ ls.map Leg4.v3 ++ ls.map Leg4.e3 ++ ls.map Leg4.v1 ++ ls.map Leg4.v2)
    (rest := ls.map Leg4.e2 ++ ls.map Leg4.e4 ++ ls.map Leg4.v4)
    (by simpa [labels4,List.append_assoc] using hp)
  have p5 := prefix_lower (xs := [h] ++ ls.map Leg4.e1 ++ ls.map Leg4.v3 ++ ls.map Leg4.e3 ++ ls.map Leg4.v1 ++ ls.map Leg4.v2 ++ ls.map Leg4.e2 ++ ls.map Leg4.e4)
    (rest := ls.map Leg4.v4)
    (by simpa [labels4,List.append_assoc] using hp)
  simp only [List.length_append,List.length_cons,List.length_nil,List.length_map,hl,List.sum_append,List.sum_cons,List.sum_nil,Nat.add_zero] at p0 p1 p2 p3 p4 p5
  let c := 6*k-2
  have hc : c+2 = 6*k := by dsimp [c]; omega
  have heq : c * (h + (ls.map Leg4.e1).sum) + 2*(h+(ls.map Leg4.e1).sum+(ls.map Leg4.v3).sum) +
      (h+(ls.map Leg4.e1).sum+(ls.map Leg4.v3).sum+(ls.map Leg4.e3).sum+(ls.map Leg4.v1).sum) +
      (h+(ls.map Leg4.e1).sum+(ls.map Leg4.v3).sum+(ls.map Leg4.e3).sum+(ls.map Leg4.v1).sum+(ls.map Leg4.v2).sum) +
      (h+(ls.map Leg4.e1).sum+(ls.map Leg4.v3).sum+(ls.map Leg4.e3).sum+(ls.map Leg4.v1).sum+(ls.map Leg4.v2).sum+(ls.map Leg4.e2).sum+(ls.map Leg4.e4).sum) + h =
      4*(h+(ls.map Leg4.e1).sum+(ls.map Leg4.v3).sum+(ls.map Leg4.e3).sum+(ls.map Leg4.v1).sum+(ls.map Leg4.v2).sum+(ls.map Leg4.e2).sum+(ls.map Leg4.e4).sum+(ls.map Leg4.v4).sum) := by
    have hm := congrArg (fun x : Nat => x*(h+(ls.map Leg4.e1).sum)) hc
    simp only [Nat.add_mul,Nat.mul_add,Nat.mul_assoc] at hm ⊢
    have ht := congrArg (fun x : Nat => k*x) hh
    simp only [Nat.mul_add] at ht
    omega
  have hmul := Nat.mul_le_mul_left c p1
  have hpoly : 2 + c*((1+k)*(1+k+1)) + 2*((1+k+k)*(1+k+k+1)) +
       (1+k+k+k+k)*(1+k+k+k+k+1) + (1+k+k+k+k+k)*(1+k+k+k+k+k+1) +
       (1+k+k+k+k+k+k+k)*(1+k+k+k+k+k+k+k+1) ≤ 4*((8*k+1)*(8*k+2)) := by
    have he := congrArg (fun x : Nat => 2*x) heq
    grind
  have hh1 := congrArg (fun x : Nat => x*((1+k)*(1+k+1))) hc
  have hk2 := Nat.mul_le_mul_right k hk
  have hk3 := Nat.mul_le_mul_right (k*k) hk
  grind


theorem witness3_3 : ∃ h A B ls, Two3 3 h A B ls := by
  refine ⟨4, 29, 24, [
    ⟨1, 8, 5, 15, 16, 19⟩,
    ⟨13, 9, 6, 2, 14, 18⟩,
    ⟨11, 10, 7, 3, 12, 17⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_4 : ∃ h A B ls, Two3 4 h A B ls := by
  refine ⟨13, 52, 30, [
    ⟨1, 9, 22, 20, 21, 8⟩,
    ⟨18, 10, 23, 2, 19, 7⟩,
    ⟨16, 11, 24, 3, 17, 6⟩,
    ⟨4, 12, 25, 14, 15, 5⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_5 : ∃ h A B ls, Two3 5 h A B ls := by
  refine ⟨6, 45, 38, [
    ⟨25, 12, 7, 1, 26, 31⟩,
    ⟨2, 13, 8, 23, 24, 30⟩,
    ⟨3, 14, 9, 21, 22, 29⟩,
    ⟨4, 15, 10, 19, 20, 28⟩,
    ⟨5, 16, 11, 17, 18, 27⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_6 : ∃ h A B ls, Two3 6 h A B ls := by
  refine ⟨7, 77, 45, [
    ⟨1, 14, 32, 30, 31, 13⟩,
    ⟨28, 15, 33, 2, 29, 12⟩,
    ⟨26, 16, 34, 3, 27, 11⟩,
    ⟨4, 17, 35, 24, 25, 10⟩,
    ⟨5, 18, 36, 22, 23, 9⟩,
    ⟨6, 19, 37, 20, 21, 8⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_7 : ∃ h A B ls, Two3 7 h A B ls := by
  refine ⟨8, 61, 52, [
    ⟨1, 16, 9, 35, 36, 43⟩,
    ⟨2, 17, 10, 33, 34, 42⟩,
    ⟨3, 18, 11, 31, 32, 41⟩,
    ⟨29, 19, 12, 4, 30, 40⟩,
    ⟨5, 20, 13, 27, 28, 39⟩,
    ⟨6, 21, 14, 25, 26, 38⟩,
    ⟨7, 22, 15, 23, 24, 37⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_8 : ∃ h A B ls, Two3 8 h A B ls := by
  refine ⟨9, 69, 59, [
    ⟨1, 18, 10, 40, 41, 49⟩,
    ⟨2, 19, 11, 38, 39, 48⟩,
    ⟨3, 20, 12, 36, 37, 47⟩,
    ⟨4, 21, 13, 34, 35, 46⟩,
    ⟨5, 22, 14, 32, 33, 45⟩,
    ⟨30, 23, 15, 6, 31, 44⟩,
    ⟨7, 24, 16, 28, 29, 43⟩,
    ⟨8, 25, 17, 26, 27, 42⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_9 : ∃ h A B ls, Two3 9 h A B ls := by
  refine ⟨10, 113, 66, [
    ⟨1, 20, 47, 45, 46, 19⟩,
    ⟨2, 21, 48, 43, 44, 18⟩,
    ⟨3, 22, 49, 41, 42, 17⟩,
    ⟨4, 23, 50, 39, 40, 16⟩,
    ⟨37, 24, 51, 5, 38, 15⟩,
    ⟨6, 25, 52, 35, 36, 14⟩,
    ⟨33, 26, 53, 7, 34, 13⟩,
    ⟨8, 27, 54, 31, 32, 12⟩,
    ⟨9, 28, 55, 29, 30, 11⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_10 : ∃ h A B ls, Two3 10 h A B ls := by
  refine ⟨11, 125, 73, [
    ⟨1, 22, 52, 50, 51, 21⟩,
    ⟨2, 23, 53, 48, 49, 20⟩,
    ⟨3, 24, 54, 46, 47, 19⟩,
    ⟨4, 25, 55, 44, 45, 18⟩,
    ⟨5, 26, 56, 42, 43, 17⟩,
    ⟨6, 27, 57, 40, 41, 16⟩,
    ⟨38, 28, 58, 7, 39, 15⟩,
    ⟨36, 29, 59, 8, 37, 14⟩,
    ⟨9, 30, 60, 34, 35, 13⟩,
    ⟨10, 31, 61, 32, 33, 12⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_11 : ∃ h A B ls, Two3 11 h A B ls := by
  refine ⟨34, 136, 79, [
    ⟨1, 23, 57, 55, 56, 22⟩,
    ⟨2, 24, 58, 53, 54, 21⟩,
    ⟨3, 25, 59, 51, 52, 20⟩,
    ⟨4, 26, 60, 49, 50, 19⟩,
    ⟨5, 27, 61, 47, 48, 18⟩,
    ⟨6, 28, 62, 45, 46, 17⟩,
    ⟨43, 29, 63, 7, 44, 16⟩,
    ⟨8, 30, 64, 41, 42, 15⟩,
    ⟨9, 31, 65, 39, 40, 14⟩,
    ⟨10, 32, 66, 37, 38, 13⟩,
    ⟨11, 33, 67, 35, 36, 12⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_12 : ∃ h A B ls, Two3 12 h A B ls := by
  refine ⟨13, 149, 87, [
    ⟨1, 26, 62, 60, 61, 25⟩,
    ⟨2, 27, 63, 58, 59, 24⟩,
    ⟨3, 28, 64, 56, 57, 23⟩,
    ⟨4, 29, 65, 54, 55, 22⟩,
    ⟨5, 30, 66, 52, 53, 21⟩,
    ⟨6, 31, 67, 50, 51, 20⟩,
    ⟨7, 32, 68, 48, 49, 19⟩,
    ⟨8, 33, 69, 46, 47, 18⟩,
    ⟨9, 34, 70, 44, 45, 17⟩,
    ⟨42, 35, 71, 10, 43, 16⟩,
    ⟨11, 36, 72, 40, 41, 15⟩,
    ⟨38, 37, 73, 12, 39, 14⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_13 : ∃ h A B ls, Two3 13 h A B ls := by
  refine ⟨14, 148, 107, [
    ⟨1, 67, 41, 39, 40, 66⟩,
    ⟨2, 68, 42, 37, 38, 65⟩,
    ⟨3, 69, 43, 35, 36, 64⟩,
    ⟨4, 70, 44, 33, 34, 63⟩,
    ⟨5, 71, 45, 31, 32, 62⟩,
    ⟨29, 72, 46, 6, 30, 61⟩,
    ⟨27, 73, 47, 7, 28, 60⟩,
    ⟨8, 74, 48, 25, 26, 59⟩,
    ⟨9, 75, 49, 23, 24, 58⟩,
    ⟨10, 76, 50, 21, 22, 57⟩,
    ⟨11, 77, 51, 19, 20, 56⟩,
    ⟨12, 78, 52, 17, 18, 55⟩,
    ⟨13, 79, 53, 15, 16, 54⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_14 : ∃ h A B ls, Two3 14 h A B ls := by
  refine ⟨15, 159, 115, [
    ⟨1, 72, 44, 42, 43, 71⟩,
    ⟨2, 73, 45, 40, 41, 70⟩,
    ⟨3, 74, 46, 38, 39, 69⟩,
    ⟨4, 75, 47, 36, 37, 68⟩,
    ⟨5, 76, 48, 34, 35, 67⟩,
    ⟨6, 77, 49, 32, 33, 66⟩,
    ⟨7, 78, 50, 30, 31, 65⟩,
    ⟨8, 79, 51, 28, 29, 64⟩,
    ⟨26, 80, 52, 9, 27, 63⟩,
    ⟨24, 81, 53, 10, 25, 62⟩,
    ⟨11, 82, 54, 22, 23, 61⟩,
    ⟨20, 83, 55, 12, 21, 60⟩,
    ⟨13, 84, 56, 18, 19, 59⟩,
    ⟨14, 85, 57, 16, 17, 58⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_15 : ∃ h A B ls, Two3 15 h A B ls := by
  refine ⟨16, 170, 123, [
    ⟨1, 77, 47, 45, 46, 76⟩,
    ⟨2, 78, 48, 43, 44, 75⟩,
    ⟨3, 79, 49, 41, 42, 74⟩,
    ⟨4, 80, 50, 39, 40, 73⟩,
    ⟨5, 81, 51, 37, 38, 72⟩,
    ⟨6, 82, 52, 35, 36, 71⟩,
    ⟨7, 83, 53, 33, 34, 70⟩,
    ⟨8, 84, 54, 31, 32, 69⟩,
    ⟨29, 85, 55, 9, 30, 68⟩,
    ⟨10, 86, 56, 27, 28, 67⟩,
    ⟨25, 87, 57, 11, 26, 66⟩,
    ⟨12, 88, 58, 23, 24, 65⟩,
    ⟨13, 89, 59, 21, 22, 64⟩,
    ⟨14, 90, 60, 19, 20, 63⟩,
    ⟨15, 91, 61, 17, 18, 62⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_16 : ∃ h A B ls, Two3 16 h A B ls := by
  refine ⟨17, 181, 131, [
    ⟨1, 82, 50, 48, 49, 81⟩,
    ⟨2, 83, 51, 46, 47, 80⟩,
    ⟨3, 84, 52, 44, 45, 79⟩,
    ⟨4, 85, 53, 42, 43, 78⟩,
    ⟨5, 86, 54, 40, 41, 77⟩,
    ⟨6, 87, 55, 38, 39, 76⟩,
    ⟨7, 88, 56, 36, 37, 75⟩,
    ⟨8, 89, 57, 34, 35, 74⟩,
    ⟨9, 90, 58, 32, 33, 73⟩,
    ⟨10, 91, 59, 30, 31, 72⟩,
    ⟨28, 92, 60, 11, 29, 71⟩,
    ⟨12, 93, 61, 26, 27, 70⟩,
    ⟨24, 94, 62, 13, 25, 69⟩,
    ⟨14, 95, 63, 22, 23, 68⟩,
    ⟨15, 96, 64, 20, 21, 67⟩,
    ⟨16, 97, 65, 18, 19, 66⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_17 : ∃ h A B ls, Two3 17 h A B ls := by
  refine ⟨18, 192, 139, [
    ⟨1, 87, 53, 51, 52, 86⟩,
    ⟨2, 88, 54, 49, 50, 85⟩,
    ⟨3, 89, 55, 47, 48, 84⟩,
    ⟨4, 90, 56, 45, 46, 83⟩,
    ⟨5, 91, 57, 43, 44, 82⟩,
    ⟨6, 92, 58, 41, 42, 81⟩,
    ⟨7, 93, 59, 39, 40, 80⟩,
    ⟨8, 94, 60, 37, 38, 79⟩,
    ⟨9, 95, 61, 35, 36, 78⟩,
    ⟨10, 96, 62, 33, 34, 77⟩,
    ⟨11, 97, 63, 31, 32, 76⟩,
    ⟨12, 98, 64, 29, 30, 75⟩,
    ⟨13, 99, 65, 27, 28, 74⟩,
    ⟨25, 100, 66, 14, 26, 73⟩,
    ⟨23, 101, 67, 15, 24, 72⟩,
    ⟨16, 102, 68, 21, 22, 71⟩,
    ⟨19, 103, 69, 17, 20, 70⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_18 : ∃ h A B ls, Two3 18 h A B ls := by
  refine ⟨19, 203, 147, [
    ⟨1, 92, 56, 54, 55, 91⟩,
    ⟨2, 93, 57, 52, 53, 90⟩,
    ⟨3, 94, 58, 50, 51, 89⟩,
    ⟨4, 95, 59, 48, 49, 88⟩,
    ⟨5, 96, 60, 46, 47, 87⟩,
    ⟨6, 97, 61, 44, 45, 86⟩,
    ⟨7, 98, 62, 42, 43, 85⟩,
    ⟨8, 99, 63, 40, 41, 84⟩,
    ⟨9, 100, 64, 38, 39, 83⟩,
    ⟨10, 101, 65, 36, 37, 82⟩,
    ⟨11, 102, 66, 34, 35, 81⟩,
    ⟨12, 103, 67, 32, 33, 80⟩,
    ⟨13, 104, 68, 30, 31, 79⟩,
    ⟨14, 105, 69, 28, 29, 78⟩,
    ⟨15, 106, 70, 26, 27, 77⟩,
    ⟨24, 107, 71, 16, 25, 76⟩,
    ⟨22, 108, 72, 17, 23, 75⟩,
    ⟨18, 109, 73, 20, 21, 74⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_19 : ∃ h A B ls, Two3 19 h A B ls := by
  refine ⟨20, 233, 155, [
    ⟨1, 97, 78, 57, 58, 77⟩,
    ⟨2, 98, 79, 55, 56, 76⟩,
    ⟨3, 99, 80, 53, 54, 75⟩,
    ⟨4, 100, 81, 51, 52, 74⟩,
    ⟨5, 101, 82, 49, 50, 73⟩,
    ⟨6, 102, 83, 47, 48, 72⟩,
    ⟨7, 103, 84, 45, 46, 71⟩,
    ⟨8, 104, 85, 43, 44, 70⟩,
    ⟨9, 105, 86, 41, 42, 69⟩,
    ⟨10, 106, 87, 39, 40, 68⟩,
    ⟨11, 107, 88, 37, 38, 67⟩,
    ⟨35, 108, 89, 12, 36, 66⟩,
    ⟨13, 109, 90, 33, 34, 65⟩,
    ⟨14, 110, 91, 31, 32, 64⟩,
    ⟨15, 111, 92, 29, 30, 63⟩,
    ⟨16, 112, 93, 27, 28, 62⟩,
    ⟨17, 113, 94, 25, 26, 61⟩,
    ⟨18, 114, 95, 23, 24, 60⟩,
    ⟨19, 115, 96, 21, 22, 59⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_20 : ∃ h A B ls, Two3 20 h A B ls := by
  refine ⟨21, 245, 163, [
    ⟨1, 102, 82, 60, 61, 81⟩,
    ⟨2, 103, 83, 58, 59, 80⟩,
    ⟨3, 104, 84, 56, 57, 79⟩,
    ⟨4, 105, 85, 54, 55, 78⟩,
    ⟨5, 106, 86, 52, 53, 77⟩,
    ⟨6, 107, 87, 50, 51, 76⟩,
    ⟨7, 108, 88, 48, 49, 75⟩,
    ⟨8, 109, 89, 46, 47, 74⟩,
    ⟨9, 110, 90, 44, 45, 73⟩,
    ⟨10, 111, 91, 42, 43, 72⟩,
    ⟨11, 112, 92, 40, 41, 71⟩,
    ⟨12, 113, 93, 38, 39, 70⟩,
    ⟨13, 114, 94, 36, 37, 69⟩,
    ⟨14, 115, 95, 34, 35, 68⟩,
    ⟨15, 116, 96, 32, 33, 67⟩,
    ⟨30, 117, 97, 16, 31, 66⟩,
    ⟨17, 118, 98, 28, 29, 65⟩,
    ⟨18, 119, 99, 26, 27, 64⟩,
    ⟨19, 120, 100, 24, 25, 63⟩,
    ⟨20, 121, 101, 22, 23, 62⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_21 : ∃ h A B ls, Two3 21 h A B ls := by
  refine ⟨19, 254, 154, [
    ⟨15, 115, 35, 24, 104, 119⟩,
    ⟨21, 94, 123, 39, 37, 31⟩,
    ⟨6, 98, 51, 50, 105, 103⟩,
    ⟨7, 102, 120, 45, 32, 34⟩,
    ⟨11, 61, 124, 82, 69, 30⟩,
    ⟨20, 44, 88, 90, 122, 66⟩,
    ⟨8, 93, 112, 53, 49, 42⟩,
    ⟨3, 81, 74, 70, 99, 80⟩,
    ⟨4, 110, 92, 40, 52, 62⟩,
    ⟨23, 63, 118, 68, 73, 36⟩,
    ⟨18, 22, 106, 114, 126, 48⟩,
    ⟨10, 79, 58, 65, 117, 96⟩,
    ⟨1, 125, 100, 28, 29, 54⟩,
    ⟨14, 55, 108, 85, 91, 46⟩,
    ⟨13, 77, 121, 64, 56, 33⟩,
    ⟨17, 111, 71, 26, 72, 83⟩,
    ⟨16, 113, 57, 25, 84, 97⟩,
    ⟨12, 75, 78, 67, 101, 76⟩,
    ⟨2, 43, 116, 109, 95, 38⟩,
    ⟨9, 86, 127, 59, 41, 27⟩,
    ⟨5, 60, 107, 89, 87, 47⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_22 : ∃ h A B ls, Two3 22 h A B ls := by
  refine ⟨2, 282, 156, [
    ⟨22, 95, 106, 39, 81, 50⟩,
    ⟨13, 112, 132, 31, 38, 24⟩,
    ⟨21, 76, 107, 59, 99, 49⟩,
    ⟨4, 127, 84, 25, 71, 72⟩,
    ⟨7, 32, 128, 117, 122, 28⟩,
    ⟨11, 57, 110, 88, 115, 46⟩,
    ⟨29, 37, 121, 90, 124, 35⟩,
    ⟨3, 42, 126, 111, 114, 30⟩,
    ⟨20, 102, 113, 34, 67, 43⟩,
    ⟨5, 118, 103, 33, 61, 53⟩,
    ⟨14, 119, 100, 23, 63, 56⟩,
    ⟨18, 93, 58, 45, 131, 98⟩,
    ⟨19, 89, 73, 48, 120, 83⟩,
    ⟨15, 105, 92, 36, 85, 64⟩,
    ⟨16, 86, 130, 54, 66, 26⟩,
    ⟨8, 97, 60, 51, 125, 96⟩,
    ⟨10, 68, 91, 78, 123, 65⟩,
    ⟨17, 87, 116, 52, 79, 40⟩,
    ⟨9, 77, 101, 70, 104, 55⟩,
    ⟨12, 75, 74, 69, 133, 82⟩,
    ⟨6, 109, 129, 41, 44, 27⟩,
    ⟨1, 108, 94, 47, 80, 62⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_23 : ∃ h A B ls, Two3 23 h A B ls := by
  refine ⟨3, 302, 161, [
    ⟨20, 106, 131, 35, 65, 30⟩,
    ⟨24, 39, 127, 98, 136, 34⟩,
    ⟨25, 89, 116, 47, 97, 45⟩,
    ⟨18, 61, 108, 82, 133, 53⟩,
    ⟨12, 117, 102, 32, 83, 59⟩,
    ⟨8, 84, 128, 69, 90, 33⟩,
    ⟨10, 46, 118, 105, 138, 43⟩,
    ⟨14, 120, 132, 27, 50, 29⟩,
    ⟨17, 80, 107, 64, 115, 54⟩,
    ⟨16, 101, 125, 44, 76, 36⟩,
    ⟨15, 60, 123, 86, 119, 38⟩,
    ⟨13, 71, 109, 77, 122, 52⟩,
    ⟨1, 137, 62, 23, 103, 99⟩,
    ⟨6, 100, 124, 55, 78, 37⟩,
    ⟨22, 81, 130, 58, 91, 31⟩,
    ⟨7, 126, 104, 28, 72, 57⟩,
    ⟨19, 79, 110, 63, 113, 51⟩,
    ⟨5, 114, 121, 42, 67, 40⟩,
    ⟨9, 111, 95, 41, 96, 66⟩,
    ⟨2, 85, 88, 74, 129, 73⟩,
    ⟨21, 92, 135, 48, 75, 26⟩,
    ⟨11, 56, 112, 94, 134, 49⟩,
    ⟨4, 70, 93, 87, 139, 68⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness3_24 : ∃ h A B ls, Two3 24 h A B ls := by
  refine ⟨16, 325, 171, [
    ⟨12, 117, 130, 42, 78, 41⟩,
    ⟨10, 93, 106, 68, 126, 65⟩,
    ⟨14, 110, 96, 47, 119, 75⟩,
    ⟨18, 92, 144, 61, 89, 27⟩,
    ⟨1, 131, 111, 39, 83, 60⟩,
    ⟨5, 138, 107, 28, 80, 64⟩,
    ⟨23, 66, 116, 82, 143, 55⟩,
    ⟨15, 87, 123, 69, 115, 48⟩,
    ⟨7, 124, 128, 40, 73, 43⟩,
    ⟨19, 99, 90, 53, 136, 81⟩,
    ⟨4, 118, 74, 49, 133, 97⟩,
    ⟨11, 103, 127, 57, 95, 44⟩,
    ⟨21, 105, 134, 45, 86, 37⟩,
    ⟨17, 100, 140, 54, 85, 31⟩,
    ⟨24, 88, 108, 59, 129, 63⟩,
    ⟨8, 101, 145, 62, 79, 26⟩,
    ⟨9, 104, 137, 58, 84, 34⟩,
    ⟨20, 113, 121, 38, 91, 50⟩,
    ⟨13, 122, 94, 36, 109, 77⟩,
    ⟨2, 102, 125, 67, 98, 46⟩,
    ⟨6, 132, 141, 33, 52, 30⟩,
    ⟨25, 70, 120, 76, 135, 51⟩,
    ⟨22, 114, 139, 35, 72, 32⟩,
    ⟨3, 112, 142, 56, 71, 29⟩
  ], ?_⟩
  apply intro3 <;> first | rfl | decide

theorem witness4_3 : ∃ h A B ls, Two4 3 h A B ls := by
  refine ⟨7, 39, 38, [
    ⟨5, 25, 3, 17, 8, 11, 18, 22⟩,
    ⟨14, 23, 10, 19, 1, 6, 9, 20⟩,
    ⟨13, 21, 2, 24, 4, 16, 12, 15⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_4 : ∃ h A B ls, Two4 4 h A B ls := by
  refine ⟨9, 49, 50, [
    ⟨5, 17, 20, 22, 28, 12, 8, 27⟩,
    ⟨1, 25, 13, 30, 24, 11, 7, 19⟩,
    ⟨2, 33, 6, 23, 15, 10, 21, 26⟩,
    ⟨32, 4, 29, 18, 14, 16, 3, 31⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_5 : ∃ h A B ls, Two4 5 h A B ls := by
  refine ⟨16, 63, 58, [
    ⟨10, 37, 9, 27, 11, 17, 22, 36⟩,
    ⟨12, 38, 7, 28, 8, 18, 23, 35⟩,
    ⟨6, 39, 5, 29, 13, 19, 24, 34⟩,
    ⟨4, 40, 3, 30, 14, 20, 25, 33⟩,
    ⟨15, 41, 1, 31, 2, 21, 26, 32⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_6 : ∃ h A B ls, Two4 6 h A B ls := by
  refine ⟨19, 75, 69, [
    ⟨13, 44, 11, 32, 12, 20, 26, 43⟩,
    ⟨10, 45, 9, 33, 14, 21, 27, 42⟩,
    ⟨8, 46, 7, 34, 15, 22, 28, 41⟩,
    ⟨6, 47, 5, 35, 16, 23, 29, 40⟩,
    ⟨17, 48, 3, 36, 4, 24, 30, 39⟩,
    ⟨2, 49, 1, 37, 18, 25, 31, 38⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_7 : ∃ h A B ls, Two4 7 h A B ls := by
  refine ⟨50, 78, 72, [
    ⟨1, 20, 22, 29, 51, 36, 21, 49⟩,
    ⟨2, 18, 23, 30, 52, 37, 19, 48⟩,
    ⟨3, 16, 24, 31, 53, 38, 17, 47⟩,
    ⟨4, 14, 25, 32, 54, 39, 15, 46⟩,
    ⟨5, 12, 26, 33, 55, 40, 13, 45⟩,
    ⟨6, 10, 27, 34, 56, 41, 11, 44⟩,
    ⟨7, 8, 28, 35, 57, 42, 9, 43⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_8 : ∃ h A B ls, Two4 8 h A B ls := by
  refine ⟨6, 92, 94, [
    ⟨25, 16, 50, 32, 53, 26, 12, 60⟩,
    ⟨11, 20, 23, 64, 63, 49, 7, 28⟩,
    ⟨8, 42, 36, 45, 44, 14, 13, 47⟩,
    ⟨10, 43, 3, 62, 41, 46, 29, 30⟩,
    ⟨5, 56, 19, 38, 33, 17, 37, 54⟩,
    ⟨4, 51, 1, 34, 39, 40, 59, 58⟩,
    ⟨2, 35, 9, 61, 57, 48, 24, 31⟩,
    ⟨21, 18, 52, 27, 55, 22, 15, 65⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_9 : ∃ h A B ls, Two4 9 h A B ls := by
  refine ⟨16, 98, 102, [
    ⟨13, 17, 15, 34, 72, 66, 53, 64⟩,
    ⟨3, 28, 25, 37, 71, 45, 40, 61⟩,
    ⟨20, 55, 12, 36, 27, 31, 54, 62⟩,
    ⟨10, 22, 9, 35, 70, 67, 58, 63⟩,
    ⟨4, 33, 46, 42, 65, 19, 14, 56⟩,
    ⟨5, 38, 39, 57, 59, 21, 6, 41⟩,
    ⟨2, 49, 23, 68, 51, 26, 11, 30⟩,
    ⟨7, 43, 8, 50, 52, 47, 44, 48⟩,
    ⟨18, 24, 1, 69, 60, 73, 32, 29⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_10 : ∃ h A B ls, Two4 10 h A B ls := by
  refine ⟨38, 117, 123, [
    ⟨5, 68, 15, 48, 50, 34, 60, 69⟩,
    ⟨1, 66, 31, 81, 56, 20, 11, 36⟩,
    ⟨6, 43, 23, 78, 74, 51, 22, 39⟩,
    ⟨13, 46, 16, 80, 64, 55, 27, 37⟩,
    ⟨4, 79, 26, 73, 40, 12, 24, 44⟩,
    ⟨9, 53, 2, 45, 61, 62, 76, 72⟩,
    ⟨17, 77, 30, 65, 29, 10, 28, 52⟩,
    ⟨3, 49, 35, 63, 71, 33, 25, 54⟩,
    ⟨7, 41, 57, 58, 75, 19, 8, 59⟩,
    ⟨14, 67, 32, 70, 42, 18, 21, 47⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_11 : ∃ h A B ls, Two4 11 h A B ls := by
  refine ⟨5, 126, 129, [
    ⟨6, 42, 8, 73, 81, 76, 48, 53⟩,
    ⟨2, 55, 62, 56, 72, 9, 11, 70⟩,
    ⟨10, 31, 26, 43, 88, 69, 60, 83⟩,
    ⟨3, 68, 19, 74, 58, 39, 36, 52⟩,
    ⟨4, 87, 7, 77, 38, 32, 45, 49⟩,
    ⟨17, 28, 34, 44, 84, 64, 51, 82⟩,
    ⟨21, 75, 22, 41, 33, 29, 66, 85⟩,
    ⟨14, 35, 79, 37, 80, 12, 13, 89⟩,
    ⟨1, 57, 15, 67, 71, 54, 47, 59⟩,
    ⟨16, 50, 46, 65, 63, 30, 18, 61⟩,
    ⟨27, 78, 23, 86, 24, 25, 20, 40⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_12 : ∃ h A B ls, Two4 12 h A B ls := by
  refine ⟨21, 145, 137, [
    ⟨5, 97, 45, 53, 35, 3, 39, 92⟩,
    ⟨15, 66, 10, 55, 56, 69, 72, 90⟩,
    ⟨7, 42, 14, 91, 88, 89, 32, 54⟩,
    ⟨16, 38, 28, 87, 83, 79, 22, 58⟩,
    ⟨4, 57, 75, 60, 76, 13, 2, 85⟩,
    ⟨9, 48, 50, 68, 80, 47, 19, 77⟩,
    ⟨6, 95, 23, 49, 36, 27, 65, 96⟩,
    ⟨30, 82, 26, 94, 25, 37, 17, 51⟩,
    ⟨12, 81, 33, 61, 44, 31, 43, 84⟩,
    ⟨8, 70, 29, 74, 59, 46, 34, 71⟩,
    ⟨1, 63, 20, 93, 73, 62, 24, 52⟩,
    ⟨11, 40, 41, 78, 86, 64, 18, 67⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_13 : ∃ h A B ls, Two4 13 h A B ls := by
  refine ⟨7, 152, 149, [
    ⟨20, 33, 32, 91, 96, 87, 26, 61⟩,
    ⟨14, 42, 40, 79, 93, 70, 30, 73⟩,
    ⟨6, 88, 36, 102, 55, 28, 11, 50⟩,
    ⟨1, 43, 84, 62, 105, 25, 3, 90⟩,
    ⟨2, 48, 65, 49, 99, 39, 35, 103⟩,
    ⟨8, 37, 18, 80, 104, 97, 51, 72⟩,
    ⟨5, 85, 44, 71, 59, 23, 34, 81⟩,
    ⟨12, 68, 21, 74, 69, 63, 54, 78⟩,
    ⟨4, 89, 53, 58, 56, 10, 38, 94⟩,
    ⟨27, 24, 82, 52, 98, 46, 15, 100⟩,
    ⟨17, 101, 29, 75, 31, 22, 45, 77⟩,
    ⟨13, 76, 9, 57, 60, 67, 83, 95⟩,
    ⟨16, 41, 64, 66, 92, 47, 19, 86⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_14 : ∃ h A B ls, Two4 14 h A B ls := by
  refine ⟨1, 171, 155, [
    ⟨22, 55, 35, 86, 78, 81, 34, 85⟩,
    ⟨8, 57, 38, 98, 90, 76, 19, 73⟩,
    ⟨11, 37, 47, 69, 107, 87, 39, 102⟩,
    ⟨14, 40, 67, 82, 101, 64, 6, 89⟩,
    ⟨20, 84, 41, 105, 51, 46, 9, 66⟩,
    ⟨13, 65, 26, 96, 77, 80, 33, 75⟩,
    ⟨36, 103, 50, 88, 16, 18, 17, 83⟩,
    ⟨10, 52, 60, 74, 93, 59, 21, 97⟩,
    ⟨15, 28, 30, 71, 112, 113, 54, 100⟩,
    ⟨7, 95, 49, 63, 53, 27, 43, 108⟩,
    ⟨4, 45, 68, 62, 106, 58, 25, 109⟩,
    ⟨3, 104, 44, 99, 48, 23, 12, 72⟩,
    ⟨5, 56, 24, 61, 94, 91, 70, 110⟩,
    ⟨2, 111, 31, 92, 42, 29, 32, 79⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_15 : ∃ h A B ls, Two4 15 h A B ls := by
  refine ⟨6, 190, 163, [
    ⟨4, 113, 47, 104, 46, 30, 12, 86⟩,
    ⟨7, 61, 52, 98, 95, 77, 13, 92⟩,
    ⟨21, 69, 28, 90, 73, 93, 45, 100⟩,
    ⟨36, 59, 49, 89, 68, 82, 25, 101⟩,
    ⟨19, 121, 27, 78, 23, 42, 58, 112⟩,
    ⟨8, 117, 18, 110, 38, 55, 35, 80⟩,
    ⟨33, 108, 16, 107, 22, 66, 40, 83⟩,
    ⟨2, 85, 14, 87, 76, 91, 62, 103⟩,
    ⟨9, 94, 57, 74, 60, 39, 32, 116⟩,
    ⟨1, 97, 67, 79, 65, 26, 17, 111⟩,
    ⟨5, 114, 56, 70, 44, 20, 37, 120⟩,
    ⟨11, 53, 41, 88, 99, 96, 34, 102⟩,
    ⟨3, 109, 31, 84, 51, 50, 48, 106⟩,
    ⟨10, 72, 64, 75, 81, 54, 24, 115⟩,
    ⟨15, 43, 29, 71, 105, 118, 63, 119⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_16 : ∃ h A B ls, Two4 16 h A B ls := by
  refine ⟨16, 186, 185, [
    ⟨1, 63, 19, 85, 121, 104, 81, 101⟩,
    ⟨4, 58, 34, 122, 123, 94, 29, 64⟩,
    ⟨9, 67, 97, 74, 109, 22, 14, 112⟩,
    ⟨24, 33, 40, 80, 128, 113, 65, 106⟩,
    ⟨5, 89, 38, 129, 91, 59, 18, 57⟩,
    ⟨21, 62, 32, 111, 102, 92, 42, 75⟩,
    ⟨8, 117, 30, 110, 60, 39, 45, 76⟩,
    ⟨6, 53, 107, 68, 126, 26, 10, 118⟩,
    ⟨13, 124, 15, 114, 48, 47, 56, 72⟩,
    ⟨2, 93, 20, 86, 90, 73, 79, 100⟩,
    ⟨27, 50, 54, 88, 108, 82, 43, 98⟩,
    ⟨12, 77, 84, 66, 96, 25, 35, 120⟩,
    ⟨17, 119, 36, 71, 49, 31, 78, 115⟩,
    ⟨7, 83, 52, 87, 95, 51, 46, 99⟩,
    ⟨3, 55, 28, 116, 127, 103, 41, 70⟩,
    ⟨11, 105, 37, 125, 69, 44, 23, 61⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_17 : ∃ h A B ls, Two4 17 h A B ls := by
  refine ⟨25, 195, 189, [
    ⟨22, 39, 35, 110, 128, 121, 44, 85⟩,
    ⟨16, 67, 74, 102, 106, 54, 13, 93⟩,
    ⟨9, 88, 36, 91, 92, 71, 62, 104⟩,
    ⟨2, 122, 20, 105, 65, 53, 64, 90⟩,
    ⟨6, 56, 84, 59, 127, 55, 46, 136⟩,
    ⟨4, 66, 43, 108, 119, 86, 38, 87⟩,
    ⟨1, 137, 31, 75, 51, 27, 83, 120⟩,
    ⟨7, 101, 49, 117, 81, 45, 23, 78⟩,
    ⟨10, 76, 30, 82, 103, 89, 77, 113⟩,
    ⟨11, 69, 15, 80, 109, 111, 94, 115⟩,
    ⟨3, 118, 63, 98, 68, 14, 28, 97⟩,
    ⟨5, 132, 37, 79, 52, 26, 73, 116⟩,
    ⟨18, 42, 29, 60, 129, 124, 100, 135⟩,
    ⟨17, 131, 24, 70, 41, 40, 95, 125⟩,
    ⟨8, 48, 21, 61, 133, 126, 107, 134⟩,
    ⟨19, 112, 33, 99, 58, 50, 57, 96⟩,
    ⟨12, 47, 34, 123, 130, 114, 32, 72⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_18 : ∃ h A B ls, Two4 18 h A B ls := by
  refine ⟨31, 220, 200, [
    ⟨18, 121, 73, 105, 61, 26, 22, 115⟩,
    ⟨1, 65, 36, 139, 134, 119, 25, 81⟩,
    ⟨20, 70, 78, 90, 110, 72, 32, 130⟩,
    ⟨11, 107, 34, 125, 82, 79, 41, 95⟩,
    ⟨5, 131, 43, 118, 64, 46, 39, 102⟩,
    ⟨17, 40, 80, 111, 143, 100, 9, 109⟩,
    ⟨6, 49, 48, 122, 145, 123, 30, 98⟩,
    ⟨15, 99, 59, 96, 86, 62, 45, 124⟩,
    ⟨3, 55, 71, 87, 142, 94, 42, 133⟩,
    ⟨14, 69, 60, 88, 117, 91, 52, 132⟩,
    ⟨2, 97, 56, 116, 101, 67, 28, 104⟩,
    ⟨13, 136, 47, 137, 51, 37, 16, 83⟩,
    ⟨10, 113, 50, 106, 77, 57, 44, 114⟩,
    ⟨23, 103, 84, 92, 74, 33, 24, 128⟩,
    ⟨7, 53, 38, 135, 140, 129, 27, 85⟩,
    ⟨8, 126, 19, 127, 66, 75, 54, 93⟩,
    ⟨12, 68, 63, 108, 120, 89, 29, 112⟩,
    ⟨4, 58, 21, 144, 138, 141, 35, 76⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_19 : ∃ h A B ls, Two4 19 h A B ls := by
  refine ⟨20, 226, 203, [
    ⟨4, 55, 26, 132, 144, 145, 45, 94⟩,
    ⟨14, 60, 25, 140, 129, 141, 38, 86⟩,
    ⟨9, 67, 42, 92, 127, 117, 69, 134⟩,
    ⟨17, 133, 49, 73, 53, 44, 81, 153⟩,
    ⟨10, 146, 32, 128, 47, 48, 43, 98⟩,
    ⟨5, 152, 41, 101, 46, 33, 61, 125⟩,
    ⟨29, 75, 56, 88, 99, 95, 59, 138⟩,
    ⟨24, 57, 21, 118, 122, 148, 64, 108⟩,
    ⟨2, 70, 37, 143, 131, 119, 23, 83⟩,
    ⟨16, 74, 36, 139, 113, 116, 28, 87⟩,
    ⟨7, 107, 22, 91, 89, 97, 90, 135⟩,
    ⟨15, 78, 34, 150, 110, 114, 19, 76⟩,
    ⟨13, 39, 51, 84, 151, 136, 68, 142⟩,
    ⟨11, 130, 66, 106, 62, 30, 31, 120⟩,
    ⟨12, 112, 18, 100, 79, 96, 85, 126⟩,
    ⟨8, 115, 40, 105, 80, 71, 58, 121⟩,
    ⟨1, 109, 35, 103, 93, 82, 65, 123⟩,
    ⟨3, 63, 52, 124, 137, 111, 27, 102⟩,
    ⟨6, 50, 72, 77, 147, 104, 54, 149⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_20 : ∃ h A B ls, Two4 20 h A B ls := by
  refine ⟨16, 248, 219, [
    ⟨3, 85, 54, 122, 131, 109, 43, 126⟩,
    ⟨14, 61, 92, 103, 144, 95, 24, 145⟩,
    ⟨11, 125, 72, 113, 83, 51, 34, 135⟩,
    ⟨2, 107, 20, 91, 110, 121, 108, 157⟩,
    ⟨15, 139, 73, 111, 65, 36, 35, 137⟩,
    ⟨6, 147, 52, 99, 66, 49, 68, 149⟩,
    ⟨17, 78, 32, 120, 124, 138, 67, 128⟩,
    ⟨4, 140, 29, 133, 75, 79, 57, 115⟩,
    ⟨21, 152, 37, 112, 46, 59, 70, 136⟩,
    ⟨13, 100, 64, 116, 106, 84, 39, 132⟩,
    ⟨12, 80, 38, 159, 127, 130, 22, 89⟩,
    ⟨31, 117, 101, 90, 71, 30, 28, 158⟩,
    ⟨1, 142, 58, 134, 76, 48, 27, 114⟩,
    ⟨7, 56, 88, 87, 156, 104, 44, 161⟩,
    ⟨9, 141, 26, 143, 69, 81, 50, 105⟩,
    ⟨25, 41, 47, 98, 153, 160, 74, 150⟩,
    ⟨8, 129, 42, 154, 82, 77, 23, 94⟩,
    ⟨18, 148, 45, 155, 53, 55, 19, 93⟩,
    ⟨5, 96, 33, 146, 118, 119, 40, 102⟩,
    ⟨10, 123, 62, 97, 86, 63, 60, 151⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_21 : ∃ h A B ls, Two4 21 h A B ls := by
  refine ⟨8, 254, 227, [
    ⟨21, 86, 69, 113, 120, 99, 45, 141⟩,
    ⟨11, 110, 71, 132, 106, 73, 24, 122⟩,
    ⟨9, 93, 37, 152, 125, 124, 38, 102⟩,
    ⟨6, 59, 32, 160, 162, 163, 35, 94⟩,
    ⟨19, 91, 26, 85, 117, 137, 116, 169⟩,
    ⟨12, 60, 76, 89, 155, 118, 62, 165⟩,
    ⟨15, 151, 40, 133, 61, 63, 54, 121⟩,
    ⟨14, 52, 72, 87, 161, 130, 68, 167⟩,
    ⟨7, 81, 39, 166, 139, 134, 22, 88⟩,
    ⟨1, 144, 27, 96, 82, 83, 104, 158⟩,
    ⟨23, 148, 64, 97, 56, 42, 66, 157⟩,
    ⟨4, 55, 43, 153, 168, 156, 31, 101⟩,
    ⟨13, 136, 51, 143, 78, 67, 33, 111⟩,
    ⟨2, 75, 65, 105, 150, 114, 57, 149⟩,
    ⟨10, 159, 47, 146, 58, 48, 34, 108⟩,
    ⟨20, 115, 44, 154, 92, 95, 29, 100⟩,
    ⟨18, 80, 36, 145, 129, 138, 46, 109⟩,
    ⟨3, 77, 79, 123, 147, 98, 25, 131⟩,
    ⟨16, 127, 74, 112, 84, 53, 41, 142⟩,
    ⟨5, 119, 107, 90, 103, 28, 30, 164⟩,
    ⟨17, 70, 49, 128, 140, 135, 50, 126⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_22 : ∃ h A B ls, Two4 22 h A B ls := by
  refine ⟨11, 276, 241, [
    ⟨13, 132, 39, 157, 96, 105, 45, 119⟩,
    ⟨12, 87, 77, 104, 142, 112, 60, 172⟩,
    ⟨3, 70, 40, 146, 168, 166, 55, 130⟩,
    ⟨22, 141, 110, 103, 78, 25, 28, 173⟩,
    ⟨20, 174, 56, 124, 47, 46, 61, 152⟩,
    ⟨18, 122, 85, 125, 101, 69, 31, 151⟩,
    ⟨21, 155, 73, 111, 65, 48, 57, 165⟩,
    ⟨8, 102, 59, 149, 131, 115, 33, 127⟩,
    ⟨17, 88, 53, 147, 136, 135, 41, 129⟩,
    ⟨10, 177, 27, 117, 54, 72, 97, 159⟩,
    ⟨19, 164, 80, 118, 58, 32, 43, 158⟩,
    ⟨4, 144, 51, 123, 93, 81, 67, 153⟩,
    ⟨9, 140, 37, 169, 92, 99, 35, 107⟩,
    ⟨1, 106, 95, 120, 134, 75, 26, 156⟩,
    ⟨16, 175, 30, 148, 50, 71, 63, 128⟩,
    ⟨2, 68, 38, 137, 171, 170, 66, 139⟩,
    ⟨15, 150, 42, 109, 76, 84, 90, 167⟩,
    ⟨23, 154, 36, 143, 64, 86, 62, 133⟩,
    ⟨6, 161, 91, 116, 74, 24, 34, 160⟩,
    ⟨5, 138, 44, 114, 98, 94, 83, 162⟩,
    ⟨14, 145, 52, 100, 82, 79, 89, 176⟩,
    ⟨7, 126, 29, 163, 108, 121, 49, 113⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem witness4_23 : ∃ h A B ls, Two4 23 h A B ls := by
  refine ⟨22, 300, 250, [
    ⟨4, 152, 43, 176, 94, 105, 31, 124⟩,
    ⟨3, 183, 85, 131, 64, 32, 34, 169⟩,
    ⟨8, 138, 56, 166, 104, 106, 28, 134⟩,
    ⟨20, 157, 61, 153, 73, 82, 36, 147⟩,
    ⟨21, 172, 38, 164, 57, 90, 48, 136⟩,
    ⟨19, 128, 65, 123, 103, 107, 62, 177⟩,
    ⟨6, 170, 52, 121, 74, 78, 77, 179⟩,
    ⟨12, 158, 41, 180, 80, 101, 29, 120⟩,
    ⟨15, 167, 46, 151, 68, 87, 53, 149⟩,
    ⟨2, 181, 60, 165, 67, 59, 25, 135⟩,
    ⟨1, 154, 99, 118, 95, 47, 33, 182⟩,
    ⟨9, 111, 81, 125, 130, 108, 44, 175⟩,
    ⟨23, 178, 26, 141, 49, 96, 83, 159⟩,
    ⟨10, 127, 84, 116, 113, 89, 50, 184⟩,
    ⟨18, 122, 76, 144, 110, 102, 30, 156⟩,
    ⟨17, 119, 35, 115, 114, 146, 100, 185⟩,
    ⟨16, 142, 70, 140, 92, 88, 40, 160⟩,
    ⟨14, 173, 69, 126, 63, 58, 55, 174⟩,
    ⟨24, 117, 86, 137, 109, 97, 27, 163⟩,
    ⟨5, 112, 45, 168, 133, 143, 37, 132⟩,
    ⟨11, 148, 54, 145, 91, 98, 51, 155⟩,
    ⟨13, 162, 72, 139, 75, 66, 39, 161⟩,
    ⟨7, 150, 79, 129, 93, 71, 42, 171⟩
  ], ?_⟩
  apply intro4 <;> first | rfl | decide

theorem exact_two3 (k : Nat) (hk : 3 ≤ k) : (∃ h A B ls, Two3 k h A B ls) ↔ k ≤ 24 := by
  constructor
  · rintro ⟨h,A,B,ls,ht⟩
    by_cases h : k ≤ 24
    · exact h
    · exact False.elim (no_two3 k _ A B ls (by omega) ht)
  · intro hm
    have he : k=3 ∨ k=4 ∨ k=5 ∨ k=6 ∨ k=7 ∨ k=8 ∨ k=9 ∨ k=10 ∨ k=11 ∨ k=12 ∨ k=13 ∨ k=14 ∨ k=15 ∨ k=16 ∨ k=17 ∨ k=18 ∨ k=19 ∨ k=20 ∨ k=21 ∨ k=22 ∨ k=23 ∨ k=24 := by omega
    rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact witness3_3
    · exact witness3_4
    · exact witness3_5
    · exact witness3_6
    · exact witness3_7
    · exact witness3_8
    · exact witness3_9
    · exact witness3_10
    · exact witness3_11
    · exact witness3_12
    · exact witness3_13
    · exact witness3_14
    · exact witness3_15
    · exact witness3_16
    · exact witness3_17
    · exact witness3_18
    · exact witness3_19
    · exact witness3_20
    · exact witness3_21
    · exact witness3_22
    · exact witness3_23
    · exact witness3_24

theorem exact_two4 (k : Nat) (hk : 3 ≤ k) : (∃ h A B ls, Two4 k h A B ls) ↔ k ≤ 23 := by
  constructor
  · rintro ⟨h,A,B,ls,ht⟩
    by_cases h : k ≤ 23
    · exact h
    · exact False.elim (no_two4 k _ A B ls (by omega) ht)
  · intro hm
    have he : k=3 ∨ k=4 ∨ k=5 ∨ k=6 ∨ k=7 ∨ k=8 ∨ k=9 ∨ k=10 ∨ k=11 ∨ k=12 ∨ k=13 ∨ k=14 ∨ k=15 ∨ k=16 ∨ k=17 ∨ k=18 ∨ k=19 ∨ k=20 ∨ k=21 ∨ k=22 ∨ k=23 := by omega
    rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact witness4_3
    · exact witness4_4
    · exact witness4_5
    · exact witness4_6
    · exact witness4_7
    · exact witness4_8
    · exact witness4_9
    · exact witness4_10
    · exact witness4_11
    · exact witness4_12
    · exact witness4_13
    · exact witness4_14
    · exact witness4_15
    · exact witness4_16
    · exact witness4_17
    · exact witness4_18
    · exact witness4_19
    · exact witness4_20
    · exact witness4_21
    · exact witness4_22
    · exact witness4_23

#print axioms no_two3
#print axioms no_two4
#print axioms exact_two3
#print axioms exact_two4
end SpiderExact9
