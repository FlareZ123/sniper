import Std
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace HubModules6
abbrev B := Fin 18
abbrev P := Fin 4
def rows : List (List Nat) := [[1, 2, 13, 15, 16], [0, 3, 4, 8, 14], [0, 6, 10, 11, 17], [1, 7, 11, 13, 15], [1, 9, 10, 12, 13], [6, 7, 8, 12, 13], [2, 5, 8, 12, 15], [3, 5, 10, 16, 17], [1, 5, 6, 9, 16], [4, 8, 11, 15, 17], [2, 4, 7, 14, 15], [2, 3, 9, 14, 16], [4, 5, 6, 16, 17], [0, 3, 4, 5, 14], [1, 10, 11, 13, 17], [0, 3, 6, 9, 10], [0, 7, 8, 11, 12], [2, 7, 9, 12, 14]]
def masks : List Nat := [106503, 16667, 134213, 43146, 13842, 12768, 37220, 197800, 66402, 166672, 50324, 84492, 200816, 24633, 158722, 34377, 72065, 152196]
def groupMasks : List Nat := [15, 240, 7936, 253952]
def bodyAdj (x y : B) : Bool := (rows[x.val]!).contains y.val

def group (x : B) : P := if x.val<4 then 0 else if x.val<8 then 1 else if x.val<13 then 2 else 3

def mate (p : P) : P := if p=0 then 1 else if p=1 then 0 else if p=2 then 3 else 2

def side (p : P) : Option Bool := if p=0 then some false else if p=1 then some true else none

def closedMask (x : B) : Nat := masks[x.val]!
def groupMask (p : P) : Nat := groupMasks[p.val]!

def selectedMask : List B → Nat
  | [] => 0
  | x::xs => closedMask x ||| selectedMask xs

def covered (S : List B) (p : P) : Bool := (selectedMask S &&& groupMask p) == groupMask p

def coveredCount (S : List B) : Nat := (List.finRange 4).countP (covered S)

def covers (S : List B) (x : B) : Prop := ∃ y, y ∈ S ∧ (x=y ∨ bodyAdj x y=true)

theorem body_symm : ∀ x y : B, bodyAdj x y = bodyAdj y x := by decide
theorem body_irrefl : ∀ x : B, bodyAdj x x=false := by decide
theorem body_degree : ∀ x : B, ((List.finRange 18).filter (bodyAdj x)).length=5 := by decide
theorem group_degree : ∀ p : P, ((List.finRange 18).filter (fun x => group x == p)).length = if p.val<2 then 4 else 5 := by decide
theorem mate_ne : ∀ p : P, mate p ≠ p := by decide
theorem mate_inv : ∀ p : P, mate (mate p)=p := by decide
theorem groupMask_bound : ∀ p : P, groupMask p < 2^18 := by decide
theorem closedMask_bit : ∀ x y : B, (closedMask y).testBit x.val=true ↔ x=y ∨ bodyAdj x y=true := by decide
theorem groupMask_bit : ∀ p : P, ∀ x : B, (groupMask p).testBit x.val=true ↔ group x=p := by decide

theorem selectedMask_bit (S : List B) (x : B) : (selectedMask S).testBit x.val=true ↔ covers S x := by
  induction S with
  | nil => simp [selectedMask,covers]
  | cons y ys ih =>
    rw [selectedMask,Nat.testBit_or,Bool.or_eq_true,closedMask_bit,ih]
    unfold covers
    constructor
    · rintro (h|h)
      · exact ⟨y,by simp,h⟩
      · obtain ⟨z,hz,hc⟩ := h; exact ⟨z,by simp [hz],hc⟩
    · rintro ⟨z,hz,hc⟩
      simp at hz
      rcases hz with rfl|hz
      · exact Or.inl hc
      · exact Or.inr ⟨z,hz,hc⟩

theorem group_covered (S : List B) (p : P) (h : ∀ x : B, group x=p → covers S x) : covered S p=true := by
  unfold covered
  apply beq_iff_eq.mpr
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_and]
  cases hb : (groupMask p).testBit i
  · simp
  · have hi : i<18 := by
      apply Classical.byContradiction
      intro hn
      have hm : 18≤i := by omega
      have hp : 2^18 ≤ 2^i := Nat.pow_le_pow_right (by decide) hm
      have hfalse := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le (groupMask_bound p) hp)
      rw [hfalse] at hb; contradiction
    let x : B := ⟨i,hi⟩
    have hx : group x=p := (groupMask_bit p x).mp hb
    have hs : (selectedMask S).testBit i=true := (selectedMask_bit S x).mpr (h x hx)
    simp [hs]

theorem cover0 : coveredCount []=0 := by decide

theorem cover1 : ∀ a : B, coveredCount [a] ≤ 0 := by decide

theorem cover2 : ∀ a b : B, coveredCount [a,b] ≤ 1 := by decide

theorem cover3 : ∀ a b c : B, coveredCount [a,b,c] ≤ 2 := by decide

theorem cover4row0 : ∀ b c d : B, coveredCount [(0:B),b,c,d] ≤ 3 := by decide
theorem cover4row1 : ∀ b c d : B, coveredCount [(1:B),b,c,d] ≤ 3 := by decide
theorem cover4row2 : ∀ b c d : B, coveredCount [(2:B),b,c,d] ≤ 3 := by decide
theorem cover4row3 : ∀ b c d : B, coveredCount [(3:B),b,c,d] ≤ 3 := by decide
theorem cover4row4 : ∀ b c d : B, coveredCount [(4:B),b,c,d] ≤ 3 := by decide
theorem cover4row5 : ∀ b c d : B, coveredCount [(5:B),b,c,d] ≤ 3 := by decide
theorem cover4row6 : ∀ b c d : B, coveredCount [(6:B),b,c,d] ≤ 3 := by decide
theorem cover4row7 : ∀ b c d : B, coveredCount [(7:B),b,c,d] ≤ 3 := by decide
theorem cover4row8 : ∀ b c d : B, coveredCount [(8:B),b,c,d] ≤ 3 := by decide
theorem cover4row9 : ∀ b c d : B, coveredCount [(9:B),b,c,d] ≤ 3 := by decide
theorem cover4row10 : ∀ b c d : B, coveredCount [(10:B),b,c,d] ≤ 3 := by decide
theorem cover4row11 : ∀ b c d : B, coveredCount [(11:B),b,c,d] ≤ 3 := by decide
theorem cover4row12 : ∀ b c d : B, coveredCount [(12:B),b,c,d] ≤ 3 := by decide
theorem cover4row13 : ∀ b c d : B, coveredCount [(13:B),b,c,d] ≤ 3 := by decide
theorem cover4row14 : ∀ b c d : B, coveredCount [(14:B),b,c,d] ≤ 3 := by decide
theorem cover4row15 : ∀ b c d : B, coveredCount [(15:B),b,c,d] ≤ 3 := by decide
theorem cover4row16 : ∀ b c d : B, coveredCount [(16:B),b,c,d] ≤ 3 := by decide
theorem cover4row17 : ∀ b c d : B, coveredCount [(17:B),b,c,d] ≤ 3 := by decide

theorem cover4 : ∀ a b c d : B, coveredCount [a,b,c,d] ≤ 3 := by
  intro a b c d
  have hall : ∀ a : B, a=(0:B) ∨ a=(1:B) ∨ a=(2:B) ∨ a=(3:B) ∨ a=(4:B) ∨ a=(5:B) ∨ a=(6:B) ∨ a=(7:B) ∨ a=(8:B) ∨ a=(9:B) ∨ a=(10:B) ∨ a=(11:B) ∨ a=(12:B) ∨ a=(13:B) ∨ a=(14:B) ∨ a=(15:B) ∨ a=(16:B) ∨ a=(17:B) := by decide
  have he := hall a
  rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact cover4row0 b c d
  · exact cover4row1 b c d
  · exact cover4row2 b c d
  · exact cover4row3 b c d
  · exact cover4row4 b c d
  · exact cover4row5 b c d
  · exact cover4row6 b c d
  · exact cover4row7 b c d
  · exact cover4row8 b c d
  · exact cover4row9 b c d
  · exact cover4row10 b c d
  · exact cover4row11 b c d
  · exact cover4row12 b c d
  · exact cover4row13 b c d
  · exact cover4row14 b c d
  · exact cover4row15 b c d
  · exact cover4row16 b c d
  · exact cover4row17 b c d

/-- Every nonempty selection of at most four body vertices covers fewer
whole groups than its own size. -/
theorem small_cover (S : List B) (h₁ : 0<S.length) (h₂ : S.length≤4) : coveredCount S < S.length := by
  cases S with
  | nil => simp at h₁
  | cons a S =>
    cases S with
    | nil => have h:=cover1 a; simpa using Nat.lt_succ_of_le h
    | cons b S =>
      cases S with
      | nil => have h:=cover2 a b; simpa using Nat.lt_succ_of_le h
      | cons c S =>
        cases S with
        | nil => have h:=cover3 a b c; simpa using Nat.lt_succ_of_le h
        | cons d S =>
          cases S with
          | nil => have h:=cover4 a b c d; simpa using Nat.lt_succ_of_le h
          | cons e S => simp at h₂

def omitted (H : P → Bool) : Nat := (List.finRange 4).countP (fun p => !H p)
def hubCount (H : P → Bool) : Nat := (List.finRange 4).countP H

def affected (H : P → Bool) : Bool := (List.finRange 4).any (fun p => !H p)

theorem count_partition (H : P → Bool) : hubCount H + omitted H = 4 := by
  unfold hubCount omitted
  have h : ∀ xs : List P, xs.countP H + xs.countP (fun p=>!H p) = xs.length := by
    intro xs; induction xs with
    | nil => simp
    | cons x xs ih => cases hx:H x <;> simp [hx] at * <;> omega
  simpa using h (List.finRange 4)

theorem affected_pos (H : P → Bool) (ha : affected H=true) : 0<omitted H := by
  obtain ⟨p,hp,hh⟩ := List.any_eq_true.mp ha
  have hm : p ∈ (List.finRange 4).filter (fun p=>!H p) := List.mem_filter.mpr ⟨hp,hh⟩
  unfold omitted
  rw [List.countP_eq_length_filter]
  generalize he:(List.finRange 4).filter (fun p=>!H p)=xs at hm ⊢
  cases xs <;> simp_all

theorem omitted_le_cover (H : P → Bool) (S : List B)
    (hc : ∀ x : B, H (group x)=false → covers S x) : omitted H≤coveredCount S := by
  unfold omitted coveredCount
  rw [List.countP_eq_length_filter,List.countP_eq_length_filter]
  apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist (List.nodup_finRange 4))
  intro p hp
  obtain ⟨hm,hp'⟩ := List.mem_filter.mp hp
  have hf : H p=false := by simpa using hp'
  exact List.mem_filter.mpr ⟨hm,group_covered S p (fun x hx=>hc x (by rw [hx,hf]))⟩

def boolCount (p : Bool) : Nat := if p then 1 else 0

theorem module_cost (H : P → Bool) (S : List B)
    (hc : ∀ x : B, H (group x)=false → covers S x) :
    4 + boolCount (affected H) ≤ hubCount H+S.length := by
  have hp := count_partition H
  have ho := omitted_le_cover H S hc
  by_cases hz : omitted H=0
  · have hf : affected H=false := by
      cases ha : affected H
      · rfl
      · have hh:=affected_pos H ha; omega
    simp [boolCount,hf]; omega
  · have hs : omitted H+1≤S.length := by
      apply Classical.byContradiction
      intro hn
      have hlen : S.length≤4 := by omega
      by_cases h0:S.length=0
      · have he:S=[] := List.length_eq_zero_iff.mp h0
        subst S; rw [cover0] at ho; omega
      · have hh:=small_cover S (by omega) hlen; omega
    cases ha:affected H <;> simp [boolCount] <;> omega

def triple : List B := [0,1,5]
theorem triple_cover : ∀ x : B, (group x).val<2 → ∃ y, y∈triple ∧ (x=y ∨ bodyAdj x y=true) := by decide
theorem triple_meets : ∀ p : P, p.val<2 → ∃ y : B, y∈triple ∧ group y=p := by decide
theorem triple_nonisolate : ∀ x : B, x∉triple → ∃ y : B, y∉triple ∧ bodyAdj x y=true := by decide
theorem body_has_neighbor : ∀ x : B, ∃ y : B, bodyAdj x y=true := by decide
theorem triple_count : ((List.finRange 18).filter (fun x=>triple.contains x)).length=3 := by decide
#print axioms body_symm
#print axioms body_irrefl
#print axioms body_degree
#print axioms group_degree
#print axioms mate_ne
#print axioms mate_inv
#print axioms selectedMask_bit
#print axioms group_covered
#print axioms cover0
#print axioms cover1
#print axioms cover2
#print axioms cover3
#print axioms cover4
#print axioms small_cover
#print axioms module_cost
#print axioms triple_cover
#print axioms triple_meets
#print axioms triple_nonisolate
#print axioms body_has_neighbor
#print axioms triple_count
end HubModules6
