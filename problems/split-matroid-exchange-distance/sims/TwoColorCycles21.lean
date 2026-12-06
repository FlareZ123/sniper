import Std

/-! Two-colour quota exchange. The capacity counts are integer counts, and
rows are Boolean membership functions. Each step is a literal swap of two
present elements for two absent elements, with exact count changes. -/
namespace TwoColor

abbrev Label := Nat
abbrev RowId := Nat
abbrev Colour := Label → Bool
abbrev Row := (Label → Bool) × Int
abbrev State := RowId → Row
abbrev Slot := RowId × Label

def red (b : Bool) : Int := if b then 1 else 0

def quota (lo hi c : Int) : Prop := lo ≤ c ∧ c ≤ hi

def delta (colour : Colour) (c : Int) (out inc : Label) : Int :=
  c - red (colour out) + red (colour inc)

def allowed (lo hi : Int) (colour : Colour) (c : Int) (out inc : Label) : Prop :=
  quota lo hi (delta colour c out inc)

/-- At a row with a nondegenerate interval, two legal pairings can be
crossed in at least one direction. This is the repeated-row cycle split. -/
theorem cross_pair (lo hi c : Int) (a b u v : Bool)
    (hgap : lo < hi) (hc : quota lo hi c)
    (h1 : quota lo hi (c-red a+red u))
    (h2 : quota lo hi (c-red b+red v)) :
    quota lo hi (c-red a+red v) ∨ quota lo hi (c-red b+red u) := by
  cases a <;> cases b <;> cases u <;> cases v <;>
    simp [quota, red] at * <;> omega

/-- A pivot whose own move changes colour can temporarily take either
colour; if both end colours agree, it can take that common colour. -/
theorem pivot_accept (lo hi c : Int) (a z b : Bool)
    (hc : quota lo hi c) (hf : quota lo hi (c-red a+red z))
    (hb : b = a ∨ b = z) : quota lo hi (c-red a+red b) := by
  rcases hb with rfl | rfl <;> simp [quota] at * <;> omega

/-- If the pivot already contains an interior cycle label of colour b,
first send that label and receive the final label z; then send the
original pivot label a and restore b. Both capacities are legal. -/
theorem chord_capacity (lo hi c : Int) (a z b : Bool)
    (hc : quota lo hi c) (hf : quota lo hi (c-red a+red z))
    (hb : b = a ∨ b = z) :
    quota lo hi (c-red b+red z) ∧
    quota lo hi ((c-red b+red z)-red a+red b) := by
  rcases hb with rfl | rfl <;> simp [quota] at * <;> omega

def replace (colour : Colour) (r : Row) (out inc : Label) : Row :=
  (fun e => if e = inc then true else if e = out then false else r.1 e,
   delta colour r.2 out inc)

def legal (lo hi : Int) (colour : Colour) (r : Row) (out inc : Label) : Prop :=
  r.1 out = true ∧ r.1 inc = false ∧ allowed lo hi colour r.2 out inc

def upd (s : State) (i : RowId) (r : Row) : State :=
  fun j => if j = i then r else s j

@[simp] theorem upd_self (s : State) (i : RowId) (r : Row) : upd s i r i = r := by simp [upd]
@[simp] theorem upd_other (s : State) (i j : RowId) (r : Row) (h : j ≠ i) :
    upd s i r j = s j := by simp [upd, h]

@[simp] theorem replace_in (C : Colour) (r : Row) (x y : Label) :
    (replace C r x y).1 y = true := by simp [replace]
@[simp] theorem replace_out (C : Colour) (r : Row) (x y : Label) (h : x ≠ y) :
    (replace C r x y).1 x = false := by simp [replace, h]
@[simp] theorem replace_other (C : Colour) (r : Row) (x y e : Label) (hx : e ≠ x) (hy : e ≠ y) :
    (replace C r x y).1 e = r.1 e := by simp [replace, hx, hy]
@[simp] theorem replace_count (C : Colour) (r : Row) (x y : Label) :
    (replace C r x y).2 = delta C r.2 x y := rfl

theorem replace_chain (C : Colour) (r : Row) (a b z : Label)
    (hab : a ≠ b) (haz : a ≠ z) (hbz : b ≠ z) (hb : r.1 b = false) :
    replace C (replace C r a b) b z = replace C r a z := by
  apply Prod.ext
  · funext e
    by_cases h1 : e = z
    · subst e; simp
    · by_cases h2 : e = b
      · subst e; simp [replace, hbz, hb, hab.symm]
      · by_cases h3 : e = a
        · subst e; simp [replace, haz, hab]
        · simp [replace, h1, h2, h3]
  · simp [delta]

theorem replace_chord (C : Colour) (r : Row) (a b z : Label)
    (hab : a ≠ b) (haz : a ≠ z) (hbz : b ≠ z) (hb : r.1 b = true) :
    replace C (replace C r b z) a b = replace C r a z := by
  apply Prod.ext
  · funext e
    by_cases h1 : e = z
    · subst e; simp [replace, hbz.symm, haz.symm]
    · by_cases h2 : e = b
      · subst e; simp [replace, hbz, hb, hab.symm]
      · by_cases h3 : e = a
        · subst e; simp [replace, haz, hab]
        · simp [replace, h1, h2, h3]
  · simp [delta]; omega

def swap (C : Colour) (s : State) (i j : RowId) (a b : Label) : State :=
  upd (upd s i (replace C (s i) a b)) j (replace C (s j) b a)

/-- A single literal symmetric exchange. -/
inductive Step (lo hi : Int) (C : Colour) : State → State → Prop where
  | exchange (s : State) (i j : RowId) (a b : Label)
      (hij : i ≠ j) (hleft : legal lo hi C (s i) a b)
      (hj : legal lo hi C (s j) b a) : Step lo hi C s (swap C s i j a b)

/-- An exchange path with exactly n steps. -/
inductive Path (lo hi : Int) (C : Colour) : Nat → State → State → Prop where
  | nil (s : State) : Path lo hi C 0 s s
  | cons {n s t u} : Step lo hi C s t → Path lo hi C n t u → Path lo hi C (n+1) s u

theorem Path.join {lo hi : Int} {C : Colour} {n m : Nat} {s t u : State}
    (p : Path lo hi C n s t) (q : Path lo hi C m t u) :
    Path lo hi C (n+m) s u := by
  induction p with
  | nil => simpa using q
  | @cons n s t v h p ih =>
    have hp := Path.cons h (ih q)
    simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hp


def rows (l : List Slot) : List RowId := l.map Prod.fst
def labels (l : List Slot) : List Label := l.map Prod.snd

def lastLabel (prev : Label) : List Slot → Label
  | [] => prev
  | (_,x)::l => lastLabel x l

def validChain (lo hi : Int) (C : Colour) (s : State) (prev : Label) : List Slot → Prop
  | [] => True
  | (i,x)::l => legal lo hi C (s i) x prev ∧ validChain lo hi C s x l

def chainGoal (C : Colour) (s : State) (prev : Label) : List Slot → State
  | [] => s
  | (i,x)::l => upd (chainGoal C s x l) i (replace C (s i) x prev)

def rotateGoal (C : Colour) (s : State) (p : RowId) (a : Label) (l : List Slot) : State :=
  upd (chainGoal C s a l) p (replace C (s p) a (lastLabel a l))

@[simp] theorem rows_nil : rows [] = [] := rfl
@[simp] theorem labels_nil : labels [] = [] := rfl
@[simp] theorem rows_cons (i : RowId) (x : Label) (l : List Slot) :
    rows ((i,x)::l) = i :: rows l := rfl
@[simp] theorem labels_cons (i : RowId) (x : Label) (l : List Slot) :
    labels ((i,x)::l) = x :: labels l := rfl
@[simp] theorem rows_append (l m : List Slot) : rows (l++m) = rows l ++ rows m := by simp [rows]
@[simp] theorem labels_append (l m : List Slot) : labels (l++m) = labels l ++ labels m := by simp [labels]

theorem chainGoal_untouched (C : Colour) (s : State) (prev : Label) (l : List Slot)
    (j : RowId) (h : j ∉ rows l) : chainGoal C s prev l j = s j := by
  induction l generalizing prev with
  | nil => rfl
  | cons q l ih =>
    obtain ⟨i,x⟩ := q
    have hh : j ≠ i ∧ j ∉ rows l := by simpa using h
    simp [chainGoal, hh.1, ih x hh.2]

theorem validChain_congr (lo hi : Int) (C : Colour) (s t : State) (prev : Label)
    (l : List Slot) (h : ∀ i ∈ rows l, s i = t i) :
    validChain lo hi C s prev l ↔ validChain lo hi C t prev l := by
  induction l generalizing prev with
  | nil => rfl
  | cons q l ih =>
    obtain ⟨i,x⟩ := q
    simp only [validChain]
    rw [h i (by simp), ih x (fun j hj => h j (by simp [hj]))]

theorem chainGoal_congr_at (C : Colour) (s t : State) (prev : Label) (l : List Slot)
    (j : RowId) (h : s j = t j) : chainGoal C s prev l j = chainGoal C t prev l j := by
  induction l generalizing prev with
  | nil => exact h
  | cons q l ih =>
    obtain ⟨i,x⟩ := q
    by_cases hj : j = i
    · subst j; simp [chainGoal, h]
    · simp [chainGoal, hj, ih x]

theorem replace_same (C : Colour) (r : Row) (a : Label) (ha : r.1 a = true) :
    replace C r a a = r := by
  apply Prod.ext
  · funext e
    by_cases h : e = a
    · subst e; simp [replace, ha]
    · simp [replace, h]
  · simp [delta]

theorem lastLabel_mem (a : Label) (l : List Slot) : lastLabel a l ∈ a :: labels l := by
  induction l generalizing a with
  | nil => simp [lastLabel]
  | cons q l ih =>
    obtain ⟨i,x⟩ := q
    have h := ih x
    simp only [lastLabel, labels_cons, List.mem_cons] at *
    exact Or.inr h

theorem lastLabel_mem_of_nonempty (a : Label) (l : List Slot) (h : l ≠ []) :
    lastLabel a l ∈ labels l := by
  cases l with
  | nil => contradiction
  | cons q l =>
    obtain ⟨i,x⟩ := q
    exact lastLabel_mem x l

/-- The chord-free case: swap every succeeding outgoing label with the
pivot. The output is the simultaneous cycle rotation, not merely a bound
on a path to an unspecified configuration. -/
theorem star_path (lo hi : Int) (C : Colour) (s : State) (p : RowId) (a : Label)
    (l : List Slot)
    (hr : (p :: rows l).Nodup) (hl : (a :: labels l).Nodup)
    (hc : validChain lo hi C s a l) (ha : (s p).1 a = true)
    (habs : ∀ b ∈ labels l, (s p).1 b = false)
    (hcap : ∀ b ∈ labels l, allowed lo hi C (s p).2 a b) :
    Path lo hi C l.length s (rotateGoal C s p a l) := by
  induction l generalizing s p a with
  | nil =>
    have he : rotateGoal C s p a [] = s := by
      funext j
      simp only [rotateGoal, chainGoal, lastLabel, replace_same C (s p) a ha]
      by_cases hj : j = p
      · subst j; simp
      · simp [upd, hj]
    rw [he]
    exact Path.nil s
  | cons q l ih =>
    obtain ⟨i,x⟩ := q
    simp only [rows_cons, labels_cons, List.nodup_cons, List.mem_cons, not_or] at hr hl
    have hpi : p ≠ i := hr.1.1
    have hax : a ≠ x := hl.1.1
    obtain ⟨hci,hct⟩ := hc
    have hp : legal lo hi C (s p) a x := ⟨ha, habs x (by simp), hcap x (by simp)⟩
    let t := swap C s p i a x
    have hstep : Step lo hi C s t := Step.exchange s p i a x hpi hp hci
    have htp : t p = replace C (s p) a x := by simp [t, swap, hpi]
    have hti : t i = replace C (s i) x a := by simp [t, swap]
    have hto : ∀ j ∈ rows l, t j = s j := by
      intro j hj
      have hpj : j ≠ p := fun h => hr.1.2 (h ▸ hj)
      have hij : j ≠ i := fun h => hr.2.1 (h ▸ hj)
      simp [t, swap, hpj, hij]
    have hnewchain : validChain lo hi C t x l :=
      (validChain_congr lo hi C s t x l (fun j hj => (hto j hj).symm)).mp hct
    have hnewabs : ∀ b ∈ labels l, (t p).1 b = false := by
      intro b hb
      rw [htp]
      have hba : b ≠ a := fun h => hl.1.2 (h ▸ hb)
      have hbx : b ≠ x := fun h => hl.2.1 (h ▸ hb)
      rw [replace_other C (s p) a x b hba hbx]
      exact habs b (by simp [hb])
    have hnewcap : ∀ b ∈ labels l, allowed lo hi C (t p).2 x b := by
      intro b hb
      have h := hcap b (by simp [hb])
      rw [htp]
      simp only [allowed, replace_count, delta] at *
      unfold quota at *
      omega
    have hnewrows : (p :: rows l).Nodup := List.nodup_cons.mpr ⟨hr.1.2,hr.2.2⟩
    have htpath := ih t p x hnewrows (List.nodup_cons.mpr hl.2) hnewchain
      (by rw [htp]; simp) hnewabs hnewcap
    have hgoal : rotateGoal C t p x l = rotateGoal C s p a ((i,x)::l) := by
      funext j
      by_cases hjp : j = p
      · subst j
        simp only [rotateGoal, upd_self, lastLabel, htp]
        by_cases hnil : l = []
        · subst l
          simp [lastLabel, replace_same C _ _ (replace_in C _ _ _)]
        · have hzmem := lastLabel_mem_of_nonempty x l hnil
          have haz : a ≠ lastLabel x l := fun h => hl.1.2 (h ▸ hzmem)
          have hxz : x ≠ lastLabel x l := fun h => hl.2.1 (h ▸ hzmem)
          exact replace_chain C (s p) a x (lastLabel x l) hax haz hxz (habs x (by simp))
      · by_cases hji : j = i
        · subst j
          have hip : i ≠ p := Ne.symm hpi
          simp only [rotateGoal, upd_other _ _ _ _ hip, chainGoal]
          rw [chainGoal_untouched C t x l i hr.2.1, hti]
          simp
        · simp only [rotateGoal, upd_other _ _ _ _ hjp, chainGoal, upd_other _ _ _ _ hji]
          exact chainGoal_congr_at C t s x l j (by simp [t, swap, hjp, hji])
    rw [hgoal] at htpath
    exact Path.cons hstep htpath


@[simp] theorem lastLabel_append (a : Label) (l m : List Slot) :
    lastLabel a (l++m) = lastLabel (lastLabel a l) m := by
  induction l generalizing a with
  | nil => rfl
  | cons q l ih => obtain ⟨i,x⟩ := q; exact ih x

theorem validChain_append (lo hi : Int) (C : Colour) (s : State) (a : Label)
    (l m : List Slot) :
    validChain lo hi C s a (l++m) ↔
    validChain lo hi C s a l ∧ validChain lo hi C s (lastLabel a l) m := by
  induction l generalizing a with
  | nil => simp [validChain,lastLabel]
  | cons q l ih =>
    obtain ⟨i,x⟩ := q
    simp only [List.cons_append,validChain,lastLabel,ih x, and_assoc]

theorem chainGoal_append_at (C : Colour) (s : State) (a : Label) (l m : List Slot) (j : RowId) :
    chainGoal C s a (l++m) j =
      if j ∈ rows l then chainGoal C s a l j else chainGoal C s (lastLabel a l) m j := by
  induction l generalizing a with
  | nil => simp [lastLabel]
  | cons q l ih =>
    obtain ⟨i,x⟩ := q
    by_cases h : j = i
    · subst j; simp [chainGoal]
    · simp [chainGoal,lastLabel,h,ih x]

theorem nodup_rotate {α : Type} (p q : α) (u v : List α)
    (h : (p :: u ++ q :: v).Nodup) : (q :: v ++ p :: u).Nodup := by
  have hh : ((p :: u) ++ (q :: v)).Nodup := h
  obtain ⟨hpu,hqv,hdis⟩ := List.nodup_append.mp hh
  exact List.nodup_append.mpr ⟨hqv,hpu,fun a ha b hb h => hdis b hb a ha h.symm⟩

/-- Rotation of the distinguished starting row changes neither the
simultaneous target nor the legality conditions. -/
theorem rotate_pivot (lo hi : Int) (C : Colour) (s : State) (p q : RowId) (a b : Label)
    (u v : List Slot) (hr : (p :: rows (u++(q,b)::v)).Nodup)
    (hc : validChain lo hi C s a (u++(q,b)::v))
    (hp : legal lo hi C (s p) a (lastLabel a (u++(q,b)::v))) :
    validChain lo hi C s b (v++(p,a)::u) ∧
    legal lo hi C (s q) b (lastLabel b (v++(p,a)::u)) ∧
    rotateGoal C s p a (u++(q,b)::v) = rotateGoal C s q b (v++(p,a)::u) := by
  simp only [rows_append,rows_cons] at hr
  obtain ⟨hu,hqv⟩ := (validChain_append lo hi C s a u ((q,b)::v)).mp hc
  obtain ⟨hq,hv⟩ := hqv
  have hpu : p ∉ rows u := by
    simp only [List.nodup_cons,List.mem_append,List.mem_cons,not_or] at hr
    exact hr.1.1
  have hpv : p ∉ rows v := by
    simp only [List.nodup_cons,List.mem_append,List.mem_cons,not_or] at hr
    exact hr.1.2.2
  have hpq : p ≠ q := by
    simp only [List.nodup_cons,List.mem_append,List.mem_cons,not_or] at hr
    exact hr.1.2.1
  have hqu : q ∉ rows u := by
    have hh := (List.nodup_append.mp (List.nodup_cons.mp hr).2).2.2
    intro h
    exact hh q h q (by simp) rfl
  have hqv : q ∉ rows v := by
    have hh := (List.nodup_append.mp (List.nodup_cons.mp hr).2).2.1
    exact (List.nodup_cons.mp hh).1
  have hdis : ∀ j ∈ rows u, j ∉ rows v := by
    have hh := (List.nodup_append.mp (List.nodup_cons.mp hr).2).2.2
    intro j hju hjv
    exact hh j hju j (by simp [hjv]) rfl
  have hpl : legal lo hi C (s p) a (lastLabel b v) := by
    simpa [lastLabel] using hp
  refine ⟨(validChain_append lo hi C s b v ((p,a)::u)).mpr ⟨hv, hpl, hu⟩, ?_, ?_⟩
  · simpa [lastLabel] using hq
  · funext j
    by_cases hjp : j = p
    · subst j
      simp [rotateGoal,chainGoal_append_at,hpq,hpv,chainGoal,lastLabel]
    · by_cases hjq : j = q
      · subst j
        simp [rotateGoal,chainGoal_append_at,hjp,hqu,chainGoal,lastLabel]
      · by_cases hju : j ∈ rows u
        · have hjv := hdis j hju
          simp [rotateGoal,chainGoal_append_at,hjp,hjq,hju,hjv,chainGoal,lastLabel]
        · by_cases hjv : j ∈ rows v
          · simp [rotateGoal,chainGoal_append_at,hjp,hjq,hju,hjv,chainGoal,lastLabel]
          · simp [rotateGoal,chainGoal_append_at,hjp,hjq,hju,hjv,chainGoal,lastLabel,
                chainGoal_untouched C s b v j hjv,chainGoal_untouched C s a u j hju]

/-- Either all succeeding labels have the starting colour, or a
consecutive colour change gives a suitable pivot. -/
theorem colour_change (C : Colour) (a : Label) (l : List Slot) :
    (∀ x ∈ labels l, C x = C a) ∨
    ∃ (u v : List Slot) (q : RowId) (b : Label),
      l = u++(q,b)::v ∧ C b ≠ C (lastLabel a u) := by
  induction l generalizing a with
  | nil => exact Or.inl (by simp)
  | cons t l ih =>
    obtain ⟨q,b⟩ := t
    by_cases hb : C b = C a
    · rcases ih b with h | ⟨u,v,i,x,he,hne⟩
      · exact Or.inl (by intro x hx; simp only [labels_cons,List.mem_cons] at hx; rcases hx with rfl | hx; exact hb; exact (h x hx).trans hb)
      · exact Or.inr ⟨(q,b)::u,v,i,x,by simp [he],hne⟩
    · exact Or.inr ⟨[],l,q,b,rfl,hb⟩

theorem bool_either (a b x : Bool) (h : a ≠ b) : x = a ∨ x = b := by
  cases a <;> cases b <;> cases x <;> simp_all

def GoodPivot (C : Colour) (a : Label) (l : List Slot) : Prop :=
  ∀ x ∈ labels l, C x = C a ∨ C x = C (lastLabel a l)

/-- The good pivot selection does not use a feasible-exchange oracle. -/
theorem good_pivot_exists (C : Colour) (p : RowId) (a : Label) (l : List Slot) :
    GoodPivot C a l ∨ ∃ (u v : List Slot) (q : RowId) (b : Label),
      l = u++(q,b)::v ∧ GoodPivot C b (v++(p,a)::u) := by
  rcases colour_change C a l with h | ⟨u,v,q,b,he,hne⟩
  · exact Or.inl (fun x hx => Or.inl (h x hx))
  · exact Or.inr ⟨u,v,q,b,he,fun x _ => bool_either _ _ _ (by simpa [lastLabel] using hne)⟩


/-- The state after the tail cycle followed by the head cycle at a
present interior chord is exactly the original cycle target. -/
theorem chord_goals (C : Colour) (s : State) (p q : RowId) (a b : Label)
    (u v : List Slot) (hr : (p :: rows (u++(q,b)::v)).Nodup)
    (hab : a ≠ b) (haz : a ≠ lastLabel b v) (hbz : b ≠ lastLabel b v)
    (hb : (s p).1 b = true) :
    rotateGoal C (rotateGoal C s p b v) p a (u++[(q,b)]) =
      rotateGoal C s p a (u++(q,b)::v) := by
  simp only [rows_append,rows_cons,List.nodup_cons,List.mem_append,List.mem_cons,not_or] at hr
  have hpu := hr.1.1
  have hpq := hr.1.2.1
  have hpv := hr.1.2.2
  obtain ⟨hu,hqv,hdis⟩ := List.nodup_append.mp hr.2
  have hqv' := (List.nodup_cons.mp hqv).1
  have hqu : q ∉ rows u := fun h => hdis q h q (by simp) rfl
  have hdis' : ∀ j ∈ rows u, j ∉ rows v := by
    intro j hju hjv
    exact hdis j hju j (by simp [hjv]) rfl
  let t := rotateGoal C s p b v
  have htp : t p = replace C (s p) b (lastLabel b v) := by simp [t,rotateGoal]
  have hto : ∀ j, j ≠ p → j ∉ rows v → t j = s j := by
    intro j hjp hjv
    simp [t,rotateGoal,hjp,chainGoal_untouched C s b v j hjv]
  change rotateGoal C t p a (u++[(q,b)]) = _
  funext j
  by_cases hjp : j = p
  · subst j
    simp only [rotateGoal,upd_self,lastLabel_append,lastLabel,htp]
    exact replace_chord C (s p) a b (lastLabel b v) hab haz hbz hb
  · by_cases hjq : j = q
    · subst j
      simp [rotateGoal,chainGoal_append_at,hjp,hqu,chainGoal,hto q hjp hqv']
    · by_cases hju : j ∈ rows u
      · have hjv := hdis' j hju
        simp only [rotateGoal,upd_other _ _ _ _ hjp,chainGoal_append_at,hju,ite_true]
        exact chainGoal_congr_at C t s a u j (hto j hjp hjv)
      · simp [rotateGoal,chainGoal_append_at,hjp,hjq,hju,chainGoal,t]

/-- Induction step for a good pivot. The induction hypothesis covers
all strictly shorter cycles, with arbitrary initial pivots. -/
theorem solve_good (lo hi : Int) (C : Colour) (n : Nat)
    (ih : ∀ m < n, ∀ (s : State) (p : RowId) (a : Label) (l : List Slot),
      l.length = m → (p :: rows l).Nodup → (a :: labels l).Nodup →
      quota lo hi (s p).2 → validChain lo hi C s a l →
      legal lo hi C (s p) a (lastLabel a l) →
      (∀ j ∈ rows l, quota lo hi (s j).2) →
      Path lo hi C l.length s (rotateGoal C s p a l))
    (s : State) (p : RowId) (a : Label) (l : List Slot) (hlen : l.length = n)
    (hr : (p :: rows l).Nodup) (hl : (a :: labels l).Nodup)
    (hq : quota lo hi (s p).2) (hc : validChain lo hi C s a l)
    (hp : legal lo hi C (s p) a (lastLabel a l))
    (hqs : ∀ j ∈ rows l, quota lo hi (s j).2) (hg : GoodPivot C a l) :
    Path lo hi C l.length s (rotateGoal C s p a l) := by
  classical
  by_cases hfree : ∀ b ∈ labels l, (s p).1 b = false
  · apply star_path lo hi C s p a l hr hl hc hp.1 hfree
    intro b hb
    exact pivot_accept lo hi (s p).2 (C a) (C (lastLabel a l)) (C b) hq hp.2.2 (hg b hb)
  · have hchord : ∃ b ∈ labels l, (s p).1 b = true := by
      apply Classical.byContradiction
      intro h
      apply hfree
      intro b hb
      cases he : (s p).1 b with
      | false => rfl
      | true => exact False.elim (h ⟨b,hb,he⟩)
    obtain ⟨b,hb,hbp⟩ := hchord
    obtain ⟨w,hw,hwb⟩ := List.mem_map.mp (show b ∈ l.map Prod.snd from hb)
    obtain ⟨q,x⟩ := w
    simp at hwb
    subst x
    obtain ⟨u,v,he⟩ := List.append_of_mem hw
    subst l
    have hvnon : v ≠ [] := by
      intro hh
      subst v
      have h := hp.2.1
      simp [lastLabel,hbp] at h
    have hlenv : v.length < n := by simp at hlen; omega
    have hlenu : (u++[(q,b)]).length < n := by
      have h : v.length > 0 := List.length_pos_iff.mpr hvnon
      simp at hlen ⊢; omega
    have hpr : p ∉ rows (u++(q,b)::v) := (List.nodup_cons.mp hr).1
    have hnd := List.nodup_append.mp (show (rows u ++ q :: rows v).Nodup from by
      simpa using (List.nodup_cons.mp hr).2)
    have hpv : p ∉ rows v := fun h => hpr (by simp [h])
    have hpu : p ∉ rows u := fun h => hpr (by simp [h])
    have hpq : p ≠ q := fun h => hpr (by simp [h])
    have hqv : q ∉ rows v := (List.nodup_cons.mp hnd.2.1).1
    have hqu : q ∉ rows u := fun h => hnd.2.2 q h q (by simp) rfl
    have hdis : ∀ j ∈ rows u, j ∉ rows v := by
      intro j hju hjv
      exact hnd.2.2 j hju j (by simp [hjv]) rfl
    have hal : a ∉ labels (u++(q,b)::v) := (List.nodup_cons.mp hl).1
    have hnl := List.nodup_append.mp (show (labels u ++ b :: labels v).Nodup from by
      simpa using (List.nodup_cons.mp hl).2)
    have hab : a ≠ b := fun h => hal (by simp [h])
    have hzmem := lastLabel_mem_of_nonempty b v hvnon
    have haz : a ≠ lastLabel b v := fun h => hal (by simp [h,hzmem])
    have hbz : b ≠ lastLabel b v := fun h => (List.nodup_cons.mp hnl.2.1).1 (h ▸ hzmem)
    have hfinal : legal lo hi C (s p) a (lastLabel b v) := by simpa [lastLabel] using hp
    have hbc : C b = C a ∨ C b = C (lastLabel b v) := by
      simpa [lastLabel] using hg b (by simp)
    have hcap := chord_capacity lo hi (s p).2 (C a) (C (lastLabel b v)) (C b) hq hfinal.2.2 hbc
    have hp2 : legal lo hi C (s p) b (lastLabel b v) := ⟨hbp,hfinal.2.1,hcap.1⟩
    obtain ⟨hu,hqchain,hv⟩ := (validChain_append lo hi C s a u ((q,b)::v)).mp hc
    have hrows2 : (p :: rows v).Nodup := List.nodup_cons.mpr ⟨hpv,(List.nodup_cons.mp hnd.2.1).2⟩
    have hcols2 : (b :: labels v).Nodup := hnl.2.1
    have hpath2 := ih v.length hlenv s p b v rfl hrows2 hcols2 hq hv hp2
      (fun j hj => hqs j (by simp [hj]))
    let t := rotateGoal C s p b v
    have htp : t p = replace C (s p) b (lastLabel b v) := by simp [t,rotateGoal]
    have htq : quota lo hi (t p).2 := by rw [htp]; exact hcap.1
    have htlegal : legal lo hi C (t p) a b := by
      rw [htp]
      refine ⟨?_,replace_out C (s p) b (lastLabel b v) hbz,hcap.2⟩
      rw [replace_other C (s p) b (lastLabel b v) a hab haz]
      exact hfinal.1
    have htlegal' : legal lo hi C (t p) a (lastLabel a (u++[(q,b)])) := by
      simpa [lastLabel] using htlegal
    have hto : ∀ j ∈ rows (u++[(q,b)]), t j = s j := by
      intro j hj
      have hmem : j ∈ rows u ∨ j = q := by simpa using hj
      have hjp : j ≠ p := by
        intro hh; subst j; rcases hmem with h | h; exact hpu h; exact hpq h
      have hjv : j ∉ rows v := by
        rcases hmem with h | rfl
        · exact hdis j h
        · exact hqv
      simp [t,rotateGoal,hjp,chainGoal_untouched C s b v j hjv]
    have hchain1 : validChain lo hi C s a (u++[(q,b)]) :=
      (validChain_append lo hi C s a u [(q,b)]).mpr ⟨hu,hqchain,trivial⟩
    have htchain : validChain lo hi C t a (u++[(q,b)]) :=
      (validChain_congr lo hi C s t a (u++[(q,b)]) (fun j hj => (hto j hj).symm)).mp hchain1
    have hrows1 : (p :: rows (u++[(q,b)])).Nodup := by
      apply List.Sublist.nodup _ hr
      simp only [rows_append,rows_cons,rows_nil]
      exact (List.sublist_append_left [q] (rows v)).append_left (p :: rows u)
    have hcols1 : (a :: labels (u++[(q,b)])).Nodup := by
      apply List.Sublist.nodup _ hl
      simp only [labels_append,labels_cons,labels_nil]
      exact (List.sublist_append_left [b] (labels v)).append_left (a :: labels u)
    have htqs : ∀ j ∈ rows (u++[(q,b)]), quota lo hi (t j).2 := by
      intro j hj
      rw [hto j hj]
      apply hqs j
      simp at hj ⊢
      rcases hj with h | h; exact Or.inl h; exact Or.inr (Or.inl h)
    have hpath1 := ih (u++[(q,b)]).length hlenu t p a (u++[(q,b)]) rfl
      hrows1 hcols1 htq htchain htlegal' htqs
    have hpjoin := Path.join hpath2 hpath1
    have hgoal := chord_goals C s p q a b u v hr hab haz hbz hbp
    rw [hgoal] at hpjoin
    have hlength : v.length + (u++[(q,b)]).length = (u++(q,b)::v).length := by simp; omega
    rwa [hlength] at hpjoin

/-- Full simple alternating-cycle theorem for arbitrary label repetitions
across rows: if its simultaneous replacements are legal and its row and
label vertices are distinct, the cycle has an exact (length-1)-swap path. -/
theorem cycle_path (lo hi : Int) (C : Colour) (s : State) (p : RowId) (a : Label) (l : List Slot)
    (hr : (p :: rows l).Nodup) (hl : (a :: labels l).Nodup)
    (hq : quota lo hi (s p).2) (hc : validChain lo hi C s a l)
    (hp : legal lo hi C (s p) a (lastLabel a l))
    (hqs : ∀ j ∈ rows l, quota lo hi (s j).2) :
    Path lo hi C l.length s (rotateGoal C s p a l) := by
  generalize he : l.length = n
  induction n using Nat.strongRecOn generalizing s p a l with
  | ind n ih =>
    rcases good_pivot_exists C p a l with hg | ⟨u,v,q,b,heq,hg⟩
    · rw [← he]
      exact solve_good lo hi C n (fun m hm s p a l hh hr hl hq hc hp hqs => by
        rw [hh]; exact ih m hm s p a l hr hl hq hc hp hqs hh)
        s p a l he hr hl hq hc hp hqs hg
    · subst l
      obtain ⟨hc',hp',hgoal⟩ := rotate_pivot lo hi C s p q a b u v hr hc hp
      have hr' : (q :: rows (v++(p,a)::u)).Nodup := by
        simpa using nodup_rotate p q (rows u) (rows v) (by simpa using hr)
      have hl' : (b :: labels (v++(p,a)::u)).Nodup := by
        simpa using nodup_rotate a b (labels u) (labels v) (by simpa using hl)
      have hq' := hqs q (by simp)
      have hqs' : ∀ j ∈ rows (v++(p,a)::u), quota lo hi (s j).2 := by
        intro j hj
        simp at hj
        rcases hj with h | rfl | h
        · exact hqs j (by simp [h])
        · exact hq
        · exact hqs j (by simp [h])
      have he' : (v++(p,a)::u).length = n := by simp at he ⊢; omega
      have hpath := solve_good lo hi C n (fun m hm s p a l hh hr hl hq hc hp hqs => by
        rw [hh]; exact ih m hm s p a l hr hl hq hc hp hqs hh)
        s q b (v++(p,a)::u) he' hr' hl' hq' hc' hp' hqs' hg
      rw [he', ← hgoal] at hpath
      exact hpath

#print axioms cross_pair
#print axioms pivot_accept
#print axioms chord_capacity
#print axioms star_path
#print axioms rotate_pivot
#print axioms chord_goals
#print axioms solve_good
#print axioms cycle_path
end TwoColor
