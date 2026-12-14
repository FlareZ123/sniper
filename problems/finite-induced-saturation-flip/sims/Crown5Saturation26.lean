/- A completely kernel-checked 61-vertex induced-saturation witness for
   the five-crown and its complement. Lean 4.36.0-rc2; Std only.
   All closed computations use decide, not native_decide or bv_decide. -/
import Std
namespace D5
abbrev V := Fin 61
def adj (a b : V) : Bool := Nat.testBit 0x1c2fcd8f3c6cfd0e ((b.val + 61 - a.val) % 61)
def full : Nat := 0x1fffffffffffffff
def row (a : V) : Nat := ((0x1c2fcd8f3c6cfd0e <<< a.val) ||| (0x1c2fcd8f3c6cfd0e >>> (61 - a.val))) &&& full
def negrow (a : V) : Nat := full ^^^ row a
def bits (m : Nat) : List V := (List.finRange 61).filter (fun v => m.testBit v.val)
def after (v : V) : Nat := full ^^^ ((1 <<< (v.val+1))-1)
def candidates (A : List V) (last : V) : List V := bits (A.foldl (fun m a => m &&& row a) (after last))
def slot (A : List V) (a : V) : Nat := A.foldl (fun m w => if w == a then m else m &&& negrow w) (row a)
def compatible : Nat → List Nat → Bool
  | _, [] => true
  | 0, _::_ => false
  | fuel+1, s::ss => if (s::ss).any (· == 0) then false else (bits s).any (fun v => compatible fuel (ss.map (fun t => t &&& row v)))
def search (a1 : V) : Bool :=
  if adj 0 a1 && decide (0 < a1.val) then
    (candidates [0,a1] a1).any (fun a2 =>
      (candidates [0,a1,a2] a2).any (fun a3 =>
        (candidates [0,a1,a2,a3] a3).any (fun a4 =>
          let A := [0,a1,a2,a3,a4]
          compatible 5 (A.map (slot A)))))
  else false
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option maxHeartbeats 0 in
theorem rowcheck : ∀ a b : V, (row a).testBit b.val = adj a b := by decide
#print axioms rowcheck
set_option maxHeartbeats 0 in
theorem aftercheck : ∀ a b : V, (after a).testBit b.val = decide (a.val < b.val) := by decide
#print axioms aftercheck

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
theorem no_24 : search (24:V) = false := by decide
theorem no_25 : search (25:V) = false := by decide
theorem no_26 : search (26:V) = false := by decide
theorem no_27 : search (27:V) = false := by decide
theorem no_28 : search (28:V) = false := by decide
theorem no_29 : search (29:V) = false := by decide
theorem no_30 : search (30:V) = false := by decide
theorem no_31 : search (31:V) = false := by decide
theorem no_32 : search (32:V) = false := by decide
theorem no_33 : search (33:V) = false := by decide
theorem no_34 : search (34:V) = false := by decide
theorem no_35 : search (35:V) = false := by decide
theorem no_36 : search (36:V) = false := by decide
theorem no_37 : search (37:V) = false := by decide
theorem no_38 : search (38:V) = false := by decide
theorem no_39 : search (39:V) = false := by decide
theorem no_40 : search (40:V) = false := by decide
theorem no_41 : search (41:V) = false := by decide
theorem no_42 : search (42:V) = false := by decide
theorem no_43 : search (43:V) = false := by decide
theorem no_44 : search (44:V) = false := by decide
theorem no_45 : search (45:V) = false := by decide
theorem no_46 : search (46:V) = false := by decide
theorem no_47 : search (47:V) = false := by decide
theorem no_48 : search (48:V) = false := by decide
theorem no_49 : search (49:V) = false := by decide
theorem no_50 : search (50:V) = false := by decide
theorem no_51 : search (51:V) = false := by decide
theorem no_52 : search (52:V) = false := by decide
theorem no_53 : search (53:V) = false := by decide
theorem no_54 : search (54:V) = false := by decide
theorem no_55 : search (55:V) = false := by decide
theorem no_56 : search (56:V) = false := by decide
theorem no_57 : search (57:V) = false := by decide
theorem no_58 : search (58:V) = false := by decide
theorem no_59 : search (59:V) = false := by decide
theorem no_60 : search (60:V) = false := by decide

theorem no_search : ∀ a : V, search a = false := by
  simp only [Fin.forall_fin_succ, Fin.forall_fin_zero]
  exact ⟨no_0, no_1, no_2, no_3, no_4, no_5, no_6, no_7, no_8, no_9, no_10, no_11, no_12, no_13, no_14, no_15, no_16, no_17, no_18, no_19, no_20, no_21, no_22, no_23, no_24, no_25, no_26, no_27, no_28, no_29, no_30, no_31, no_32, no_33, no_34, no_35, no_36, no_37, no_38, no_39, no_40, no_41, no_42, no_43, no_44, no_45, no_46, no_47, no_48, no_49, no_50, no_51, no_52, no_53, no_54, no_55, no_56, no_57, no_58, no_59, no_60, trivial⟩
#print axioms no_search

abbrev P := V × V
abbrev T := Fin 10

def target (a b : T) : Bool := (a != b) && ((a.val / 5 == b.val / 5) || (a.val % 5 == b.val % 5))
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
  change Nat.testBit _ ((((a.val + v.val) % 61) + 61 - ((a.val + u.val) % 61)) % 61) = Nat.testBit _ ((v.val + 61 - u.val) % 61)
  congr 1
  omega

theorem adj_self (a : V) : adj a a = false := by
  unfold adj
  have h : (a.val + 61 - a.val) % 61 = 0 := by omega
  rw [h]
  decide

theorem adj_sym (a b : V) : adj a b = adj b a := by
  have h : ∀ d : Fin 61, Nat.testBit 0x1c2fcd8f3c6cfd0e d.val = Nat.testBit 0x1c2fcd8f3c6cfd0e ((61 - d.val) % 61) := by decide
  have h' := h (difference a b)
  unfold difference at h'
  dsimp at h'
  unfold adj
  rw [h']
  congr 1
  omega

def pairRel (p q : P) : Prop := adj p.1 q.1 = true ∧ adj p.2 q.2 = true ∧ adj p.1 q.2 = false ∧ adj q.1 p.2 = false

theorem pairRel_sym {p q : P} (h : pairRel p q) : pairRel q p := by
  rcases h with ⟨h1,h2,h3,h4⟩
  exact ⟨(adj_sym _ _).trans h1,(adj_sym _ _).trans h2,h4,h3⟩

def leP (p q : P) : Bool := decide (p.1.val ≤ q.1.val)

def sortP (l : List P) := l.mergeSort leP

theorem sort_perm (l : List P) : (sortP l).Perm l := List.mergeSort_perm l leP

theorem sort_order (l : List P) : (sortP l).Pairwise (fun p q => leP p q = true) := by
  apply List.pairwise_mergeSort
  · intro a b c h1 h2
    simp [leP] at *
    omega
  · intro a b
    simp [leP]
    omega


theorem fullcheck : ∀ b : V, full.testBit b.val = true := by decide

theorem negrowcheck (a b : V) : (negrow a).testBit b.val = !adj a b := by
  simp [negrow, Nat.testBit_xor, rowcheck, fullcheck]

theorem mem_bits (m : Nat) (v : V) (h : m.testBit v.val = true) : v ∈ bits m :=
  List.mem_filter.mpr ⟨List.mem_finRange v, h⟩

theorem fold_rows (A : List V) (m : Nat) (v : V)
    (hm : m.testBit v.val = true) (h : ∀ a ∈ A, adj a v = true) :
    (A.foldl (fun m a => m &&& row a) m).testBit v.val = true := by
  induction A generalizing m with
  | nil => exact hm
  | cons a A ih =>
    simp only [List.foldl_cons]
    apply ih
    · simp [Nat.testBit_and, hm, rowcheck, h a (by simp)]
    · intro a ha
      exact h a (by simp [ha])

theorem candidate_mem (A : List V) (last v : V)
    (hord : last.val < v.val) (h : ∀ a ∈ A, adj a v = true) : v ∈ candidates A last := by
  apply mem_bits
  apply fold_rows
  · simp [aftercheck, hord]
  · exact h

theorem fold_slot (A : List V) (a b : V) (m : Nat)
    (hm : m.testBit b.val = true) (h : ∀ w ∈ A, w ≠ a → adj w b = false) :
    (A.foldl (fun m w => if w == a then m else m &&& negrow w) m).testBit b.val = true := by
  induction A generalizing m with
  | nil => exact hm
  | cons w A ih =>
    simp only [List.foldl_cons]
    apply ih
    · by_cases he : w = a
      · simp [he, hm]
      · simp [he, Nat.testBit_and, hm, negrowcheck, h w (by simp) he]
    · intro w hw hne
      exact h w (by simp [hw]) hne

theorem slot_check (A : List V) (a b : V) (hm : adj a b = true)
    (h : ∀ w ∈ A, w ≠ a → adj w b = false) : (slot A a).testBit b.val = true := by
  apply fold_slot
  · simpa [rowcheck] using hm
  · exact h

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
    (hc : chosen ss bs) (ha : ∀ b ∈ bs, adj v b = true) :
    chosen (ss.map (fun t => t &&& row v)) bs := by
  induction ss generalizing bs with
  | nil => cases bs <;> simp [chosen] at *
  | cons s ss ih =>
    cases bs with
    | nil => simp [chosen] at hc
    | cons b bs =>
      simp only [chosen, List.map_cons] at *
      refine ⟨?_, ih bs hc.2 (fun b hb => ha b (by simp [hb]))⟩
      simp [Nat.testBit_and, hc.1, rowcheck, ha b (by simp)]

theorem compatible_complete (fuel : Nat) (ss : List Nat) (bs : List V)
    (hlen : ss.length ≤ fuel) (hc : chosen ss bs)
    (hp : bs.Pairwise (fun a b => adj a b = true)) : compatible fuel ss = true := by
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
        apply ih _ bs (by simpa using hlen) (chosen_filter ss bs b hc.2 hp'.1) hp'.2

theorem pairRel_members (l : List P) (h : l.Pairwise pairRel) (p q : P)
    (hp : p ∈ l) (hq : q ∈ l) (hne : p ≠ q) : pairRel p q := by
  induction l with
  | nil => simp at hp
  | cons u l ih =>
    have h' := List.pairwise_cons.mp h
    rcases List.mem_cons.mp hp with he|hp
    · subst p
      rcases List.mem_cons.mp hq with he|hq
      · exact False.elim (hne he.symm)
      · exact h'.1 q hq
    · rcases List.mem_cons.mp hq with he|hq
      · subst q
        exact pairRel_sym (h'.1 p hp)
      · exact ih h'.2 hp hq

theorem chosen_map (l : List P) (A : List V)
    (h : ∀ p ∈ l, (slot A p.1).testBit p.2.val = true) :
    chosen ((l.map Prod.fst).map (slot A)) (l.map Prod.snd) := by
  induction l with
  | nil => trivial
  | cons p l ih =>
    simp only [List.map_cons, chosen]
    exact ⟨h p (by simp), ih (fun q hq => h q (by simp [hq]))⟩

theorem chosen_pairs (l : List P) (h : l.Pairwise pairRel)
    (hm : ∀ p ∈ l, adj p.1 p.2 = true) :
    chosen ((l.map Prod.fst).map (slot (l.map Prod.fst))) (l.map Prod.snd) := by
  apply chosen_map
  intro p hp
  apply slot_check _ _ _ (hm p hp)
  intro w hw hne
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hw
  have hqp : q ≠ p := by
    intro he
    exact hne (congrArg Prod.fst he)
  exact (pairRel_members l h q p hq hp hqp).2.2.1

theorem search_complete (a1 a2 a3 a4 : V)
    (ho : ([0,a1,a2,a3,a4] : List V).Pairwise (fun a b => a.val < b.val))
    (ha : ([0,a1,a2,a3,a4] : List V).Pairwise (fun a b => adj a b = true))
    (hc : compatible 5 ([0,a1,a2,a3,a4].map (slot [0,a1,a2,a3,a4])) = true) : search a1 = true := by
  have h01 := List.pairwise_cons.mp ho
  have h12 := List.pairwise_cons.mp h01.2
  have h23 := List.pairwise_cons.mp h12.2
  have h34 := List.pairwise_cons.mp h23.2
  have hA := List.pairwise_cons.mp ha
  have hB := List.pairwise_cons.mp hA.2
  have hC := List.pairwise_cons.mp hB.2
  have hD := List.pairwise_cons.mp hC.2
  have hpos : 0 < a1.val := h01.1 a1 (by simp)
  have hadj : adj 0 a1 = true := hA.1 a1 (by simp)
  unfold search
  simp only [hpos, hadj, decide_true, Bool.and_self, ite_true, List.any_eq_true]
  refine ⟨a2, candidate_mem _ _ _ (h12.1 a2 (by simp)) ?_, a3, candidate_mem _ _ _ (h23.1 a3 (by simp)) ?_, a4, candidate_mem _ _ _ (h34.1 a4 (by simp)) ?_, hc⟩
  · intro a h
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at h
    rcases h with rfl|rfl
    · exact hA.1 a2 (by simp)
    · exact hB.1 a2 (by simp)
  · intro a h
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at h
    rcases h with rfl|rfl|rfl
    · exact hA.1 a3 (by simp)
    · exact hB.1 a3 (by simp)
    · exact hC.1 a3 (by simp)
  · intro a h
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at h
    rcases h with rfl|rfl|rfl|rfl
    · exact hA.1 a4 (by simp)
    · exact hB.1 a4 (by simp)
    · exact hC.1 a4 (by simp)
    · exact hD.1 a4 (by simp)

theorem length_five {α : Type} (l : List α) (h : l.length = 5) :
    ∃ a b c d e, l = [a,b,c,d,e] := by
  rcases l with _ | ⟨a,l⟩
  · simp at h
  rcases l with _ | ⟨b,l⟩
  · simp at h
  rcases l with _ | ⟨c,l⟩
  · simp at h
  rcases l with _ | ⟨d,l⟩
  · simp at h
  rcases l with _ | ⟨e,l⟩
  · simp at h
  have hz : l.length = 0 := by simpa using h
  have he := List.length_eq_zero_iff.mp hz
  subst l
  exact ⟨a,b,c,d,e,rfl⟩

theorem no_anchored_pairs (l : List P) (hLen : l.length = 5)
    (h : l.Pairwise pairRel) (hm : ∀ p ∈ l, adj p.1 p.2 = true)
    (hanchor : 0 ∈ l.map Prod.fst) : False := by
  let s := sortP l
  have hsperm : s.Perm l := sort_perm l
  have hslen : s.length = 5 := hsperm.length_eq.trans hLen
  have hrel : s.Pairwise pairRel := (hsperm.pairwise_iff pairRel_sym).mpr h
  have hmatch : ∀ p ∈ s, adj p.1 p.2 = true := fun p hp => hm p (hsperm.mem_iff.mp hp)
  have hz : 0 ∈ s.map Prod.fst := (hsperm.map Prod.fst).mem_iff.mpr hanchor
  have horder := sort_order l
  change s.Pairwise (fun p q => leP p q = true) at horder
  have hstrict : (s.map Prod.fst).Pairwise (fun a b => a.val < b.val) := by
    apply List.pairwise_map.mpr
    apply (horder.and hrel).imp
    intro p q hh
    have hle : p.1.val ≤ q.1.val := by simpa [leP] using hh.1
    have hne : p.1.val ≠ q.1.val := by
      intro he
      have heq : p.1 = q.1 := Fin.ext he
      have he' := hh.2.1
      rw [heq, adj_self] at he'
      contradiction
    omega
  have hclique : (s.map Prod.fst).Pairwise (fun a b => adj a b = true) :=
    List.pairwise_map.mpr (hrel.imp fun hh => hh.1)
  have hbclique : (s.map Prod.snd).Pairwise (fun a b => adj a b = true) :=
    List.pairwise_map.mpr (hrel.imp fun hh => hh.2.1)
  have hchosen := chosen_pairs s hrel hmatch
  have hcomp := compatible_complete 5 _ _ (by simp [hslen]) hchosen hbclique
  obtain ⟨p0,p1,p2,p3,p4,hs⟩ := length_five s hslen
  rw [hs] at hstrict hclique hz hcomp
  simp only [List.map_cons, List.map_nil] at hstrict hclique hz hcomp
  have hp0 : p0.1 = 0 := by
    rcases List.mem_cons.mp hz with he|hz
    · exact he.symm
    · have hlt := (List.pairwise_cons.mp hstrict).1 0 hz
      exact False.elim (by omega)
  rw [hp0] at hstrict hclique hcomp
  have ht := search_complete p1.1 p2.1 p3.1 p4.1 hstrict hclique hcomp
  rw [no_search] at ht
  contradiction

def Embeds (G : V → V → Bool) (f : T → V) : Prop :=
  Function.Injective f ∧ ∀ i j, G (f i) (f j) = target i j

def Contains (G : V → V → Bool) : Prop := ∃ f, Embeds G f

def toggle (G : V → V → Bool) (a b : V) (u v : V) : Bool :=
  G u v ^^ (((a == u) && (b == v)) || ((a == v) && (b == u)))

def Saturated (G : V → V → Bool) : Prop :=
  ¬Contains G ∧ ∀ a b, a ≠ b → Contains (toggle G a b)

theorem no_D5 : ¬Contains adj := by
  rintro ⟨f,hf,he⟩
  let g := fun i => shift (difference (f 0) 0) (f i)
  have hg (i j : T) : adj (g i) (g j) = target i j := (adj_shift _ _ _).trans (he i j)
  have gzero : g 0 = 0 := zero_difference (f 0)
  let l : List P := [(g 0,g 5),(g 1,g 6),(g 2,g 7),(g 3,g 8),(g 4,g 9)]
  apply no_anchored_pairs l (by rfl)
  · simp [l, List.pairwise_cons, pairRel, hg]
    decide
  · intro p hp
    simp only [l, List.mem_cons, List.mem_nil_iff, or_false] at hp
    rcases hp with rfl|rfl|rfl|rfl|rfl <;> rw [hg] <;> decide
  · simp [l,gzero]

#print axioms no_D5

-- Exact witnesses in every oriented difference class.
def witnessTable : List (List Nat) := [
  [0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [0, 3, 18, 21, 53, 12, 1, 44, 9, 41],
  [0, 11, 14, 40, 43, 34, 23, 2, 5, 31],
  [0, 13, 26, 48, 60, 43, 3, 4, 30, 17],
  [0, 10, 11, 13, 59, 4, 7, 54, 5, 6],
  [0, 1, 14, 28, 29, 5, 23, 24, 38, 37],
  [0, 15, 26, 47, 58, 6, 17, 38, 20, 9],
  [0, 7, 8, 19, 29, 12, 25, 23, 52, 44],
  [0, 1, 11, 13, 14, 18, 20, 8, 5, 6],
  [0, 13, 14, 26, 40, 9, 31, 17, 44, 30],
  [0, 1, 2, 3, 15, 8, 9, 10, 56, 7],
  [0, 1, 2, 15, 48, 39, 11, 24, 25, 38],
  [0, 3, 35, 43, 46, 26, 52, 23, 41, 12],
  [0, 15, 18, 29, 50, 59, 13, 45, 56, 24],
  [0, 8, 10, 29, 50, 33, 6, 25, 14, 4],
  [0, 3, 21, 32, 53, 12, 15, 23, 44, 41],
  [0, 2, 16, 29, 51, 46, 20, 6, 7, 54],
  [0, 1, 11, 22, 33, 17, 16, 38, 56, 5],
  [0, 1, 14, 27, 40, 10, 44, 57, 45, 18],
  [0, 1, 2, 14, 60, 8, 19, 5, 6, 7],
  [0, 2, 20, 48, 49, 43, 44, 54, 56, 57],
  [0, 1, 2, 14, 15, 8, 9, 21, 6, 7],
  [0, 13, 14, 28, 47, 51, 23, 22, 9, 37],
  [0, 19, 27, 29, 48, 23, 4, 25, 44, 36],
  [0, 3, 13, 24, 46, 8, 30, 41, 9, 20],
  [0, 11, 25, 26, 53, 49, 30, 17, 16, 31],
  [0, 10, 21, 32, 60, 15, 37, 55, 4, 26],
  [0, 2, 10, 21, 42, 46, 17, 25, 6, 27],
  [0, 11, 13, 32, 53, 49, 9, 28, 17, 7],
  [0, 10, 12, 13, 60, 19, 29, 30, 16, 17],
  [0, 1, 19, 27, 30, 10, 36, 7, 25, 57],
  [0, 60, 42, 34, 31, 51, 25, 54, 36, 4],
  [0, 51, 49, 48, 1, 42, 32, 31, 45, 44],
  [0, 50, 48, 29, 8, 12, 52, 33, 44, 54],
  [0, 59, 51, 40, 19, 15, 44, 36, 55, 34],
  [0, 51, 40, 29, 1, 46, 24, 6, 57, 35],
  [0, 50, 36, 35, 8, 12, 31, 44, 45, 30],
  [0, 58, 48, 37, 15, 53, 31, 20, 52, 41],
  [0, 42, 34, 32, 13, 38, 57, 36, 17, 25],
  [0, 48, 47, 33, 14, 10, 38, 39, 52, 24],
  [0, 60, 59, 47, 46, 53, 52, 40, 55, 54],
  [0, 59, 41, 13, 12, 18, 17, 7, 5, 4],
  [0, 60, 59, 47, 1, 53, 42, 56, 55, 54],
  [0, 60, 47, 34, 21, 51, 17, 4, 16, 43],
  [0, 60, 50, 39, 28, 44, 45, 23, 5, 56],
  [0, 59, 45, 32, 10, 15, 41, 55, 54, 7],
  [0, 58, 40, 29, 8, 49, 46, 38, 17, 20],
  [0, 53, 51, 32, 11, 28, 55, 36, 47, 57],
  [0, 46, 43, 32, 11, 2, 48, 16, 5, 37],
  [0, 58, 26, 18, 15, 35, 9, 38, 20, 49],
  [0, 60, 59, 46, 13, 22, 50, 37, 36, 23],
  [0, 60, 59, 58, 46, 53, 52, 51, 5, 54],
  [0, 48, 47, 35, 21, 52, 30, 44, 17, 31],
  [0, 60, 50, 48, 47, 43, 41, 53, 56, 55],
  [0, 54, 53, 42, 32, 49, 36, 38, 9, 17],
  [0, 46, 35, 14, 3, 55, 44, 23, 41, 52],
  [0, 60, 47, 33, 32, 56, 38, 37, 23, 24],
  [0, 51, 50, 48, 2, 57, 54, 7, 56, 55],
  [0, 48, 35, 13, 1, 18, 58, 57, 31, 44],
  [0, 50, 47, 21, 18, 27, 38, 59, 56, 30],
  [0, 58, 43, 40, 8, 49, 60, 17, 52, 20]
]

def witness (d : V) (i : T) : V := ⟨((witnessTable[d.val]?.getD [])[i.val]?.getD 0) % 61, by omega⟩

def validWitness (d : V) : Prop :=
  d = 0 ∨ ((∀ i j : T, witness d i = witness d j → i = j) ∧
    ∀ i j : T, toggle adj 0 d (witness d i) (witness d j) = target i j)

instance (d : V) : Decidable (validWitness d) := by unfold validWitness; infer_instance
set_option maxRecDepth 100000
set_option maxHeartbeats 0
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
theorem valid_24 : validWitness (24:V) := by decide
theorem valid_25 : validWitness (25:V) := by decide
theorem valid_26 : validWitness (26:V) := by decide
theorem valid_27 : validWitness (27:V) := by decide
theorem valid_28 : validWitness (28:V) := by decide
theorem valid_29 : validWitness (29:V) := by decide
theorem valid_30 : validWitness (30:V) := by decide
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

theorem witnesses_valid : ∀ d : V, validWitness d := by
  simp only [Fin.forall_fin_succ, Fin.forall_fin_zero]
  exact ⟨valid_0, valid_1, valid_2, valid_3, valid_4, valid_5, valid_6, valid_7, valid_8, valid_9, valid_10, valid_11, valid_12, valid_13, valid_14, valid_15, valid_16, valid_17, valid_18, valid_19, valid_20, valid_21, valid_22, valid_23, valid_24, valid_25, valid_26, valid_27, valid_28, valid_29, valid_30, valid_31, valid_32, valid_33, valid_34, valid_35, valid_36, valid_37, valid_38, valid_39, valid_40, valid_41, valid_42, valid_43, valid_44, valid_45, valid_46, valid_47, valid_48, valid_49, valid_50, valid_51, valid_52, valid_53, valid_54, valid_55, valid_56, valid_57, valid_58, valid_59, valid_60, trivial⟩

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

theorem D5_saturated : Saturated adj := ⟨no_D5, every_toggle⟩

#print axioms witnesses_valid
#print axioms D5_saturated

-- The source crown has independent sides of size five and all cross edges
-- except the equal-index matching. The complement is the two-clique target.
def complement {α : Type} [BEq α] (G : α → α → Bool) (a b : α) : Bool :=
  (a != b) && !G a b

def crownTarget : T → T → Bool := complement target

theorem crown_target_exact : ∀ i j : T,
  crownTarget i j = ((i.val / 5 != j.val / 5) && (i.val % 5 != j.val % 5)) := by decide

theorem target_self : ∀ i : T, target i i = false := by decide

theorem target_sym : ∀ i j : T, target i j = target j i := by decide

def CrownContains (G : V → V → Bool) : Prop :=
  ∃ f : T → V, Function.Injective f ∧ ∀ i j, G (f i) (f j) = crownTarget i j

def CrownSaturated (G : V → V → Bool) : Prop :=
  ¬CrownContains G ∧ ∀ a b, a ≠ b → CrownContains (toggle G a b)

theorem complement_contains_iff (G : V → V → Bool) (hdiag : ∀ a, G a a = false) :
  CrownContains (complement G) ↔ Contains G := by
  constructor
  · rintro ⟨f,hi,he⟩
    refine ⟨f,hi,?_⟩
    intro i j
    by_cases h : i = j
    · subst j
      rw [hdiag, target_self]
    · have h' : f i ≠ f j := fun he => h (hi he)
      have hh := he i j
      unfold crownTarget complement at hh
      rw [bne_iff_ne.mpr h, bne_iff_ne.mpr h'] at hh
      simpa using hh
  · rintro ⟨f,hi,he⟩
    refine ⟨f,hi,?_⟩
    intro i j
    by_cases h : i = j
    · subst j
      simp [complement,crownTarget]
    · have h' : f i ≠ f j := fun he => h (hi he)
      unfold crownTarget complement
      rw [bne_iff_ne.mpr h, bne_iff_ne.mpr h', he]

theorem toggle_diagonal (G : V → V → Bool) (a b u : V) (hne : a ≠ b) :
    toggle G a b u u = G u u := by
  unfold toggle
  by_cases ha : a = u
  · subst u
    have hb : b ≠ a := Ne.symm hne
    simp [beq_eq_false_iff_ne.mpr hb]
  · simp [beq_eq_false_iff_ne.mpr ha]

theorem complement_toggle (G : V → V → Bool) (a b : V) (hne : a ≠ b) :
    toggle (complement G) a b = complement (toggle G a b) := by
  funext u v
  by_cases h : u = v
  · subst v
    rw [toggle_diagonal _ _ _ _ hne]
    simp [complement]
  · unfold toggle complement
    rw [bne_iff_ne.mpr h]
    simp only [Bool.true_and]
    cases G u v <;> cases (((a == u) && (b == v)) || ((a == v) && (b == u))) <;> decide

theorem C5_saturated : CrownSaturated (complement adj) := by
  constructor
  · intro h
    exact no_D5 ((complement_contains_iff adj adj_self).mp h)
  · intro a b hne
    rw [complement_toggle adj a b hne]
    apply (complement_contains_iff (toggle adj a b) _).mpr (every_toggle a b hne)
    intro u
    rw [toggle_diagonal _ _ _ _ hne, adj_self]

#print axioms crown_target_exact
#print axioms C5_saturated
end D5
