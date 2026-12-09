import McInnisObstructions88

/-! Literal global Omega reading of the complete original Q7.1.8.
Vertices have their actual normalized palettes Fin 3 or Fin 4. Every local
strategy is an arbitrary function of its two neighbor colors, with a list
of exactly two distinct legal guesses at A. Trace represents all assignments,
not just proper colorings. No bound on cycle length is assumed. -/
namespace McInnisOriginal88
open McInnisPath88 McInnisCounting88 McInnisStrategies88 McInnisObstructions88
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev SizeOK (n : Nat) : Prop := n=3 ∨ n=4
abbrev SizesOK (ns : List Nat) : Prop := ∀ n ∈ ns, SizeOK n

def Sized : List Vertex → List Nat → Prop
  | [], [] => True
  | v::vs, n::ns => (∀ c, v.pal c ↔ c.val<n) ∧ Sized vs ns
  | _, _ => False

def Legal (vs : List Vertex) : Prop := ∀ v ∈ vs, ∀ x y, v.pal (v.guess x y)

def CenterLegal (na : Nat) (g : C → C → List C) : Prop :=
  ∀ b z, (g b z).length=2 ∧ (g b z).Nodup ∧ ∀ a ∈ g b z, a.val<na

def Wins (na nb nz : Nat) (ns : List Nat) : Prop :=
  ∃ vs : List Vertex, Sized vs ns ∧ Legal vs ∧
  ∃ u w : C → C → C, (∀ a c, (u a c).val<nb) ∧ (∀ a y, (w a y).val<nz) ∧
  ∃ g : C → C → List C, CenterLegal na g ∧
  ∀ a b z, a.val<na → b.val<nb → z.val<nz →
    Fails vs (u a) (w a) b z → a ∈ g b z

-- The winning condition ranges over every complete admissible assignment.
-- This equivalence expands the exact existential failure trace; the list ds
-- comprises all successive colors after the initial neighbor/interior pair.
theorem winConditionTrace (na nb nz : Nat) (vs : List Vertex)
    (u w : C → C → C) (g : C → C → List C) :
    (∀ a b z, a.val<na → b.val<nb → z.val<nz → Fails vs (u a) (w a) b z → a∈g b z) ↔
    (∀ a b z c y ds, a.val<na → b.val<nb → z.val<nz → u a c≠b → w a y≠z →
      ds.length=vs.length → Trace vs (b,c) ds (y,z) → a∈g b z) := by
  constructor
  · intro h a b z c y ds ha hb hz hc hy hl ht
    exact h a b z ha hb hz ⟨c,y,hc,hy,(reachTrace _ _ _).mpr ⟨ds,hl,ht⟩⟩
  · intro h a b z ha hb hz hf
    obtain ⟨c,y,hc,hy,hr⟩ := hf
    obtain ⟨ds,hl,ht⟩ := (reachTrace _ _ _).mp hr
    exact h a b z c y ds ha hb hz hc hy hl ht

theorem sizePositive (n : Nat) (hn : SizeOK n) : 0<n := by rcases hn with rfl|rfl <;> decide

theorem bitSized (ns : List Nat) : Sized (ns.map bitVertex) ns := by
  induction ns with
  | nil => trivial
  | cons n ns ih => exact ⟨fun _ => Iff.rfl,ih⟩

theorem bitLegal (ns : List Nat) (hns : SizesOK ns) : Legal (ns.map bitVertex) := by
  intro v hv x y
  obtain ⟨n,hn,rfl⟩ := List.mem_map.mp hv
  exact clampLegal n _ (sizePositive n (hns n hn))

theorem threeSize (n : Nat) (hn : SizeOK n) : Three (fun c : C => c.val<n) := by
  rcases hn with rfl|rfl <;> exact ⟨0,1,2,by decide,by decide,by decide,by decide,by decide,by decide⟩

theorem sizedThree (vs : List Vertex) (ns : List Nat) (hs : Sized vs ns) (hn : SizesOK ns) :
    ∀ v ∈ vs, Three v.pal := by
  induction vs generalizing ns with
  | nil => simp
  | cons v vs ih =>
    cases ns with
    | nil => contradiction
    | cons n ns =>
      intro q hq
      rcases List.mem_cons.mp hq with rfl|ht
      · have he : q.pal = (fun c : C => c.val<n) := funext (fun c => propext (hs.1 c))
        rw [he]; exact threeSize n (hn n (by simp))
      · exact ih ns hs.2 (fun n hn' => hn n (List.mem_cons_of_mem _ hn')) q ht

theorem fullEq (v : Vertex) (h : ∀ c, v.pal c ↔ c.val<4) : v=vertex none v.guess := by
  cases v with
  | mk p f =>
    have he : p=Pal none := by
      funext c; apply propext
      exact ⟨fun _ => rfl,fun _ => (h c).mpr c.isLt⟩
    simp [vertex,he]

theorem winsA3 (nb nz : Nat) (ns : List Nat) (hb : SizeOK nb) (hz : SizeOK nz) (hn : SizesOK ns) :
    Wins 3 nb nz ns := by
  refine ⟨ns.map bitVertex,bitSized ns,bitLegal ns hn,
    fun a c => clamp nb (left3 a c),fun a y => clamp nz (right3 a y),
    fun a c => clampLegal nb _ (sizePositive nb hb),fun a y => clampLegal nz _ (sizePositive nz hz),
    central3,central3Legal,?_⟩
  intro a b z ha hb hz hf; exact a3Win ns nb nz a b z ha hb hz hf

theorem winsBoth3 (ns : List Nat) (hn : SizesOK ns) : Wins 4 3 3 ns := by
  refine ⟨ns.map bitVertex,bitSized ns,bitLegal ns hn,
    fun a _ => starL a,fun a _ => starR a,
    fun a _ => (starNeighborLegal a).1,fun a _ => (starNeighborLegal a).2,
    starCentral,?_,?_⟩
  · intro b z; exact ⟨(starLegal b z).1,(starLegal b z).2,fun a _ => a.isLt⟩
  · intro a b z ha hb hz hf
    obtain ⟨c,y,hc,hy,_⟩ := hf
    exact starWin a b z hb hz hc hy

-- Exact conversion of a list of two guesses to its two individual entries.
theorem twoEntries (l : List C) (hl : l.length=2) (a : C) (ha : a∈l) :
    a=l[0]! ∨ a=l[1]! := by
  cases l with
  | nil => simp at hl
  | cons x l =>
    cases l with
    | nil => simp at hl
    | cons y l =>
      cases l with
      | nil => simpa using ha
      | cons z l => simp at hl

theorem winsNotBoth4Full (ns : List Nat) (hn : SizesOK ns) : ¬Wins 4 4 4 (4::ns) := by
  rintro ⟨vs,hsize,hl,u,w,hu,hw,g,hg,hwin⟩
  cases vs with
  | nil => contradiction
  | cons v vs =>
    have hpal := sizedThree vs ns hsize.2 hn
    have he := fullEq v hsize.1
    have hc : Cover 4 (vertex none v.guess::vs) u w (fun b z => (g b z)[0]!) (fun b z => (g b z)[1]!) := by
      intro a b z hb hf
      apply twoEntries (g b z) (hg b z).1 a
      apply hwin a b z a.isLt hb z.isLt
      rw [he]; exact hf
    exact noBoth4FirstFull v.guess vs hpal u w _ _ hc

theorem winsNotAsymFull (ns : List Nat) (hn : SizesOK ns) : ¬Wins 4 3 4 (4::ns) := by
  rintro ⟨vs,hsize,hl,u,w,hu,hw,g,hg,hwin⟩
  cases vs with
  | nil => contradiction
  | cons v vs =>
    have hpal := sizedThree vs ns hsize.2 hn
    have he := fullEq v hsize.1
    have hc : Cover 3 (vertex none v.guess::vs) u w (fun b z => (g b z)[0]!) (fun b z => (g b z)[1]!) := by
      intro a b z hb hf
      apply twoEntries (g b z) (hg b z).1 a
      apply hwin a b z a.isLt hb z.isLt
      rw [he]; exact hf
    exact noAsymFirstFull v.guess vs hpal u w _ _ hu hc

-- In the global order A,B,...,Z,Omega,A, the path from Omega inward
-- starts at Z (four colors), ends at B (four colors), and is arbitrary in
-- between. Thus part (1) is equivalent to h(A)=3, including the four-cycle.
theorem q718_literal_part1 (na nOmega : Nat) (ns : List Nat)
    (ha : SizeOK na) (ho : SizeOK nOmega) (hn : SizesOK ns) :
    Wins na nOmega 4 (4::ns) ↔ na=3 := by
  constructor
  · intro hwin
    rcases ha with rfl|rfl
    · rfl
    · exfalso
      rcases ho with rfl|rfl
      · exact winsNotAsymFull ns hn hwin
      · exact winsNotBoth4Full ns hn hwin
  · intro he; subst na
    exact winsA3 nOmega 4 (4::ns) ho (Or.inr rfl) (by
      intro n hn'; rcases List.mem_cons.mp hn' with rfl|hm
      · exact Or.inr rfl
      · exact hn n hm)

-- Part (2) has B ternary and C quaternary; the opposite actual neighbor
-- Omega may be ternary or quaternary. The additional condition h(Z)=4 is
-- not needed: this stronger result already decides every literal instance.
theorem q718_literal_part2 (nOmega : Nat) (ns : List Nat)
    (ho : SizeOK nOmega) (hn : SizesOK ns) :
    Wins 4 3 nOmega (4::ns) ↔ nOmega=3 := by
  constructor
  · intro hwin
    rcases ho with rfl|rfl
    · rfl
    · exact False.elim (winsNotAsymFull ns hn hwin)
  · intro he; subst nOmega
    exact winsBoth3 (4::ns) (by
      intro n hn'; rcases List.mem_cons.mp hn' with rfl|hm
      · exact Or.inr rfl
      · exact hn n hm)

#print axioms winConditionTrace
#print axioms winsA3
#print axioms winsBoth3
#print axioms winsNotBoth4Full
#print axioms winsNotAsymFull
#print axioms q718_literal_part1
#print axioms q718_literal_part2
end McInnisOriginal88
