/- Complete literal H_3 saturation on a 61-vertex circulant.
   Agent 7, 14 December 2026. Lean 4.36.0-rc2; Std only.
   Target shores u1..u6 and w0..w6; host differences are
   ±{2,7,8,11,12,14,15,17,20} modulo 61.
   The U search uses nonzero partial W-signature pruning; the formal
   completeness proof has no external computation or axiomatic premise.
   Generic compatibility/translation scaffolding adapts Agent26's checked
   Crown5Saturation26.lean and the checked PathCutH2Agent7.lean. -/
import Std
namespace H3A7
abbrev V := Fin 61
abbrev T := Fin 13
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def adj (a b : V) : Bool :=
  Nat.testBit 0x866d2000012d984 ((b.val + 61 - a.val) % 61)

def target (a b : T) : Bool :=
  if a.val < 6 then
    if b.val < 6 then false
    else if (a.val + 1) % 2 = 0 then decide (b.val - 6 < a.val + 1)
    else decide (a.val + 1 ≤ b.val - 6)
  else if b.val < 6 then
    if (b.val + 1) % 2 = 0 then decide (a.val - 6 < b.val + 1)
    else decide (b.val + 1 ≤ a.val - 6)
  else false

def Embeds (G : V → V → Bool) (f : T → V) : Prop :=
  Function.Injective f ∧ ∀ i j, G (f i) (f j) = target i j

def Contains (G : V → V → Bool) : Prop := ∃ f, Embeds G f

def toggle (G : V → V → Bool) (a b : V) (u v : V) : Bool :=
  G u v ^^ (((a == u) && (b == v)) || ((a == v) && (b == u)))

def Saturated (G : V → V → Bool) : Prop :=
  ¬Contains G ∧ ∀ a b, a ≠ b → Contains (toggle G a b)


theorem target_rows : ∀ i j : T,
    target i j = Nat.testBit
      (([8064,192,7680,960,6144,4032,42,43,41,45,37,53,21] : List Nat)[i.val]?.getD 0) j.val := by
  decide

#check target_rows

theorem target_sym : ∀ i j : T, target i j = target j i := by decide
theorem target_self : ∀ i : T, target i i = false := by decide

#check target_self

def full : Nat := 0x1fffffffffffffff
def row (a : V) : Nat :=
  ((0x866d2000012d984 <<< a.val) ||| (0x866d2000012d984 >>> (61 - a.val))) &&& full
def negrow (a : V) : Nat := full ^^^ row a
def bits (m : Nat) : List V :=
  (List.finRange 61).filter (fun v => m.testBit v.val)

theorem rowcheck : ∀ a b : V, (row a).testBit b.val = adj a b := by decide
#check rowcheck

theorem fullcheck : ∀ b : V, full.testBit b.val = true := by decide

#check fullcheck

theorem negrowcheck (a b : V) : (negrow a).testBit b.val = !adj a b := by
  simp [negrow, Nat.testBit_xor, rowcheck, fullcheck]

theorem mem_bits (m : Nat) (v : V) (h : m.testBit v.val = true) : v ∈ bits m :=
  List.mem_filter.mpr ⟨List.mem_finRange v, h⟩

#check mem_bits

def refineSlots (p : Nat) (u : V) : Nat → List Nat → List Nat
  | _, [] => []
  | j, s::ss =>
    (s &&& (if p.testBit j then row u else negrow u)) ::
      refineSlots p u (j+1) ss

def respects (p : Nat) (u : V) : Nat → List V → Prop
  | _, [] => True
  | j, b::bs => adj u b = p.testBit j ∧ respects p u (j+1) bs

def respectsRows : List Nat → List V → List V → Prop
  | [], [], _ => True
  | p::ps, u::us, bs => respects p u 0 bs ∧ respectsRows ps us bs
  | _, _, _ => False

def compatible : Nat → List Nat → Bool
  | _, [] => true
  | 0, _::_ => false
  | fuel+1, s::ss =>
    if (s::ss).any (· == 0) then false
    else (bits s).any (fun v =>
      compatible fuel (ss.map (fun t => t &&& negrow v)))

def leftSearch : Nat → List Nat → Nat → List Nat → Bool
  | _, [], _, ss => compatible 7 ss
  | 0, _::_, _, _ => false
  | fuel+1, p::ps, cand, ss =>
    (bits cand).any (fun u =>
      let ns := refineSlots p u 0 ss
      if ns.any (· == 0) then false
      else leftSearch fuel ps (cand &&& negrow u) ns)

def initialSlots : List Nat := [full,full,full,full,full,full,full]
def startSlots (a : V) : List Nat :=
  refineSlots 63 a 0 (refineSlots 126 0 0 initialSlots)
def remainingRows : List Nat := [120,15,3,96]

def search (a : V) : Bool :=
  if adj 0 a then false else
    let ss := startSlots a
    if ss.any (· == 0) then false
    else leftSearch 4 remainingRows (negrow 0 &&& negrow a) ss

theorem no_0 : search (0:V) = false := by decide
#check no_0
theorem no_1 : search (1:V) = false := by decide
#check no_1
theorem no_2 : search (2:V) = false := by decide
#check no_2
theorem no_3 : search (3:V) = false := by decide
#check no_3
theorem no_4 : search (4:V) = false := by decide
#check no_4
theorem no_5 : search (5:V) = false := by decide
#check no_5
theorem no_6 : search (6:V) = false := by decide
#check no_6
theorem no_7 : search (7:V) = false := by decide
#check no_7
theorem no_8 : search (8:V) = false := by decide
#check no_8
theorem no_9 : search (9:V) = false := by decide
#check no_9
theorem no_10 : search (10:V) = false := by decide
#check no_10
theorem no_11 : search (11:V) = false := by decide
#check no_11
theorem no_12 : search (12:V) = false := by decide
#check no_12
theorem no_13 : search (13:V) = false := by decide
#check no_13
theorem no_14 : search (14:V) = false := by decide
#check no_14
theorem no_15 : search (15:V) = false := by decide
#check no_15
theorem no_16 : search (16:V) = false := by decide
#check no_16
theorem no_17 : search (17:V) = false := by decide
#check no_17
theorem no_18 : search (18:V) = false := by decide
#check no_18
theorem no_19 : search (19:V) = false := by decide
#check no_19
theorem no_20 : search (20:V) = false := by decide
#check no_20
theorem no_21 : search (21:V) = false := by decide
#check no_21
theorem no_22 : search (22:V) = false := by decide
#check no_22
theorem no_23 : search (23:V) = false := by decide
#check no_23
theorem no_24 : search (24:V) = false := by decide
#check no_24
theorem no_25 : search (25:V) = false := by decide
#check no_25
theorem no_26 : search (26:V) = false := by decide
#check no_26
theorem no_27 : search (27:V) = false := by decide
#check no_27
theorem no_28 : search (28:V) = false := by decide
#check no_28
theorem no_29 : search (29:V) = false := by decide
#check no_29
theorem no_30 : search (30:V) = false := by decide
#check no_30
theorem no_31 : search (31:V) = false := by decide
#check no_31
theorem no_32 : search (32:V) = false := by decide
#check no_32
theorem no_33 : search (33:V) = false := by decide
#check no_33
theorem no_34 : search (34:V) = false := by decide
#check no_34
theorem no_35 : search (35:V) = false := by decide
#check no_35
theorem no_36 : search (36:V) = false := by decide
#check no_36
theorem no_37 : search (37:V) = false := by decide
#check no_37
theorem no_38 : search (38:V) = false := by decide
#check no_38
theorem no_39 : search (39:V) = false := by decide
#check no_39
theorem no_40 : search (40:V) = false := by decide
#check no_40
theorem no_41 : search (41:V) = false := by decide
#check no_41
theorem no_42 : search (42:V) = false := by decide
#check no_42
theorem no_43 : search (43:V) = false := by decide
#check no_43
theorem no_44 : search (44:V) = false := by decide
#check no_44
theorem no_45 : search (45:V) = false := by decide
#check no_45
theorem no_46 : search (46:V) = false := by decide
#check no_46
theorem no_47 : search (47:V) = false := by decide
#check no_47
theorem no_48 : search (48:V) = false := by decide
#check no_48
theorem no_49 : search (49:V) = false := by decide
#check no_49
theorem no_50 : search (50:V) = false := by decide
#check no_50
theorem no_51 : search (51:V) = false := by decide
#check no_51
theorem no_52 : search (52:V) = false := by decide
#check no_52
theorem no_53 : search (53:V) = false := by decide
#check no_53
theorem no_54 : search (54:V) = false := by decide
#check no_54
theorem no_55 : search (55:V) = false := by decide
#check no_55
theorem no_56 : search (56:V) = false := by decide
#check no_56
theorem no_57 : search (57:V) = false := by decide
#check no_57
theorem no_58 : search (58:V) = false := by decide
#check no_58
theorem no_59 : search (59:V) = false := by decide
#check no_59
theorem no_60 : search (60:V) = false := by decide
#check no_60

theorem no_search : ∀ a : V, search a = false := by
  simp only [Fin.forall_fin_succ, Fin.forall_fin_zero]
  exact ⟨no_0, no_1, no_2, no_3, no_4, no_5, no_6, no_7, no_8, no_9, no_10, no_11, no_12, no_13, no_14, no_15, no_16, no_17, no_18, no_19, no_20, no_21, no_22, no_23, no_24, no_25, no_26, no_27, no_28, no_29, no_30, no_31, no_32, no_33, no_34, no_35, no_36, no_37, no_38, no_39, no_40, no_41, no_42, no_43, no_44, no_45, no_46, no_47, no_48, no_49, no_50, no_51, no_52, no_53, no_54, no_55, no_56, no_57, no_58, no_59, no_60, trivial⟩

#check no_search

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

#check chosen_nonzero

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

#check chosen_filter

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

#check compatible_complete

theorem refine_length (p : Nat) (u : V) (j : Nat) (ss : List Nat) :
    (refineSlots p u j ss).length = ss.length := by
  induction ss generalizing j with
  | nil => rfl
  | cons s ss ih => simp [refineSlots, ih]

#check refine_length

theorem chosen_refine (p : Nat) (u : V) (j : Nat) (ss : List Nat) (bs : List V)
    (hc : chosen ss bs) (hr : respects p u j bs) :
    chosen (refineSlots p u j ss) bs := by
  induction ss generalizing bs j with
  | nil => cases bs <;> simp [chosen, refineSlots] at *
  | cons s ss ih =>
    cases bs with
    | nil => simp [chosen] at hc
    | cons b bs =>
      simp only [chosen, refineSlots, respects] at *
      refine ⟨?_, ih (bs := bs) (j := j+1) hc.2 hr.2⟩
      cases hbit : p.testBit j <;>
        simp [hbit, Nat.testBit_and, rowcheck, negrowcheck, hc.1, hr.1]

#check chosen_refine

theorem left_complete (fuel : Nat) (ps : List Nat) (us : List V)
    (cand : Nat) (ss : List Nat) (bs : List V)
    (hlen : ps.length ≤ fuel) (hss : ss.length ≤ 7)
    (hc : chosen ss bs)
    (hp : us.Pairwise (fun a b => adj a b = false))
    (hw : bs.Pairwise (fun a b => adj a b = false))
    (hcan : ∀ u ∈ us, cand.testBit u.val = true)
    (hr : respectsRows ps us bs) : leftSearch fuel ps cand ss = true := by
  induction fuel generalizing ps us cand ss bs with
  | zero =>
    cases ps with
    | nil => exact compatible_complete 7 ss bs hss hc hw
    | cons => simp at hlen
  | succ fuel ih =>
    cases ps with
    | nil => exact compatible_complete 7 ss bs hss hc hw
    | cons p ps =>
      cases us with
      | nil => simp [respectsRows] at hr
      | cons u us =>
        have hnew := chosen_refine p u 0 ss bs hc hr.1
        have hz := chosen_nonzero (refineSlots p u 0 ss) bs hnew
        simp only [leftSearch, List.any_eq_true]
        refine ⟨u, mem_bits cand u (hcan u (by simp)), ?_⟩
        simp only [hz, Bool.false_eq_true, ite_false]
        apply ih (ps := ps) (us := us) (cand := cand &&& negrow u)
          (ss := refineSlots p u 0 ss) (bs := bs)
        · simpa using hlen
        · simpa [refine_length] using hss
        · exact hnew
        · exact (List.pairwise_cons.mp hp).2
        · exact hw
        · intro v hv
          simp [Nat.testBit_and, hcan v (by simp [hv]), negrowcheck,
            (List.pairwise_cons.mp hp).1 v hv]
        · exact hr.2

#check left_complete

def shift (a v : V) : V := ⟨(a.val + v.val) % 61, by omega⟩
def difference (a b : V) : V := ⟨(b.val + 61 - a.val) % 61, by omega⟩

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
  change Nat.testBit _ ((((a.val + v.val) % 61) + 61 -
    ((a.val + u.val) % 61)) % 61) = Nat.testBit _ ((v.val + 61 - u.val) % 61)
  congr 1
  omega

theorem adj_self : ∀ a : V, adj a a = false := by decide
theorem adj_sym : ∀ a b : V, adj a b = adj b a := by decide

#check adj_sym

theorem no_H3 : ¬Contains adj := by
  rintro ⟨f,hf,he⟩
  let g := fun i => shift (difference (f 0) 0) (f i)
  have hg (i j : T) : adj (g i) (g j) = target i j :=
    (adj_shift _ _ _).trans (he i j)
  have gzero : g 0 = 0 := zero_difference (f 0)
  let bs : List V := [g 6,g 7,g 8,g 9,g 10,g 11,g 12]
  let us : List V := [g 2,g 3,g 1,g 4]
  have hi : chosen initialSlots bs := by
    simp [initialSlots, bs, chosen, fullcheck]
  have hr0 : respects 126 0 0 bs := by
    simp [respects, bs, ←gzero, hg, target] <;> decide
  have hr5 : respects 63 (g 5) 0 bs := by
    simp [respects, bs, hg, target] <;> decide
  have hs : chosen (startSlots (g 5)) bs :=
    chosen_refine 63 (g 5) 0 _ bs
      (chosen_refine 126 0 0 initialSlots bs hi hr0) hr5
  have hu : us.Pairwise (fun a b => adj a b = false) := by
    have ht : ([2,3,1,4] : List T).Pairwise
        (fun i j => target i j = false) := by decide
    change (([2,3,1,4] : List T).map g).Pairwise
      (fun a b => adj a b = false)
    exact List.pairwise_map.mpr (ht.imp fun h => (hg _ _).trans h)
  have hw : bs.Pairwise (fun a b => adj a b = false) := by
    have ht : ([6,7,8,9,10,11,12] : List T).Pairwise
        (fun i j => target i j = false) := by decide
    change (([6,7,8,9,10,11,12] : List T).map g).Pairwise
      (fun a b => adj a b = false)
    exact List.pairwise_map.mpr (ht.imp fun h => (hg _ _).trans h)
  have hr : respectsRows remainingRows us bs := by
    simp [respectsRows, remainingRows, respects, us, bs, hg, target] <;> decide
  have hcan : ∀ u ∈ us,
      (negrow 0 &&& negrow (g 5)).testBit u.val = true := by
    intro u hu'
    simp only [us, List.mem_cons, List.mem_nil_iff, or_false] at hu'
    rcases hu' with rfl|rfl|rfl|rfl <;>
      simp [Nat.testBit_and, negrowcheck, ←gzero, hg, target] <;> decide
  have hc := left_complete 4 remainingRows us
    (negrow 0 &&& negrow (g 5)) (startSlots (g 5)) bs
    (by decide) (by simp [startSlots, refine_length, initialSlots]) hs hu hw hcan hr
  have ha : adj 0 (g 5) = false := by
    rw [←gzero, hg]
    decide
  have hz := chosen_nonzero (startSlots (g 5)) bs hs
  have hsearch : search (g 5) = true := by
    simpa only [search, ha, hz, Bool.false_eq_true, ite_false] using hc
  rw [no_search] at hsearch
  contradiction

#check no_H3

def witnessTable : List (List Nat) := [
  [0,0,0,0,0,0,0,0,0,0,0,0,0],
  [0,35,48,3,39,9,23,20,17,1,7,59,41],
  [36,0,2,42,60,39,54,50,25,22,51,19,16],
  [19,0,38,1,37,10,3,8,60,21,27,30,26],
  [0,35,19,32,22,58,43,47,44,17,4,8,7],
  [21,0,24,3,48,25,5,14,23,10,32,36,4],
  [0,36,13,58,10,55,38,44,41,11,6,2,54],
  [0,7,52,23,42,4,21,15,12,11,2,50,44],
  [0,21,5,26,8,31,33,14,11,46,17,20,49],
  [19,0,45,58,32,16,9,8,5,4,31,30,34],
  [0,28,51,9,32,57,16,11,50,7,10,49,44],
  [0,26,42,58,39,3,11,14,17,44,49,53,54],
  [0,12,35,22,38,3,10,14,11,15,47,50,46],
  [0,43,5,33,9,27,35,41,44,13,12,7,17],
  [0,26,42,58,39,3,14,11,17,44,49,53,54],
  [0,45,19,55,15,58,38,47,41,11,12,17,7],
  [0,28,58,23,52,1,21,16,15,12,47,50,44],
  [0,19,42,58,45,3,17,11,14,50,49,53,59],
  [0,38,56,35,51,32,21,18,47,15,12,44,2],
  [0,43,5,21,18,34,23,41,14,19,46,20,59],
  [0,37,4,27,43,3,20,44,47,15,11,50,2],
  [0,28,58,23,52,1,16,21,15,12,47,50,44],
  [0,4,39,10,55,29,18,12,17,22,46,41,47],
  [0,4,31,30,60,3,18,50,47,23,17,14,46],
  [0,19,3,13,45,9,21,2,24,20,50,53,47],
  [0,18,58,23,48,27,16,25,15,12,47,41,46],
  [0,16,3,19,42,6,60,8,26,17,47,50,44],
  [0,23,42,19,45,13,21,11,2,27,54,59,53],
  [0,10,48,32,42,26,18,12,15,46,41,28,50],
  [57,0,1,22,6,27,29,7,10,42,16,13,55],
  [0,48,19,38,9,32,40,46,49,30,12,17,11],
  [0,13,42,23,52,29,21,15,12,31,49,44,50],
  [4,0,60,39,55,34,32,54,51,19,45,48,6],
  [0,51,13,29,19,35,43,49,46,15,20,33,11],
  [0,38,19,42,16,48,40,50,59,34,7,2,8],
  [0,45,58,42,19,55,1,53,35,44,14,11,17],
  [0,43,3,38,13,34,45,36,46,49,14,20,15],
  [0,42,58,48,16,52,40,59,37,41,11,8,14],
  [0,57,30,31,1,58,43,11,14,38,44,47,15],
  [0,57,22,51,6,32,43,49,44,39,15,20,14],
  [0,33,3,38,9,60,45,40,46,49,14,11,17],
  [0,24,57,34,18,58,41,17,14,46,50,11,59],
  [0,18,56,40,43,27,38,20,47,42,15,41,2],
  [0,23,5,26,10,29,40,43,14,46,49,17,59],
  [0,42,19,3,16,58,44,50,47,11,12,8,2],
  [0,33,3,38,9,60,40,45,46,49,14,11,17],
  [0,16,42,6,46,3,23,14,20,50,49,44,54],
  [0,35,19,3,22,58,47,50,44,17,12,8,7],
  [0,18,56,28,52,34,26,20,17,48,49,54,44],
  [0,49,26,39,23,58,51,47,50,46,14,11,15],
  [0,35,19,3,22,58,50,47,44,17,12,8,7],
  [0,33,10,52,29,4,45,50,11,54,51,12,17],
  [42,0,16,3,29,45,52,53,56,57,30,31,27],
  [0,40,56,35,53,30,28,47,50,15,44,41,12],
  [0,54,9,38,19,57,40,46,49,50,59,11,17],
  [0,25,48,3,51,6,23,17,20,50,55,59,7],
  [40,0,37,58,13,36,56,47,38,51,29,25,57],
  [0,26,42,29,39,3,18,14,17,44,57,53,54],
  [42,0,23,60,24,51,58,53,1,40,34,31,35],
  [25,0,59,19,1,22,7,11,36,39,10,42,45],
  [0,26,13,58,22,52,38,41,44,60,54,2,20]
]

def witness (d : V) (i : T) : V :=
  ⟨((witnessTable[d.val]?.getD [])[i.val]?.getD 0) % 61, by omega⟩

def validWitness (d : V) : Prop :=
  d = 0 ∨ ((∀ i j : T, witness d i = witness d j → i = j) ∧
    ∀ i j : T, toggle adj 0 d (witness d i) (witness d j) = target i j)

instance (d : V) : Decidable (validWitness d) := by
  unfold validWitness
  infer_instance

theorem valid_0 : validWitness (0:V) := by decide
#check valid_0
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
#check valid_10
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
#check valid_20
theorem valid_21 : validWitness (21:V) := by decide
theorem valid_22 : validWitness (22:V) := by decide
theorem valid_23 : validWitness (23:V) := by decide
theorem valid_24 : validWitness (24:V) := by decide
theorem valid_25 : validWitness (25:V) := by decide
theorem valid_26 : validWitness (26:V) := by decide
theorem valid_27 : validWitness (27:V) := by decide
theorem valid_28 : validWitness (28:V) := by decide
theorem valid_29 : validWitness (29:V) := by decide
theorem valid_30 : validWitness (30:V) := by decide
#check valid_30
theorem valid_31 : validWitness (31:V) := by decide
theorem valid_32 : validWitness (32:V) := by decide
theorem valid_33 : validWitness (33:V) := by decide
theorem valid_34 : validWitness (34:V) := by decide
theorem valid_35 : validWitness (35:V) := by decide
theorem valid_36 : validWitness (36:V) := by decide
theorem valid_37 : validWitness (37:V) := by decide
theorem valid_38 : validWitness (38:V) := by decide
theorem valid_39 : validWitness (39:V) := by decide
theorem valid_40 : validWitness (40:V) := by decide
#check valid_40
theorem valid_41 : validWitness (41:V) := by decide
theorem valid_42 : validWitness (42:V) := by decide
theorem valid_43 : validWitness (43:V) := by decide
theorem valid_44 : validWitness (44:V) := by decide
theorem valid_45 : validWitness (45:V) := by decide
theorem valid_46 : validWitness (46:V) := by decide
theorem valid_47 : validWitness (47:V) := by decide
theorem valid_48 : validWitness (48:V) := by decide
theorem valid_49 : validWitness (49:V) := by decide
theorem valid_50 : validWitness (50:V) := by decide
#check valid_50
theorem valid_51 : validWitness (51:V) := by decide
theorem valid_52 : validWitness (52:V) := by decide
theorem valid_53 : validWitness (53:V) := by decide
theorem valid_54 : validWitness (54:V) := by decide
theorem valid_55 : validWitness (55:V) := by decide
theorem valid_56 : validWitness (56:V) := by decide
theorem valid_57 : validWitness (57:V) := by decide
theorem valid_58 : validWitness (58:V) := by decide
theorem valid_59 : validWitness (59:V) := by decide
theorem valid_60 : validWitness (60:V) := by decide
#check valid_60

theorem witnesses_valid : ∀ d : V, validWitness d := by
  simp only [Fin.forall_fin_succ, Fin.forall_fin_zero]
  exact ⟨valid_0, valid_1, valid_2, valid_3, valid_4, valid_5, valid_6, valid_7, valid_8, valid_9, valid_10, valid_11, valid_12, valid_13, valid_14, valid_15, valid_16, valid_17, valid_18, valid_19, valid_20, valid_21, valid_22, valid_23, valid_24, valid_25, valid_26, valid_27, valid_28, valid_29, valid_30, valid_31, valid_32, valid_33, valid_34, valid_35, valid_36, valid_37, valid_38, valid_39, valid_40, valid_41, valid_42, valid_43, valid_44, valid_45, valid_46, valid_47, valid_48, valid_49, valid_50, valid_51, valid_52, valid_53, valid_54, valid_55, valid_56, valid_57, valid_58, valid_59, valid_60, trivial⟩

#check witnesses_valid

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

theorem H3_saturated : Saturated adj := ⟨no_H3, every_toggle⟩

#check H3_saturated

#print axioms target_rows
#print axioms rowcheck
#print axioms no_search
#print axioms chosen_refine
#print axioms left_complete
#print axioms no_H3
#print axioms witnesses_valid
#print axioms H3_saturated
end H3A7
