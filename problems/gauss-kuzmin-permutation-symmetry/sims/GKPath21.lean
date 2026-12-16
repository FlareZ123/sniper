import Std

namespace GKPath21

variable {α : Type}

/- Undirected consecutive pair relation, on arbitrary lists. -/
def Adj : List α → α → α → Prop
  | [], _, _ => False
  | [_], _, _ => False
  | a::b::t, u, v => (a = u ∧ b = v) ∨ (a = v ∧ b = u) ∨ Adj (b::t) u v

theorem adj_mem {xs : List α} {u v : α} (h : Adj xs u v) : u ∈ xs ∧ v ∈ xs := by
  induction xs with
  | nil => simp [Adj] at h
  | cons a xs ih =>
    cases xs with
    | nil => simp [Adj] at h
    | cons b t =>
      rw [Adj] at h
      rcases h with h | h | h
      · rcases h with ⟨rfl,rfl⟩; simp
      · rcases h with ⟨rfl,rfl⟩; simp
      · obtain ⟨hu,hv⟩ := ih h
        exact ⟨List.mem_cons_of_mem _ hu, List.mem_cons_of_mem _ hv⟩

theorem head_adj_iff {a b v : α} {xs : List α} (h : (a::b::xs).Nodup) :
    Adj (a::b::xs) a v ↔ b = v := by
  rw [Adj]
  constructor
  · intro hh
    rcases hh with hh | hh | hh
    · exact hh.2
    · have hnot := (List.nodup_cons.mp h).1
      exact False.elim (hnot (by simp [hh.2]))
    · exact False.elim ((List.nodup_cons.mp h).1 (adj_mem hh).1)
  · intro hv
    exact Or.inl ⟨rfl,hv⟩

theorem tail_adj_iff {a u v : α} {xs : List α} (hu : a ≠ u) (hv : a ≠ v) :
    Adj (a::xs) u v ↔ Adj xs u v := by
  cases xs with
  | nil => simp [Adj]
  | cons b ys => simp [Adj,hu,hv]

theorem adj_cons_of_tail {a u v : α} {xs : List α} (h : Adj xs u v) :
    Adj (a::xs) u v := by
  cases xs with
  | nil => simp [Adj] at h
  | cons b ys => exact Or.inr (Or.inr h)

/- A simple undirected path with its first vertex specified determines
   its entire vertex list.  This uses no finiteness assumption on α. -/
theorem reconstruct (xs ys : List α) (hx : xs.Nodup) (hy : ys.Nodup)
    (hh : xs.head? = ys.head?) (he : ∀ u v, Adj xs u v ↔ Adj ys u v) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons a xs ih =>
    cases ys with
    | nil => simp at hh
    | cons b ys =>
      have hab : a = b := by simpa using hh
      subst b
      cases xs with
      | nil =>
        cases ys with
        | nil => rfl
        | cons c ys =>
          have h : Adj (a::c::ys) a c := Or.inl ⟨rfl,rfl⟩
          have := (he a c).mpr h
          simp [Adj] at this
      | cons c xs =>
        cases ys with
        | nil =>
          have h : Adj (a::c::xs) a c := Or.inl ⟨rfl,rfl⟩
          have := (he a c).mp h
          simp [Adj] at this
        | cons d ys =>
          have h : Adj (a::c::xs) a c := Or.inl ⟨rfl,rfl⟩
          have hdc : d = c := (head_adj_iff hy).mp ((he a c).mp h)
          subst d
          congr 1
          apply ih (c::ys) (List.nodup_cons.mp hx).2 (List.nodup_cons.mp hy).2 rfl
          intro u v
          by_cases hua : a = u
          · subst u
            constructor <;> intro ha
            · exact False.elim ((List.nodup_cons.mp hx).1 (adj_mem ha).1)
            · exact False.elim ((List.nodup_cons.mp hy).1 (adj_mem ha).1)
          · by_cases hva : a = v
            · subst v
              constructor <;> intro ha
              · exact False.elim ((List.nodup_cons.mp hx).1 (adj_mem ha).2)
              · exact False.elim ((List.nodup_cons.mp hy).1 (adj_mem ha).2)
            · exact (tail_adj_iff hua hva).symm.trans ((he u v).trans (tail_adj_iff hua hva))

theorem adj_append_singleton (xs : List α) (a u v : α) :
    Adj (xs ++ [a]) u v ↔ Adj xs u v ∨
    (xs.getLast? = some u ∧ a = v) ∨ (xs.getLast? = some v ∧ a = u) := by
  induction xs with
  | nil => simp [Adj]
  | cons b xs ih =>
    cases xs with
    | nil => simp [Adj]
    | cons c xs =>
      simp only [List.cons_append, Adj, List.getLast?_cons_cons]
      have hi := ih
      rw [List.cons_append] at hi
      rw [hi]
      grind

theorem adj_reverse (xs : List α) (u v : α) :
    Adj xs.reverse u v ↔ Adj xs u v := by
  induction xs with
  | nil => simp [Adj]
  | cons a xs ih =>
    rw [List.reverse_cons, adj_append_singleton, ih, List.getLast?_reverse]
    cases xs with
    | nil => simp [Adj]
    | cons b xs =>
      simp only [Adj, List.head?_cons, Option.some.injEq]
      grind

theorem nodup_rev (xs : List α) (h : xs.Nodup) : xs.reverse.Nodup := by
  simp only [List.Nodup, List.pairwise_reverse]
  exact h.imp (fun ha => Ne.symm ha)

/- Full reversal ambiguity, including singleton and empty paths. -/
theorem reconstruct_unoriented (xs ys : List α) (hx : xs.Nodup) (hy : ys.Nodup)
    (hh : xs.head? = ys.head? ∨ xs.head? = ys.getLast?)
    (he : ∀ u v, Adj xs u v ↔ Adj ys u v) : xs = ys ∨ xs = ys.reverse := by
  rcases hh with hh | hh
  · exact Or.inl (reconstruct xs ys hx hy hh he)
  · apply Or.inr
    apply reconstruct xs ys.reverse hx (nodup_rev ys hy)
    · simpa using hh
    · intro u v
      exact (he u v).trans (adj_reverse ys u v).symm

/- Evaluate the leading normalized coefficients at arbitrary Nat weights.
   These weights represent the complementary-variable monomials, not
   positive continued-fraction digits. -/
def front (xs : List α) (w : α → Nat) : Nat := (xs.head?.map w).getD 0
def back (xs : List α) (w : α → Nat) : Nat := (xs.getLast?.map w).getD 0

def edges (xs : List α) (w : α → Nat) : Nat :=
  match xs with
  | [] => 0
  | [_] => 0
  | a::b::t => w a * w b + edges (b::t) w

def sig1 (xs : List α) (w : α → Nat) : Nat := front xs w + back xs w

def sig2 (xs : List α) (w : α → Nat) : Nat :=
  2 * edges xs w + front xs w * back xs w

theorem front_le_one (xs : List α) (w : α → Nat) (hw : ∀ a, w a ≤ 1) : front xs w ≤ 1 := by
  cases xs <;> simp [front, hw]

theorem back_le_one (xs : List α) (w : α → Nat) (hw : ∀ a, w a ≤ 1) : back xs w ≤ 1 := by
  unfold back
  cases xs.getLast? <;> simp [hw]

theorem binary_product (a b c d : Nat) (ha : a ≤ 1) (hb : b ≤ 1)
    (hc : c ≤ 1) (hd : d ≤ 1) (h : a+b=c+d) : a*b=c*d := by
  have ha' : a = 0 ∨ a = 1 := by omega
  have hb' : b = 0 ∨ b = 1 := by omega
  have hc' : c = 0 ∨ c = 1 := by omega
  have hd' : d = 0 ∨ d = 1 := by omega
  rcases ha' with rfl | rfl <;> rcases hb' with rfl | rfl <;>
    rcases hc' with rfl | rfl <;> rcases hd' with rfl | rfl <;> simp_all

theorem edge_probe_cancel (xs ys : List α) (w : α → Nat) (hw : ∀ a, w a ≤ 1)
    (h1 : sig1 xs w = sig1 ys w) (h2 : sig2 xs w = sig2 ys w) : edges xs w = edges ys w := by
  have hp := binary_product (front xs w) (back xs w) (front ys w) (back ys w)
    (front_le_one xs w hw) (back_le_one xs w hw)
    (front_le_one ys w hw) (back_le_one ys w hw) h1
  unfold sig2 at h2
  omega

section Probes
variable [DecidableEq α]

def mark (u : α) (x : α) : Nat := if x=u then 1 else 0

def mark2 (u v : α) (x : α) : Nat := if x=u ∨ x=v then 1 else 0

theorem endpoint_probe_front (xs ys : List α) (h : ∀ w, sig1 xs w = sig1 ys w) :
    xs.head? = ys.head? ∨ xs.head? = ys.getLast? := by
  cases xs with
  | nil =>
    cases ys with
    | nil => exact Or.inl rfl
    | cons b ys =>
      have hh := h (fun _ => 1)
      simp only [sig1, front, back, List.head?_nil, List.getLast?_nil, Option.map_none,
        Option.getD_none, Nat.zero_add, List.head?_cons, Option.map_some, Option.getD_some] at hh
      omega
  | cons a xs =>
    have hh := h (mark a)
    apply Classical.byContradiction
    intro hn
    have hl : (a::xs).head? = some a := rfl
    have hy1 : ys.head? ≠ some a := by
      intro hy; exact hn (Or.inl (hl.trans hy.symm))
    have hy2 : ys.getLast? ≠ some a := by
      intro hy; exact hn (Or.inr (hl.trans hy.symm))
    have hfront : front ys (mark a) = 0 := by
      unfold front
      cases hys : ys.head? with
      | none => rfl
      | some b =>
        have hba : b ≠ a := by intro hb; exact hy1 (hb ▸ hys)
        simp [mark,hba]
    have hback : back ys (mark a) = 0 := by
      unfold back
      cases hys : ys.getLast? with
      | none => rfl
      | some b =>
        have hba : b ≠ a := by intro hb; exact hy2 (hb ▸ hys)
        simp [mark,hba]
    unfold sig1 at hh
    rw [hfront,hback] at hh
    have hf : front (a::xs) (mark a) = 1 := by simp [front,mark]
    rw [hf] at hh
    omega

theorem edge_mark2 (xs : List α) (u v : α) (_huv : u ≠ v) (hx : xs.Nodup) :
    0 < edges xs (mark2 u v) ↔ Adj xs u v := by
  induction xs with
  | nil => simp [edges,Adj]
  | cons a xs ih =>
    cases xs with
    | nil => simp [edges,Adj]
    | cons b t =>
      have hab : a ≠ b := by
        intro h; exact (List.nodup_cons.mp hx).1 (by simp [h])
      have htail := ih (List.nodup_cons.mp hx).2
      have hp : 0 < mark2 u v a * mark2 u v b ↔
        (a=u ∧ b=v) ∨ (a=v ∧ b=u) := by
        unfold mark2
        split <;> split <;> simp_all
        grind
      rw [edges, Adj]
      have hadd : 0 < mark2 u v a * mark2 u v b + edges (b::t) (mark2 u v) ↔
        0 < mark2 u v a * mark2 u v b ∨ 0 < edges (b::t) (mark2 u v) := by omega
      rw [hadd, hp, htail]
      grind

omit [DecidableEq α] in
theorem adj_irrefl (xs : List α) (u : α) (hx : xs.Nodup) : ¬ Adj xs u u := by
  induction xs with
  | nil => simp [Adj]
  | cons a xs ih =>
    cases xs with
    | nil => simp [Adj]
    | cons b t =>
      have hab : a ≠ b := by
        intro h; exact (List.nodup_cons.mp hx).1 (by simp [h])
      have htail := ih (List.nodup_cons.mp hx).2
      rw [Adj]
      grind

/- The exact two coefficient signatures, evaluated at all weights, recover
   every simple labeled path up to reversal. No bound on list length. -/
theorem coefficient_rigidity (xs ys : List α) (hx : xs.Nodup) (hy : ys.Nodup)
    (h1 : ∀ w, sig1 xs w = sig1 ys w) (h2 : ∀ w, sig2 xs w = sig2 ys w) :
    xs = ys ∨ xs = ys.reverse := by
  apply reconstruct_unoriented xs ys hx hy (endpoint_probe_front xs ys h1)
  intro u v
  by_cases huv : u = v
  · subst v
    exact iff_of_false (adj_irrefl xs u hx) (adj_irrefl ys u hy)
  · have hw : ∀ a, mark2 u v a ≤ 1 := by intro a; unfold mark2; split <;> omega
    have he := edge_probe_cancel xs ys (mark2 u v) hw (h1 _) (h2 _)
    rw [← edge_mark2 xs u v huv hx, ← edge_mark2 ys u v huv hy, he]

#print axioms coefficient_rigidity
end Probes

#print axioms adj_append_singleton
#print axioms adj_reverse
#print axioms reconstruct_unoriented
#print axioms adj_mem
#print axioms head_adj_iff
#print axioms reconstruct
end GKPath21
