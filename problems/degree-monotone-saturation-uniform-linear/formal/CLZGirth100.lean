import Std

/-! Graph-semantic path rerouting for diagonal degree-monotone saturation.
The vertex type is arbitrary; the spanning-list condition supplies finiteness.
No bound on the number of vertices is assumed. -/
namespace CLZGirth100

variable {V : Type} (E : V → V → Prop)

def From (a : V) : List V → Prop
  | [] => True
  | b :: t => E a b ∧ From b t

def Walk : List V → Prop
  | [] => True
  | a :: t => From E a t

def Traceable : Prop := ∃ l : List V, Walk E l ∧ l.Nodup ∧ ∀ x, x ∈ l

def Deleted (v : V) (l : List V) : Prop :=
  Walk E l ∧ (v :: l).Nodup ∧ ∀ x, x ∈ v :: l

def Endpoint (v u : V) : Prop := ∃ t, Deleted E v (u :: t)

def EndSat : Prop := ¬ Traceable E ∧
  ∀ u v, u ≠ v → ¬ E u v → Endpoint E v u ∨ Endpoint E u v

variable {E}

theorem from_append (a : V) (s t : List V) :
    From E a (s ++ t) ↔ From E a s ∧ From E (s.getLast?.getD a) t := by
  induction s generalizing a with
  | nil => simp [From]
  | cons b s ih => simp [From, ih, List.getLast?_cons, and_assoc]

theorem from_last (a b : V) (s : List V) :
    From E a (s ++ [b]) ↔ From E a s ∧ E (s.getLast?.getD a) b := by
  rw [from_append]; simp [From]

theorem from_reverse (sym : ∀ {a b}, E a b → E b a) (a b : V) (s : List V)
    (h : From E a (s ++ [b])) : From E b (s.reverse ++ [a]) := by
  induction s generalizing a with
  | nil => simpa [From] using sym (by simpa [From] using h : E a b)
  | cons c s ih =>
    have h' : E a c ∧ From E c (s ++ [b]) := h
    have hr := ih c h'.2
    rw [List.reverse_cons, List.append_assoc]
    rw [← List.append_assoc, from_last]
    constructor
    · exact hr
    · simpa [List.getLast?_concat] using sym h'.1

theorem walk_tail (a : V) (l : List V) (h : Walk E (a :: l)) : Walk E l := by
  cases l with
  | nil => trivial
  | cons b l => exact h.2

theorem walk_suffix (s t : List V) (h : Walk E (s ++ t)) : Walk E t := by
  induction s with
  | nil => exact h
  | cons a s ih => exact ih (walk_tail a (s ++ t) h)

theorem walk_prefix (s t : List V) (h : Walk E (s ++ t)) : Walk E s := by
  cases s with
  | nil => trivial
  | cons a s => exact (from_append a s t).1 h |>.1

theorem walk_adj (s t : List V) (a b : V) (h : Walk E (s ++ a :: b :: t)) : E a b := by
  exact (walk_suffix s (a :: b :: t) h).1

theorem walk_snoc {l : List V} {a b : V} (h : Walk E l)
    (hl : l.getLast? = some a) (hab : E a b) : Walk E (l ++ [b]) := by
  cases l with
  | nil => simp at hl
  | cons x s =>
    change From E x (s ++ [b])
    apply (from_last x b s).2
    refine ⟨h, ?_⟩
    have he : s.getLast?.getD x = a := by simpa [List.getLast?_cons] using hl
    simpa [he] using hab

theorem deleted_perm_trace {v : V} {l q : List V} (h : Deleted E v l)
    (hp : q.Perm (v :: l)) (hw : Walk E q) : Traceable E := by
  exact ⟨q, hw, hp.symm.nodup h.2.1, fun x => hp.mem_iff.mpr (h.2.2 x)⟩

theorem deleted_miss {v : V} {l : List V} (h : Deleted E v l) : v ∉ l :=
  (List.nodup_cons.mp h.2.1).1

theorem deleted_nodup {v : V} {l : List V} (h : Deleted E v l) : l.Nodup :=
  (List.nodup_cons.mp h.2.1).2

theorem deleted_contains {v x : V} {l : List V} (h : Deleted E v l) (hx : x ≠ v) : x ∈ l := by
  exact (List.mem_cons.mp (h.2.2 x)).resolve_left hx

theorem not_first {v x : V} {l : List V} (nt : ¬ Traceable E)
    (h : Deleted E v l) (hvx : E v x) : l.head? ≠ some x := by
  intro hf
  cases l with
  | nil => simp at hf
  | cons y s =>
    simp at hf
    subst y
    apply nt
    exact ⟨v :: x :: s, ⟨hvx, h.1⟩, h.2.1, h.2.2⟩

theorem not_last {v x : V} {l : List V} (nt : ¬ Traceable E)
    (h : Deleted E v l) (hxv : E x v) : l.getLast? ≠ some x := by
  intro hf
  apply nt
  exact deleted_perm_trace h (List.perm_append_comm (l₁ := l) (l₂ := [v]))
    (walk_snoc h.1 hf hxv)

theorem interior_shape {l : List V} {x : V} (hx : x ∈ l)
    (hf : l.head? ≠ some x) (hl : l.getLast? ≠ some x) :
    ∃ p a b s, l = p ++ a :: x :: b :: s := by
  obtain ⟨p, s, rfl⟩ := List.mem_iff_append.mp hx
  cases s with
  | nil => exact False.elim (hl (by simp))
  | cons b s =>
    cases hp : p.reverse with
    | nil =>
      have he := List.reverse_eq_nil_iff.mp hp
      exact False.elim (hf (by simp [he]))
    | cons a r =>
      have he := List.reverse_eq_cons_iff.mp hp
      exact ⟨r.reverse, a, b, s, by simp [he, List.append_assoc]⟩

theorem forced_neighbors (sym : ∀ {a b}, E a b → E b a) (nt : ¬ Traceable E)
    {v x a b : V} {l : List V} (h : Deleted E v l) (hx : x ≠ v) (hxv : E x v)
    (hn : ∀ y, E x y → y = v ∨ y = a ∨ y = b) :
    ∃ p s, l = p ++ a :: x :: b :: s ∨ l = p ++ b :: x :: a :: s := by
  obtain ⟨p, y, z, s, he⟩ := interior_shape (deleted_contains h hx)
    (not_first nt h (sym hxv)) (not_last nt h hxv)
  have hy : y ∈ l := by simp [he]
  have hz : z ∈ l := by simp [he]
  have hye : E x y := sym (walk_adj p (z :: s) y x (he ▸ h.1))
  have hze : E x z := walk_adj (p ++ [y]) s x z (by simpa [List.append_assoc, he] using h.1)
  have hyv : y ≠ v := fun h' => deleted_miss h (h' ▸ hy)
  have hzv : z ≠ v := fun h' => deleted_miss h (h' ▸ hz)
  have hyz : y ≠ z := by
    have hd : (y :: x :: z :: s).Nodup := (List.nodup_append.mp (he ▸ deleted_nodup h)).2.1
    exact fun h' => (List.nodup_cons.mp hd).1 (by simp [h'])
  rcases (hn y hye).resolve_left hyv with hya | hyb <;>
    rcases (hn z hze).resolve_left hzv with hza | hzb
  · exact False.elim (hyz (hya.trans hza.symm))
  · exact ⟨p, s, Or.inl (by simpa [hya, hzb] using he)⟩
  · exact ⟨p, s, Or.inr (by simpa [hyb, hza] using he)⟩
  · exact False.elim (hyz (hyb.trans hzb.symm))


theorem from_insert (x a b v : V) (p s : List V)
    (h : From E x (p ++ a :: b :: s)) (hav : E a v) (hvb : E v b) :
    From E x (p ++ a :: v :: b :: s) := by
  induction p generalizing x with
  | nil => exact ⟨h.1, hav, hvb, h.2.2⟩
  | cons y p ih => exact ⟨h.1, ih y h.2⟩

theorem walk_insert (a b v : V) (p s : List V)
    (h : Walk E (p ++ a :: b :: s)) (hav : E a v) (hvb : E v b) :
    Walk E (p ++ a :: v :: b :: s) := by
  cases p with
  | nil => exact ⟨hav, hvb, h.2⟩
  | cons x p => exact from_insert x a b v p s h hav hvb

theorem insert_trace {a b v : V} {p s : List V}
    (h : Deleted E v (p ++ a :: b :: s)) (hav : E a v) (hvb : E v b) :
    Traceable E := by
  apply deleted_perm_trace h (q := p ++ a :: v :: b :: s)
  · simpa [List.append_assoc] using
      (List.perm_middle (a := v) (l₁ := p ++ [a]) (l₂ := b :: s))
  · exact walk_insert a b v p s h.1 hav hvb

theorem split_start {u x y : V} {t p s : List V}
    (hd : (u :: t).Nodup) (he : u :: t = p ++ x :: y :: s)
    (hx : x = u ∨ y = u) : p = [] ∧ x = u := by
  cases p with
  | nil => exact ⟨rfl, (List.cons.inj he).1.symm⟩
  | cons a p =>
    have he' : u = a ∧ t = p ++ x :: y :: s := List.cons.inj he
    have hm : u ∈ t := by rcases hx with rfl | rfl <;> simp [he'.2]
    exact False.elim ((List.nodup_cons.mp hd).1 hm)

theorem forced_start (sym : ∀ {a b}, E a b → E b a) (nt : ¬ Traceable E)
    {v u x b : V} {t : List V} (h : Deleted E v (u :: t))
    (hx : x ≠ v) (hxv : E x v) (hxb : ∀ y, E x y → y = v ∨ y = u ∨ y = b) :
    ∃ s, t = x :: b :: s := by
  obtain ⟨p, s, hshape⟩ := forced_neighbors sym nt h hx hxv hxb
  rcases hshape with he | he
  · obtain ⟨rfl, _⟩ := split_start (deleted_nodup h) (s := b :: s) he (Or.inl rfl)
    exact ⟨s, (List.cons.inj he).2⟩
  · have hm : u ∈ p ++ b :: x :: u :: s := by simp
    cases p with
    | nil =>
      have ht : t = x :: u :: s := (List.cons.inj he).2
      exact False.elim ((List.nodup_cons.mp (deleted_nodup h)).1 (by simp [ht]))
    | cons a p =>
      have ht : t = p ++ b :: x :: u :: s := (List.cons.inj he).2
      exact False.elim ((List.nodup_cons.mp (deleted_nodup h)).1 (by simp [ht]))

theorem triangle_forbidden (sym : ∀ {a b}, E a b → E b a)
    (hs : EndSat E) {a b c A : V}
    (hab : E a b) (_hac : E a c) (hbc : E b c) (haA : E a A)
    (hab' : a ≠ b) (haA' : a ≠ A) (hbA' : b ≠ A) (hbA : ¬ E b A)
    (hn : ∀ y, E a y → y = b ∨ y = c ∨ y = A) : False := by
  have hno : ¬ Endpoint E b A := by
    rintro ⟨t, h⟩
    obtain ⟨p,s,he | he⟩ := forced_neighbors sym hs.1 h hab' hab hn
    · exact hs.1 (insert_trace (he ▸ h) (sym hbc) (sym hab))
    · exact hs.1 (insert_trace (p := p ++ [A]) (s := s)
        (by simpa [List.append_assoc, he] using h) hab hbc)
  rcases hs.2 b A hbA' hbA with ⟨t,h⟩ | he
  · obtain ⟨s,rfl⟩ := forced_start sym hs.1 (b := c) h haA' haA (by
      intro y hy
      rcases hn y hy with h' | h' | h' <;> simp [h'])
    apply hs.1
    apply deleted_perm_trace h (q := A :: a :: b :: c :: s)
    · exact (List.Perm.swap b a (c :: s)).cons A
    · exact ⟨sym haA, hab, hbc, h.1.2.2⟩
  · exact hno he


theorem strip_prefix_two {u w a b : V} {t p s : List V}
    (he : u :: w :: t = p ++ a :: b :: s) (hua : u ≠ a) (hwa : w ≠ a) :
    ∃ r, t = r ++ a :: b :: s := by
  cases p with
  | nil => exact False.elim (hua (List.cons.inj he).1)
  | cons x p =>
    have he' := (List.cons.inj he).2
    cases p with
    | nil => exact False.elim (hwa (List.cons.inj he').1)
    | cons y p => exact ⟨p, (List.cons.inj he').2⟩

theorem pentagon_reroute_forward (sym : ∀ {a b}, E a b → E b a)
    {u w a b v : V} {p q : List V}
    (h : Deleted E v (u :: w :: (p ++ a :: b :: q)))
    (hua : E u a) (hwv : E w v) (hvb : E v b) : Traceable E := by
  apply deleted_perm_trace h (q := u :: a :: (p.reverse ++ w :: v :: b :: q))
  · classical
    apply List.perm_iff_count.mpr
    intro x
    simp only [List.count_cons, List.count_append, List.count_reverse]
    omega
  · have hwa : From E w (p ++ [a]) := by
      apply (from_append w (p ++ [a]) (b :: q)).1
        (by simpa [List.append_assoc] using h.1.2) |>.1
    have hbq : From E b q := by
      exact walk_suffix (u :: w :: (p ++ [a])) (b :: q)
        (by simpa [List.append_assoc] using h.1)
    refine ⟨hua, ?_⟩
    have hr := from_reverse sym w a p hwa
    have ht : From E a ((p.reverse ++ [w]) ++ v :: b :: q) := by
      apply (from_append a (p.reverse ++ [w]) (v :: b :: q)).2
      exact ⟨hr, by simpa [List.getLast?_concat, From] using And.intro hwv (And.intro hvb hbq)⟩
    simpa [List.append_assoc] using ht

theorem pentagon_reroute_backward (sym : ∀ {a b}, E a b → E b a)
    {u w a b v : V} {p q : List V}
    (h : Deleted E v (u :: w :: (p ++ b :: a :: q)))
    (hua : E u a) (hvb : E v b) : Traceable E := by
  apply deleted_perm_trace h (q := v :: b :: (p.reverse ++ w :: u :: a :: q))
  · classical
    apply List.perm_iff_count.mpr
    intro x
    simp only [List.count_cons, List.count_append, List.count_reverse]
    omega
  · have hwb : From E w (p ++ [b]) := by
      apply (from_append w (p ++ [b]) (a :: q)).1
        (by simpa [List.append_assoc] using h.1.2) |>.1
    have haq : From E a q := by
      exact walk_suffix (u :: w :: (p ++ [b])) (a :: q)
        (by simpa [List.append_assoc] using h.1)
    refine ⟨hvb, ?_⟩
    have hr := from_reverse sym w b p hwb
    have ht : From E b ((p.reverse ++ [w]) ++ u :: a :: q) := by
      apply (from_append b (p.reverse ++ [w]) (u :: a :: q)).2
      exact ⟨hr, by simpa [List.getLast?_concat, From] using And.intro (sym h.1.1) (And.intro hua haq)⟩
    simpa [List.append_assoc] using ht

theorem pentagon_no_endpoint (sym : ∀ {a b}, E a b → E b a) (nt : ¬ Traceable E)
    {u w a b v z z' : V}
    (hua : E u a) (hwv : E w v) (hbv : E b v)
    (hwv' : w ≠ v) (hbv' : b ≠ v)
    (hua' : u ≠ a) (hwa' : w ≠ a) (hub' : u ≠ b) (hwb' : w ≠ b)
    (hnw : ∀ y, E w y → y = v ∨ y = u ∨ y = z)
    (hnb : ∀ y, E b y → y = v ∨ y = a ∨ y = z') : ¬ Endpoint E v u := by
  rintro ⟨t, h⟩
  obtain ⟨r, rfl⟩ := forced_start sym nt h hwv' hwv hnw
  obtain ⟨p, s, he | he⟩ := forced_neighbors sym nt h hbv' hbv hnb
  · have he' : u :: w :: (z :: r) = p ++ a :: b :: (z' :: s) := he
    obtain ⟨q,hq⟩ := strip_prefix_two he' hua' hwa'
    exact nt (pentagon_reroute_forward sym (by simpa only [hq] using h) hua hwv (sym hbv))
  · have he' : u :: w :: (z :: r) = (p ++ [z']) ++ b :: a :: s := by
      simpa [List.append_assoc] using he
    obtain ⟨q,hq⟩ := strip_prefix_two he' hub' hwb'
    exact nt (pentagon_reroute_backward sym (by simpa only [hq] using h) hua (sym hbv))

theorem pentagon_forbidden (sym : ∀ {a b}, E a b → E b a) (hs : EndSat E)
    {u w a b v z zₐ zᵦ : V}
    (hua : E u a) (hwv : E w v) (hbv : E b v)
    (huw : E u w) (_hab : E a b)
    (huv' : u ≠ v) (hvu : ¬ E u v)
    (hwv' : w ≠ v) (hbv' : b ≠ v) (hwu' : w ≠ u) (hau' : a ≠ u)
    (hua' : u ≠ a) (hwa' : w ≠ a) (hub' : u ≠ b) (hwb' : w ≠ b)
    (_hvw' : v ≠ w) (hva' : v ≠ a) (hvb' : v ≠ b)
    (hnw : ∀ y, E w y → y = v ∨ y = u ∨ y = z)
    (hnb : ∀ y, E b y → y = v ∨ y = a ∨ y = zᵦ)
    (hna : ∀ y, E a y → y = u ∨ y = b ∨ y = zₐ) : False := by
  rcases hs.2 u v huv' hvu with he | he
  · exact pentagon_no_endpoint sym hs.1 hua hwv hbv hwv' hbv' hua' hwa' hub' hwb' hnw hnb he
  · exact pentagon_no_endpoint sym hs.1 (z := z) (sym hbv) (sym huw) (sym hua) hwu' hau'
      hvb' hwb' hva' hwa' (fun y hy => by
        rcases hnw y hy with h' | h' | h' <;> simp [h']) hna he


#print axioms triangle_forbidden
#print axioms pentagon_forbidden
end CLZGirth100
