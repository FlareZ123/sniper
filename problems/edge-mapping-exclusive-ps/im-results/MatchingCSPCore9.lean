import Lean

namespace MatchingCSPCore9

structure Context where
  edges : Array Nat
  hits : Array Nat

def hit (P : Context) (i : Nat) : Nat := P.hits[i]!
def disj (P : Context) (i j : Nat) : Bool := P.edges[i]! &&& P.edges[j]! == 0
abbrev Row := Nat × Nat
abbrev Rows := List Row

def Compatible (P : Context) (H : List Nat) (f : Nat → Nat) : Prop :=
  ∀ i ∈ H, ∀ j ∈ H, disj P i j = true →
    (hit P j).testBit (f i) = true ∨ (hit P i).testBit (f j) = true

def Supported (P : Context) (H : List Nat) (f : Nat → Nat) (rs : Rows) : Prop :=
  ∀ r ∈ rs, r.1 ∈ H ∧ f r.1 < P.edges.size ∧ r.2.testBit (f r.1) = true

def step (P : Context) (r s : Row) : Row :=
  if disj P r.1 s.1 && (r.2 &&& hit P s.1 == 0) then
    (s.1, s.2 &&& hit P r.1)
  else s

def force (P : Context) (r : Row) (rs : Rows) : Rows := rs.map (step P r)

theorem force_sound {P : Context} {H : List Nat} {f : Nat → Nat} {r : Row} {rs : Rows}
    (hc : Compatible P H f) (hr : r.1 ∈ H) (hbit : r.2.testBit (f r.1) = true)
    (hs : Supported P H f rs) : Supported P H f (force P r rs) := by
  intro s hmem
  obtain ⟨s', hm, he⟩ := List.mem_map.mp hmem
  subst s
  obtain ⟨hh,hlt,hb⟩ := hs s' hm
  unfold step
  split
  next h =>
    have h' : disj P r.1 s'.1 = true ∧ r.2 &&& hit P s'.1 = 0 := by simpa using h
    have hb' : (hit P s'.1).testBit (f r.1) = false := by
      have hzero := congrArg (fun z : Nat => z.testBit (f r.1)) h'.2
      simpa [Nat.testBit_and, hbit] using hzero
    have hh' := hc r.1 hr s'.1 hh h'.1
    have hb'' : (hit P r.1).testBit (f s'.1) = true := by
      rcases hh' with hbad|hgood
      · simp [hb'] at hbad
      · exact hgood
    exact ⟨hh,hlt,by simp [Nat.testBit_and,hb,hb'']⟩
  next _ => exact ⟨hh,hlt,hb⟩

def pass (P : Context) (rs : Rows) : Rows := rs.foldl (fun ds r => force P r ds) rs

theorem fold_sound {P : Context} {H : List Nat} {f : Nat → Nat} {old rs : Rows}
    (hc : Compatible P H f) (ho : Supported P H f old) (hs : Supported P H f rs) :
    Supported P H f (old.foldl (fun ds r => force P r ds) rs) := by
  induction old generalizing rs with
  | nil => exact hs
  | cons r rest ih =>
    rw [List.foldl_cons]
    apply ih
    · intro s hm; exact ho s (by simp [hm])
    · have h := ho r (by simp)
      exact force_sound hc h.1 h.2.2 hs

theorem pass_sound {P : Context} {H : List Nat} {f : Nat → Nat} {rs : Rows}
    (hc : Compatible P H f) (hs : Supported P H f rs) : Supported P H f (pass P rs) :=
  fold_sound hc hs hs

def zeroRow (rs : Rows) : Bool := rs.any (fun r => r.2 == 0)

theorem no_zero {P : Context} {H : List Nat} {f : Nat → Nat} {rs : Rows}
    (hs : Supported P H f rs) : zeroRow rs = false := by
  cases h : zeroRow rs with
  | false => rfl
  | true =>
    obtain ⟨r,hm,hz⟩ := List.any_eq_true.mp h
    have hz' : r.2 = 0 := by simpa using hz
    have hb := (hs r hm).2.2
    simp [hz'] at hb

def prop (P : Context) (rs : Rows) : Nat → Rows
  | 0 => rs
  | k+1 =>
    let next := pass P rs
    if zeroRow next || next == rs then next else prop P next k

theorem prop_sound {P : Context} {H : List Nat} {f : Nat → Nat} {rs : Rows}
    (hc : Compatible P H f) (hs : Supported P H f rs) (fuel : Nat) :
    Supported P H f (prop P rs fuel) := by
  induction fuel generalizing rs with
  | zero => exact hs
  | succ k ih =>
    simp only [prop]
    split
    · exact pass_sound hc hs
    · exact ih (pass_sound hc hs)

def multi (r : Row) : Bool := r.2 &&& (r.2-1) != 0

def popAux (d : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => d%2 + popAux (d/2) k
def pop (d : Nat) : Nat := popAux d 64

def pick : Rows → Option Row
  | [] => none
  | r :: rs =>
    if multi r then
      match pick rs with
      | none => some r
      | some s => if pop r.2 <= pop s.2 then some r else some s
    else pick rs

theorem pick_mem {rs : Rows} {r : Row} (h : pick rs = some r) : r ∈ rs := by
  induction rs with
  | nil => simp [pick] at h
  | cons s rest ih =>
    simp only [pick] at h
    split at h
    · split at h
      · have : s = r := Option.some.inj h
        simp [this]
      · rename_i t he
        split at h
        · have : s = r := Option.some.inj h
          simp [this]
        · have : t = r := Option.some.inj h
          subst t
          exact List.mem_cons_of_mem _ (ih he)
    · exact List.mem_cons_of_mem _ (ih h)

def chooseVal (rs : Rows) (i j : Nat) : Rows :=
  rs.map (fun r => if r.1 == i then (r.1,2^j) else r)

theorem choose_sound {P : Context} {H : List Nat} {f : Nat → Nat} {rs : Rows} {i : Nat}
    (hs : Supported P H f rs) : Supported P H f (chooseVal rs i (f i)) := by
  intro s hmem
  obtain ⟨r,hm,he⟩ := List.mem_map.mp hmem
  subst s
  obtain ⟨hh,hlt,hb⟩ := hs r hm
  split
  next h =>
    have heq : r.1 = i := by simpa using h
    exact ⟨hh,hlt,by simp [heq]⟩
  next _ => exact ⟨hh,hlt,hb⟩

-- true means not excluded. Fuel exhaustion, imperfect propagation, or
-- a heuristic picking no row cannot cause a false rejection.
def search (P : Context) (rs : Rows) : Nat → Bool
  | 0 => true
  | k+1 =>
    let ds := prop P rs 24
    if zeroRow ds then false else
    match pick ds with
    | none => true
    | some r => (List.range P.edges.size).any (fun j => r.2.testBit j && search P (chooseVal ds r.1 j) k)

theorem search_sound {P : Context} {H : List Nat} {f : Nat → Nat} {rs : Rows}
    (hc : Compatible P H f) (hs : Supported P H f rs) (fuel : Nat) : search P rs fuel = true := by
  induction fuel generalizing rs with
  | zero => rfl
  | succ k ih =>
    simp only [search]
    have hd := prop_sound hc hs 24
    rw [no_zero hd]
    simp only [Bool.false_eq_true, ite_false]
    split
    · rfl
    next r h =>
      have hm := pick_mem h
      obtain ⟨_,hlt,hb⟩ := hd r hm
      apply List.any_eq_true.mpr
      refine ⟨f r.1,List.mem_range.mpr hlt,?_⟩
      simp [hb,ih (choose_sound hd)]

def bitset (ls : List Nat) (start : Nat := 0) : Nat := ls.foldl (fun d j => d ||| 2^j) start

theorem bitset_of_mem {ls : List Nat} {i start : Nat}
    (h : i ∈ ls ∨ start.testBit i = true) : (bitset ls start).testBit i = true := by
  induction ls generalizing start with
  | nil => simpa [bitset] using h
  | cons j js ih =>
    simp only [bitset,List.foldl_cons]
    apply ih
    rcases h with h | h
    · rcases List.mem_cons.mp h with h|h
      · right; simp [Nat.testBit_or,h]
      · exact Or.inl h
    · right; simp [Nat.testBit_or,h]

theorem bitset_iff {ls : List Nat} {i start : Nat} :
    (bitset ls start).testBit i = true ↔ i ∈ ls ∨ start.testBit i = true := by
  constructor
  · intro h
    induction ls generalizing start with
    | nil => simpa [bitset] using h
    | cons j js ih =>
      simp only [bitset,List.foldl_cons] at h
      have h' := ih h
      rcases h' with hm | hb
      · exact Or.inl (List.mem_cons_of_mem _ hm)
      · rw [Nat.testBit_or, Bool.or_eq_true] at hb
        rcases hb with ha | he
        · exact Or.inr ha
        · have e : j = i := by simpa [Nat.testBit_two_pow] using he
          exact Or.inl (by simp [e])
  · exact bitset_of_mem

def literalEdges (n : Nat) : List Nat :=
  (List.range n).flatMap fun i => ((List.range n).filter (fun j => i < j)).map (fun j => 2^i+2^j)

def mkContext (n : Nat) : Context :=
  let es := (literalEdges n).toArray
  {edges := es, hits := (es.toList.map (fun e => bitset ((List.range es.size).filter (fun j => e &&& es[j]! != 0)))).toArray}

theorem hit_correct (n i j : Nat)
    (hi : i < (mkContext n).edges.size) (hj : j < (mkContext n).edges.size) :
    (hit (mkContext n) i).testBit j = true ↔ disj (mkContext n) i j = false := by
  let es := (literalEdges n).toArray
  let hs := (es.toList.map (fun e => bitset ((List.range es.size).filter (fun j => e &&& es[j]! != 0)))).toArray
  change i < es.size at hi
  change j < es.size at hj
  change hs[i]!.testBit j = true ↔ (es[i]! &&& es[j]! == 0) = false
  have hidx : i < hs.size := by simpa [hs] using hi
  rw [getElem!_pos hs i hidx]
  change ((es.toList.map (fun e => bitset ((List.range es.size).filter (fun j => e &&& es[j]! != 0)))).toArray[i]).testBit j = true ↔ _
  rw [List.getElem_toArray, List.getElem_map, Array.getElem_toList, getElem!_pos es i hi]
  rw [bitset_iff]
  simp [List.mem_filter,hj]

def host (P : Context) (missing : List Nat) : List Nat := (List.range P.edges.size).filter (fun i => !missing.contains i)
def domain (P : Context) (H : List Nat) (closed : Bool) (i : Nat) : Nat :=
  bitset ((List.range P.edges.size).filter (fun j => disj P i j && (!closed || H.contains j)))

def initial (P : Context) (H : List Nat) (closed : Bool) : Rows := H.map (fun i => (i,domain P H closed i))

def Legal (P : Context) (H : List Nat) (closed : Bool) (f : Nat → Nat) : Prop :=
  ∀ i ∈ H, f i < P.edges.size ∧ disj P i (f i) = true ∧ (closed = true → f i ∈ H)

theorem initial_sound {P : Context} {H : List Nat} {closed : Bool} {f : Nat → Nat}
    (hl : Legal P H closed f) : Supported P H f (initial P H closed) := by
  intro r hm
  obtain ⟨i,hi,he⟩ := List.mem_map.mp hm
  subst r
  obtain ⟨hlt,hd,hc⟩ := hl i hi
  refine ⟨hi,hlt,?_⟩
  unfold domain
  apply bitset_of_mem
  left
  apply List.mem_filter.mpr
  refine ⟨List.mem_range.mpr hlt,?_⟩
  cases h : closed with
  | false => simp [hd]
  | true => simp [hd,hc h]

def run (P : Context) (missing : List Nat) (closed : Bool) : Bool :=
  let H := host P missing
  search P (initial P H closed) P.edges.size

theorem run_sound {P : Context} {missing : List Nat} {closed : Bool} {f : Nat → Nat}
    (hc : Compatible P (host P missing) f) (hl : Legal P (host P missing) closed f) :
    run P missing closed = true := search_sound hc (initial_sound hl) _

-- Ordinary avoidance is the literal statement that for each disjoint
-- source pair, at least one source meets the other's image.
def OrdinaryAvoid (P : Context) (H : List Nat) (f : Nat → Nat) : Prop :=
  ∀ i ∈ H, ∀ j ∈ H, disj P i j = true →
    disj P j (f i) = false ∨ disj P i (f j) = false

theorem ordinary_run_sound (n : Nat) (missing : List Nat) (closed : Bool) (f : Nat → Nat)
    (hl : Legal (mkContext n) (host (mkContext n) missing) closed f)
    (ha : OrdinaryAvoid (mkContext n) (host (mkContext n) missing) f) :
    run (mkContext n) missing closed = true := by
  apply run_sound _ hl
  intro i hi j hj hd
  have hib : i < (mkContext n).edges.size := List.mem_range.mp (List.mem_filter.mp hi).1
  have hjb : j < (mkContext n).edges.size := List.mem_range.mp (List.mem_filter.mp hj).1
  rcases ha i hi j hj hd with h|h
  · exact Or.inl ((hit_correct n j (f i) hjb (hl i hi).1).mpr h)
  · exact Or.inr ((hit_correct n i (f j) hib (hl j hj).1).mpr h)

#print axioms ordinary_run_sound
#print axioms search_sound
#print axioms bitset_iff
#print axioms run_sound
#print axioms hit_correct
end MatchingCSPCore9
