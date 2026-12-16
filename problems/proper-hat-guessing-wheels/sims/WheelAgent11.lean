import Std

namespace WheelAgent11

abbrev Color := Fin 7

-- The ordered rim vertices are 1,2,3,4; vertex 0 is the hub.
-- Each table is indexed by (visible smaller-index rim neighbor - hub,
-- visible larger-index rim neighbor - hub) modulo 7.
def table : Array Nat := #[0, 0, 0, 0, 0, 0, 0, 0, 2, 5, 4, 6, 6, 5, 0, 4, 1, 1, 3, 1, 3, 0, 4, 1, 4, 6, 1, 1, 0, 6, 6, 6, 6, 6, 5, 0, 6, 6, 4, 6, 6, 3, 0, 2, 5, 1, 2, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 5, 4, 5, 5, 6, 5, 0, 3, 3, 1, 3, 3, 5, 0, 6, 4, 6, 1, 6, 5, 0, 2, 6, 6, 6, 6, 2, 0, 3, 6, 6, 3, 2, 1, 0, 2, 1, 1, 2, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 5, 6, 6, 2, 3, 2, 0, 3, 4, 5, 3, 3, 1, 0, 5, 5, 6, 5, 6, 5, 0, 5, 1, 2, 3, 3, 3, 0, 2, 4, 6, 2, 3, 2, 0, 2, 1, 1, 2, 4, 1, 0, 0, 0, 0, 0, 0, 0, 0, 4, 3, 4, 2, 6, 4, 0, 5, 4, 1, 3, 4, 4, 0, 5, 5, 2, 1, 4, 1, 0, 5, 5, 2, 5, 2, 2, 0, 4, 1, 2, 1, 3, 2, 0, 3, 3, 2, 3, 3, 1]

def raw (i : Fin 4) (u v : Color) : Color :=
  ⟨table[i.val * 49 + u.val * 7 + v.val]! % 7, Nat.mod_lt _ (by decide)⟩

def rimGuess (i : Fin 4) (x u v : Color) : Color := x + raw i (u - x) (v - x)

def properRim (a b c d : Color) : Prop :=
  a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ a

def allowed (x a b c d : Color) : Prop :=
  x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ x ≠ d

def proper (x a b c d : Color) : Prop :=
  properRim a b c d ∧ allowed x a b c d

def rimWin (x a b c d : Color) : Prop :=
  rimGuess 0 x b d = a ∨ rimGuess 1 x a c = b ∨
  rimGuess 2 x b d = c ∨ rimGuess 3 x a c = d

instance (a b c d : Color) : Decidable (properRim a b c d) := by unfold properRim; infer_instance
instance (x a b c d : Color) : Decidable (allowed x a b c d) := by unfold allowed; infer_instance
instance (x a b c d : Color) : Decidable (proper x a b c d) := by unfold proper; infer_instance
instance (x a b c d : Color) : Decidable (rimWin x a b c d) := by unfold rimWin; infer_instance

-- The hub uses only its four visible rim colors.  Find the first
-- proper center candidate on which all rim players would fail.
def candidates : List Color := [0,1,2,3,4,5,6]
def hubGuessRaw (a b c d : Color) : Color :=
  (candidates.find? (fun x => decide (allowed x a b c d ∧ ¬rimWin x a b c d))).getD
    ((candidates.find? (fun x => decide (allowed x a b c d))).getD 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem normalized_winning : ∀ x b c d : Color,
    proper x 0 b c d → rimWin x 0 b c d ∨ hubGuessRaw 0 b c d = x := by decide

-- Translation algebra, all finite color operations checked by the kernel.
theorem sub_sub (a x y : Color) : (x - a) - (y - a) = x - y := by
  have h : ∀ a x y : Color, (x-a)-(y-a)=x-y := by decide
  exact h a x y

theorem add_sub (a x z : Color) : (x + z) - a = (x - a) + z := by
  have h : ∀ a x z : Color, (x+z)-a=(x-a)+z := by decide
  exact h a x z

theorem cancel_sub (a x : Color) : a + (x-a) = x := by
  have h : ∀ a x : Color, a+(x-a)=x := by decide
  exact h a x

theorem self_sub (a : Color) : a - a = 0 := by
  have h : ∀ a : Color, a-a=0 := by decide
  exact h a

theorem shift_ne (a x y : Color) (h : x ≠ y) : x-a ≠ y-a := by
  intro e
  apply h
  rw [← cancel_sub a x, ← cancel_sub a y, e]

theorem equivariant (i : Fin 4) (a x u v : Color) :
    rimGuess i x u v - a = rimGuess i (x-a) (u-a) (v-a) := by
  unfold rimGuess
  rw [sub_sub, sub_sub, add_sub]

theorem shift_eq (a x y : Color) (h : x-a = y-a) : x = y := by
  calc
    x = a+(x-a) := (cancel_sub a x).symm
    _ = a+(y-a) := congrArg (fun z => a+z) h
    _ = y := cancel_sub a y

theorem shift_win (base x a b c d : Color) :
    rimWin (x-base) (a-base) (b-base) (c-base) (d-base) → rimWin x a b c d := by
  unfold rimWin
  intro h
  rcases h with h | h | h | h
  · left; exact shift_eq base _ _ ((equivariant 0 base x b d).trans h)
  · right; left; exact shift_eq base _ _ ((equivariant 1 base x a c).trans h)
  · right; right; left; exact shift_eq base _ _ ((equivariant 2 base x b d).trans h)
  · right; right; right; exact shift_eq base _ _ ((equivariant 3 base x a c).trans h)

-- Hub sees its rim and normalizes its observation by the first rim color.
def hubGuess (a b c d : Color) : Color :=
  a + hubGuessRaw 0 (b-a) (c-a) (d-a)

theorem full_winning (x a b c d : Color) (h : proper x a b c d) :
    rimWin x a b c d ∨ hubGuess a b c d = x := by
  obtain ⟨⟨hab,hbc,hcd,hda⟩,⟨hxa,hxb,hxc,hxd⟩⟩ := h
  have hs : proper (x-a) (a-a) (b-a) (c-a) (d-a) :=
    ⟨⟨shift_ne a _ _ hab, shift_ne a _ _ hbc, shift_ne a _ _ hcd, shift_ne a _ _ hda⟩,
     ⟨shift_ne a _ _ hxa, shift_ne a _ _ hxb, shift_ne a _ _ hxc, shift_ne a _ _ hxd⟩⟩
  rw [self_sub] at hs
  rcases normalized_winning (x-a) (b-a) (c-a) (d-a) hs with hwin | hhub
  · left
    apply shift_win a
    rw [self_sub]
    exact hwin
  · right
    unfold hubGuess
    rw [hhub, cancel_sub]

#print axioms normalized_winning
#print axioms full_winning

end WheelAgent11

namespace WheelUpperAgent11

abbrev C8 := Fin 8
abbrev Triple := C8 × C8 × C8

def pairs : List (C8 × C8) := (List.finRange 8).flatMap (fun x =>
  ((List.finRange 8).filter (fun y => decide (x ≠ y))).map (fun y => (x,y)))

def triples : List Triple := pairs.flatMap (fun (x,a) =>
  ((List.finRange 8).filter (fun b => decide (x ≠ b ∧ a ≠ b))).map (fun b => (x,a,b)))

theorem pair_mem (x y : C8) : (x,y) ∈ pairs ↔ x ≠ y := by
  simp [pairs, List.mem_flatMap, List.mem_map, List.mem_filter, List.mem_finRange]

theorem triple_mem (x a b : C8) : (x,a,b) ∈ triples ↔ x ≠ a ∧ x ≠ b ∧ a ≠ b := by
  simp [triples, List.mem_flatMap, List.mem_map, List.mem_filter, List.mem_finRange, pair_mem]
  constructor
  · rintro ⟨u,v,huv,w,⟨huw,hvw⟩,rfl,rfl,rfl⟩
    exact ⟨huv,huw,hvw⟩
  · rintro ⟨hxa,hxb,hab⟩
    exact ⟨x,a,hxa,b,⟨hxb,hab⟩,rfl,rfl,rfl⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem triple_nodup : triples.Nodup := by decide

set_option maxRecDepth 100000 in
theorem triple_len : triples.length = 336 := by decide
set_option maxRecDepth 100000 in
theorem pair_len : pairs.length = 56 := by decide

-- Only the restricted (hub x, rim a,b,a,b) colorings are required.
-- h is the hub rule evaluated on the alternating rim; the four rim
-- rules are evaluated on a repeated rim-neighbor color and the hub.
theorem alternating_obstruction (h f1 f2 f3 f4 : C8 → C8 → C8)
    (win : ∀ x a b : C8, x ≠ a → x ≠ b → a ≠ b →
       h a b = x ∨ f1 x b = a ∨ f2 x a = b ∨ f3 x b = a ∨ f4 x a = b) : False := by
  let l0 := pairs.map (fun (a,b) => (h a b,a,b))
  let l1 := pairs.map (fun (x,b) => (x,f1 x b,b))
  let l2 := pairs.map (fun (x,a) => (x,a,f2 x a))
  let l3 := pairs.map (fun (x,b) => (x,f3 x b,b))
  let l4 := pairs.map (fun (x,a) => (x,a,f4 x a))
  have sub : triples ⊆ l0 ++ l1 ++ l2 ++ l3 ++ l4 := by
    intro t ht
    obtain ⟨x,a,b⟩ := t
    obtain ⟨hxa,hxb,hab⟩ := (triple_mem x a b).mp ht
    rcases win x a b hxa hxb hab with e | e | e | e | e
    · apply List.mem_append.mpr; left
      apply List.mem_append.mpr; left
      apply List.mem_append.mpr; left
      apply List.mem_append.mpr; left
      exact List.mem_map.mpr ⟨(a,b),(pair_mem a b).mpr hab, by simp [e]⟩
    · apply List.mem_append.mpr; left
      apply List.mem_append.mpr; left
      apply List.mem_append.mpr; left
      apply List.mem_append.mpr; right
      exact List.mem_map.mpr ⟨(x,b),(pair_mem x b).mpr hxb, by simp [e]⟩
    · apply List.mem_append.mpr; left
      apply List.mem_append.mpr; left
      apply List.mem_append.mpr; right
      exact List.mem_map.mpr ⟨(x,a),(pair_mem x a).mpr hxa, by simp [e]⟩
    · apply List.mem_append.mpr; left
      apply List.mem_append.mpr; right
      exact List.mem_map.mpr ⟨(x,b),(pair_mem x b).mpr hxb, by simp [e]⟩
    · apply List.mem_append.mpr; right
      exact List.mem_map.mpr ⟨(x,a),(pair_mem x a).mpr hxa, by simp [e]⟩
  have bound := triple_nodup.length_le_of_subset sub
  simp only [l0,l1,l2,l3,l4,List.length_append,List.length_map,pair_len,triple_len] at bound
  omega

theorem no_eight (h : C8 → C8 → C8 → C8 → C8)
    (f1 f2 f3 f4 : C8 → C8 → C8 → C8)
    (win : ∀ x a b c d : C8,
      (a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ a) ∧ (x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ x ≠ d) →
      h a b c d = x ∨ f1 x b d = a ∨ f2 x a c = b ∨ f3 x b d = c ∨ f4 x a c = d) : False := by
  apply alternating_obstruction (fun a b => h a b a b)
    (fun x b => f1 x b b) (fun x a => f2 x a a) (fun x b => f3 x b b) (fun x a => f4 x a a)
  intro x a b hxa hxb hab
  exact win x a b a b ⟨⟨hab, Ne.symm hab, hab, Ne.symm hab⟩,⟨hxa,hxb,hxa,hxb⟩⟩

#print axioms no_eight

end WheelUpperAgent11
