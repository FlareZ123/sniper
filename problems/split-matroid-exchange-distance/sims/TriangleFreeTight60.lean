import Std

/- Boolean trace obstruction, literal mixed-slot legality, and cycle budget.
   The unbounded graph extraction and ordered split induction are analytic. -/
namespace TriangleFreeTight60
abbrev Label := Nat
abbrev Hyper := Label → Bool
abbrev Row := List Label
abbrev Trace := Bool × Bool × Bool

def trace (H : Hyper) (a b c : Label) : Trace := (H a,H b,H c)
def t0 (p : Bool) : Trace := (p,!p,p)
def t1 (p : Bool) : Trace := (p,p,!p)
def t2 (p : Bool) : Trace := (!p,p,p)
def overlap (x y : Trace) : Bool :=
  (x.1 && y.1) || (x.2.1 && y.2.1) || (x.2.2 && y.2.2)
def countMarks (p q s : Bool) : Nat := p.toNat + q.toNat + s.toNat

theorem distinct_traces (p q s : Bool) :
    t0 p ≠ t1 q ∧ t1 q ≠ t2 s ∧ t0 p ≠ t2 s := by
  cases p <;> cases q <;> cases s <;> decide

theorem two_marks_triangle (p q s : Bool)
    (h : 2 ≤ countMarks p q s) :
    overlap (t0 p) (t1 q) = true ∧
    overlap (t1 q) (t2 s) = true ∧
    overlap (t0 p) (t2 s) = true := by
  cases p <;> cases q <;> cases s <;> simp_all [countMarks,t0,t1,t2,overlap]

def Edge (L : Row) (H J : Hyper) : Prop :=
  ∃ x ∈ L, H x = true ∧ J x = true

def TriangleFree (hs : List Hyper) (L : Row) : Prop :=
  ∀ H ∈ hs, ∀ J ∈ hs, ∀ K ∈ hs,
    H ≠ J → J ≠ K → H ≠ K →
    ¬ (Edge L H J ∧ Edge L J K ∧ Edge L H K)

theorem trace_edge {H J : Hyper} {a b c : Label} {L : Row}
    (ha : a ∈ L) (hb : b ∈ L) (hc : c ∈ L)
    (ho : overlap (trace H a b c) (trace J a b c) = true) :
    Edge L H J := by
  simp [overlap,trace,Bool.or_eq_true,Bool.and_eq_true] at ho
  rcases ho with (⟨h,j⟩ | ⟨h,j⟩) | ⟨h,j⟩
  · exact ⟨a,ha,h,j⟩
  · exact ⟨b,hb,h,j⟩
  · exact ⟨c,hc,h,j⟩

-- A chordless triple has traces t0,t1,t2: false for A/unmarked,
-- true for P/marked. Two P pivots contradict active triangle-freeness.
theorem no_chordless_two_marked {hs : List Hyper} {L : Row}
    (tf : TriangleFree hs L) {H J K : Hyper}
    (hh : H ∈ hs) (hj : J ∈ hs) (hk : K ∈ hs)
    {a b c : Label} (ha : a ∈ L) (hb : b ∈ L) (hc : c ∈ L)
    {p q s : Bool} (th : trace H a b c = t0 p)
    (tj : trace J a b c = t1 q) (tk : trace K a b c = t2 s) :
    countMarks p q s < 2 := by
  have ds := distinct_traces p q s
  have hne : H ≠ J := by intro e; subst J; exact ds.1 (th.symm.trans tj)
  have jne : J ≠ K := by intro e; subst K; exact ds.2.1 (tj.symm.trans tk)
  have hkn : H ≠ K := by intro e; subst K; exact ds.2.2 (th.symm.trans tk)
  apply Classical.byContradiction
  intro hn
  have hm : 2 ≤ countMarks p q s := by omega
  have ov := two_marks_triangle p q s hm
  have e1 : Edge L H J := trace_edge ha hb hc (by rw [th,tj]; exact ov.1)
  have e2 : Edge L J K := trace_edge ha hb hc (by rw [tj,tk]; exact ov.2.1)
  have e3 : Edge L H K := trace_edge ha hb hc (by rw [th,tk]; exact ov.2.2)
  exact tf H hh J hj K hk hne jne hkn ⟨e1,e2,e3⟩

def InHyper (H : Hyper) (B : Row) : Prop := ∀ x ∈ B, H x = true
def Basis (r : Nat) (hs : List Hyper) (B : Row) : Prop :=
  B.Nodup ∧ B.length = r ∧ ∀ H ∈ hs, ∃ x ∈ B, H x = false
def Strict (r : Nat) (hs : List Hyper) : Prop :=
  ∀ H ∈ hs, ∀ J ∈ hs, H ≠ J → ∀ C : Row,
    C.Nodup → InHyper H C → InHyper J C → C.length + 3 ≤ r
def Marked (hs : List Hyper) (core : Row) : Prop :=
  ∀ H ∈ hs, ∃ x ∈ core, H x = false

-- A core with r-2 distinct H labels and an outsider is universally marked.
theorem guarded_mark {r : Nat} {hs : List Hyper} (strict : Strict r hs)
    {H : Hyper} (hH : H ∈ hs) {C : Row} (nd : C.Nodup)
    (size : C.length + 2 = r) (inside : InHyper H C)
    {u : Label} (hu : H u = false) :
    Marked hs (u::C) := by
  intro J hJ
  by_cases eq : H = J
  · subst J; exact ⟨u,by simp,hu⟩
  · apply Classical.byContradiction
    intro hn
    have inJ : InHyper J C := by
      intro x hx
      cases hj : J x with
      | false => exact False.elim (hn ⟨x,List.mem_cons_of_mem _ hx,hj⟩)
      | true => rfl
    have bd := strict H hH J hJ eq C nd inside inJ
    omega

theorem add_marked_slot {r : Nat} {hs : List Hyper} {C : Row} {x : Label}
    (nd : C.Nodup) (size : C.length+1=r)
    (hx : x ∉ C) (m : Marked hs C) : Basis r hs (x::C) := by
  refine ⟨List.nodup_cons.mpr ⟨hx,nd⟩,by simpa using size,?_⟩
  intro J hJ
  obtain ⟨u,hu,hJu⟩ := m J hJ
  exact ⟨u,List.mem_cons_of_mem _ hu,hJu⟩

-- Literal C→O first, O→C second. The lists are in a specified order:
-- a,u,C  ->  w,u,C  ->  z,w,C (middle permuted to u,w,C for step 2).
-- Both outgoing cores are marked; all three rows are bases.
theorem mixed_cross {r : Nat} {hs : List Hyper} (strict : Strict r hs)
    {H : Hyper} (hH : H ∈ hs) {C : Row} (nd : C.Nodup)
    (size : C.length+2=r) (inside : InHyper H C)
    {a u w z : Label}
    (ha : H a=true) (hz : H z=true) (hu : H u=false) (hw : H w=false)
    (han : a∉C) (hzn : z∉C) (huw : u≠w) :
    Basis r hs (a::u::C) ∧ Basis r hs (w::u::C) ∧
    Basis r hs (u::w::C) ∧ Basis r hs (z::w::C) ∧
    Marked hs (u::C) ∧ Marked hs (w::C) := by
  have un : u∉C := by intro h; have hh := inside u h; rw [hu] at hh; contradiction
  have wn : w∉C := by intro h; have hh := inside w h; rw [hw] at hh; contradiction
  have an : a≠u := by intro h; subst a; rw [hu] at ha; contradiction
  have zn : z≠w := by intro h; subst z; rw [hw] at hz; contradiction
  have nu := List.nodup_cons.mpr ⟨un,nd⟩
  have nw := List.nodup_cons.mpr ⟨wn,nd⟩
  have su : (u::C).length+1=r := by simpa using size
  have sw : (w::C).length+1=r := by simpa using size
  have mu := guarded_mark strict hH nd size inside hu
  have mw := guarded_mark strict hH nd size inside hw
  refine ⟨add_marked_slot nu su (by simp [an,han]) mu,
    add_marked_slot nu su (by simp [Ne.symm huw,wn]) mu,
    add_marked_slot nw sw (by simp [huw,un]) mw,
    add_marked_slot nw sw (by simp [zn,hzn]) mw,mu,mw⟩

def badCount (xs : List Nat) : Nat := (xs.filter (fun x => 2 ≤ x)).length

theorem bad_count (xs : List Nat) : 2*badCount xs ≤ xs.sum := by
  induction xs with
  | nil => simp [badCount]
  | cons a xs ih =>
    by_cases h : 2 ≤ a
    · simp [badCount,h] at ih ⊢
      omega
    · simp [badCount,h] at ih ⊢
      omega

theorem cycle_budget (W C U m B cost : Nat)
    (_hm : m≤U) (hC : C≤W) (hB : B≤C)
    (hu : 2*B≤U-m) (hd : cost≤W-C+B) :
    cost≤W-C+min C ((U-m)/2) ∧ cost≤W := by
  have hhalf : B≤(U-m)/2 := by omega
  have hmin : B≤min C ((U-m)/2) := Nat.le_min.mpr ⟨hB,hhalf⟩
  omega

theorem sharp_budget (r k W T C B cost : Nat)
    (hk : 1≤k) (hw : W+T=r*k) (hc : C≤W)
    (hd : cost≤W-C+B) (h : r+B≤T+C) :
    cost≤r*(k-1) := by
  have e : r*k=r*(k-1)+r := by
    have he : k=(k-1)+1 := by omega
    calc
      r*k = r*((k-1)+1) := congrArg (fun x => r*x) he
      _ = r*(k-1)+r := by simp [Nat.mul_add]
  omega


def Nonconsecutive : List Bool → Prop
  | [] => True
  | [_] => True
  | a::b::xs => (a = true → b = false) ∧ Nonconsecutive (b::xs)

def trueCount (xs : List Bool) : Nat := (xs.filter id).length

private theorem nonconsecutive_aux : ∀ xs : List Bool,
    Nonconsecutive xs →
    (2*trueCount xs ≤ xs.length+1) ∧
    (xs.head? = some false → 2*trueCount xs ≤ xs.length) := by
  intro xs
  induction xs with
  | nil => simp [trueCount]
  | cons a xs ih =>
    cases xs with
    | nil => cases a <;> simp [trueCount]
    | cons b ys =>
      intro h
      have ht := ih h.2
      cases a with
      | false =>
        simp [trueCount] at ht ⊢
        omega
      | true =>
        have hb : b = false := h.1 rfl
        have htail := ht.2 (by simp [hb])
        simp [trueCount] at htail ⊢
        omega

theorem nonconsecutive_count (xs : List Bool) (h : Nonconsecutive xs) :
    trueCount xs ≤ (xs.length+1)/2 := by
  have b := (nonconsecutive_aux xs h).1
  omega

#print axioms nonconsecutive_count
#print axioms distinct_traces
#print axioms two_marks_triangle
#print axioms trace_edge
#print axioms no_chordless_two_marked
#print axioms guarded_mark
#print axioms add_marked_slot
#print axioms mixed_cross
#print axioms bad_count
#print axioms cycle_budget
#print axioms sharp_budget
end TriangleFreeTight60
