import Std

namespace Perimeter8
abbrev Cell := Int × Int
abbrev OccPred := Cell → Prop
abbrev Move := Cell × Cell

def Adj (p q : Cell) : Prop :=
  q = (p.1 + 1, p.2) ∨ q = (p.1 - 1, p.2) ∨
  q = (p.1, p.2 + 1) ∨ q = (p.1, p.2 - 1)
def InBlock (p q : Cell) : Prop :=
  q = p ∨ q = (p.1+1,p.2) ∨ q = (p.1,p.2+1) ∨ q = (p.1+1,p.2+1)
def Fill (S : OccPred) (p : Cell) : Prop :=
  S p ∧ S (p.1+1,p.2) ∧ S (p.1,p.2+1) ∧ S (p.1+1,p.2+1)
def Add (S : OccPred) (x y : Cell) : OccPred := fun p => S p ∨ p = x ∨ p = y
def New (S : OccPred) (x y : Cell) (p : Cell) : Prop := Fill (Add S x y) p ∧ ¬ Fill S p
def HasNew (S : OccPred) (x y : Cell) : Prop := ∃ p, New S x y p
def Align (P C : OccPred) : Prop :=
  ∀ p, C p → (¬ ∃ q, P q) ∨ ∃ q, P q ∧ p.1 ≠ q.1 ∧ p.2 ≠ q.2
def Basic (S : OccPred) (h : Cell) (oldHor : Prop) (P : OccPred) (x y : Cell) : Prop :=
  Adj h x ∧ Adj x y ∧ ¬ S x ∧ ¬ S y ∧ Align P (New S x y) ∧
  (¬ HasNew S x y → ((x.1 = y.1) ↔ ¬oldHor))
def Legal (S : OccPred) (h : Cell) (oldHor : Prop) (P : OccPred) (x y : Cell) : Prop :=
  Basic S h oldHor P x y ∧
  ((∃ a b, Basic S h oldHor P a b ∧ HasNew S a b) → HasNew S x y)

def Occ (S : List Cell) : OccPred := fun p => p ∈ S
def nbr (p : Cell) : List Cell := [(p.1+1,p.2),(p.1-1,p.2),(p.1,p.2+1),(p.1,p.2-1)]
def incident (x : Cell) : List Cell := [x,(x.1-1,x.2),(x.1,x.2-1),(x.1-1,x.2-1)]
def fillB (S : List Cell) (p : Cell) : Bool :=
  S.contains p && S.contains (p.1+1,p.2) && S.contains (p.1,p.2+1) && S.contains (p.1+1,p.2+1)
def blocks (S : List Cell) (x y : Cell) : List Cell :=
  (incident x ++ incident y).filter (fun p => fillB (x::y::S) p && !fillB S p)

theorem new_incident {S : OccPred} {x y p : Cell} (hn : New S x y p) :
    InBlock p x ∨ InBlock p y := by
  apply Classical.byContradiction
  intro h
  simp only [not_or, InBlock, not_or] at h
  rcases h with ⟨⟨hx0,hx1,hx2,hx3⟩,⟨hy0,hy1,hy2,hy3⟩⟩
  apply hn.2
  rcases hn.1 with ⟨h0,h1,h2,h3⟩
  exact ⟨h0.resolve_right (fun k => k.elim (fun e => hx0 e.symm) (fun e => hy0 e.symm)),
    h1.resolve_right (fun k => k.elim (fun e => hx1 e.symm) (fun e => hy1 e.symm)),
    h2.resolve_right (fun k => k.elim (fun e => hx2 e.symm) (fun e => hy2 e.symm)),
    h3.resolve_right (fun k => k.elim (fun e => hx3 e.symm) (fun e => hy3 e.symm))⟩

theorem nbr_spec (p q : Cell) : q ∈ nbr p ↔ Adj p q := by simp [nbr,Adj]
theorem incident_spec (x p : Cell) : p ∈ incident x ↔ InBlock p x := by
  rcases x with ⟨a,b⟩; rcases p with ⟨c,d⟩
  simp [incident, InBlock]
  omega
theorem fill_spec (S : List Cell) (p : Cell) : fillB S p = true ↔ Fill (Occ S) p := by
  simp [fillB, Fill, Occ, and_assoc]
theorem add_spec (S : List Cell) (x y p : Cell) : Occ (x::y::S) p ↔ Add (Occ S) x y p := by
  simp [Occ, Add, or_assoc, or_comm]
theorem blocks_spec (S : List Cell) (x y p : Cell) : p ∈ blocks S x y ↔ New (Occ S) x y p := by
  have he : Fill (Occ (x::y::S)) p ↔ Fill (Add (Occ S) x y) p := by simp only [Fill,add_spec]
  have hn : (!fillB S p) = true ↔ ¬Fill (Occ S) p := by
    rw [Bool.not_eq_true', Bool.eq_false_iff]
    exact not_congr (fill_spec S p)
  simp only [blocks,List.mem_filter,List.mem_append,incident_spec,Bool.and_eq_true,fill_spec,he,hn]
  exact ⟨fun h => ⟨h.2.1,h.2.2⟩,fun h => ⟨new_incident h,h.1,h.2⟩⟩

def allMoves (h : Cell) : List Move := (nbr h).flatMap (fun x => (nbr x).map (fun y => (x,y)))
def alignsB (P C : List Cell) : Bool :=
  P.isEmpty || C.all (fun p => P.any (fun q => p.1 != q.1 && p.2 != q.2))
theorem empty_spec {α : Type} (L : List α) : L.isEmpty = true ↔ ¬ ∃ x, x ∈ L := by cases L <;> simp
theorem align_spec (P C : List Cell) : alignsB P C = true ↔ Align (Occ P) (Occ C) := by
  have hdiff (p q : Cell) : (p.1 != q.1 && p.2 != q.2) = true ↔ p.1 ≠ q.1 ∧ p.2 ≠ q.2 := by simp
  simp only [alignsB,Bool.or_eq_true,empty_spec,List.all_eq_true,List.any_eq_true,hdiff,Align,Occ]
  constructor
  · intro h p hp
    rcases h with h|h
    · exact Or.inl h
    · exact Or.inr (h p hp)
  · intro h
    by_cases he : ∃ q, q ∈ P
    · exact Or.inr (fun p hp => (h p hp).resolve_left (fun hn => hn he))
    · exact Or.inl he

theorem allMoves_spec (h x y : Cell) : (x,y) ∈ allMoves h ↔ Adj h x ∧ Adj x y := by
  simp [allMoves, List.mem_flatMap, List.mem_map, nbr_spec]

-- Compute each memory only once. The empty/full completion test precedes the box filter.
structure Candidate where
  m : Move
  P : List Cell
  deriving DecidableEq, Repr

def candidate (S : List Cell) (m : Move) : Candidate := ⟨m, blocks S m.1 m.2⟩
def basicB (S : List Cell) (oldHor : Bool) (P : List Cell) (c : Candidate) : Bool :=
  !S.contains c.m.1 && !S.contains c.m.2 && alignsB P c.P &&
    (!c.P.isEmpty || ((c.m.1.1 == c.m.2.1) != oldHor))
def basics (S : List Cell) (h : Cell) (oldHor : Bool) (P : List Cell) : List Candidate :=
  ((allMoves h).map (candidate S)).filter (basicB S oldHor P)
def legalMoves (S : List Cell) (h : Cell) (oldHor : Bool) (P : List Cell) : List Candidate :=
  let L := basics S h oldHor P
  if L.any (fun c => !c.P.isEmpty) then L.filter (fun c => !c.P.isEmpty) else L

theorem not_empty_spec {α : Type} (L : List α) : (!L.isEmpty) = true ↔ ∃ x, x ∈ L := by cases L <;> simp
theorem complete_spec (S : List Cell) (x y : Cell) : (!(blocks S x y).isEmpty) = true ↔ HasNew (Occ S) x y := by
  simp only [not_empty_spec, blocks_spec, HasNew]
theorem basic_spec (S P : List Cell) (h x y : Cell) (oldHor : Bool) :
    candidate S (x,y) ∈ basics S h oldHor P ↔ Basic (Occ S) h (oldHor=true) (Occ P) x y := by
  have ho : (((x.1 == y.1) != oldHor)) = true ↔ ((x.1 = y.1) ↔ ¬ oldHor = true) := by cases oldHor <;> simp
  have hf (p : Cell) : (!S.contains p) = true ↔ ¬ Occ S p := by
    rw [Bool.not_eq_true',Bool.eq_false_iff]
    exact not_congr List.contains_iff_mem
  have hal : alignsB P (blocks S x y) = true ↔ Align (Occ P) (New (Occ S) x y) := by
    rw [align_spec]; simp only [Align,Occ,blocks_spec]
  have hm : candidate S (x,y) ∈ List.map (candidate S) (allMoves h) ↔ (x,y) ∈ allMoves h := by
    simp only [List.mem_map]
    constructor
    · rintro ⟨m,hm,he⟩; have ee := congrArg Candidate.m he; change m = (x,y) at ee; rwa [ee] at hm
    · intro hm; exact ⟨(x,y),hm,rfl⟩
  rw [basics,List.mem_filter,hm,allMoves_spec]
  simp only [basicB,candidate,hf,hal,Bool.and_eq_true,Bool.or_eq_true,complete_spec,ho,Basic]
  classical
  grind

theorem basic_mem_canonical {S P : List Cell} {h : Cell} {o : Bool} {c : Candidate}
    (hc : c ∈ basics S h o P) : c = candidate S c.m := by
  simp only [basics,List.mem_filter,List.mem_map] at hc
  obtain ⟨⟨m,_,rfl⟩,_⟩ := hc
  rfl

theorem legal_spec (S P : List Cell) (h x y : Cell) (oldHor : Bool) :
    candidate S (x,y) ∈ legalMoves S h oldHor P ↔ Legal (Occ S) h (oldHor=true) (Occ P) x y := by
  have ha : ((basics S h oldHor P).any (fun c => !c.P.isEmpty)) = true ↔
    ∃ a b, Basic (Occ S) h (oldHor=true) (Occ P) a b ∧ HasNew (Occ S) a b := by
    rw [List.any_eq_true]
    constructor
    · rintro ⟨c,hm,hc⟩
      have he := basic_mem_canonical hm
      rcases hh : c.m with ⟨a,b⟩
      rw [hh] at he
      rw [he] at hm hc
      exact ⟨a,b,(basic_spec S P h a b oldHor).1 hm,(complete_spec S a b).1 hc⟩
    · rintro ⟨a,b,hm,hc⟩
      exact ⟨candidate S (a,b),(basic_spec S P h a b oldHor).2 hm,(complete_spec S a b).2 hc⟩
  unfold legalMoves Legal
  by_cases hh : ((basics S h oldHor P).any (fun c => !c.P.isEmpty)) = true
  · rw [ite_eq_left hh,List.mem_filter,basic_spec]
    change (_ ∧ (!(blocks S x y).isEmpty) = true) ↔ _
    rw [complete_spec]
    have he := ha.1 hh
    grind
  · rw [ite_eq_right hh,basic_spec]
    have he : ¬ ∃ a b, Basic (Occ S) h (oldHor=true) (Occ P) a b ∧ HasNew (Occ S) a b := fun he => hh (ha.2 he)
    grind

-- Rectangle and exact local expression of the necessary cyclic-interval property.
def inside (H W : Nat) (p : Cell) : Bool := decide (0 ≤ p.1 ∧ p.1 < (H:Int) ∧ 0 ≤ p.2 ∧ p.2 < (W:Int))
def boundary (H W : Nat) (p : Cell) : Bool := inside H W p &&
  (p.1 == 0 || p.1 == (H:Int)-1 || p.2 == 0 || p.2 == (W:Int)-1)
def cells (H W : Nat) : List Cell := (List.range H).flatMap (fun (r : Nat) => (List.range W).map (fun (c : Nat) => ((r:Int),(c:Int))))
def perimeter (H W : Nat) : List Cell := (cells H W).filter (boundary H W)
def extendOK (H W : Nat) (S : List Cell) (p : Cell) : Bool :=
  !boundary H W p || !(S.any (boundary H W)) ||
    (nbr p).any (fun q => boundary H W q && S.contains q)
def goalB (H W : Nat) (S : List Cell) : Bool := (perimeter H W).all S.contains

structure State where
  S : List Cell
  h : Cell
  hor : Bool
  P : List Cell
  deriving Repr

def nextState (s : State) (c : Candidate) : State :=
  ⟨c.m.1::c.m.2::s.S,c.m.2,c.m.1.1 == c.m.2.1,c.P⟩
def allowed (H W : Nat) (S : List Cell) (m : Move) : Bool :=
  inside H W m.1 && inside H W m.2 && extendOK H W S m.1 && extendOK H W (m.1::S) m.2
def next (H W : Nat) (s : State) : List State :=
  ((legalMoves s.S s.h s.hor s.P).filter (fun c => allowed H W s.S c.m)).map (nextState s)
def initial (m : Move) : State := ⟨[m.1,m.2],m.2,m.1.1 == m.2.1,[]⟩
def starts (H W : Nat) : List State :=
  ((cells H W).flatMap (fun x => ((nbr x).filter (inside H W)).map (fun y => (x,y)))).map initial

def reach (H W : Nat) : Nat → State → Bool
  | 0, s => goalB H W s.S
  | n+1, s => goalB H W s.S || (next H W s).any (reach H W n)
def search (H W : Nat) : Bool := (starts H W).any (reach H W (H*W))

theorem inside_spec (H W : Nat) (p : Cell) : inside H W p = true ↔ p ∈ cells H W := by
  rcases p with ⟨r,c⟩
  simp only [inside,decide_eq_true_eq,cells,List.mem_flatMap,List.mem_range,List.mem_map,Prod.mk.injEq]
  constructor
  · intro h
    refine ⟨r.toNat,by omega,c.toNat,by omega,by omega,by omega⟩
  · rintro ⟨a,ha,b,hb,hr,hc⟩
    omega

theorem goal_spec (H W : Nat) (S : List Cell) : goalB H W S = true ↔ ∀ p, boundary H W p = true → Occ S p := by
  simp only [goalB,perimeter,List.all_eq_true,List.mem_filter,List.contains_iff_mem,Occ]
  constructor
  · intro h p hp; exact h p ⟨(inside_spec H W p).1 (Bool.and_eq_true_iff.mp hp).1,hp⟩
  · intro h p hp; exact h p hp.2

theorem initial_mem {H W : Nat} {x y : Cell} (hx : inside H W x = true) (hy : inside H W y = true) (ha : Adj x y) :
    initial (x,y) ∈ starts H W := by
  apply List.mem_map.mpr
  refine ⟨(x,y),?_,rfl⟩
  apply List.mem_flatMap.mpr
  refine ⟨x,(inside_spec H W x).1 hx,?_⟩
  apply List.mem_map.mpr
  exact ⟨y,List.mem_filter.mpr ⟨(nbr_spec x y).2 ha,hy⟩,rfl⟩

theorem next_mem {H W : Nat} {s : State} {x y : Cell}
    (hl : Legal (Occ s.S) s.h (s.hor=true) (Occ s.P) x y)
    (hb : allowed H W s.S (x,y) = true) :
    nextState s (candidate s.S (x,y)) ∈ next H W s := by
  exact List.mem_map.mpr ⟨_,List.mem_filter.mpr ⟨(legal_spec s.S s.P s.h x y s.hor).2 hl,hb⟩,rfl⟩

-- Every legal continuation within the box and satisfying the necessary boundary prefix
-- condition is included. This relation uses the *semantic* unbounded-lattice move rule.
inductive Completes (H W : Nat) : Nat → State → Prop
  | done {n s} : (∀ p, boundary H W p = true → Occ s.S p) → Completes H W n s
  | step {n s x y} : Legal (Occ s.S) s.h (s.hor=true) (Occ s.P) x y →
      allowed H W s.S (x,y) = true →
      Completes H W n (nextState s (candidate s.S (x,y))) → Completes H W (n+1) s

theorem complete_reaches {H W n : Nat} {s : State} (h : Completes H W n s) : reach H W n s = true := by
  induction h with
  | @done n s h =>
    cases n <;> simp [reach,(goal_spec H W _).2 h]
  | @step n s x y hl hb hc ih =>
    simp only [reach,Bool.or_eq_true]
    exact Or.inr (List.any_eq_true.mpr ⟨_,next_mem hl hb,ih⟩)

theorem no_completion {H W : Nat} (h : search H W = false) {x y : Cell}
    (hx : inside H W x = true) (hy : inside H W y = true) (ha : Adj x y) :
    ¬ Completes H W (H*W) (initial (x,y)) := by
  intro hc
  have hs : search H W = true := List.any_eq_true.mpr ⟨_,initial_mem hx hy ha,complete_reaches hc⟩
  rw [h] at hs
  contradiction


-- A second, faster checker with explicit bitset refinement of the semantic search.
-- Fixed stride 16 covers all six remaining boards (including 5 x 13).
def code (p : Cell) : Nat := p.1.toNat * 16 + p.2.toNat
def bit (H W : Nat) (p : Cell) : Nat := if inside H W p then 2 ^ code p else 0
def mask (H W : Nat) : List Cell → Nat
  | [] => 0
  | p::ps => bit H W p ||| mask H W ps

def contained (M N : Nat) : Bool := (M &&& N) == N
def meets (M N : Nat) : Bool := (M &&& N) != 0

theorem code_inj {H W : Nat} {p q : Cell} (hw : W ≤ 16)
    (hp : inside H W p = true) (hq : inside H W q = true) (he : code p = code q) : p = q := by
  rcases p with ⟨r,c⟩; rcases q with ⟨u,v⟩
  simp only [inside,decide_eq_true_eq] at hp hq
  simp only [code] at he
  have hr : r = u := by omega
  have hc : c = v := by omega
  simp [hr,hc]

theorem mask_bits (H W : Nat) (S : List Cell) (i : Nat) :
    (mask H W S).testBit i = true ↔ ∃ p, p ∈ S ∧ inside H W p = true ∧ code p = i := by
  induction S with
  | nil => simp [mask]
  | cons p ps ih =>
    simp only [mask,Nat.testBit_or,Bool.or_eq_true,ih,List.mem_cons]
    by_cases hp : inside H W p = true
    · simp [bit,hp,Nat.testBit_two_pow]
    · have hp' : inside H W p = false := Bool.eq_false_iff.mpr hp
      simp [bit,hp']

theorem contains_mask (M N : Nat) : contained M N = true ↔
    ∀ i, N.testBit i = true → M.testBit i = true := by
  simp only [contained,beq_iff_eq]
  constructor
  · intro h i hi
    have ht := congrArg (fun n : Nat => n.testBit i) h
    rw [Nat.testBit_and,hi,Bool.and_true] at ht
    exact ht
  · intro h
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and]
    cases hi : N.testBit i with
    | false => simp
    | true => simp [h i hi]

theorem meets_mask (M N : Nat) : meets M N = true ↔
    ∃ i, M.testBit i = true ∧ N.testBit i = true := by
  simp only [meets,bne_iff_ne]
  constructor
  · intro h
    obtain ⟨i,hi⟩ := Nat.exists_testBit_of_ne_zero h
    rw [Nat.testBit_and,Bool.and_eq_true] at hi
    exact ⟨i,hi⟩
  · rintro ⟨i,hm,hn⟩ h
    have ht := congrArg (fun n : Nat => n.testBit i) h
    simp [Nat.testBit_and,hm,hn] at ht

theorem mask_subset {H W : Nat} {S T : List Cell} (hw : W ≤ 16)
    (ht : ∀ p ∈ T, inside H W p = true) :
    contained (mask H W S) (mask H W T) = true ↔ T ⊆ S := by
  rw [contains_mask]
  constructor
  · intro h p hp
    have hi := (mask_bits H W T (code p)).2 ⟨p,hp,ht p hp,rfl⟩
    obtain ⟨q,hq,hi',he⟩ := (mask_bits H W S (code p)).1 (h _ hi)
    have hpq := code_inj hw hi' (ht p hp) he
    exact hpq ▸ hq
  · intro h i hi
    obtain ⟨p,hp,hin,he⟩ := (mask_bits H W T i).1 hi
    exact (mask_bits H W S i).2 ⟨p,h hp,hin,he⟩

theorem mask_inter {H W : Nat} {S T : List Cell} (hw : W ≤ 16)
    (ht : ∀ p ∈ T, inside H W p = true) :
    meets (mask H W S) (mask H W T) = true ↔ ∃ p, p ∈ S ∧ p ∈ T := by
  rw [meets_mask]
  constructor
  · rintro ⟨i,hs,hh⟩
    obtain ⟨p,hp,hpi,he⟩ := (mask_bits H W S i).1 hs
    obtain ⟨q,hq,hqi,he'⟩ := (mask_bits H W T i).1 hh
    have hpq := code_inj hw hpi hqi (he.trans he'.symm)
    exact ⟨q,hpq ▸ hp,hq⟩
  · rintro ⟨p,hp,hq⟩
    exact ⟨code p,(mask_bits H W S _).2 ⟨p,hp,ht p hq,rfl⟩,(mask_bits H W T _).2 ⟨p,hq,ht p hq,rfl⟩⟩

theorem mask_single (H W : Nat) (p : Cell) : mask H W [p] = bit H W p := by simp [mask]

theorem mask_occ {H W : Nat} {S : List Cell} (hw : W ≤ 16)
    (hs : ∀ p ∈ S, inside H W p = true) (p : Cell) :
    meets (mask H W S) (bit H W p) = true ↔ p ∈ S := by
  by_cases hp : inside H W p = true
  · rw [← mask_single, mask_inter hw (by simpa using hp : ∀ q ∈ [p], inside H W q = true)]
    simp
  · have hh : p ∉ S := fun h => hp (hs p h)
    simp [bit,Bool.eq_false_iff.mpr hp,meets,hh]

-- Needed old cells of an anchor (all four cells other than the two fresh cells).
def square (p : Cell) : List Cell := [p,(p.1+1,p.2),(p.1,p.2+1),(p.1+1,p.2+1)]
def needed (m : Move) (p : Cell) : List Cell := (square p).filter (fun q => q != m.1 && q != m.2)
structure Need where
  a : Cell
  ok : Bool
  bits : Nat
  deriving Repr,DecidableEq

def mkNeed (H W : Nat) (m : Move) (p : Cell) : Need :=
  let L := needed m p
  ⟨p,L.all (inside H W),mask H W L⟩
def needs (H W : Nat) (m : Move) : List Need :=
  (incident m.1 ++ incident m.2).map (mkNeed H W m)
def fullFast (M : Nat) (n : Need) : Bool := n.ok && contained M n.bits
def fastBlocks (H W : Nat) (M : Nat) (m : Move) : List Cell :=
  ((needs H W m).filter (fullFast M)).map Need.a

theorem square_mem (p q : Cell) : q ∈ square p ↔ InBlock p q := by simp [square,InBlock]

theorem fill_square (S : OccPred) (p : Cell) : Fill S p ↔ ∀ q ∈ square p, S q := by
  simp [Fill,square]

theorem old_needed {H W : Nat} {S : List Cell} (hw : W ≤ 16)
    (hs : ∀ p ∈ S, inside H W p = true) (m : Move) (p : Cell) :
    fullFast (mask H W S) (mkNeed H W m p) = true ↔ Fill (Add (Occ S) m.1 m.2) p := by
  simp only [fullFast,mkNeed,Bool.and_eq_true,List.all_eq_true]
  constructor
  · rintro ⟨hi,hsub⟩
    have h := (mask_subset hw hi).1 hsub
    rw [fill_square]
    intro q hq
    by_cases he : q = m.1
    · exact Or.inr (Or.inl he)
    by_cases hf : q = m.2
    · exact Or.inr (Or.inr hf)
    · exact Or.inl (h (List.mem_filter.mpr ⟨hq,by simp [he,hf]⟩))
  · intro h
    rw [fill_square] at h
    have ht : needed m p ⊆ S := by
      intro q hq
      have hm := List.mem_filter.mp hq
      have hne := Bool.and_eq_true_iff.mp hm.2
      exact (h q hm.1).resolve_right (fun k => k.elim (fun e => by simp [e] at hne) (fun e => by simp [e] at hne))
    have hi : ∀ q ∈ needed m p, inside H W q = true := fun q hq => hs q (ht hq)
    exact ⟨hi,(mask_subset hw hi).2 ht⟩

theorem fast_blocks_eq {H W : Nat} {S : List Cell} (hw : W ≤ 16)
    (hs : ∀ p ∈ S, inside H W p = true) (m : Move)
    (hx : m.1 ∉ S) (hy : m.2 ∉ S) :
    fastBlocks H W (mask H W S) m = blocks S m.1 m.2 := by
  rw [fastBlocks,needs,List.filter_map]
  simp only [List.map_map,Function.comp_def,mkNeed]
  simp only [List.map_id_fun',blocks]
  apply List.filter_congr
  intro p hp
  apply Bool.eq_iff_iff.mpr
  rw [show (fullFast (mask H W S) {a:=p,ok:=(needed m p).all (inside H W),bits:=mask H W (needed m p)}) = true ↔ _ from old_needed hw hs m p]
  simp only [Bool.and_eq_true,fill_spec,Bool.not_eq_true',Bool.eq_false_iff]
  have he : Fill (Occ (m.1::m.2::S)) p ↔ Fill (Add (Occ S) m.1 m.2) p := by simp only [Fill,add_spec]
  rw [he]
  have hn : ¬ Fill (Occ S) p := by
    intro h
    rw [fill_square] at h
    rcases List.mem_append.mp hp with hi|hi
    · exact hx (h m.1 ((square_mem p m.1).2 ((incident_spec m.1 p).1 hi)))
    · exact hy (h m.2 ((square_mem p m.2).2 ((incident_spec m.2 p).1 hi)))
  exact ⟨fun h => ⟨h,fun hh => hn ((fill_spec S p).1 hh)⟩,fun h => h.1⟩


def boundaryNeighbors (H W : Nat) (p : Cell) : List Cell := (nbr p).filter (boundary H W)
def extendFast (B M : Nat) (b : Bool) (adj : Nat) : Bool := !b || !meets M B || meets M adj

theorem perimeter_inside {H W : Nat} {p : Cell} (hp : p ∈ perimeter H W) : inside H W p = true :=
  (Bool.and_eq_true_iff.mp (List.mem_filter.mp hp).2).1

theorem boundary_mem {H W : Nat} {p : Cell} : p ∈ perimeter H W ↔ boundary H W p = true := by
  constructor
  · intro hp; exact (List.mem_filter.mp hp).2
  · intro hp; exact List.mem_filter.mpr ⟨(inside_spec H W p).1 (Bool.and_eq_true_iff.mp hp).1,hp⟩

theorem extend_fast_eq {H W : Nat} {S : List Cell} (hw : W ≤ 16) (p : Cell) :
    extendFast (mask H W (perimeter H W)) (mask H W S) (boundary H W p)
      (mask H W (boundaryNeighbors H W p)) = extendOK H W S p := by
  have hB := mask_inter (S:=S) hw (fun _ hp => perimeter_inside hp : ∀ p ∈ perimeter H W, inside H W p = true)
  have hN := mask_inter (S:=S) hw (fun _ hp => (Bool.and_eq_true_iff.mp (List.mem_filter.mp hp).2).1 :
    ∀ q ∈ boundaryNeighbors H W p, inside H W q = true)
  have eB : meets (mask H W S) (mask H W (perimeter H W)) = S.any (boundary H W) := by
    apply Bool.eq_iff_iff.mpr
    rw [hB,List.any_eq_true]
    simp only [boundary_mem]
  have eN : meets (mask H W S) (mask H W (boundaryNeighbors H W p)) =
      (nbr p).any (fun q => boundary H W q && S.contains q) := by
    apply Bool.eq_iff_iff.mpr
    rw [hN,List.any_eq_true]
    simp only [boundaryNeighbors,List.mem_filter,Bool.and_eq_true,List.contains_iff_mem]
    constructor
    · rintro ⟨q,hq,hn,hb⟩; exact ⟨q,hn,hb,hq⟩
    · rintro ⟨q,hn,hb,hq⟩; exact ⟨q,hq,hn,hb⟩
  simp [extendFast,extendOK,eB,eN]

theorem goal_fast_eq {H W : Nat} {S : List Cell} (hw : W ≤ 16) :
    contained (mask H W S) (mask H W (perimeter H W)) = goalB H W S := by
  apply Bool.eq_iff_iff.mpr
  rw [mask_subset hw (fun _ hp => perimeter_inside hp),goalB,List.all_eq_true]
  simp only [List.contains_iff_mem]
  rfl

structure Template where
  m : Move
  xb : Nat
  yb : Nat
  tests : List Need
  inBox : Bool
  xBoundary : Bool
  yBoundary : Bool
  xAdj : Nat
  yAdj : Nat
  deriving Repr,DecidableEq

def template (H W : Nat) (m : Move) : Template :=
  ⟨m,bit H W m.1,bit H W m.2,needs H W m,
    inside H W m.1 && inside H W m.2,
    boundary H W m.1,boundary H W m.2,
    mask H W (boundaryNeighbors H W m.1),mask H W (boundaryNeighbors H W m.2)⟩
def templates (H W : Nat) (h : Cell) : List Template := (allMoves h).map (template H W)

structure FastCandidate where
  t : Template
  P : List Cell
  deriving Repr,DecidableEq
structure FastState where
  M : Nat
  h : Cell
  hor : Bool
  P : List Cell
  deriving Repr

def compress (H W : Nat) (s : State) : FastState := ⟨mask H W s.S,s.h,s.hor,s.P⟩
def fastCandidate (M : Nat) (t : Template) : FastCandidate := ⟨t,((t.tests).filter (fullFast M)).map Need.a⟩
def freshFast (M : Nat) (t : Template) : Bool := !meets M t.xb && !meets M t.yb
def alignFast (hor : Bool) (P : List Cell) (c : FastCandidate) : Bool :=
  alignsB P c.P && (!c.P.isEmpty || ((c.t.m.1.1 == c.t.m.2.1) != hor))
def fastBasics (s : FastState) (ts : List Template) : List FastCandidate :=
  (((ts.filter (freshFast s.M)).map (fastCandidate s.M)).filter (alignFast s.hor s.P))
def fastLegal (s : FastState) (ts : List Template) : List FastCandidate :=
  let L := fastBasics s ts
  if L.any (fun c => !c.P.isEmpty) then L.filter (fun c => !c.P.isEmpty) else L

theorem fresh_fast_spec {H W : Nat} {S : List Cell} (hw : W ≤ 16)
    (hs : ∀ p ∈ S, inside H W p = true) (m : Move) :
    freshFast (mask H W S) (template H W m) = true ↔ m.1 ∉ S ∧ m.2 ∉ S := by
  simp only [freshFast,template,Bool.and_eq_true,Bool.not_eq_true',Bool.eq_false_iff]
  exact and_congr (not_congr (mask_occ hw hs m.1)) (not_congr (mask_occ hw hs m.2))

theorem align_fast_spec {H W : Nat} {S P : List Cell} (hw : W ≤ 16)
    (hs : ∀ p ∈ S, inside H W p = true) (m : Move) (hor : Bool)
    (hx : m.1 ∉ S) (hy : m.2 ∉ S) :
    alignFast hor P (fastCandidate (mask H W S) (template H W m)) = true ↔
    Align (Occ P) (New (Occ S) m.1 m.2) ∧
      (¬ HasNew (Occ S) m.1 m.2 → ((m.1.1 = m.2.1) ↔ ¬ hor=true)) := by
  have hc : (fastCandidate (mask H W S) (template H W m)).P = blocks S m.1 m.2 := fast_blocks_eq hw hs m hx hy
  have hal : alignsB P (blocks S m.1 m.2) = true ↔ Align (Occ P) (New (Occ S) m.1 m.2) := by
    rw [align_spec]; simp only [Align,Occ,blocks_spec]
  have ho : (((m.1.1 == m.2.1) != hor)) = true ↔ ((m.1.1 = m.2.1) ↔ ¬ hor = true) := by cases hor <;> simp
  unfold alignFast
  rw [hc]
  change (alignsB P (blocks S m.1 m.2) && (!(blocks S m.1 m.2).isEmpty || ((m.1.1 == m.2.1) != hor))) = true ↔ _
  simp only [Bool.and_eq_true,hal,Bool.or_eq_true,complete_spec,ho]
  change (_ ∧ (_ ∨ _)) ↔ _
  classical
  grind

theorem fast_basic_complete {H W : Nat} {s : State} (hw : W ≤ 16)
    (hs : ∀ p ∈ s.S, inside H W p = true) {x y : Cell}
    (hl : Basic (Occ s.S) s.h (s.hor=true) (Occ s.P) x y) :
    fastCandidate (mask H W s.S) (template H W (x,y)) ∈
      fastBasics (compress H W s) (templates H W s.h) := by
  rcases hl with ⟨ha,hb,hx,hy,hali,hori⟩
  apply List.mem_filter.mpr
  refine ⟨List.mem_map.mpr ⟨template H W (x,y),List.mem_filter.mpr ⟨?_,?_⟩,rfl⟩,?_⟩
  · exact List.mem_map.mpr ⟨(x,y),(allMoves_spec s.h x y).2 ⟨ha,hb⟩,rfl⟩
  · exact (fresh_fast_spec hw hs (x,y)).2 ⟨hx,hy⟩
  · exact (align_fast_spec hw hs (x,y) s.hor hx hy).2 ⟨hali,hori⟩

theorem fast_basic_sound {H W : Nat} {s : State} (hw : W ≤ 16)
    (hs : ∀ p ∈ s.S, inside H W p = true) {c : FastCandidate}
    (hc : c ∈ fastBasics (compress H W s) (templates H W s.h)) :
    Basic (Occ s.S) s.h (s.hor=true) (Occ s.P) c.t.m.1 c.t.m.2 ∧
      c.P = blocks s.S c.t.m.1 c.t.m.2 := by
  simp only [fastBasics,List.mem_filter,List.mem_map] at hc
  obtain ⟨⟨t,⟨ht,hfresh⟩,rfl⟩,hal⟩ := hc
  simp only [templates,List.mem_map] at ht
  obtain ⟨m,hm,rfl⟩ := ht
  have ⟨hx,hy⟩ := (fresh_fast_spec hw hs m).1 hfresh
  have ⟨ha,hb⟩ := (allMoves_spec s.h m.1 m.2).1 hm
  have ⟨hali,hori⟩ := (align_fast_spec hw hs m s.hor hx hy).1 hal
  exact ⟨⟨ha,hb,hx,hy,hali,hori⟩,fast_blocks_eq hw hs m hx hy⟩

theorem fast_legal_complete {H W : Nat} {s : State} (hw : W ≤ 16)
    (hs : ∀ p ∈ s.S, inside H W p = true) {x y : Cell}
    (hl : Legal (Occ s.S) s.h (s.hor=true) (Occ s.P) x y) :
    fastCandidate (mask H W s.S) (template H W (x,y)) ∈
      fastLegal (compress H W s) (templates H W s.h) := by
  have hb := fast_basic_complete hw hs hl.1
  unfold fastLegal
  dsimp only
  split
  · rename_i he
    obtain ⟨c,hc,hne⟩ := List.any_eq_true.mp he
    have ⟨hbc,hmem⟩ := fast_basic_sound hw hs hc
    have hn : HasNew (Occ s.S) c.t.m.1 c.t.m.2 := (complete_spec s.S c.t.m.1 c.t.m.2).1 (hmem ▸ hne)
    have hp := hl.2 ⟨_,_,hbc,hn⟩
    apply List.mem_filter.mpr
    refine ⟨hb,?_⟩
    change (!(fastBlocks H W (mask H W s.S) (x,y)).isEmpty) = true
    rw [fast_blocks_eq hw hs (x,y) hl.1.2.2.1 hl.1.2.2.2.1]
    exact (complete_spec s.S x y).2 hp
  · exact hb

def fastAllowed (B : Nat) (s : FastState) (c : FastCandidate) : Bool :=
  c.t.inBox && extendFast B s.M c.t.xBoundary c.t.xAdj &&
    extendFast B (c.t.xb ||| s.M) c.t.yBoundary c.t.yAdj

def fastNextState (s : FastState) (c : FastCandidate) : FastState :=
  ⟨c.t.xb ||| (c.t.yb ||| s.M), c.t.m.2, c.t.m.1.1 == c.t.m.2.1,c.P⟩

theorem allowed_fast_eq {H W : Nat} {s : State} (hw : W ≤ 16) (m : Move) :
    fastAllowed (mask H W (perimeter H W)) (compress H W s)
      (fastCandidate (mask H W s.S) (template H W m)) = allowed H W s.S m := by
  unfold fastAllowed allowed
  change (inside H W m.1 && inside H W m.2 &&
    extendFast (mask H W (perimeter H W)) (mask H W s.S) (boundary H W m.1) (mask H W (boundaryNeighbors H W m.1)) &&
    extendFast (mask H W (perimeter H W)) (mask H W (m.1::s.S)) (boundary H W m.2) (mask H W (boundaryNeighbors H W m.2))) = _
  rw [extend_fast_eq hw,extend_fast_eq hw]

theorem fast_state_eq {H W : Nat} {s : State} (hw : W ≤ 16)
    (hs : ∀ p ∈ s.S, inside H W p = true) (m : Move) (hx : m.1 ∉ s.S) (hy : m.2 ∉ s.S) :
    fastNextState (compress H W s) (fastCandidate (mask H W s.S) (template H W m)) =
      compress H W (nextState s (candidate s.S m)) := by
  unfold fastNextState compress nextState candidate
  change FastState.mk (mask H W (m.1::m.2::s.S)) m.2 (m.1.1 == m.2.1) (fastBlocks H W (mask H W s.S) m) = _
  rw [fast_blocks_eq hw hs m hx hy]

-- Table validity is a small separately reflected check, allowing all move templates to
-- be precomputed instead of regenerated during the expensive search.
abbrev Table := Array (List Template)
def makeTable (H W : Nat) : Table := (List.range (H*16)).toArray.map (fun i => templates H W ((i/16 : Nat),(i%16 : Nat)))
def lookup (T : Table) (p : Cell) : List Template := T[code p]?.getD []
def tableOK (H W : Nat) (T : Table) : Bool := (cells H W).all (fun h => decide (lookup T h = templates H W h))

theorem table_spec {H W : Nat} {T : Table} (ht : tableOK H W T = true) {h : Cell}
    (hi : inside H W h = true) : lookup T h = templates H W h := by
  exact of_decide_eq_true (List.all_eq_true.mp ht h ((inside_spec H W h).1 hi))

def nextFast (B : Nat) (T : Table) (s : FastState) : List FastState :=
  ((fastLegal s (lookup T s.h)).filter (fastAllowed B s)).map (fastNextState s)
def reachFast (B : Nat) (T : Table) : Nat → FastState → Bool
  | 0, s => contained s.M B
  | n+1, s => contained s.M B || (nextFast B T s).any (reachFast B T n)
def searchFastWith (H W : Nat) (T : Table) : Bool :=
  (starts H W).any (fun s => reachFast (mask H W (perimeter H W)) T (H*W) (compress H W s))
def searchFast (H W : Nat) : Bool := searchFastWith H W (makeTable H W)

theorem next_fast_mem {H W : Nat} {T : Table} {s : State} (hw : W ≤ 16) (ht : tableOK H W T = true)
    (hs : ∀ p ∈ s.S, inside H W p = true) (hh : inside H W s.h = true) {x y : Cell}
    (hl : Legal (Occ s.S) s.h (s.hor=true) (Occ s.P) x y)
    (ha : allowed H W s.S (x,y) = true) :
    compress H W (nextState s (candidate s.S (x,y))) ∈
      nextFast (mask H W (perimeter H W)) T (compress H W s) := by
  rw [← fast_state_eq hw hs (x,y) hl.1.2.2.1 hl.1.2.2.2.1]
  apply List.mem_map.mpr
  refine ⟨_,List.mem_filter.mpr ⟨?_,?_⟩,rfl⟩
  · change _ ∈ fastLegal _ (lookup T s.h)
    rw [table_spec ht hh]
    exact fast_legal_complete hw hs hl
  · rw [allowed_fast_eq hw (x,y)]
    exact ha

theorem complete_fast {H W n : Nat} {T : Table} {s : State} (hw : W ≤ 16) (ht : tableOK H W T = true)
    (hs : ∀ p ∈ s.S, inside H W p = true) (hh : inside H W s.h = true)
    (h : Completes H W n s) : reachFast (mask H W (perimeter H W)) T n (compress H W s) = true := by
  induction h with
  | @done n s h =>
    have hb : contained (mask H W s.S) (mask H W (perimeter H W)) = true :=
      (goal_fast_eq hw).trans ((goal_spec H W s.S).2 h)
    cases n <;> simp [reachFast,compress,hb]
  | @step n s x y hl ha hc ih =>
    have hxy := Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp ha).1).1
    have hnew : ∀ p ∈ (nextState s (candidate s.S (x,y))).S, inside H W p = true := by
      intro p hp
      change p ∈ x::y::s.S at hp
      simp only [List.mem_cons] at hp
      rcases hp with rfl|rfl|hp
      · exact hxy.1
      · exact hxy.2
      · exact hs p hp
    simp only [reachFast,Bool.or_eq_true]
    exact Or.inr (List.any_eq_true.mpr ⟨_,next_fast_mem hw ht hs hh hl ha,ih hnew hxy.2⟩)

theorem no_completion_fast {H W : Nat} (hw : W ≤ 16) (ht : tableOK H W (makeTable H W) = true)
    (h : searchFast H W = false) {x y : Cell}
    (hx : inside H W x = true) (hy : inside H W y = true) (ha : Adj x y) :
    ¬ Completes H W (H*W) (initial (x,y)) := by
  intro hc
  have hs : ∀ p ∈ (initial (x,y)).S, inside H W p = true := by
    intro p hp
    change p ∈ [x,y] at hp
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hp
    rcases hp with rfl|rfl <;> assumption
  have hr := complete_fast hw ht hs hy hc
  have hh : searchFast H W = true := List.any_eq_true.mpr ⟨_,initial_mem hx hy ha,hr⟩
  rw [h] at hh
  contradiction


-- Semantic finite path formulation, without a prescribed number of turns.
def InRect (H W : Nat) (p : Cell) : Prop := 0 ≤ p.1 ∧ p.1 < (H:Int) ∧ 0 ≤ p.2 ∧ p.2 < (W:Int)
def OnBoundary (H W : Nat) (p : Cell) : Prop := InRect H W p ∧
  (p.1 = 0 ∨ p.1 = (H:Int)-1 ∨ p.2 = 0 ∨ p.2 = (W:Int)-1)
def Extends (H W : Nat) (S : List Cell) (p : Cell) : Prop :=
  ¬ OnBoundary H W p ∨ (∀ q ∈ S, ¬ OnBoundary H W q) ∨ ∃ q ∈ S, OnBoundary H W q ∧ Adj p q

theorem inrect_spec (H W : Nat) (p : Cell) : inside H W p = true ↔ InRect H W p := by simp [inside,InRect]
theorem onboundary_spec (H W : Nat) (p : Cell) : boundary H W p = true ↔ OnBoundary H W p := by
  simp [boundary,OnBoundary,inrect_spec,or_assoc]

theorem extends_spec (H W : Nat) (S : List Cell) (p : Cell) : extendOK H W S p = true ↔ Extends H W S p := by
  simp only [extendOK,Bool.or_eq_true,Bool.not_eq_true',Bool.eq_false_iff,ne_eq,onboundary_spec,
    List.any_eq_true,List.contains_iff_mem,Bool.and_eq_true,nbr_spec,Extends]
  classical
  grind

theorem allowed_spec (H W : Nat) (S : List Cell) (x y : Cell) : allowed H W S (x,y) = true ↔
    InRect H W x ∧ InRect H W y ∧ Extends H W S x ∧ Extends H W (x::S) y := by
  simp only [allowed,Bool.and_eq_true,inrect_spec,extends_spec]
  grind

inductive CanFinish (H W : Nat) : State → Prop
  | done {s} : (∀ p, OnBoundary H W p → Occ s.S p) → CanFinish H W s
  | step {s x y} : Legal (Occ s.S) s.h (s.hor=true) (Occ s.P) x y →
      InRect H W x → InRect H W y → Extends H W s.S x → Extends H W (x::s.S) y →
      CanFinish H W (nextState s (candidate s.S (x,y))) → CanFinish H W s

theorem adjacent_distinct {x y : Cell} (ha : Adj x y) : x ≠ y := by
  rcases x with ⟨r,c⟩; rcases y with ⟨u,v⟩
  simp [Adj] at ha
  intro h; simp at h; omega

theorem cells_length (H W : Nat) : (cells H W).length = H*W := by
  simp [cells,List.length_flatMap,List.map_const']

theorem completion_fuel_mono {H W n : Nat} {s : State} (h : Completes H W n s) :
    ∀ m, n ≤ m → Completes H W m s := by
  induction h with
  | done hd => intro m _; exact Completes.done hd
  | @step n s x y hl ha hc ih =>
    intro m hm
    cases m with
    | zero => omega
    | succ m => exact Completes.step hl ha (ih m (by omega))

theorem finish_bounded {H W : Nat} {s : State} (hc : CanFinish H W s)
    (hs : ∀ p ∈ s.S, inside H W p = true) (hn : s.S.Nodup) :
    ∃ n, Completes H W n s ∧ s.S.length + 2*n ≤ H*W := by
  induction hc with
  | @done s hd =>
    have hlen : s.S.length ≤ H*W := by
      rw [← cells_length H W]
      exact hn.length_le_of_subset (fun p hp => (inside_spec H W p).1 (hs p hp))
    refine ⟨0,Completes.done (fun p hp => hd p ((onboundary_spec H W p).1 hp)),?_⟩
    omega
  | @step s x y hl hx hy hex hey hc ih =>
    have hi : ∀ p ∈ (nextState s (candidate s.S (x,y))).S, inside H W p = true := by
      intro p hp
      change p ∈ x::y::s.S at hp
      simp only [List.mem_cons] at hp
      rcases hp with rfl|rfl|hp
      · exact (inrect_spec H W _).2 hx
      · exact (inrect_spec H W _).2 hy
      · exact hs p hp
    have hnd : (nextState s (candidate s.S (x,y))).S.Nodup := by
      change (x::y::s.S).Nodup
      simp only [List.nodup_cons,List.mem_cons,not_or]
      exact ⟨⟨adjacent_distinct hl.1.2.1,hl.1.2.2.1⟩,hl.1.2.2.2.1,hn⟩
    obtain ⟨n,hcomp,hsize⟩ := ih hi hnd
    refine ⟨n+1,Completes.step hl ((allowed_spec H W s.S x y).2 ⟨hx,hy,hex,hey⟩) hcomp,?_⟩
    change s.S.length + 1 + 1 + 2*n ≤ H*W at hsize
    omega

theorem no_finish_fast {H W : Nat} (hw : W ≤ 16) (ht : tableOK H W (makeTable H W) = true)
    (h : searchFast H W = false) {x y : Cell} (hx : InRect H W x) (hy : InRect H W y) (ha : Adj x y) :
    ¬ CanFinish H W (initial (x,y)) := by
  intro hc
  have hix := (inrect_spec H W _).2 hx
  have hiy := (inrect_spec H W _).2 hy
  have hs : ∀ p ∈ (initial (x,y)).S, inside H W p = true := by
    intro p hp
    change p ∈ [x,y] at hp
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hp
    rcases hp with rfl|rfl <;> assumption
  have hn : (initial (x,y)).S.Nodup := by
    change [x,y].Nodup
    simp [adjacent_distinct ha]
  obtain ⟨n,hcomp,hsize⟩ := finish_bounded hc hs hn
  exact no_completion_fast hw ht h hix hiy ha (completion_fuel_mono hcomp _ (by omega))

#print axioms legal_spec
#print axioms fast_blocks_eq
#print axioms fast_basic_sound
#print axioms fast_legal_complete
#print axioms complete_fast
#print axioms finish_bounded
#print axioms no_finish_fast

theorem makeTable_lookup {H W : Nat} {h : Cell} (hw : W ≤ 16) (hi : inside H W h = true) :
    lookup (makeTable H W) h = templates H W h := by
  rcases h with ⟨r,c⟩
  simp only [inside,decide_eq_true_eq] at hi
  have hidx : code (r,c) < H*16 := by simp [code]; omega
  have hsize : code (r,c) < ((List.range (H*16)).toArray).size := by simpa using hidx
  have hc : c.toNat < 16 := by omega
  have hdiv : code (r,c) / 16 = r.toNat := by
    change (r.toNat * 16 + c.toNat) / 16 = _
    rw [Nat.add_comm,Nat.mul_comm r.toNat 16,Nat.add_mul_div_left _ _ (by decide : 0<16),Nat.div_eq_of_lt hc]
    omega
  have hmod : code (r,c) % 16 = c.toNat := by
    change (r.toNat * 16 + c.toNat) % 16 = _
    rw [Nat.add_comm,Nat.mul_comm r.toNat 16,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hc]
  unfold lookup makeTable
  rw [Array.getElem?_map,Array.getElem?_eq_getElem hsize,List.getElem_toArray,List.getElem_range]
  change templates H W ((↑(code (r,c)/16):Int),(↑(code (r,c)%16):Int)) = templates H W (r,c)
  rw [hdiv,hmod,Int.toNat_of_nonneg hi.1,Int.toNat_of_nonneg hi.2.2.1]

theorem makeTable_correct {H W : Nat} (hw : W ≤ 16) : tableOK H W (makeTable H W) = true := by
  apply List.all_eq_true.mpr
  intro h hh
  exact decide_eq_true (makeTable_lookup hw ((inside_spec H W h).2 hh))

def checkAt (H W : Nat) (x : Cell) : Bool :=
  ((nbr x).filter (inside H W)).any (fun y => reachFast (mask H W (perimeter H W))
    (makeTable H W) (H*W) (compress H W (initial (x,y))))
theorem search_at_eq (H W : Nat) : searchFast H W = (cells H W).any (checkAt H W) := by
  simp only [searchFast,searchFastWith,starts,List.any_map,List.any_flatMap,Function.comp_def]
  rfl

#print axioms makeTable_correct
#print axioms search_at_eq
end Perimeter8
