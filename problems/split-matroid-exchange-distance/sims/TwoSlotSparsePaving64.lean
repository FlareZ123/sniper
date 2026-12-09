import Std

/- Core-only Lean 4.36.0-rc2 certificate for the new two-slot sparse-paving
cycle lemma.  The unbounded graph extraction/cutting induction is in the
manuscript; this file checks the local sparse law, exact finite residual
profiles, and sound literal exchange witnesses, not the entire theorem. -/
namespace TwoSlotSparsePaving64

/-- The basis predicate is symmetric, rejects repeated labels, and has
at most one forbidden third label for each pair of distinct labels. -/
structure SparseTripleLaw {α : Type} (B : α → α → α → Prop) : Prop where
  distinct : ∀ a b c, B a b c → a ≠ b ∧ a ≠ c ∧ b ≠ c
  swapLast : ∀ a b c, B a b c ↔ B a c b
  unique : ∀ a b u v, a ≠ b → u ≠ a → u ≠ b → v ≠ a → v ≠ b →
    ¬ B a b u → ¬ B a b v → u = v

/-- A forbidden distinct triple {c,u,v} makes the two current/target
states of the other slot simultaneously safe exactly off these 3 labels. -/
theorem safe_exact {α : Type} {B : α → α → α → Prop}
    (H : SparseTripleLaw B) {c u v z : α} (cu : c ≠ u) (cv : c ≠ v)
    (uv : u ≠ v) (bad : ¬ B c u v) :
    (B c z u ∧ B c z v) ↔ z ≠ c ∧ z ≠ u ∧ z ≠ v := by
  constructor
  · intro h
    have h1 := H.distinct c z u h.1
    have h2 := H.distinct c z v h.2
    exact ⟨Ne.symm h1.1, h1.2.2, h2.2.2⟩
  · intro h
    classical
    have hb1 : B c u z := by
      by_cases hz : B c u z
      · exact hz
      · exact False.elim (h.2.2 (H.unique c u z v cu h.1 h.2.1 (Ne.symm cv) (Ne.symm uv) hz bad))
    have hb2 : B c v z := by
      by_cases hz : B c v z
      · exact hz
      · have bad' : ¬ B c v u := fun h' => bad ((H.swapLast c v u).mp h')
        exact False.elim (h.2.1 (H.unique c v z u cv h.1 h.2.2 (Ne.symm cu) uv hz bad'))
    exact ⟨(H.swapLast c u z).mp hb1, (H.swapLast c v z).mp hb2⟩

/-- The final double replacement is legal when the two crossed
replacements fail.  In fact one of the crossed forbidden triples suffices
once the two incoming labels are distinct and outside the current row. -/
theorem double_target {α : Type} {B : α → α → α → Prop}
    (H : SparseTripleLaw B) {c u v y : α} (cu : c ≠ u) (cv : c ≠ v)
    (uv : u ≠ v) (bad : ¬ B c u v) (yc : y ≠ c) (yu : y ≠ u) (yv : y ≠ v) :
    B c y v := ((safe_exact H cu cv uv bad).mpr ⟨yc,yu,yv⟩).2

-- All finite profiles use labels < 12.  Masks represent literal sets.
def pop (x : Nat) : Nat := ((List.range 12).filter (fun i => x.testBit i)).length
def triple (x : Nat) : Bool := x < 2^12 && pop x == 3
def mask (xs : List Nat) : Nat := xs.foldl (fun m x => m ||| (2^x)) 0
abbrev State := List Nat

/-- Abstract actual-basis predicate on the finite labels.  Its second
condition is exactly the sparse-paving circuit-hyperplane pair law. -/
structure MaskModel (B : Nat → Prop) : Prop where
  sparse : ∀ f t, triple f = true → triple t = true → f ≠ t →
    2 ≤ pop (f &&& t) → ¬ B f → B t

def forcedBasis (F K : List Nat) (t : Nat) : Bool :=
  triple t && (K.contains t || F.any (fun f => triple f && f != t && 2 ≤ pop (f &&& t)))

theorem forcedBasis_sound {B : Nat → Prop} (H : MaskModel B)
    {F K : List Nat} (hF : ∀ f, f ∈ F → ¬ B f) (hK : ∀ t, t ∈ K → B t)
    {t : Nat} (h : forcedBasis F K t = true) : B t := by
  simp only [forcedBasis, Bool.and_eq_true, Bool.or_eq_true, List.contains_iff_mem,
    List.any_eq_true, bne_iff_ne, decide_eq_true_eq] at h
  rcases h with ⟨ht, hk | ⟨f, hf, ⟨⟨htf, hne⟩, htwo⟩⟩⟩
  · exact hK t hk
  · exact H.sparse f t htf ht hne htwo (hF f hf)

structure Move where
  i : Nat
  j : Nat
  x : Nat
  y : Nat
  deriving Repr, DecidableEq, BEq

/-- A literal swap of two labels present exclusively in their source
row; using XOR flips just those membership bits. -/
def swapAt (s : State) (m : Move) : Option State :=
  match s[m.i]?, s[m.j]? with
  | some a, some b =>
    if m.i != m.j && m.x < 12 && m.y < 12 && a.testBit m.x && !b.testBit m.x &&
      b.testBit m.y && !a.testBit m.y then
      some ((s.set m.i (a ^^^ (2^m.x) ^^^ (2^m.y))).set m.j (b ^^^ (2^m.x) ^^^ (2^m.y)))
    else none
  | _, _ => none

/-- Literal legal exchange path, with every visited row an actual basis. -/
inductive LegalPath (B : Nat → Prop) : State → List Move → State → Prop where
  | nil {s} : (∀ t, t ∈ s → B t) → LegalPath B s [] s
  | cons {s s' y m ms} : (∀ t, t ∈ s → B t) → swapAt s m = some s' →
      LegalPath B s' ms y → LegalPath B s (m::ms) y

def checkMoves (F K : List Nat) (s : State) (ms : List Move) (y : State) : Bool :=
  if s.all (forcedBasis F K) then
    match ms with
    | [] => s == y
    | m::rest => match swapAt s m with
      | none => false
      | some s' => checkMoves F K s' rest y
  else false

theorem checkMoves_sound {B : Nat → Prop} (H : MaskModel B)
    {F K : List Nat} (hF : ∀ f, f ∈ F → ¬ B f) (hK : ∀ t, t ∈ K → B t)
    {s y : State} {ms : List Move} (h : checkMoves F K s ms y = true) :
    LegalPath B s ms y := by
  induction ms generalizing s with
  | nil =>
    unfold checkMoves at h
    split at h
    next hs =>
      have hy : s = y := by simpa using h
      subst y
      exact LegalPath.nil (fun t ht => forcedBasis_sound H hF hK ((List.all_eq_true.mp hs) t ht))
    next => contradiction
  | cons m ms ih =>
    unfold checkMoves at h
    split at h
    next hs =>
      cases e : swapAt s m with
      | none => simp [e] at h
      | some s' =>
        simp only [e] at h
        exact LegalPath.cons (fun t ht => forcedBasis_sound H hF hK ((List.all_eq_true.mp hs) t ht)) e (ih h)
    next => contradiction

inductive Certificate where
  | leaf (ms : List Move)
  | split (t : Nat) (yes no : Certificate)
  deriving Repr

def checkCert (F K : List Nat) (s y : State) (budget : Nat) : Certificate → Bool
  | .leaf ms => ms.length ≤ budget && checkMoves F K s ms y
  | .split t yes no => triple t && checkCert F (t::K) s y budget yes &&
      checkCert (t::F) K s y budget no

theorem checkCert_sound {B : Nat → Prop} (H : MaskModel B)
    {F K : List Nat} (hF : ∀ f, f ∈ F → ¬ B f) (hK : ∀ t, t ∈ K → B t)
    {s y : State} {budget : Nat} {C : Certificate} (h : checkCert F K s y budget C = true) :
    ∃ ms, ms.length ≤ budget ∧ LegalPath B s ms y := by
  induction C generalizing F K with
  | leaf ms =>
    simp only [checkCert, Bool.and_eq_true, decide_eq_true_eq] at h
    exact ⟨ms, h.1, checkMoves_sound H hF hK h.2⟩
  | split t yes no ihy ihn =>
    simp only [checkCert, Bool.and_eq_true] at h
    classical
    by_cases ht : B t
    · apply ihy hF _ h.1.2
      intro z hz
      rcases List.mem_cons.mp hz with he|he
      · simpa [he] using ht
      · exact hK z he
    · apply ihn _ hK h.2
      intro z hz
      rcases List.mem_cons.mp hz with he|he
      · simpa [he] using ht
      · exact hF z he

structure Profile where
  X : State
  Y : State
  F : List Nat
  K : List Nat
  deriving Repr, DecidableEq, BEq

def ins (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y::ys => if x < y then x::y::ys else if x == y then y::ys else y::ins x ys

def norm (xs : List Nat) : List Nat := xs.foldl (fun acc x => ins x acc) []

def validProfile (p : Profile) : Bool :=
  p.F.all (fun a => p.F.all (fun b => a == b || pop (a &&& b) ≤ 1)) &&
  p.F.all (fun a => !p.K.contains a)

def mkProfile (X Y F K : List Nat) : Profile := ⟨X,Y,norm F,norm K⟩

-- Residual s=4 with one repeated row, pattern A B A C, c=4.
-- The singleton fixed pairs must contain at least one of the two rejected labels.
def outsidePairs (a b next : Nat) : List (List Nat × Nat) :=
  (([a,b]).flatMap fun t => ((List.range (next+1)).filter (fun z => z ≥ 4)).map
    fun z => ([t,z], max next (z+1))) ++ [([a,b],next)]

def residualOne : List Profile :=
  ((outsidePairs 2 3 5).flatMap fun (P,n) => (outsidePairs 0 1 n).map fun (Q,_) =>
    let X := [mask [4,0,2],mask (1::P),mask (3::Q)]
    let Y := [mask [4,1,3],mask (0::P),mask (2::Q)]
    let F := [mask [4,1,2],mask [4,0,3]] ++
      (([2,3].filter (fun t => !P.contains t)).map (fun t => mask (t::P))) ++
      (([0,1].filter (fun t => !Q.contains t)).map (fun t => mask (t::Q)))
    let K := X ++ Y ++ [mask [4,2,3],mask [4,0,1]]
    mkProfile X Y F K).filter validProfile

-- All-double patterns (each of the s slots belongs to one pair of positions).
-- No adjacent positions can be the two slots of one row.
def pairings (s : Nat) : Nat → List Nat → List (List (Nat × Nat))
  | 0, xs => if xs.isEmpty then [[]] else []
  | _+1, [] => []
  | fuel+1, p::xs =>
    (xs.filter (fun q => (q+s-p)%s != 1 && (p+s-q)%s != 1)).flatMap fun q =>
      (pairings s fuel (xs.filter (· != q))).map fun tail => (p,q)::tail

def predSlot (s p : Nat) : Nat := (p+s-1)%s

def fixedLabelings (s : Nat) : List (Nat × Nat) → Nat → List (List Nat)
  | [], _ => [[]]
  | (p,q)::ps, next =>
    ((List.range (next+1)).filter (fun c => ![p,q,predSlot s p,predSlot s q].contains c)).flatMap fun c =>
      (fixedLabelings s ps (max next (c+1))).map fun cs => c::cs

def doubleProfile (s : Nat) (P : List (Nat × Nat)) (C : List Nat) : Profile :=
  let rows := P.zip C
  let X := rows.map fun ((p,q),c) => mask [c,p,q]
  let Y := rows.map fun ((p,q),c) => mask [c,predSlot s p,predSlot s q]
  let F := rows.flatMap fun ((p,q),c) => [mask [c,p,predSlot s p],mask [c,q,predSlot s q]]
  let K := X ++ Y ++ rows.flatMap fun ((p,q),c) =>
    [mask [c,predSlot s p,q],mask [c,p,predSlot s q]]
  mkProfile X Y F K

def evenCut (s : Nat) (P : List (Nat × Nat)) (C : List Nat) : Bool :=
  let rejects := (P.zip C).flatMap fun ((p,q),c) =>
    [(p,[q,predSlot s q,c]),(q,[p,predSlot s p,c])]
  rejects.any fun (p,R) => rejects.any fun (q,S) =>
    p < q && p%2 == q%2 && !R.contains q && !S.contains p

def doubles (s : Nat) : List (Profile × Bool) :=
  ((pairings s (s/2) (List.range s)).flatMap fun P =>
    (fixedLabelings s P s).map fun C => (doubleProfile s P C, evenCut s P C)).filter (fun v => validProfile v.1)

def noEven (s : Nat) : List Profile := ((doubles s).filter (fun v => !v.2)).map Prod.fst

set_option maxRecDepth 100000
set_option maxHeartbeats 0
#eval residualOne.length
#eval (doubles 4).length
#eval (doubles 6).length
#eval (doubles 8).length
#eval (noEven 4).length
#eval (noEven 6).length
#eval (noEven 8).length

def certificates : List (Profile × Certificate) := [
  (⟨[21,38,41], [26,37,37], [22,25,35,44], [19,21,26,28,37,38,41]⟩, .leaf [⟨0,1,4,1⟩, ⟨0,2,2,3⟩, ⟨0,1,0,4⟩]),
  (⟨[21,38,73], [26,37,69], [22,25,44,67], [19,21,26,28,37,38,69,73]⟩, .leaf [⟨0,2,4,3⟩, ⟨0,1,0,1⟩, ⟨0,2,2,4⟩]),
  (⟨[21,38,42], [26,37,38], [22,25,35,44], [19,21,26,28,37,38,42]⟩, .leaf [⟨0,1,4,1⟩, ⟨0,2,2,3⟩, ⟨0,1,0,4⟩]),
  (⟨[21,38,74], [26,37,70], [22,25,44,67], [19,21,26,28,37,38,70,74]⟩, .leaf [⟨1,2,2,3⟩, ⟨0,1,0,3⟩, ⟨0,1,2,1⟩]),
  (⟨[21,38,11], [26,37,7], [22,25,44], [7,11,19,21,26,28,37,38]⟩, .leaf [⟨0,1,0,5⟩, ⟨0,2,2,3⟩, ⟨0,1,5,1⟩]),
  (⟨[21,42,41], [26,41,37], [22,25,35,44], [19,21,26,28,37,41,42]⟩, .leaf [⟨0,1,4,1⟩, ⟨0,2,2,3⟩, ⟨0,1,0,4⟩]),
  (⟨[21,42,73], [26,41,69], [22,25,44,67], [19,21,26,28,41,42,69,73]⟩, .leaf [⟨1,2,1,0⟩, ⟨0,2,2,1⟩, ⟨0,2,0,3⟩]),
  (⟨[21,42,42], [26,41,38], [22,25,35,44], [19,21,26,28,38,41,42]⟩, .leaf [⟨0,1,4,1⟩, ⟨0,2,2,3⟩, ⟨0,1,0,4⟩]),
  (⟨[21,42,74], [26,41,70], [22,25,44,67], [19,21,26,28,41,42,70,74]⟩, .leaf [⟨0,1,4,1⟩, ⟨0,2,2,3⟩, ⟨0,1,0,4⟩]),
  (⟨[21,42,11], [26,41,7], [22,25,44], [7,11,19,21,26,28,41,42]⟩, .leaf [⟨0,2,4,3⟩, ⟨0,1,0,1⟩, ⟨0,2,2,4⟩]),
  (⟨[21,14,41], [26,13,37], [22,25,35], [13,14,19,21,26,28,37,41]⟩, .leaf [⟨0,2,4,3⟩, ⟨0,1,0,1⟩, ⟨0,2,2,4⟩]),
  (⟨[21,14,42], [26,13,38], [22,25,35], [13,14,19,21,26,28,38,42]⟩, .leaf [⟨0,1,4,1⟩, ⟨0,2,2,3⟩, ⟨0,1,0,4⟩]),
  (⟨[21,14,11], [26,13,7], [22,25], [7,11,13,14,19,21,26,28]⟩, .leaf [⟨0,2,2,1⟩, ⟨0,1,0,3⟩, ⟨1,2,1,3⟩]),
  (⟨[21,42], [26,37], [22,25,35,44], [19,21,26,28,37,38,41,42]⟩, .leaf [⟨0,1,4,1⟩, ⟨0,1,0,3⟩, ⟨0,1,2,4⟩]),
  (⟨[11,50,44], [38,41,26], [14,35,56], [7,11,26,28,38,41,42,44,49,50]⟩, .split 21 (.leaf [⟨0,2,1,2⟩, ⟨0,1,3,4⟩, ⟨0,1,0,1⟩, ⟨0,2,4,5⟩]) (.leaf [⟨0,1,3,4⟩, ⟨1,2,1,2⟩, ⟨0,1,0,2⟩, ⟨0,2,4,5⟩])),
  (⟨[25,22,37], [52,13,19], [7,28,49], [13,14,19,21,22,25,35,37,52,56]⟩, .leaf [⟨0,1,3,2⟩, ⟨0,2,4,5⟩, ⟨0,1,0,4⟩, ⟨1,2,1,2⟩]),
  (⟨[73,146,292], [100,137,274], [76,97,131,152,262,304], [69,73,100,104,137,138,145,146,274,276,290,292]⟩, .leaf [⟨1,2,4,5⟩, ⟨0,1,3,1⟩, ⟨0,1,0,5⟩, ⟨0,2,1,2⟩])
]


def checkAll (ps : List Profile) (budget : Nat) : Bool :=
  ps.all fun p => certificates.any fun (q,C) => p == q && checkCert p.F p.K p.X p.Y budget C

theorem residualOne_checked : checkAll residualOne 3 = true := by decide +kernel
theorem allDouble4_checked : checkAll (noEven 4) 3 = true := by decide +kernel
theorem allDouble6_checked : checkAll (noEven 6) 4 = true := by decide +kernel
-- Exhaustive finite parity exception (including equal outside-cycle fixed labels).

-- Equality in the same-parity pair count at s=8 requires every fixed
-- label to be moving; for a same-parity row, it must have that parity.
def equalityLabels : List (Nat × Nat) → List (List Nat)
  | [] => [[]]
  | (p,q)::ps =>
    ((List.range 8).filter (fun c => ![p,q,predSlot 8 p,predSlot 8 q].contains c &&
      (p%2 != q%2 || c%2 == p%2))).flatMap fun c =>
      (equalityLabels ps).map fun cs => c::cs

def parityCheck8 : Bool := (pairings 8 4 (List.range 8)).all fun P =>
  (equalityLabels P).all fun C => evenCut 8 P C

theorem parity8_checked : parityCheck8 = true := by decide +kernel

theorem checkAll_sound {B : Nat → Prop} (H : MaskModel B)
    {ps : List Profile} {budget : Nat} (h : checkAll ps budget = true)
    {p : Profile} (hp : p ∈ ps) (hF : ∀ f, f ∈ p.F → ¬ B f)
    (hK : ∀ t, t ∈ p.K → B t) :
    ∃ ms, ms.length ≤ budget ∧ LegalPath B p.X ms p.Y := by
  have hh := List.all_eq_true.mp h p hp
  rcases List.any_eq_true.mp hh with ⟨⟨q,C⟩,_,hc⟩
  simp only [Bool.and_eq_true] at hc
  exact checkCert_sound H hF hK hc.2

theorem residualOne_paths {B : Nat → Prop} (H : MaskModel B)
    {p : Profile} (hp : p ∈ residualOne) (hF : ∀ f, f ∈ p.F → ¬ B f)
    (hK : ∀ t, t ∈ p.K → B t) :
    ∃ ms, ms.length ≤ 3 ∧ LegalPath B p.X ms p.Y :=
  checkAll_sound H residualOne_checked hp hF hK

theorem allDouble4_paths {B : Nat → Prop} (H : MaskModel B)
    {p : Profile} (hp : p ∈ noEven 4) (hF : ∀ f, f ∈ p.F → ¬ B f)
    (hK : ∀ t, t ∈ p.K → B t) :
    ∃ ms, ms.length ≤ 3 ∧ LegalPath B p.X ms p.Y :=
  checkAll_sound H allDouble4_checked hp hF hK

theorem allDouble6_paths {B : Nat → Prop} (H : MaskModel B)
    {p : Profile} (hp : p ∈ noEven 6) (hF : ∀ f, f ∈ p.F → ¬ B f)
    (hK : ∀ t, t ∈ p.K → B t) :
    ∃ ms, ms.length ≤ 4 ∧ LegalPath B p.X ms p.Y :=
  checkAll_sound H allDouble6_checked hp hF hK

#print axioms parity8_checked
#print axioms residualOne_checked
#print axioms allDouble4_checked
#print axioms allDouble6_checked
#print axioms checkAll_sound
#print axioms residualOne_paths
#print axioms allDouble4_paths
#print axioms allDouble6_paths

#print axioms safe_exact
#print axioms double_target
#print axioms forcedBasis_sound
#print axioms checkMoves_sound
#print axioms checkCert_sound
end TwoSlotSparsePaving64
