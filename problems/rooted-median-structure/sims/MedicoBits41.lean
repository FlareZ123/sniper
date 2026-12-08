import Medico41

namespace Medico41
namespace Bits
abbrev Label (V : Type) := V → Bool
variable {V : Type}

def card (l : List V) (a : Label V) : Nat := l.countP a
def meet (a b : Label V) : Label V := fun x => a x && b x
def join (a b : Label V) : Label V := fun x => a x || b x
def diff (a b : Label V) : Label V := fun x => a x && !b x
def xor (a b : Label V) : Label V := fun x => a x != b x
def delta (l : List V) (a b : Label V) : Nat := card l (xor a b)
def Sub (a b : Label V) : Prop := ∀ x, a x = true → b x = true
def empty : Label V := fun _ => false

theorem card_empty (l : List V) : card l (empty : Label V) = 0 := by
  apply List.countP_eq_zero.mpr
  simp [empty]

theorem card_partition (l : List V) (a b : Label V) :
    card l a = card l (meet a b) + card l (diff a b) := by
  unfold card meet diff
  simpa only [List.countP_filter] using List.countP_eq_countP_filter_add l a b

theorem card_union (l : List V) (a b : Label V) :
    card l (join a b) + card l (meet a b) = card l a + card l b := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    simp only [card, List.countP_cons] at ih ⊢
    cases ha : a x <;> cases hb : b x <;> simp [join, meet, ha,hb] <;> omega

theorem delta_eq (l : List V) (a b : Label V) :
    delta l a b + 2 * card l (meet a b) = card l a + card l b := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    simp only [delta, card, List.countP_cons] at ih ⊢
    cases ha : a x <;> cases hb : b x <;> simp [xor, meet, ha,hb] <;> omega

theorem meet_comm (a b : Label V) : meet a b = meet b a := by
  funext x; simp [meet, Bool.and_comm]

theorem delta_symm (l : List V) (a b : Label V) : delta l a b = delta l b a := by
  have h1 := delta_eq l a b
  have h2 := delta_eq l b a
  rw [meet_comm b a] at h2
  omega

theorem meet_left (a b : Label V) : Sub (meet a b) a := by
  intro x hx; exact (show a x = true ∧ b x = true by simpa [meet] using hx).1

theorem meet_right (a b : Label V) : Sub (meet a b) b := by
  intro x hx; exact (show a x = true ∧ b x = true by simpa [meet] using hx).2

theorem meet_sub {a b c : Label V} (ha : Sub c a) (hb : Sub c b) : Sub c (meet a b) := by
  intro x hx; simp [meet,ha x hx,hb x hx]

theorem sub_meet_eq {a b : Label V} (h : Sub a b) : meet a b = a := by
  funext x; cases ha : a x <;> simp [meet,ha,h x]

theorem card_mono (l : List V) {a b : Label V} (h : Sub a b) : card l a ≤ card l b := by
  have hh := card_partition l b a
  rw [meet_comm b a, sub_meet_eq h] at hh
  omega

theorem card_zero_iff (E : Enumerated V) (a : Label V) : card E.vertices a = 0 ↔ a = empty := by
  constructor
  · intro h
    have hz := List.countP_eq_zero.mp h
    funext x
    have hn := hz x (E.complete x)
    cases hx : a x <;> simp_all [empty]
  · intro h; rw [h]; exact card_empty _

theorem eq_of_sub_card (E : Enumerated V) {a b : Label V} (h : Sub a b)
    (hc : card E.vertices a = card E.vertices b) : a = b := by
  have hh := card_partition E.vertices b a
  rw [meet_comm b a, sub_meet_eq h] at hh
  have hz : card E.vertices (diff b a) = 0 := by omega
  have he := (card_zero_iff E _).mp hz
  funext x
  have hx := congrFun he x
  cases ha : a x <;> cases hb : b x <;> simp_all [diff,empty,Sub]

theorem sub_of_delta (E : Enumerated V) {a b : Label V}
    (h : delta E.vertices a b + card E.vertices a = card E.vertices b) : Sub a b := by
  have hd := delta_eq E.vertices a b
  have hp := card_partition E.vertices a b
  have hz : card E.vertices (diff a b) = 0 := by omega
  have he := (card_zero_iff E _).mp hz
  intro x hx
  have h := congrFun he x
  simpa [diff,empty,hx] using h

theorem delta_of_sub (l : List V) {a b : Label V} (h : Sub a b) :
    delta l a b + card l a = card l b := by
  have hd := delta_eq l a b
  rw [sub_meet_eq h] at hd
  omega

theorem one_diff (l : List V) {a b : Label V}
    (hc : card l a = card l b) (hd : delta l a b = 2) : card l (diff a b) = 1 := by
  have h := delta_eq l a b
  have h' := card_partition l a b
  omega

theorem card_one (E : Enumerated V) {a : Label V} (h : card E.vertices a = 1) :
    ∃ c, ∀ x, a x = true ↔ x = c := by
  unfold card at h
  rw [List.countP_eq_length_filter] at h
  obtain ⟨c,hc⟩ := List.length_eq_one_iff.mp h
  refine ⟨c,fun x => ?_⟩
  have he : x ∈ E.vertices.filter a ↔ a x = true := by simp [E.complete x]
  rw [hc] at he
  simpa using he.symm

theorem diff_singleton (E : Enumerated V) {a b : Label V} (hc : card E.vertices (diff a b) = 1)
    {c : V} (hca : a c = true) (hcb : b c = false) :
    ∀ x, diff a b x = true ↔ x = c := by
  obtain ⟨d,hd⟩ := card_one E hc
  have hcd := (hd c).mp (by simp [diff,hca,hcb])
  simpa [← hcd] using hd

theorem triangle_top_or_star (E : Enumerated V) {a b c : Label V}
    (hab : card E.vertices a = card E.vertices b)
    (hac : card E.vertices a = card E.vertices c)
    (hAB : delta E.vertices a b = 2)
    (hAC : delta E.vertices a c = 2)
    (hBC : delta E.vertices b c = 2) :
    Sub c (join a b) ∨ (meet a b = meet a c ∧ meet a b = meet b c) := by
  classical
  by_cases ht : Sub c (join a b)
  · exact Or.inl ht
  · right
    have hex : ∃ x, c x = true ∧ join a b x = false := by
      apply Classical.byContradiction
      intro hn
      apply ht
      intro x hx
      cases h : join a b x
      · exact False.elim (hn ⟨x,hx,h⟩)
      · rfl
    obtain ⟨x,hcx,hx⟩ := hex
    have ha : a x = false := by cases h : a x <;> simp_all [join]
    have hb : b x = false := by cases h : b x <;> simp_all [join]
    have hCA := one_diff E.vertices hac.symm ((delta_symm E.vertices c a).trans hAC)
    have hCB := one_diff E.vertices (hac.symm.trans hab) ((delta_symm E.vertices c b).trans hBC)
    have hsa := diff_singleton E hCA hcx ha
    have hsb := diff_singleton E hCB hcx hb
    have hmeet : meet a c = meet b c := by
      funext y
      have hy1 := hsa y
      have hy2 := hsb y
      cases hcy : c y <;> cases hay : a y <;> cases hby : b y <;> simp_all [meet,diff]
    have hsub : Sub (meet a c) (meet a b) := by
      apply meet_sub
      · exact meet_left _ _
      · rw [hmeet]; exact meet_left _ _
    have h1 := delta_eq E.vertices a b
    have h2 := delta_eq E.vertices a c
    have hcard : card E.vertices (meet a c) = card E.vertices (meet a b) := by omega
    have he := eq_of_sub_card E hsub hcard
    exact ⟨he.symm,he.symm.trans hmeet⟩

/-- A one-coordinate change increments the cardinality by exactly one. -/
theorem card_change (E : Enumerated V) {a b : Label V} (c : V)
    (ha : a c = false) (hb : b c = true) (h : ∀ x, x ≠ c → a x = b x) :
    card E.vertices b = card E.vertices a + 1 := by
  classical
  have hp := List.perm_cons_erase (E.complete c)
  have h1 := hp.countP_eq a
  have h2 := hp.countP_eq b
  simp only [card,List.countP_cons,ha,hb,Bool.false_eq_true,ite_false,ite_true,Nat.add_zero] at h1 h2 ⊢
  have hh : (E.vertices.erase c).countP a = (E.vertices.erase c).countP b := by
    apply List.countP_congr
    intro x hx
    rw [h x ((E.nodup.mem_erase_iff.mp hx).1)]
  omega

def insert [DecidableEq V] (a : Label V) (c : V) : Label V := fun x => if x = c then true else a x
def erase [DecidableEq V] (a : Label V) (c : V) : Label V := fun x => if x = c then false else a x

theorem insert_card [DecidableEq V] (E : Enumerated V) {a : Label V} {c : V} (h : a c = false) :
    card E.vertices (insert a c) = card E.vertices a + 1 :=
  card_change E c h (by simp [insert]) (fun x hx => by simp [insert,hx])

theorem erase_card [DecidableEq V] (E : Enumerated V) {a : Label V} {c : V} (h : a c = true) :
    card E.vertices (erase a c) + 1 = card E.vertices a :=
  (card_change E c (by simp [erase]) h (fun x hx => by simp [erase,hx])).symm

theorem sub_diff_one [DecidableEq V] (E : Enumerated V) {a b : Label V}
    (hs : Sub a b) (hc : card E.vertices a + 1 = card E.vertices b) :
    ∃ c, b c = true ∧ a c = false ∧ a = erase b c := by
  have h := card_partition E.vertices b a
  rw [meet_comm b a, sub_meet_eq hs] at h
  have h1 : card E.vertices (diff b a) = 1 := by omega
  obtain ⟨c,hc'⟩ := card_one E h1
  have htrue := (hc' c).mpr rfl
  have hb : b c = true := (show b c = true ∧ a c = false by simpa [diff] using htrue).1
  have ha : a c = false := by simpa [diff,hb] using htrue
  refine ⟨c,hb,ha,?_⟩
  funext x
  by_cases he : x = c
  · subst x; simp [erase,ha]
  · simp only [erase,he,ite_false]
    have hh := hc' x
    cases hax : a x <;> cases hbx : b x <;> simp_all [diff,Sub]

theorem erase_delta [DecidableEq V] (E : Enumerated V) {s t : Label V} {c : V} (hs : s c = true) :
    if t c then delta E.vertices (erase s c) t = delta E.vertices s t + 1
    else delta E.vertices (erase s c) t + 1 = delta E.vertices s t := by
  cases ht : t c
  · simp only [Bool.false_eq_true, ite_false, delta]
    exact (card_change E c (by simp [xor,erase,ht]) (by simp [xor,hs,ht]) (fun x hx => by simp [xor,erase,hx])).symm
  · simp only [ite_true,delta]
    exact card_change E c (by simp [xor,hs,ht]) (by simp [xor,erase,ht]) (fun x hx => by simp [xor,erase,hx])

theorem insert_delta [DecidableEq V] (E : Enumerated V) {s t : Label V} {c : V}
    (hs : s c = false) (ht : t c = false) :
    delta E.vertices (insert s c) t = delta E.vertices s t + 1 := by
  exact card_change E c (by simp [xor,hs,ht]) (by simp [xor,insert,ht]) (fun x hx => by simp [xor,insert,hx])

end Bits
end Medico41
