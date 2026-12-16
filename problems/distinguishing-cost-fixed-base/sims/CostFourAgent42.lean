import CostFourAgent7

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CostFourAgent42
open CostFourAgent7 (V adj xor_inverse xor_zero xor_right_zero translation_preserves all_automorphisms_translation)

abbrev X := Bool × V

def joinAdj (x y : X) : Bool := if x.1 = y.1 then adj x.2 y.2 else true

def Auto (f : X → X) : Prop :=
  (∀ x y, f x = f y → x = y) ∧ (∀ y, ∃ x, f x = y) ∧
  (∀ x y, joinAdj (f x) (f y) = joinAdj x y)

def Base (S : List X) : Prop :=
  ∀ f, Auto f → (∀ x ∈ S, f x = x) → ∀ x, f x = x

def Regular (S : List X) : Prop :=
  ∀ f, Auto f → (∀ x, x ∈ S ↔ f x ∈ S) → ∀ x, f x = x

theorem simple_irreflexive : ∀ x : X, joinAdj x x = false := by
  rintro ⟨b,v⟩
  have h : ∀ w : V, adj w w = false := by decide
  simpa [joinAdj] using h v

theorem simple_symmetric : ∀ x y : X, joinAdj x y = joinAdj y x := by
  rintro ⟨b,u⟩ ⟨c,v⟩
  have h : ∀ w z : V, adj w z = adj z w := by decide
  cases b <;> cases c <;> simp [joinAdj,h]

theorem connected_diameter_two (x y : X) :
    joinAdj x y = true ∨ ∃ z, joinAdj x z = true ∧ joinAdj z y = true := by
  rcases x with ⟨b,u⟩
  rcases y with ⟨c,v⟩
  by_cases h : b = c
  · subst c
    right
    refine ⟨(!b,0), ?_, ?_⟩
    all_goals cases b <;> simp [joinAdj]
  · left
    simp [joinAdj,h]

theorem common_nonedge : ∀ u v : V, ∃ w : V, adj u w = false ∧ adj v w = false := by decide

theorem nonedge_same {x y : X} (h : joinAdj x y = false) : x.1 = y.1 := by
  apply Classical.byContradiction
  intro hn
  simp [joinAdj, hn] at h

theorem block_const (f : X → X) (hf : Auto f) (b : Bool) (u v : V) :
    (f (b,u)).1 = (f (b,v)).1 := by
  obtain ⟨w, hu, hv⟩ := common_nonedge u v
  have h1 : joinAdj (f (b,u)) (f (b,w)) = false := by rw [hf.2.2]; simpa [joinAdj] using hu
  have h2 : joinAdj (f (b,v)) (f (b,w)) = false := by rw [hf.2.2]; simpa [joinAdj] using hv
  exact (nonedge_same h1).trans (nonedge_same h2).symm

theorem block_inj (f : X → X) (hf : Auto f) (b c : Bool)
    (h : (f (b,0)).1 = (f (c,0)).1) : b = c := by
  apply Classical.byContradiction
  intro hn
  obtain ⟨⟨d,w⟩, hw⟩ := hf.2.1 (!(f (b,0)).1,0)
  have hd : d = b ∨ d = c := by cases b <;> cases c <;> cases d <;> simp_all
  have hbad : (f (d,w)).1 ≠ (f (b,0)).1 := by
    rw [hw]; cases (f (b,0)).1 <;> decide
  apply hbad
  rw [block_const f hf d w 0]
  rcases hd with hd | hd
  · rw [hd]
  · rw [hd, ← h]

theorem classify (f : X → X) (hf : Auto f) (b : Bool) (v : V) :
    f (b,v) = ((f (b,0)).1, Fin.xor (f (b,0)).2 v) := by
  let g : V → V := fun x => (f (b,x)).2
  have gi : ∀ x y, g x = g y → x = y := by
    intro x y he
    have hp : f (b,x) = f (b,y) := Prod.ext (block_const f hf b x y) he
    exact congrArg Prod.snd (hf.1 _ _ hp)
  have gs : ∀ y, ∃ x, g x = y := by
    intro y
    obtain ⟨⟨c,x⟩, hx⟩ := hf.2.1 ((f (b,0)).1,y)
    have hc : c = b := by
      apply block_inj f hf
      rw [← block_const f hf c x 0, hx]
    subst c
    exact ⟨x, congrArg Prod.snd hx⟩
  have gp : ∀ x y, adj (g x) (g y) = adj x y := by
    intro x y
    have h := hf.2.2 (b,x) (b,y)
    simpa [joinAdj, block_const f hf b x y, g] using h
  exact Prod.ext (block_const f hf b v 0) (all_automorphisms_translation g gi gs gp v)

def shift (b : Bool) (t : V) (x : X) : X :=
  (x.1, if x.1 = b then Fin.xor t x.2 else x.2)

def swap (t : V) (x : X) : X := (!x.1, Fin.xor t x.2)

theorem shift_involutive (b : Bool) (t : V) (x : X) : shift b t (shift b t x) = x := by
  rcases x with ⟨c,v⟩
  by_cases h : c = b <;> simp [shift, h, xor_inverse]

theorem shift_auto (b : Bool) (t : V) : Auto (shift b t) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y h
    simpa [shift_involutive] using congrArg (shift b t) h
  · intro y
    exact ⟨shift b t y, shift_involutive b t y⟩
  · rintro ⟨c,u⟩ ⟨d,v⟩
    by_cases h : c = d
    · subst d
      by_cases hb : c = b <;> simp [joinAdj, shift, hb, translation_preserves]
    · simp [joinAdj, shift, h]

theorem swap_involutive (t : V) (x : X) : swap t (swap t x) = x := by
  rcases x with ⟨c,v⟩
  simp [swap, xor_inverse]

theorem swap_auto (t : V) : Auto (swap t) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y h
    simpa [swap_involutive] using congrArg (swap t) h
  · intro y
    exact ⟨swap t y, swap_involutive t y⟩
  · rintro ⟨c,u⟩ ⟨d,v⟩
    cases c <;> cases d <;> simp [joinAdj, swap, translation_preserves]

theorem shift_moves (b : Bool) {t : V} (ht : t ≠ 0) : shift b t (b,0) ≠ (b,0) := by
  simp [shift, xor_right_zero, ht]

theorem swap_moves (t : V) : swap t (false,0) ≠ (false,0) := by
  simp [swap]

def baseTwo : List X := [(false,0),(true,0)]

theorem base_two : Base baseTwo := by
  intro f hf hp x
  rcases x with ⟨b,v⟩
  have h0 : f (b,0) = (b,0) := hp (b,0) (by cases b <;> simp [baseTwo])
  rw [classify f hf b v, h0]
  have hzero : ∀ v : V, Fin.xor 0 v = v := by decide
  simp [hzero]

theorem no_singleton_base (x : X) : ¬ Base [x] := by
  intro h
  have hh := h (shift (!x.1) 1) (shift_auto _ _) (by
    intro y hy
    have hy' : y = x := by simpa using hy
    subst y
    rcases x with ⟨b,v⟩
    cases b <;> simp [shift]) (!x.1,0)
  exact shift_moves (!x.1) (by decide : (1:V) ≠ 0) hh

def witness : List X := [(false,0),(true,0),(true,1),(true,2)]

theorem triple_rigid : ∀ t : V, (∀ v : V, v ∈ ([0,1,2]:List V) ↔ Fin.xor t v ∈ ([0,1,2]:List V)) → t = 0 := by decide

theorem mem_witness_false (x : X) (hm : x ∈ witness) (hb : x.1 = false) : x = (false,0) := by
  rcases x with ⟨b,v⟩
  change b = false at hb
  subst b
  simpa [witness] using hm

theorem witness_regular : Regular witness := by
  intro f hf h x
  have h0mem : f (false,0) ∈ witness := (h (false,0)).mp (by simp [witness])
  have hb : (f (true,0)).1 = true := by
    apply Classical.byContradiction
    intro hn
    have hn' : (f (true,0)).1 = false := by rwa [Bool.not_eq_true] at hn
    have h1 : f (true,0) = (false,0) := by
      have hm := (h (true,0)).mp (by simp [witness])
      exact mem_witness_false _ hm hn'
    have h2 : f (true,1) = (false,0) := by
      have hm := (h (true,1)).mp (by simp [witness])
      have hb' : (f (true,1)).1 = false := (block_const f hf true 1 0).trans hn'
      exact mem_witness_false _ hm hb'
    have hc := hf.1 (true,0) (true,1) (h1.trans h2.symm)
    exact (by decide : (true,(0:V)) ≠ (true,1)) hc
  have ha : (f (false,0)).1 = false := by
    apply Classical.byContradiction
    intro hn
    have hn' : (f (false,0)).1 = true := by rwa [Bool.not_eq_false] at hn
    have hc := block_inj f hf false true (hn'.trans hb.symm)
    exact (by decide : false ≠ true) hc
  have hf0 : f (false,0) = (false,0) := mem_witness_false _ h0mem ha
  have ht : (f (true,0)).2 = 0 := by
    apply triple_rigid
    intro v
    have hh := h (true,v)
    rw [classify f hf true v, hb] at hh
    simpa [witness] using hh
  rcases x with ⟨b,v⟩
  cases b
  · rw [classify f hf false v, hf0]
    have hzero : ∀ v : V, Fin.xor 0 v = v := by decide
    simp [hzero]
  · rw [classify f hf true v, hb, ht]
    have hzero : ∀ v : V, Fin.xor 0 v = v := by decide
    simp [hzero]

theorem reg_congr (S T : List X) (hm : ∀ x, x ∈ S ↔ x ∈ T) :
    Regular S ↔ Regular T := by
  constructor <;> intro hr f hf h x <;> apply hr f hf _ x <;> intro y
  · exact (hm y).trans ((h y).trans (hm (f y)).symm)
  · exact (hm y).symm.trans ((h y).trans (hm (f y)))

theorem not_reg_involution (S : List X) (f : X → X) (hf : Auto f)
    (hi : ∀ x, f (f x) = x) (hclose : ∀ x ∈ S, f x ∈ S)
    (x : X) (hm : f x ≠ x) : ¬ Regular S := by
  intro hr
  apply hm
  apply hr f hf _ x
  intro y
  constructor
  · exact hclose y
  · intro hy
    have hh := hclose (f y) hy
    rwa [hi y] at hh

theorem same_block_nonregular (S : List X) (b : Bool) (hs : ∀ x ∈ S, x.1 = b) :
    ¬ Regular S := by
  refine not_reg_involution S (shift (!b) 1) (shift_auto _ _) (shift_involutive _ _) ?_ (!b,0) ?_
  · intro x hx
    have h := hs x hx
    have hn : x.1 ≠ !b := by rw [h]; cases b <;> decide
    simpa [shift,hn] using hx
  · exact shift_moves _ (by decide : (1:V) ≠ 0)

theorem xor_pair : ∀ u v : V,
    Fin.xor (Fin.xor u v) u = v ∧ Fin.xor (Fin.xor u v) v = u ∧
    (u ≠ v → Fin.xor u v ≠ 0) := by decide

theorem pair_block_nonregular (b : Bool) (u v : V) (R : List X) (huv : u ≠ v)
    (hr : ∀ x ∈ R, x.1 ≠ b) : ¬ Regular ((b,u)::(b,v)::R) := by
  let t := Fin.xor u v
  have h1 := (xor_pair u v).1
  have h2 := (xor_pair u v).2.1
  refine not_reg_involution _ (shift b t) (shift_auto _ _) (shift_involutive _ _) ?_ (b,0) ?_
  · intro x hx
    simp only [List.mem_cons] at hx ⊢
    rcases hx with rfl | rfl | hx
    · right; left; simp [shift,t,h1]
    · left; simp [shift,t,h2]
    · right; right
      simpa [shift,hr x hx] using hx
  · exact shift_moves _ ((xor_pair u v).2.2 huv)

theorem across_pair_nonregular (b : Bool) (u v : V) : ¬ Regular [(b,u),(!b,v)] := by
  let t := Fin.xor u v
  have h1 := (xor_pair u v).1
  have h2 := (xor_pair u v).2.1
  refine not_reg_involution _ (swap t) (swap_auto _) (swap_involutive _) ?_ (false,0) ?_
  · intro x hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx ⊢
    rcases hx with rfl | rfl
    · right; simp [swap,t,h1]
    · left; simp [swap,t,h2]
  · exact swap_moves _

theorem no_small_regular (S : List X) (hn : S.Nodup) (hl : S.length < 4) : ¬ Regular S := by
  cases S with
  | nil => exact same_block_nonregular [] false (by simp)
  | cons a S =>
    cases S with
    | nil => exact same_block_nonregular [a] a.1 (by simp)
    | cons b S =>
      cases S with
      | nil =>
        rcases a with ⟨i,u⟩
        rcases b with ⟨j,v⟩
        cases i <;> cases j
        · exact same_block_nonregular _ false (by simp)
        · exact across_pair_nonregular false u v
        · exact across_pair_nonregular true u v
        · exact same_block_nonregular _ true (by simp)
      | cons c S =>
        have hnil : S = [] := by apply List.eq_nil_of_length_eq_zero; simp at hl; omega
        subst S
        rcases a with ⟨i,u⟩
        rcases b with ⟨j,v⟩
        rcases c with ⟨k,w⟩
        cases i <;> cases j <;> cases k
        · exact same_block_nonregular _ false (by simp)
        · apply pair_block_nonregular false u v [(true,w)] _ (by simp)
          simpa using hn
        · rw [reg_congr [(false,u),(true,v),(false,w)] [(false,u),(false,w),(true,v)] (by intro x; simp [or_comm,or_left_comm,or_assoc])]
          apply pair_block_nonregular false u w [(true,v)] _ (by simp)
          simpa using hn
        · rw [reg_congr [(false,u),(true,v),(true,w)] [(true,v),(true,w),(false,u)] (by intro x; simp [or_comm,or_left_comm,or_assoc])]
          apply pair_block_nonregular true v w [(false,u)] _ (by simp)
          simpa using hn
        · rw [reg_congr [(true,u),(false,v),(false,w)] [(false,v),(false,w),(true,u)] (by intro x; simp [or_comm,or_left_comm,or_assoc])]
          apply pair_block_nonregular false v w [(true,u)] _ (by simp)
          simpa using hn
        · rw [reg_congr [(true,u),(false,v),(true,w)] [(true,u),(true,w),(false,v)] (by intro x; simp [or_comm,or_left_comm,or_assoc])]
          apply pair_block_nonregular true u w [(false,v)] _ (by simp)
          simpa using hn
        · apply pair_block_nonregular true u v [(false,w)] _ (by simp)
          simpa using hn
        · exact same_block_nonregular _ true (by simp)

/-- The explicit simple 64-vertex graph has determining number 2,
    distinguishing number 2, and distinguishing cost 4, with all
    assertions quantified over its actual adjacency-preserving bijections. -/
theorem exact_parameters :
    (∃ S : List X, S.Nodup ∧ S.length = 2 ∧ Base S) ∧
    (∀ S : List X, S.length < 2 → ¬ Base S) ∧
    (∃ S : List X, S.Nodup ∧ S.length = 4 ∧ Regular S) ∧
    (∀ S : List X, S.Nodup → S.length < 4 → ¬ Regular S) := by
  refine ⟨⟨baseTwo, by decide, rfl, base_two⟩, ?_, ⟨witness, by decide, rfl, witness_regular⟩, no_small_regular⟩
  intro S hl
  cases S with
  | nil =>
    intro h
    apply no_singleton_base (false,0)
    intro f hf hp
    exact h f hf (by simp)
  | cons x S =>
    have he : S = [] := by apply List.eq_nil_of_length_eq_zero; simp at hl; omega
    subst S
    exact no_singleton_base x

#print axioms connected_diameter_two
#print axioms no_small_regular
#print axioms exact_parameters
#print axioms classify
#print axioms base_two
#print axioms no_singleton_base
#print axioms witness_regular
end CostFourAgent42
