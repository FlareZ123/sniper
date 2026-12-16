/- A literal 24-vertex H_2-induced-saturation certificate.
   Agent 7, 14 December 2026. Lean 4.36.0-rc2, Std only.
   No sorry, native_decide, bv_decide, or extra axiom.

   The independent-shore finite search is new. The generic bit-mask
   compatibility and translation proof scaffold adapts the already checked
   Crown5Saturation26.lean, with nonedges replacing clique edges.

   Target vertices 0..3 are u1..u4; 4..8 are w0..w4.
   Host vertices are Z/24Z; differences ±{1,3,7,8} are edges. -/
import Std

namespace H2A7

abbrev V := Fin 24
abbrev T := Fin 9

def adj (a b : V) : Bool :=
  Nat.testBit 0xa3018a ((b.val + 24 - a.val) % 24)

def target (a b : T) : Bool :=
  if a.val < 4 then
    if b.val < 4 then false
    else if (a.val + 1) % 2 = 0 then decide (b.val - 4 < a.val + 1)
    else decide (a.val + 1 ≤ b.val - 4)
  else if b.val < 4 then
    if (b.val + 1) % 2 = 0 then decide (a.val - 4 < b.val + 1)
    else decide (b.val + 1 ≤ a.val - 4)
  else false

def Embeds (G : V → V → Bool) (f : T → V) : Prop :=
  Function.Injective f ∧ ∀ i j, G (f i) (f j) = target i j

def Contains (G : V → V → Bool) : Prop := ∃ f, Embeds G f

def toggle (G : V → V → Bool) (a b : V) (u v : V) : Bool :=
  G u v ^^ (((a == u) && (b == v)) || ((a == v) && (b == u)))

def Saturated (G : V → V → Bool) : Prop :=
  ¬Contains G ∧ ∀ a b, a ≠ b → Contains (toggle G a b)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem target_rows : ∀ i j : T,
    target i j = Nat.testBit
      (([480,48,384,240,10,11,9,13,5] : List Nat)[i.val]?.getD 0) j.val := by
  decide

theorem target_sym : ∀ i j : T, target i j = target j i := by decide
theorem target_self : ∀ i : T, target i i = false := by decide

def full : Nat := 0xffffff
def row (a : V) : Nat :=
  ((0xa3018a <<< a.val) ||| (0xa3018a >>> (24 - a.val))) &&& full
def negrow (a : V) : Nat := full ^^^ row a
def bits (m : Nat) : List V :=
  (List.finRange 24).filter (fun v => m.testBit v.val)

theorem rowcheck : ∀ a b : V, (row a).testBit b.val = adj a b := by decide
theorem fullcheck : ∀ b : V, full.testBit b.val = true := by decide

theorem negrowcheck (a b : V) : (negrow a).testBit b.val = !adj a b := by
  simp [negrow, Nat.testBit_xor, rowcheck, fullcheck]

theorem mem_bits (m : Nat) (v : V) (h : m.testBit v.val = true) : v ∈ bits m :=
  List.mem_filter.mpr ⟨List.mem_finRange v, h⟩

-- The required W-signatures relative to (u1,u2,u3,u4) are 10,11,9,13,5.
-- Every slot demands at least two neighbors in U, so a U-vertex cannot
-- itself occupy a slot whenever U is independent.
def slots (a b c : V) : List Nat :=
  [negrow 0 &&& row a &&& negrow b &&& row c,
   row 0 &&& row a &&& negrow b &&& row c,
   row 0 &&& negrow a &&& negrow b &&& row c,
   row 0 &&& negrow a &&& row b &&& row c,
   row 0 &&& negrow a &&& row b &&& negrow c]

def independentU (a b c : V) : Bool :=
  !(adj 0 a || adj 0 b || adj 0 c || adj a b || adj a c || adj b c)

-- A deliberately permissive independent transversal search. The slot
-- signatures are disjoint, but completeness does not need that fact.
def compatible : Nat → List Nat → Bool
  | _, [] => true
  | 0, _::_ => false
  | fuel+1, s::ss =>
    if (s::ss).any (· == 0) then false
    else (bits s).any (fun v =>
      compatible fuel (ss.map (fun t => t &&& negrow v)))

def search (a : V) : Bool :=
  (List.finRange 24).any (fun b =>
    (List.finRange 24).any (fun c =>
      independentU a b c && compatible 5 (slots a b c)))

theorem no_0 : search (0:V) = false := by decide
theorem no_1 : search (1:V) = false := by decide
theorem no_2 : search (2:V) = false := by decide
theorem no_3 : search (3:V) = false := by decide
theorem no_4 : search (4:V) = false := by decide
theorem no_5 : search (5:V) = false := by decide
theorem no_6 : search (6:V) = false := by decide
theorem no_7 : search (7:V) = false := by decide
theorem no_8 : search (8:V) = false := by decide
theorem no_9 : search (9:V) = false := by decide
theorem no_10 : search (10:V) = false := by decide
theorem no_11 : search (11:V) = false := by decide
theorem no_12 : search (12:V) = false := by decide
theorem no_13 : search (13:V) = false := by decide
theorem no_14 : search (14:V) = false := by decide
theorem no_15 : search (15:V) = false := by decide
theorem no_16 : search (16:V) = false := by decide
theorem no_17 : search (17:V) = false := by decide
theorem no_18 : search (18:V) = false := by decide
theorem no_19 : search (19:V) = false := by decide
theorem no_20 : search (20:V) = false := by decide
theorem no_21 : search (21:V) = false := by decide
theorem no_22 : search (22:V) = false := by decide
theorem no_23 : search (23:V) = false := by decide

theorem no_search : ∀ a : V, search a = false := by
  simp only [Fin.forall_fin_succ, Fin.forall_fin_zero]
  exact ⟨no_0, no_1, no_2, no_3, no_4, no_5, no_6, no_7,
    no_8, no_9, no_10, no_11, no_12, no_13, no_14, no_15,
    no_16, no_17, no_18, no_19, no_20, no_21, no_22, no_23, trivial⟩

def chosen : List Nat → List V → Prop
  | [], [] => True
  | s::ss, b::bs => s.testBit b.val = true ∧ chosen ss bs
  | _,_ => False

theorem chosen_nonzero (ss : List Nat) (bs : List V) (hc : chosen ss bs) :
    ss.any (· == 0) = false := by
  induction ss generalizing bs with
  | nil => rfl
  | cons s ss ih =>
    cases bs with
    | nil => simp [chosen] at hc
    | cons b bs =>
      have hne : s ≠ 0 := by
        intro h
        have hs := hc.1
        simp [h] at hs
      simp [List.any_cons, hne, ih bs hc.2]

theorem chosen_filter (ss : List Nat) (bs : List V) (v : V)
    (hc : chosen ss bs) (ha : ∀ b ∈ bs, adj v b = false) :
    chosen (ss.map (fun t => t &&& negrow v)) bs := by
  induction ss generalizing bs with
  | nil => cases bs <;> simp [chosen] at *
  | cons s ss ih =>
    cases bs with
    | nil => simp [chosen] at hc
    | cons b bs =>
      simp only [chosen, List.map_cons] at *
      refine ⟨?_, ih bs hc.2 (fun b hb => ha b (by simp [hb]))⟩
      simp [Nat.testBit_and, hc.1, negrowcheck, ha b (by simp)]

theorem compatible_complete (fuel : Nat) (ss : List Nat) (bs : List V)
    (hlen : ss.length ≤ fuel) (hc : chosen ss bs)
    (hp : bs.Pairwise (fun a b => adj a b = false)) :
    compatible fuel ss = true := by
  induction fuel generalizing ss bs with
  | zero =>
    cases ss with
    | nil => rfl
    | cons => simp at hlen
  | succ fuel ih =>
    cases ss with
    | nil => rfl
    | cons s ss =>
      cases bs with
      | nil => simp [chosen] at hc
      | cons b bs =>
        have hz := chosen_nonzero (s::ss) (b::bs) hc
        simp only [compatible, hz, Bool.false_eq_true, ite_false, List.any_eq_true]
        refine ⟨b, mem_bits s b hc.1, ?_⟩
        have hp' := List.pairwise_cons.mp hp
        apply ih _ bs (by simpa using hlen)
          (chosen_filter ss bs b hc.2 hp'.1) hp'.2

theorem search_complete (a b c : V)
    (hu : independentU a b c = true)
    (hc : compatible 5 (slots a b c) = true) : search a = true := by
  unfold search
  apply List.any_eq_true.mpr
  refine ⟨b, List.mem_finRange b, ?_⟩
  apply List.any_eq_true.mpr
  exact ⟨c, List.mem_finRange c, by simp [hu, hc]⟩

def shift (a v : V) : V := ⟨(a.val + v.val) % 24, by omega⟩
def difference (a b : V) : V := ⟨(b.val + 24 - a.val) % 24, by omega⟩

theorem shift_injective (a : V) : Function.Injective (shift a) := by
  intro u v h
  have h' := congrArg Fin.val h
  simp [shift] at h'
  apply Fin.ext
  omega

theorem shift_zero (a : V) : shift a 0 = a := by
  apply Fin.ext
  simp [shift, Nat.mod_eq_of_lt a.isLt]

theorem shift_difference (a b : V) : shift a (difference a b) = b := by
  apply Fin.ext
  simp [shift, difference]
  omega

theorem zero_difference (a : V) : shift (difference a 0) a = 0 := by
  apply Fin.ext
  simp [shift, difference]

theorem adj_shift (a u v : V) : adj (shift a u) (shift a v) = adj u v := by
  change Nat.testBit _ ((((a.val + v.val) % 24) + 24 -
    ((a.val + u.val) % 24)) % 24) = Nat.testBit _ ((v.val + 24 - u.val) % 24)
  congr 1
  omega

theorem adj_self : ∀ a : V, adj a a = false := by decide
theorem adj_sym : ∀ a b : V, adj a b = adj b a := by decide

theorem no_H2 : ¬Contains adj := by
  rintro ⟨f,hf,he⟩
  let g := fun i => shift (difference (f 0) 0) (f i)
  have hg (i j : T) : adj (g i) (g j) = target i j :=
    (adj_shift _ _ _).trans (he i j)
  have gzero : g 0 = 0 := zero_difference (f 0)
  have hu : independentU (g 1) (g 2) (g 3) = true := by
    simp [independentU, ←gzero, hg, target] <;> decide
  have hs : chosen (slots (g 1) (g 2) (g 3))
      [g 4,g 5,g 6,g 7,g 8] := by
    simp [chosen, slots, Nat.testBit_and, rowcheck, negrowcheck, ←gzero, hg, target] <;> decide
  have hp : ([g 4,g 5,g 6,g 7,g 8] : List V).Pairwise
      (fun a b => adj a b = false) := by
    have ht : ([4,5,6,7,8] : List T).Pairwise
        (fun i j => target i j = false) := by decide
    change (([4,5,6,7,8] : List T).map g).Pairwise
      (fun a b => adj a b = false)
    exact List.pairwise_map.mpr (ht.imp fun h => (hg _ _).trans h)
  have hc := compatible_complete 5 (slots (g 1) (g 2) (g 3))
    [g 4,g 5,g 6,g 7,g 8] (by simp [slots]) hs hp
  have hsearch := search_complete (g 1) (g 2) (g 3) hu hc
  rw [no_search] at hsearch
  contradiction

-- All23 oriented differences. Entries13..23 are reflections of entries11..1.
def witnessTable : List (List Nat) := [
  [0,0,0,0,0,0,0,0,0],
  [0,2,15,4,1,3,21,7,16],
  [0,19,14,5,12,2,8,21,17],
  [0,2,15,4,3,1,21,7,16],
  [0,10,15,20,13,17,4,23,8],
  [0,14,9,4,11,7,5,1,16],
  [0,11,22,9,12,8,17,6,21],
  [0,14,9,4,7,21,3,1,16],
  [0,22,10,8,5,1,16,7,3],
  [22,0,13,2,9,23,19,5,14],
  [0,11,22,9,12,10,16,1,21],
  [0,2,15,4,5,1,11,7,16],
  [0,13,2,11,14,12,8,3,23],
  [0,22,9,20,19,23,13,17,8],
  [0,13,2,15,12,14,8,23,3],
  [2,0,11,22,15,1,5,19,10],
  [0,2,14,16,19,23,8,17,21],
  [0,10,15,20,17,3,21,23,8],
  [0,13,2,15,12,16,7,18,3],
  [0,10,15,20,13,17,19,23,8],
  [0,14,9,4,11,7,20,1,16],
  [0,22,9,20,21,23,3,17,8],
  [0,5,10,19,12,22,16,3,7],
  [0,22,9,20,23,21,3,17,8]
]

def witness (d : V) (i : T) : V :=
  ⟨((witnessTable[d.val]?.getD [])[i.val]?.getD 0) % 24, by omega⟩

def validWitness (d : V) : Prop :=
  d = 0 ∨ ((∀ i j : T, witness d i = witness d j → i = j) ∧
    ∀ i j : T, toggle adj 0 d (witness d i) (witness d j) = target i j)

instance (d : V) : Decidable (validWitness d) := by
  unfold validWitness
  infer_instance

theorem valid_0 : validWitness (0:V) := by decide
theorem valid_1 : validWitness (1:V) := by decide
theorem valid_2 : validWitness (2:V) := by decide
theorem valid_3 : validWitness (3:V) := by decide
theorem valid_4 : validWitness (4:V) := by decide
theorem valid_5 : validWitness (5:V) := by decide
theorem valid_6 : validWitness (6:V) := by decide
theorem valid_7 : validWitness (7:V) := by decide
theorem valid_8 : validWitness (8:V) := by decide
theorem valid_9 : validWitness (9:V) := by decide
theorem valid_10 : validWitness (10:V) := by decide
theorem valid_11 : validWitness (11:V) := by decide
theorem valid_12 : validWitness (12:V) := by decide
theorem valid_13 : validWitness (13:V) := by decide
theorem valid_14 : validWitness (14:V) := by decide
theorem valid_15 : validWitness (15:V) := by decide
theorem valid_16 : validWitness (16:V) := by decide
theorem valid_17 : validWitness (17:V) := by decide
theorem valid_18 : validWitness (18:V) := by decide
theorem valid_19 : validWitness (19:V) := by decide
theorem valid_20 : validWitness (20:V) := by decide
theorem valid_21 : validWitness (21:V) := by decide
theorem valid_22 : validWitness (22:V) := by decide
theorem valid_23 : validWitness (23:V) := by decide

theorem witnesses_valid : ∀ d : V, validWitness d := by
  simp only [Fin.forall_fin_succ, Fin.forall_fin_zero]
  exact ⟨valid_0, valid_1, valid_2, valid_3, valid_4, valid_5, valid_6,
    valid_7, valid_8, valid_9, valid_10, valid_11, valid_12, valid_13,
    valid_14, valid_15, valid_16, valid_17, valid_18, valid_19,
    valid_20, valid_21, valid_22, valid_23, trivial⟩

theorem shift_beq (a u v : V) : (shift a u == shift a v) = (u == v) := by
  by_cases h : u = v
  · simp [h]
  · have h' : shift a u ≠ shift a v := fun he => h (shift_injective a he)
    rw [beq_eq_false_iff_ne.mpr h', beq_eq_false_iff_ne.mpr h]

theorem shift_beq_zero (a v : V) : (a == shift a v) = (0 == v) := by
  calc
    (a == shift a v) = (shift a 0 == shift a v) := by rw [shift_zero]
    _ = _ := shift_beq _ _ _

theorem toggle_shift (a d u v : V) :
    toggle adj a (shift a d) (shift a u) (shift a v) = toggle adj 0 d u v := by
  unfold toggle
  rw [adj_shift, shift_beq_zero, shift_beq, shift_beq_zero, shift_beq]

theorem every_toggle (a b : V) (hne : a ≠ b) : Contains (toggle adj a b) := by
  let d := difference a b
  have hd : shift a d = b := shift_difference a b
  have hn : d ≠ 0 := by
    intro h
    rw [h, shift_zero] at hd
    exact hne hd
  rcases witnesses_valid d with h | ⟨hi,ha⟩
  · exact False.elim (hn h)
  · refine ⟨fun i => shift a (witness d i), ?_, ?_⟩
    · intro i j h
      exact hi i j (shift_injective a h)
    · intro i j
      rw [← hd, toggle_shift]
      exact ha i j

theorem H2_saturated : Saturated adj := ⟨no_H2, every_toggle⟩

#print axioms target_rows
#print axioms rowcheck
#print axioms no_search
#print axioms compatible_complete
#print axioms no_H2
#print axioms witnesses_valid
#print axioms H2_saturated

end H2A7
