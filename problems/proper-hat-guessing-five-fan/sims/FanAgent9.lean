import Std

namespace FanAgent9
abbrev C := Fin 7

-- Hub x and path a-b-c-d. Relative neighbor colors are taken modulo seven.
def tabA : Array Nat := #[0,2,4,6,1,3,5]
def tabB : Array Nat := #[0,0,0,0,0,0,0,0,6,5,5,2,6,3,0,4,5,5,3,6,3,0,4,1,4,2,6,1,0,6,1,5,3,6,3,0,4,1,4,2,2,3,0,4,1,5,2,2,1]
def tabC : Array Nat := #[0,0,0,0,0,0,0,0,4,3,4,3,3,3,0,6,1,6,6,6,1,0,2,5,1,2,2,2,0,5,5,5,6,2,5,0,6,1,1,1,6,1,0,4,4,4,3,4,3]
def tabD : Array Nat := #[0,5,3,1,6,4,2]
def raw (t : Array Nat) (i : Nat) : C := ⟨t[i]! % 7, Nat.mod_lt _ (by decide)⟩
def one (t : Array Nat) (x u : C) : C := x + raw t (u-x).val
def two (t : Array Nat) (x u v : C) : C := x + raw t ((u-x).val*7+(v-x).val)

def properRim (a b c d : C) : Prop := a ≠ b ∧ b ≠ c ∧ c ≠ d
def allowed (x a b c d : C) : Prop := x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ x ≠ d
def proper (x a b c d : C) : Prop := properRim a b c d ∧ allowed x a b c d
def rimWin (x a b c d : C) : Prop :=
  one tabA x b = a ∨ two tabB x a c = b ∨ two tabC x b d = c ∨ one tabD x c = d
instance (a b c d : C) : Decidable (properRim a b c d) := by unfold properRim; infer_instance
instance (x a b c d : C) : Decidable (allowed x a b c d) := by unfold allowed; infer_instance
instance (x a b c d : C) : Decidable (proper x a b c d) := by unfold proper; infer_instance
instance (x a b c d : C) : Decidable (rimWin x a b c d) := by unfold rimWin; infer_instance

def hubRaw (a b c d : C) : C :=
  ((List.finRange 7).find? (fun x => decide (allowed x a b c d ∧ ¬ rimWin x a b c d))).getD
    (((List.finRange 7).find? (fun x => decide (allowed x a b c d))).getD 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem normalized_winning : ∀ x b c d : C,
    proper x 0 b c d → rimWin x 0 b c d ∨ hubRaw 0 b c d = x := by decide

theorem sub_sub : ∀ a x y : C, (x-a)-(y-a)=x-y := by decide
theorem add_sub : ∀ a x z : C, (x+z)-a=(x-a)+z := by decide
theorem cancel_sub : ∀ a x : C, a+(x-a)=x := by decide
theorem self_sub : ∀ a : C, a-a=0 := by decide

theorem shift_ne (a x y : C) (h : x ≠ y) : x-a ≠ y-a := by
  intro e; apply h; rw [← cancel_sub a x,← cancel_sub a y,e]
theorem shift_eq (a x y : C) (h : x-a = y-a) : x = y := by
  rw [← cancel_sub a x,← cancel_sub a y,h]
theorem equiv_one (t : Array Nat) (a x u : C) : one t x u-a=one t (x-a) (u-a) := by
  unfold one; rw [sub_sub,add_sub]
theorem equiv_two (t : Array Nat) (a x u v : C) : two t x u v-a=two t (x-a) (u-a) (v-a) := by
  unfold two; rw [sub_sub,sub_sub,add_sub]

def hub (a b c d : C) : C := a + hubRaw 0 (b-a) (c-a) (d-a)

theorem full_winning (x a b c d : C) (hp : proper x a b c d) :
    rimWin x a b c d ∨ hub a b c d = x := by
  obtain ⟨⟨hab,hbc,hcd⟩,⟨hxa,hxb,hxc,hxd⟩⟩ := hp
  have hs : proper (x-a) (a-a) (b-a) (c-a) (d-a) :=
    ⟨⟨shift_ne a _ _ hab,shift_ne a _ _ hbc,shift_ne a _ _ hcd⟩,
     ⟨shift_ne a _ _ hxa,shift_ne a _ _ hxb,shift_ne a _ _ hxc,shift_ne a _ _ hxd⟩⟩
  rw [self_sub] at hs
  rcases normalized_winning (x-a) (b-a) (c-a) (d-a) hs with hwin | hh
  · left
    have H : rimWin (x-a) (a-a) (b-a) (c-a) (d-a) := by rw [self_sub]; exact hwin
    unfold rimWin at H ⊢
    rcases H with h | h | h | h
    · left; exact shift_eq a _ _ ((equiv_one tabA a x b).trans h)
    · right; left; exact shift_eq a _ _ ((equiv_two tabB a x a c).trans h)
    · right; right; left; exact shift_eq a _ _ ((equiv_two tabC a x b d).trans h)
    · right; right; right; exact shift_eq a _ _ ((equiv_one tabD a x c).trans h)
  · right; unfold hub; rw [hh,cancel_sub]

#print axioms normalized_winning
#print axioms full_winning
end FanAgent9

namespace FanUpper9
abbrev C := Fin 8
abbrev Triple := C × C × C

def pairs : List (C × C) := (List.finRange 8).flatMap (fun x =>
  ((List.finRange 8).filter (fun y => decide (x ≠ y))).map (fun y => (x,y)))
def triples : List Triple := pairs.flatMap (fun (x,a) =>
  ((List.finRange 8).filter (fun b => decide (x ≠ b ∧ a ≠ b))).map (fun b => (x,a,b)))

theorem pair_mem (x y : C) : (x,y) ∈ pairs ↔ x ≠ y := by
  simp [pairs,List.mem_flatMap,List.mem_map,List.mem_filter,List.mem_finRange]
theorem triple_mem (x a b : C) : (x,a,b) ∈ triples ↔ x ≠ a ∧ x ≠ b ∧ a ≠ b := by
  simp [triples,List.mem_flatMap,List.mem_map,List.mem_filter,List.mem_finRange,pair_mem]
  constructor
  · rintro ⟨u,v,huv,w,⟨huw,hvw⟩,rfl,rfl,rfl⟩; exact ⟨huv,huw,hvw⟩
  · rintro ⟨hxa,hxb,hab⟩; exact ⟨x,a,hxa,b,⟨hxb,hab⟩,rfl,rfl,rfl⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem triple_nodup : triples.Nodup := by decide
set_option maxRecDepth 100000 in
theorem triple_len : triples.length = 336 := by decide
set_option maxRecDepth 100000 in
theorem pair_len : pairs.length = 56 := by decide

-- Arbitrary deterministic local functions on the actual fan neighborhoods.
theorem no_eight (h : C → C → C → C → C)
    (fA fD : C → C → C) (fB fC : C → C → C → C)
    (win : ∀ x a b c d : C,
      (a ≠ b ∧ b ≠ c ∧ c ≠ d) ∧ (x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ x ≠ d) →
      h a b c d = x ∨ fA x b = a ∨ fB x a c = b ∨ fC x b d = c ∨ fD x c = d) : False := by
  let l0 := pairs.map (fun (a,b) => (h a b a b,a,b))
  let l1 := pairs.map (fun (x,b) => (x,fA x b,b))
  let l2 := pairs.map (fun (x,a) => (x,a,fB x a a))
  let l3 := pairs.map (fun (x,b) => (x,fC x b b,b))
  let l4 := pairs.map (fun (x,a) => (x,a,fD x a))
  have sub : triples ⊆ l0 ++ l1 ++ l2 ++ l3 ++ l4 := by
    intro t ht
    obtain ⟨x,a,b⟩ := t
    obtain ⟨hxa,hxb,hab⟩ := (triple_mem x a b).mp ht
    have hw := win x a b a b ⟨⟨hab,Ne.symm hab,hab⟩,⟨hxa,hxb,hxa,hxb⟩⟩
    rcases hw with e | e | e | e | e
    · apply List.mem_append.mpr; left
      apply List.mem_append.mpr; left
      apply List.mem_append.mpr; left
      apply List.mem_append.mpr; left
      exact List.mem_map.mpr ⟨(a,b),(pair_mem a b).mpr hab,by simp [e]⟩
    · apply List.mem_append.mpr; left
      apply List.mem_append.mpr; left
      apply List.mem_append.mpr; left
      apply List.mem_append.mpr; right
      exact List.mem_map.mpr ⟨(x,b),(pair_mem x b).mpr hxb,by simp [e]⟩
    · apply List.mem_append.mpr; left
      apply List.mem_append.mpr; left
      apply List.mem_append.mpr; right
      exact List.mem_map.mpr ⟨(x,a),(pair_mem x a).mpr hxa,by simp [e]⟩
    · apply List.mem_append.mpr; left
      apply List.mem_append.mpr; right
      exact List.mem_map.mpr ⟨(x,b),(pair_mem x b).mpr hxb,by simp [e]⟩
    · apply List.mem_append.mpr; right
      exact List.mem_map.mpr ⟨(x,a),(pair_mem x a).mpr hxa,by simp [e]⟩
  have bound := triple_nodup.length_le_of_subset sub
  simp only [l0,l1,l2,l3,l4,List.length_append,List.length_map,pair_len,triple_len] at bound
  omega

-- Monotonicity in the palette, formalized as restriction to the first eight
-- colors followed by an arbitrary retraction of guesses outside those colors.
def inc (q : Nat) (hq : 8 ≤ q) (c : C) : Fin q := ⟨c.val,Nat.lt_of_lt_of_le c.isLt hq⟩
def ret {q : Nat} (c : Fin q) : C := ⟨c.val % 8,Nat.mod_lt _ (by decide)⟩
theorem ret_inc (q : Nat) (hq : 8 ≤ q) (c : C) : ret (inc q hq c) = c := by
  apply Fin.ext; exact Nat.mod_eq_of_lt c.isLt
theorem inc_ne (q : Nat) (hq : 8 ≤ q) (a b : C) (hne : a ≠ b) : inc q hq a ≠ inc q hq b := by
  intro h; exact hne (Fin.ext (congrArg (fun c : Fin q => c.val) h))

theorem no_larger (q : Nat) (hq : 8 ≤ q)
    (h : Fin q → Fin q → Fin q → Fin q → Fin q)
    (fA fD : Fin q → Fin q → Fin q) (fB fC : Fin q → Fin q → Fin q → Fin q)
    (win : ∀ x a b c d : Fin q,
      (a ≠ b ∧ b ≠ c ∧ c ≠ d) ∧ (x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ x ≠ d) →
      h a b c d = x ∨ fA x b = a ∨ fB x a c = b ∨ fC x b d = c ∨ fD x c = d) : False := by
  let i := inc q hq
  apply no_eight (fun a b c d => ret (h (i a) (i b) (i c) (i d)))
    (fun x b => ret (fA (i x) (i b))) (fun x c => ret (fD (i x) (i c)))
    (fun x a c => ret (fB (i x) (i a) (i c))) (fun x b d => ret (fC (i x) (i b) (i d)))
  intro x a b c d hp
  obtain ⟨⟨hab,hbc,hcd⟩,⟨hxa,hxb,hxc,hxd⟩⟩ := hp
  have hw := win (i x) (i a) (i b) (i c) (i d)
    ⟨⟨inc_ne q hq _ _ hab,inc_ne q hq _ _ hbc,inc_ne q hq _ _ hcd⟩,
     ⟨inc_ne q hq _ _ hxa,inc_ne q hq _ _ hxb,inc_ne q hq _ _ hxc,inc_ne q hq _ _ hxd⟩⟩
  dsimp [i] at hw ⊢
  rcases hw with e | e | e | e | e
  · left; rw [e,ret_inc]
  · right; left; rw [e,ret_inc]
  · right; right; left; rw [e,ret_inc]
  · right; right; right; left; rw [e,ret_inc]
  · right; right; right; right; rw [e,ret_inc]

#print axioms no_eight
#print axioms no_larger
end FanUpper9
