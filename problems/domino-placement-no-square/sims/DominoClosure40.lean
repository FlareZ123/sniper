import DominoSquare10
import Init.Data.Nat.Power2.Bitwise

/-! Agent 40: kernel-checked finite transition certificate for the unbounded
strip proof. The remaining period-insertion argument is mathematical, not
claimed kernel-formalized. All 653 representatives and all their legal
successors are checked by ordinary kernel reduction; no native_decide. -/
namespace DominoClosure40
set_option maxRecDepth 20000
set_option maxHeartbeats 0
set_option linter.unusedSimpArgs false

/-! ## Exact integer-grid word encoding -/
open DominoSquare10

abbrev Label := Nat
def delta (d : Nat) : Cell := if d=0 then (1,0) else if d=1 then (-1,0) else if d=2 then (0,1) else (0,-1)
def add (p q : Cell) : Cell := (p.1+q.1,p.2+q.2)
def move (s : State) (l : Label) : Move :=
  let x := add s.highlight (delta (l/4))
  (x, add x (delta (l%4)))
def A : List Label := [3,12,8,2]
def B : List Label := [3,12,13,7]
def C : List Label := [6,9,8,2]
structure Node where
  a : Nat
  typ : Nat
  b : Nat
  tail : List Label
  deriving BEq, DecidableEq, Repr

def cycle (typ : Nat) : List Label := if typ=1 then B else if typ=2 then C else []
def word (n : Node) : List Label := (List.replicate n.a A).flatten ++ (List.replicate n.b (cycle n.typ)).flatten ++ n.tail

def countPrefix (cycle : List Label) : Nat → List Label → Nat × List Label
  | 0,w => (0,w)
  | fuel+1,w =>
    if w.take 4 == cycle then
      let (n,t) := countPrefix cycle fuel (w.drop 4)
      (n+1,t)
    else (0,w)

def capped (w : List Label) : Node :=
  let (a,t) := countPrefix A w.length w
  let (b,u) := countPrefix B t.length t
  if b>0 then ⟨min 4 a,1,min 4 b,u⟩
  else
    let (b,u) := countPrefix C t.length t
    if b>0 then ⟨min 4 a,2,min 4 b,u⟩ else ⟨min 4 a,0,0,t⟩

def init : State := initial ((0,0),(0,1))
def state (w : List Label) : State := w.foldl (fun s l => advance s (move s l)) init

def degree (s : State) (v : Cell) : Nat :=
  (neighbors v).countP fun w => !s.occ.contains w || w == s.highlight

def parity (v : Cell) : Int := (v.1+v.2)%2

def displacement (t : List Label) : List Cell :=
  ((t.flatMap fun l => [delta (l/4),delta (l%4)]).scanl add (0,0))

def tailBound (n : Node) : Bool := n.tail.length ≤ 8 && (displacement n.tail).all fun p =>
  p.1 ≥ -4 && (if n.typ == 1 then p.2 ≤ 6 else if n.typ == 2 then p.2 ≥ -6 else true)

def validNode (n : Node) : Bool := n.a ≤ 4 && n.b ≤ 4 && n.typ ≤ 2 && n.tail.all (· < 16) && capped (word n) == n && tailBound n

/-! ## Accelerated padded bit-set checker -/
-- A padded 64-column grid, origin at (16,32). The infinite board is simulated
-- only for representatives with every reconstructed/candidate cell in the interior.
def W : Nat := 64
def origin : Nat := 16*W+32
structure Bits where
  occ : Nat
  h : Nat
  last : List Nat
  hor : Bool
  ok : Bool
  deriving Repr

def interior (p : Nat) : Bool := p/W ≥ 3 && p/W < 61 && p%W ≥ 3 && p%W < 61
def step (p d : Nat) : Nat := if d=0 then p+W else if d=1 then p-W else if d=2 then p+1 else p-1
def hmove (s : Bits) (l : Label) : Nat × Nat := let x := step s.h (l/4); (x, step x (l%4))
def insert (S p : Nat) : Nat := S ||| (1 <<< p)
def filled (S p : Nat) : Bool := S.testBit p && S.testBit (p+1) && S.testBit (p+W) && S.testBit (p+W+1)
def positions (p : Nat) : List Nat := [p,p-W,p-1,p-W-1]
def newpos (S x y : Nat) : List Nat :=
  let after := insert (insert S x) y
  (positions x ++ positions y).filter fun p => filled after p && !filled S p

def advanceBits (s : Bits) (l : Label) : Bits :=
  let (x,y) := hmove s l
  let N := newpos s.occ x y
  ⟨insert (insert s.occ x) y, y, if N.isEmpty then s.last else N, l%4 ≥ 2,
   s.ok && interior x && interior y && !s.occ.testBit x && !s.occ.testBit y && x != y⟩

def initBits : Bits := ⟨insert (1 <<< origin) (origin+1),origin+1,[],true,true⟩
def stateBits (w : List Label) : Bits := w.foldl advanceBits initBits

def basicBits (s : Bits) (l : Label) : Bool :=
  let (x,y) := hmove s l
  let N := newpos s.occ x y
  !s.occ.testBit x && !s.occ.testBit y &&
  (s.last.isEmpty || N.all (fun p => s.last.any fun q => p/W != q/W && p%W != q%W)) &&
  (!N.isEmpty || (l%4 ≥ 2 : Bool) != s.hor)

def choicesBits (s : Bits) : List Label :=
  let ls := (List.range 16).filter (basicBits s)
  let cs := ls.filter fun l => let (x,y) := hmove s l; !(newpos s.occ x y).isEmpty
  if cs.isEmpty then ls else cs

def notOccupied (S m : Nat) : Nat := m ^^^ (m &&& S)
-- Blockers are occupied vertices other than the highlight. Count the bits
-- having >=3 occupied-blocker neighbors, then remove occupied vertices.
def lowMask (s : Bits) : Nat × Nat :=
  let Q := s.occ ^^^ (1 <<< s.h)
  let a := Q <<< W
  let b := Q >>> W
  let c := Q <<< 1
  let d := Q >>> 1
  let allFour := a &&& b &&& c &&& d
  let atLeastThree := (a &&& b &&& c) ||| (a &&& b &&& d) ||| (a &&& c &&& d) ||| (b &&& c &&& d)
  (notOccupied s.occ allFour,notOccupied s.occ atLeastThree)

def parityIndex (p : Nat) : Nat := (p/W+p%W)%2

def goodBits (s : Bits) : Bool :=
  let (z,low) := lowMask s
  z == 0 && (low == 0 || (low &&& (low-1)) == 0 && parityIndex low.log2 == parityIndex s.h)

def checkBits (allowed : Node → Bool) (n : Node) : Bool :=
  let w := word n
  let s := stateBits w
  validNode n && s.ok && goodBits s &&
  (List.range 16).all (fun l => let (x,y) := hmove s l; interior x && interior y) &&
  (choicesBits s).all fun l => !(goodBits (advanceBits s l)) || allowed (capped (w++[l]))

/-! ## Residual bit-mask reflection -/
-- Exact bit-level reflection; no reliance on a host-language bitset checker.
theorem notOccupied_spec (S m i : Nat) : (notOccupied S m).testBit i = (m.testBit i && !(S.testBit i)) := by
  simp only [notOccupied, Nat.testBit_xor, Nat.testBit_and]
  cases m.testBit i <;> cases S.testBit i <;> decide

theorem bitMask_zero (m : Nat) : m = 0 ↔ ∀ i, m.testBit i = false := by
  constructor
  · intro h; simp [h]
  · intro h; exact Nat.eq_of_testBit_eq (by simp [h])

theorem oneBit (m : Nat) (hm : m ≠ 0) :
    m &&& (m-1) = 0 ↔ ∀ i, m.testBit i = true → i=m.log2 := by
  rw [Nat.and_sub_one_eq_zero_iff_isPowerOfTwo hm]
  constructor
  · rintro ⟨k,rfl⟩
    intro i hi
    simpa [Nat.testBit_two_pow, Nat.log2_two_pow, eq_comm] using hi
  · intro h
    refine ⟨m.log2, Nat.eq_of_testBit_eq ?_⟩
    intro i
    rw [Nat.testBit_two_pow]
    by_cases hi : i=m.log2
    · subst i; simp [Nat.testBit_log2 hm]
    · have hfalse : m.testBit i = false := by
        cases hh : m.testBit i
        · rfl
        · exact False.elim (hi (h i hh))
      simp [hfalse, Ne.symm hi]

def Q (s : Bits) : Nat := s.occ ^^^ (1 <<< s.h)
def upper (s : Bits) (i : Nat) : Bool := (Q s <<< W).testBit i
def lower (s : Bits) (i : Nat) : Bool := (Q s >>> W).testBit i
def left (s : Bits) (i : Nat) : Bool := (Q s <<< 1).testBit i
def right (s : Bits) (i : Nat) : Bool := (Q s >>> 1).testBit i

def degBits (s : Bits) (i : Nat) : Nat :=
  (!upper s i).toNat + (!lower s i).toNat + (!left s i).toNat + (!right s i).toNat

theorem lowMask_zero_spec (s : Bits) (i : Nat) :
    (lowMask s).1.testBit i = true ↔ s.occ.testBit i = false ∧ degBits s i = 0 := by
  change (notOccupied s.occ ((Q s <<< W) &&& (Q s >>> W) &&& (Q s <<< 1) &&& (Q s >>> 1))).testBit i = true ↔ _
  simp only [notOccupied_spec, Nat.testBit_and]
  change (((upper s i && lower s i) && left s i) && right s i) && !s.occ.testBit i = true ↔ _
  unfold degBits
  cases upper s i <;> cases lower s i <;> cases left s i <;> cases right s i <;> cases s.occ.testBit i <;> decide

theorem lowMask_leaf_spec (s : Bits) (i : Nat) :
    (lowMask s).2.testBit i = true ↔ s.occ.testBit i = false ∧ degBits s i ≤ 1 := by
  change (notOccupied s.occ (((Q s <<< W) &&& (Q s >>> W) &&& (Q s <<< 1)) |||
    ((Q s <<< W) &&& (Q s >>> W) &&& (Q s >>> 1)) |||
    ((Q s <<< W) &&& (Q s <<< 1) &&& (Q s >>> 1)) |||
    ((Q s >>> W) &&& (Q s <<< 1) &&& (Q s >>> 1)))).testBit i = true ↔ _
  simp only [notOccupied_spec, Nat.testBit_and, Nat.testBit_or]
  change (((upper s i && lower s i && left s i) || (upper s i && lower s i && right s i) ||
    (upper s i && left s i && right s i) || (lower s i && left s i && right s i)) && !s.occ.testBit i) = true ↔ _
  unfold degBits
  cases upper s i <;> cases lower s i <;> cases left s i <;> cases right s i <;> cases s.occ.testBit i <;> decide

def GoodIndex (s : Bits) : Prop :=
  (∀ i, s.occ.testBit i = false → degBits s i ≠ 0) ∧
  (∀ i, s.occ.testBit i = false → degBits s i ≤ 1 → parityIndex i = parityIndex s.h ∧
    ∀ j, s.occ.testBit j = false → degBits s j ≤ 1 → j=i)

theorem goodBits_spec (s : Bits) : goodBits s = true ↔ GoodIndex s := by
  let z := (lowMask s).1
  let l := (lowMask s).2
  have hz : z=0 ↔ ∀ i, s.occ.testBit i = false → degBits s i ≠ 0 := by
    rw [bitMask_zero]
    constructor
    · intro h i ho hd
      have hh := (lowMask_zero_spec s i).mpr ⟨ho,hd⟩
      change z.testBit i = true at hh
      rw [h i] at hh
      contradiction
    · intro h i
      cases e : z.testBit i
      · rfl
      · have hh := (lowMask_zero_spec s i).mp e
        exact False.elim (h i hh.1 hh.2)
  have hl : (l=0 ∨ (l &&& (l-1))=0 ∧ parityIndex l.log2=parityIndex s.h) ↔
    ∀ i, s.occ.testBit i = false → degBits s i ≤ 1 → parityIndex i = parityIndex s.h ∧
      ∀ j, s.occ.testBit j = false → degBits s j ≤ 1 → j=i := by
    constructor
    · intro h i hi hd
      have hh := (lowMask_leaf_spec s i).mpr ⟨hi,hd⟩
      change l.testBit i = true at hh
      rcases h with h | ⟨h,hp⟩
      · rw [h, Nat.zero_testBit] at hh; contradiction
      · have hn : l≠0 := by intro e; rw [e,Nat.zero_testBit] at hh; contradiction
        have hu := (oneBit l hn).mp h
        have he := hu i hh
        refine ⟨he ▸ hp, ?_⟩
        intro j hj hdj
        have hhj := (lowMask_leaf_spec s j).mpr ⟨hj,hdj⟩
        exact (hu j hhj).trans he.symm
    · intro h
      by_cases e : l=0
      · exact Or.inl e
      · right
        have hh := (lowMask_leaf_spec s l.log2).mp (Nat.testBit_log2 e)
        obtain ⟨hp,hu⟩ := h l.log2 hh.1 hh.2
        exact ⟨(oneBit l e).mpr fun i hi => let hh := (lowMask_leaf_spec s i).mp hi; hu i hh.1 hh.2, hp⟩
  change (z == 0 && (l == 0 || (l &&& (l-1)) == 0 && parityIndex l.log2 == parityIndex s.h)) = true ↔ _
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, hz, hl, GoodIndex]

#print axioms notOccupied_spec
#print axioms lowMask_zero_spec
#print axioms lowMask_leaf_spec
#print axioms goodBits_spec

/-! ## Coordinate encoding and represented states -/
open DominoSquare10 (Cell Move State)

def inBox (p : Cell) : Prop := -16 ≤ p.1 ∧ p.1 < 48 ∧ -32 ≤ p.2 ∧ p.2 < 32
def safeCell (p : Cell) : Prop := -13 ≤ p.1 ∧ p.1 < 45 ∧ -29 ≤ p.2 ∧ p.2 < 29
def enc (p : Cell) : Nat := (p.1+16).toNat * 64 + (p.2+32).toNat
def dec (i : Nat) : Cell := ((i/64 : Nat) - (16 : Int),(i%64 : Nat) - (32 : Int))

theorem safe_inBox (p : Cell) (h : safeCell p) : inBox p := by unfold safeCell at h; unfold inBox; omega

theorem enc_rc (p : Cell) (h : inBox p) :
  (enc p / 64 : Nat) = (p.1+16).toNat ∧ enc p % 64 = (p.2+32).toNat := by
  unfold inBox at h
  unfold enc
  constructor <;> omega

theorem dec_enc (p : Cell) (h : inBox p) : dec (enc p) = p := by
  obtain ⟨hr,hc⟩ := enc_rc p h
  unfold inBox at h
  unfold dec
  rw [hr,hc]
  apply Prod.ext <;> simp <;> omega

theorem enc_dec (i : Nat) : enc (dec i) = i := by
  unfold enc dec
  simp only [Int.sub_add_cancel, Int.toNat_natCast]
  omega

theorem enc_lt (p : Cell) (h : inBox p) : enc p < 4096 := by
  unfold inBox at h; unfold enc; omega

theorem dec_inBox (i : Nat) (h : i < 4096) : inBox (dec i) := by
  unfold inBox dec; simp; omega

theorem enc_injective (p q : Cell) (hp : inBox p) (hq : inBox q) : enc p = enc q ↔ p=q := by
  constructor
  · intro h; rw [← dec_enc p hp, h, dec_enc q hq]
  · intro h; rw [h]

theorem safe_interior (p : Cell) (h : inBox p) : interior (enc p) = true ↔ safeCell p := by
  obtain ⟨hr,hc⟩ := enc_rc p h
  unfold interior W safeCell inBox at *
  rw [hr,hc]
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

theorem dec_safe (i : Nat) (h : interior i = true) : safeCell (dec i) := by
  unfold interior W at h; unfold safeCell dec
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  simp; omega

theorem interior_lt (i : Nat) (h : interior i = true) : i<4096 := by
  unfold interior W at h; simp only [Bool.and_eq_true, decide_eq_true_eq] at h; omega

theorem step_enc (p : Cell) (d : Nat) (hp : inBox p) (hq : inBox (add p (delta d))) (_hd : d<4) :
    step (enc p) d = enc (add p (delta d)) := by
  unfold inBox at hp hq
  unfold add delta at hq
  unfold step enc W add delta
  by_cases h0 : d=0
  · simp [h0] at *; omega
  · by_cases h1 : d=1
    · simp [h0,h1] at *; omega
    · by_cases h2 : d=2
      · simp [h0,h1,h2] at *; omega
      · simp [h0,h1,h2] at *; omega

theorem delta_bounds (d : Nat) : -1 ≤ (delta d).1 ∧ (delta d).1 ≤ 1 ∧ -1 ≤ (delta d).2 ∧ (delta d).2 ≤ 1 := by
  unfold delta
  by_cases h0 : d=0 <;> by_cases h1 : d=1 <;> by_cases h2 : d=2 <;> simp [h0,h1,h2] <;> omega

theorem step_inBox (p : Cell) (d : Nat) (h : safeCell p) : inBox (add p (delta d)) := by
  have hd := delta_bounds d
  unfold safeCell at h; unfold inBox add; simp; omega

theorem second_inBox (p : Cell) (d e : Nat) (h : safeCell p) : inBox (add (add p (delta d)) (delta e)) := by
  have hd := delta_bounds d
  have he := delta_bounds e
  unfold safeCell at h; unfold inBox add; simp; omega

theorem bit_insert_spec (S i j : Nat) : (insert S j).testBit i = (S.testBit i || (j==i)) := by
  simp [insert, Nat.shiftLeft_eq, Nat.testBit_two_pow]
  by_cases h : j=i <;> simp [h]

def mask (occ : List Cell) : Nat := occ.foldr (fun p S => insert S (enc p)) 0

theorem mask_spec (occ : List Cell) (i : Nat) : (mask occ).testBit i = true ↔ ∃ p ∈ occ, enc p=i := by
  induction occ with
  | nil => simp [mask]
  | cons p ps ih =>
    simp only [mask, List.foldr_cons, bit_insert_spec, Bool.or_eq_true, beq_iff_eq]
    change ((mask ps).testBit i = true ∨ enc p=i) ↔ _
    rw [ih]
    simp only [List.mem_cons]
    constructor
    · rintro (⟨q,hq,he⟩ | he)
      · exact ⟨q,Or.inr hq,he⟩
      · exact ⟨p,Or.inl rfl,he⟩
    · rintro ⟨q,hq,he⟩
      rcases hq with hq | hq
      · subst q; exact Or.inr he
      · exact Or.inl ⟨q,hq,he⟩

theorem mask_mem (occ : List Cell) (p : Cell) (h : ∀ q∈occ, inBox q) (hp : inBox p) :
    (mask occ).testBit (enc p)=true ↔ p∈occ := by
  rw [mask_spec]
  constructor
  · rintro ⟨q,hq,he⟩
    rw [(enc_injective q p (h q hq) hp).mp he] at hq; exact hq
  · intro hp; exact ⟨p,hp,rfl⟩

def rep (s : Bits) (t : State) : Prop :=
  s.occ = mask t.occ ∧ s.h = enc t.highlight ∧ s.last = t.last.map enc ∧ s.hor = t.hor ∧
  (∀ p∈t.occ, safeCell p) ∧ t.highlight ∈ t.occ ∧ (∀ p∈t.last, inBox p)

theorem rep_head_safe {s : Bits} {t : State} (h : rep s t) : safeCell t.highlight := h.2.2.2.2.1 _ h.2.2.2.2.2.1

theorem rep_mem {s : Bits} {t : State} (h : rep s t) (p : Cell) (hp : inBox p) :
    s.occ.testBit (enc p)=true ↔ p∈t.occ := by
  rw [h.1, mask_mem t.occ p (fun q hq => safe_inBox q (h.2.2.2.2.1 q hq)) hp]

#print axioms dec_enc
#print axioms step_enc
#print axioms mask_spec
#print axioms rep_mem

/-! ## Exact reflection of all game rules -/
open DominoSquare10 (Cell Move State)

def margin1 (p : Cell) : Prop := -15 ≤ p.1 ∧ p.1 < 47 ∧ -31 ≤ p.2 ∧ p.2 < 31
def blockOK (p : Cell) : Prop := -16 ≤ p.1 ∧ p.1 < 47 ∧ -32 ≤ p.2 ∧ p.2 < 31

theorem margin_box (p : Cell) (h : margin1 p) : inBox p := by unfold margin1 at h; unfold inBox; omega

theorem move_margin (s : State) (l : Nat) (h : safeCell s.highlight) : margin1 (move s l).1 ∧ margin1 (move s l).2 := by
  have h1 := delta_bounds (l/4)
  have h2 := delta_bounds (l%4)
  unfold safeCell at h
  unfold move add margin1
  simp; omega

theorem hmove_rep (s : Bits) (t : State) (l : Nat) (h : rep s t) (hl : l<16) :
  hmove s l = (enc (move t l).1, enc (move t l).2) := by
  have hsafe := rep_head_safe h
  have hd : l/4 < 4 := Nat.div_lt_of_lt_mul (by simpa using hl)
  have h1 := step_enc t.highlight (l/4) (safe_inBox _ hsafe) (step_inBox _ _ hsafe) hd
  have h2 := step_enc (add t.highlight (delta (l/4))) (l%4) (step_inBox _ _ hsafe) (second_inBox _ _ _ hsafe) (by omega)
  simp [hmove,move,h.2.1,h1,h2]

theorem positions_enc (p : Cell) (h : margin1 p) : positions (enc p) = (DominoSquare10.positions p).map enc := by
  unfold margin1 at h
  unfold positions DominoSquare10.positions enc W
  simp; omega

theorem corner_blockOK (p q : Cell) (h : margin1 p) (hq : q∈DominoSquare10.positions p) : blockOK q := by
  unfold margin1 at h; unfold blockOK
  simp only [DominoSquare10.positions, List.mem_cons, List.not_mem_nil, or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl <;> (try simp only [Prod.fst, Prod.snd]) <;> omega

theorem block_inBox (p q : Cell) (h : blockOK p) (hq : q∈DominoSquare10.block p) : inBox q := by
  unfold blockOK at h; unfold inBox
  simp only [DominoSquare10.block, List.mem_cons, List.not_mem_nil, or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl <;> (try simp only [Prod.fst, Prod.snd]) <;> omega

theorem block_indices (p : Cell) (h : blockOK p) :
    (DominoSquare10.block p).map enc = [enc p,enc p+W,enc p+1,enc p+W+1] := by
  unfold blockOK at h; unfold DominoSquare10.block enc W
  simp; omega

theorem filled_mask (S : List Cell) (p : Cell) (hs : ∀ q∈S, inBox q) (hp : blockOK p) :
    filled (mask S) (enc p) = DominoSquare10.fills S p := by
  apply Bool.eq_iff_iff.mpr
  rw [DominoSquare10.fills_spec]
  unfold DominoSquare10.Filled
  have hm : ∀ q∈DominoSquare10.block p, ((mask S).testBit (enc q)=true ↔ q∈S) := by
    intro q hq; exact mask_mem S q hs (block_inBox p q hp hq)
  have H : ((DominoSquare10.block p).map enc).all ((mask S).testBit ·) = true ↔ ∀ q∈DominoSquare10.block p, q∈S := by
    rw [List.all_map, List.all_eq_true]
    exact ⟨fun h q hq => (hm q hq).mp (h q hq), fun h q hq => (hm q hq).mpr (h q hq)⟩
  rw [block_indices p hp] at H
  simpa [filled, Bool.and_assoc, and_left_comm, and_comm, and_assoc] using H

theorem insert_comm (S x y : Nat) : insert (insert S x) y = insert (insert S y) x := by
  apply Nat.eq_of_testBit_eq; intro i
  simp only [bit_insert_spec]; cases S.testBit i <;> cases x==i <;> cases y==i <;> decide

theorem mask_after (S : List Cell) (x y : Cell) :
    insert (insert (mask S) (enc x)) (enc y) = mask (DominoSquare10.after S (x,y)) := by
  simp only [DominoSquare10.after, mask, List.foldr_cons]
  exact insert_comm _ _ _

theorem newpos_mask (S : List Cell) (x y : Cell) (hs : ∀ p∈S, inBox p) (hx : margin1 x) (hy : margin1 y) :
    newpos (mask S) (enc x) (enc y) = (DominoSquare10.newPositions S (x,y)).map enc := by
  have hafter : ∀ p∈DominoSquare10.after S (x,y), inBox p := by
    intro p hp; simp only [DominoSquare10.after, List.mem_cons] at hp
    rcases hp with rfl | rfl | hp
    · exact margin_box _ hx
    · exact margin_box _ hy
    · exact hs _ hp
  unfold newpos DominoSquare10.newPositions
  rw [mask_after, positions_enc x hx, positions_enc y hy, ← List.map_append, List.filter_map]
  congr 1
  apply List.filter_congr
  intro p hp
  have hp' : blockOK p := by
    rw [List.mem_append] at hp
    rcases hp with hp | hp
    · exact corner_blockOK _ _ hx hp
    · exact corner_blockOK _ _ hy hp
  simp only [Function.comp_apply]
  rw [filled_mask _ _ hafter hp', filled_mask _ _ hs hp']

theorem alignment_enc (p q : Cell) (hp : inBox p) (hq : inBox q) :
  (enc p / W != enc q / W && enc p % W != enc q % W) = DominoSquare10.nonaligned p q := by
  have ⟨hp1,hp2⟩ := enc_rc p hp
  have ⟨hq1,hq2⟩ := enc_rc q hq
  unfold W
  rw [hp1,hp2,hq1,hq2]
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.and_eq_true, bne_iff_ne, DominoSquare10.nonaligned]
  unfold inBox at hp hq
  constructor <;> intro h <;> constructor <;> omega

theorem blockOK_inBox (p : Cell) (h : blockOK p) : inBox p := by unfold blockOK at h; unfold inBox; omega

theorem newPositions_inBox (S : List Cell) (x y : Cell) (hx : margin1 x) (hy : margin1 y) (p : Cell)
  (hp : p∈DominoSquare10.newPositions S (x,y)) : inBox p := by
  apply blockOK_inBox
  simp only [DominoSquare10.newPositions, List.mem_filter, List.mem_append] at hp
  rcases hp.1 with h | h
  · exact corner_blockOK _ _ hx h
  · exact corner_blockOK _ _ hy h

theorem listAlign_enc (N P : List Cell) (hN : ∀ p∈N, inBox p) (hP : ∀ p∈P, inBox p) :
  ((N.map enc).all fun p => (P.map enc).any fun q => p/W != q/W && p%W != q%W) =
  (N.all fun p => P.any fun q => DominoSquare10.nonaligned p q) := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.all_map, List.any_map, List.all_eq_true, List.any_eq_true, Function.comp_apply]
  constructor <;> intro h p hp <;> obtain ⟨q,hq,hpq⟩ := h p hp <;> refine ⟨q,hq,?_⟩
  · rwa [alignment_enc p q (hN p hp) (hP q hq)] at hpq
  · rwa [alignment_enc p q (hN p hp) (hP q hq)]

theorem move_horizontal (t : State) (l : Nat) : (l%4 ≥ 2 : Bool) = DominoSquare10.horizontal (move t l) := by
  apply Bool.eq_iff_iff.mpr
  simp only [DominoSquare10.horizontal, decide_eq_true_eq, beq_iff_eq]
  unfold move add delta
  by_cases h0 : l%4=0 <;> by_cases h1 : l%4=1 <;> by_cases h2 : l%4=2 <;> simp [h0,h1,h2] <;> omega

theorem delta_neighbor (p : Cell) (d : Nat) : add p (delta d) ∈ DominoSquare10.neighbors p := by
  unfold DominoSquare10.neighbors add delta
  by_cases h0 : d=0 <;> by_cases h1 : d=1 <;> by_cases h2 : d=2 <;> simp [h0,h1,h2] <;> omega

theorem basic_rep (s : Bits) (t : State) (l : Nat) (h : rep s t) (hl : l<16) :
    basicBits s l = DominoSquare10.basic t (move t l) := by
  have ⟨hx,hy⟩ := move_margin t l (rep_head_safe h)
  let x := (move t l).1
  let y := (move t l).2
  have hn := newpos_mask t.occ x y (fun p hp => safe_inBox _ (h.2.2.2.2.1 _ hp)) hx hy
  have hoccx : s.occ.testBit (enc x) = t.occ.contains x := by
    apply Bool.eq_iff_iff.mpr
    rw [rep_mem h x (margin_box _ hx), List.contains_iff_mem]
  have hoccy : s.occ.testBit (enc y) = t.occ.contains y := by
    apply Bool.eq_iff_iff.mpr
    rw [rep_mem h y (margin_box _ hy), List.contains_iff_mem]
  have hnx : (DominoSquare10.neighbors t.highlight).contains x = true := List.contains_iff_mem.mpr (delta_neighbor _ _)
  have hny : (DominoSquare10.neighbors x).contains y = true := List.contains_iff_mem.mpr (delta_neighbor _ _)
  have halign := listAlign_enc (DominoSquare10.newPositions t.occ (x,y)) t.last
    (fun p hp => newPositions_inBox _ _ _ hx hy _ hp) h.2.2.2.2.2.2
  unfold basicBits
  rw [hmove_rep _ _ _ h hl]
  change (!s.occ.testBit (enc x) && !s.occ.testBit (enc y) &&
    (s.last.isEmpty || (newpos s.occ (enc x) (enc y)).all (fun p => s.last.any fun q => p/W != q/W && p%W != q%W)) &&
    (!(newpos s.occ (enc x) (enc y)).isEmpty || (l%4 ≥ 2 : Bool) != s.hor)) = DominoSquare10.basic t (x,y)
  rw [hoccx,hoccy,h.1,hn,h.2.2.1,h.2.2.2.1,halign,move_horizontal t l]
  have hnx' := List.contains_iff_mem.mp hnx
  have hny' := List.contains_iff_mem.mp hny
  simp [DominoSquare10.basic, DominoSquare10.admissible,DominoSquare10.alignment,DominoSquare10.perpendicularity, hnx',hny', Bool.and_assoc]
  rfl

#print axioms filled_mask
#print axioms newpos_mask
#print axioms hmove_rep
#print axioms basic_rep

/-! ## Whole-lattice move enumeration and replay -/
open DominoSquare10 (Cell Move State)

theorem label_complete (t : State) (m : Move) (ha : DominoSquare10.Adj m.1 t.highlight)
    (hb : DominoSquare10.Adj m.2 m.1) : ∃ l : Nat, l<16 ∧ move t l=m := by
  have d_complete (p q : Cell) (h : DominoSquare10.Adj q p) : ∃ d : Nat, d<4 ∧ add p (delta d)=q := by
    have hh := (DominoSquare10.neighbors_spec q p).mpr h
    simp only [DominoSquare10.neighbors,List.mem_cons,List.not_mem_nil,or_false] at hh
    rcases hh with hh | hh | hh | hh
    · exact ⟨0,by decide,by simp [add,delta,hh]⟩
    · exact ⟨1,by decide,by simp [add,delta,hh]; omega⟩
    · exact ⟨2,by decide,by simp [add,delta,hh]⟩
    · exact ⟨3,by decide,by simp [add,delta,hh]; omega⟩
  obtain ⟨d,hd,he⟩ := d_complete _ _ ha
  obtain ⟨e,he4,hf⟩ := d_complete _ _ hb
  refine ⟨4*d+e,by omega,?_⟩
  have hdiv : (4*d+e)/4=d := by omega
  have hmod : (4*d+e)%4=e := by omega
  simp [move,hdiv,hmod,he,hf]

theorem newpos_rep (s : Bits) (t : State) (l : Nat) (h : rep s t) (hl : l<16) :
  newpos s.occ (hmove s l).1 (hmove s l).2 = (DominoSquare10.newPositions t.occ (move t l)).map enc := by
  have ⟨hx,hy⟩ := move_margin t l (rep_head_safe h)
  rw [hmove_rep _ _ _ h hl,h.1]
  exact newpos_mask _ _ _ (fun p hp => safe_inBox _ (h.2.2.2.2.1 _ hp)) hx hy

theorem basicBits_spec (s : Bits) (t : State) (l : Nat) (h : rep s t) (hl : l<16) :
  basicBits s l = true ↔ DominoSquare10.Basic t (move t l) := by
  rw [basic_rep _ _ _ h hl, DominoSquare10.basic_spec]

theorem hasNewBits_spec (s : Bits) (t : State) (l : Nat) (h : rep s t) (hl : l<16) :
  (newpos s.occ (hmove s l).1 (hmove s l).2).isEmpty = false ↔ DominoSquare10.HasNew t.occ (move t l) := by
  rw [newpos_rep _ _ _ h hl,List.isEmpty_map,DominoSquare10.hasNew_spec]

theorem choicesBits_spec (s : Bits) (t : State) (l : Nat) (h : rep s t) :
  l ∈ choicesBits s ↔ l<16 ∧ DominoSquare10.Legal t (move t l) := by
  let ls := (List.range 16).filter (basicBits s)
  let cs := ls.filter fun l => let (x,y) := hmove s l; !(newpos s.occ x y).isEmpty
  have hls (k : Nat) : k∈ls ↔ k<16 ∧ DominoSquare10.Basic t (move t k) := by
    simp only [ls,List.mem_filter,List.mem_range]
    constructor
    · rintro ⟨hk,hb⟩; exact ⟨hk,(basicBits_spec _ _ _ h hk).mp hb⟩
    · rintro ⟨hk,hb⟩; exact ⟨hk,(basicBits_spec _ _ _ h hk).mpr hb⟩
  have hcs (k : Nat) : k∈cs ↔ k<16 ∧ DominoSquare10.Basic t (move t k) ∧ DominoSquare10.HasNew t.occ (move t k) := by
    simp only [cs,List.mem_filter,hls,Bool.not_eq_true']
    change ((k<16 ∧ DominoSquare10.Basic t (move t k)) ∧ (newpos s.occ (hmove s k).1 (hmove s k).2).isEmpty = false) ↔ _
    constructor
    · rintro ⟨⟨hk,hb⟩,hn⟩; exact ⟨hk,hb,(hasNewBits_spec _ _ _ h hk).mp hn⟩
    · rintro ⟨hk,hb,hn⟩; exact ⟨⟨hk,hb⟩,(hasNewBits_spec _ _ _ h hk).mpr hn⟩
  have hempty : cs.isEmpty = true ↔ ¬ DominoSquare10.CanComplete t := by
    rw [List.isEmpty_iff]
    constructor
    · intro he hc
      obtain ⟨m,hb,hn⟩ := hc
      obtain ⟨k,hk,hkm⟩ := label_complete t m hb.1.1 hb.1.2.1
      have hm := (hcs k).mpr ⟨hk,hkm ▸ hb,hkm ▸ hn⟩
      rw [he] at hm; exact List.not_mem_nil hm
    · intro hnot
      cases e : cs with
      | nil => rfl
      | cons x xs =>
        have hm : x∈cs := e ▸ List.mem_cons_self
        obtain ⟨_,hb,hn⟩ := (hcs x).mp hm
        exact False.elim (hnot ⟨move t x,hb,hn⟩)
  change l∈(if cs.isEmpty then ls else cs) ↔ _
  by_cases hc : DominoSquare10.CanComplete t
  · have hh : cs.isEmpty = false := by cases e : cs.isEmpty <;> simp_all
    simp [hh,hcs,DominoSquare10.Legal,hc]
  · have hh := hempty.mpr hc
    simp [hh,hls,DominoSquare10.Legal,hc]

theorem advance_rep (s : Bits) (t : State) (l : Nat) (h : rep s t) (hl : l<16)
    (hx : interior (hmove s l).1 = true) (hy : interior (hmove s l).2 = true) :
    rep (advanceBits s l) (DominoSquare10.advance t (move t l)) := by
  have ⟨hmx,hmy⟩ := move_margin t l (rep_head_safe h)
  have hmove' := hmove_rep _ _ _ h hl
  rw [hmove'] at hx hy
  have hx' := (safe_interior _ (margin_box _ hmx)).mp hx
  have hy' := (safe_interior _ (margin_box _ hmy)).mp hy
  have hn := newpos_rep _ _ _ h hl
  let N := DominoSquare10.newPositions t.occ (move t l)
  have he : (newpos s.occ (hmove s l).1 (hmove s l).2).isEmpty = N.isEmpty := by rw [hn,List.isEmpty_map]
  have ho : (advanceBits s l).occ = mask (DominoSquare10.after t.occ (move t l)) := by
    unfold advanceBits; rw [hmove',h.1]; exact mask_after _ _ _
  have hlast : (advanceBits s l).last = (DominoSquare10.advance t (move t l)).last.map enc := by
    change (if (newpos s.occ (hmove s l).1 (hmove s l).2).isEmpty then s.last else newpos s.occ (hmove s l).1 (hmove s l).2) =
      (if N.isEmpty then t.last else N).map enc
    rw [he,hn,h.2.2.1]; split <;> rfl
  refine ⟨ho,?_,hlast,move_horizontal t l,?_,?_,?_⟩
  · unfold advanceBits; rw [hmove']; rfl
  · intro p hp; change p∈DominoSquare10.after t.occ (move t l) at hp
    simp only [DominoSquare10.after,List.mem_cons] at hp
    rcases hp with rfl | rfl | hp
    · exact hx'
    · exact hy'
    · exact h.2.2.2.2.1 _ hp
  · simp [DominoSquare10.advance,DominoSquare10.after]
  · intro p hp
    change p∈(if N.isEmpty then t.last else N) at hp
    split at hp
    · exact h.2.2.2.2.2.2 _ hp
    · exact newPositions_inBox _ _ _ hmx hmy _ hp

theorem init_rep : rep initBits init := by
  unfold rep initBits init DominoSquare10.initial
  refine ⟨by decide,by decide,by decide,by decide,?_,by decide,?_⟩
  · intro p hp
    simp only [DominoSquare10.after,List.mem_cons,List.not_mem_nil,or_false] at hp
    rcases hp with rfl | rfl <;> (unfold safeCell; decide)
  · intro p hp
    have he : DominoSquare10.newPositions [] ((0,0),(0,1)) = [] := by decide
    rw [he] at hp; exact False.elim (List.not_mem_nil hp)

theorem ok_step (s : Bits) (l : Nat) (h : (advanceBits s l).ok=true) :
    s.ok=true ∧ interior (hmove s l).1=true ∧ interior (hmove s l).2=true := by
  change (s.ok && interior (hmove s l).1 && interior (hmove s l).2 && !s.occ.testBit (hmove s l).1 && !s.occ.testBit (hmove s l).2 && (hmove s l).1 != (hmove s l).2)=true at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1.1.1.1,h.1.1.1.1.2,h.1.1.1.2⟩

theorem fold_ok (w : List Label) (s : Bits) (h : (w.foldl advanceBits s).ok=true) : s.ok=true := by
  induction w generalizing s with
  | nil => exact h
  | cons l w ih =>
    simp only [List.foldl_cons] at h
    exact (ok_step s l (ih _ h)).1

theorem fold_rep (w : List Label) (s : Bits) (t : State) (h : rep s t) (hw : ∀ l∈w, l<16)
    (hok : (w.foldl advanceBits s).ok=true) :
    rep (w.foldl advanceBits s) (w.foldl (fun t l => DominoSquare10.advance t (move t l)) t) := by
  induction w generalizing s t with
  | nil => exact h
  | cons l w ih =>
    simp only [List.foldl_cons] at hok ⊢
    obtain ⟨_,hx,hy⟩ := ok_step s l (fold_ok w (advanceBits s l) hok)
    exact ih _ _ (advance_rep _ _ _ h (hw l List.mem_cons_self) hx hy) (fun k hk => hw k (List.mem_cons_of_mem _ hk)) hok

theorem state_rep (w : List Label) (hw : ∀ l∈w, l<16) (hok : (stateBits w).ok=true) : rep (stateBits w) (state w) :=
  fold_rep w _ _ init_rep hw hok

#print axioms label_complete
#print axioms choicesBits_spec
#print axioms advance_rep
#print axioms state_rep

/-! ## Exact infinite residual-grid reflection -/
open DominoSquare10 (Cell Move State)

theorem head_bit {s : Bits} {t : State} (h : rep s t) : s.occ.testBit s.h=true := by
  rw [h.2.1]
  exact (rep_mem h _ (safe_inBox _ (rep_head_safe h))).mpr h.2.2.2.2.2.1

theorem Q_testBit (s : Bits) (h : s.occ.testBit s.h=true) (i : Nat) :
  (Q s).testBit i = (s.occ.testBit i && i != s.h) := by
  simp only [Q,Nat.testBit_xor,Nat.shiftLeft_eq,Nat.one_mul,Nat.testBit_two_pow]
  by_cases e : i=s.h
  · subst i; simp [h]
  · simp [e,Ne.symm e]

theorem free_enc (s : Bits) (t : State) (h : rep s t) (p : Cell) (hp : inBox p) :
    (!(Q s).testBit (enc p)) = (!t.occ.contains p || p==t.highlight) := by
  rw [Q_testBit _ (head_bit h), h.2.1]
  apply Bool.eq_iff_iff.mpr
  have hm := rep_mem h p hp
  have he := enc_injective p t.highlight hp (safe_inBox _ (rep_head_safe h))
  simp only [Bool.not_eq_true',Bool.and_eq_false_iff,Bool.or_eq_true,beq_iff_eq,bne_iff_ne,ne_eq]
  -- Avoid using classical decidability of arbitrary propositions; both sides
  -- are simply the negation of the exact blocker condition.
  by_cases ho : p∈t.occ <;> by_cases hh : p=t.highlight <;> simp_all [List.contains_iff_mem]

theorem margin_step_box (p : Cell) (d : Nat) (h : margin1 p) : inBox (add p (delta d)) := by
  have hd := delta_bounds d
  unfold margin1 at h; unfold inBox add; simp; omega

theorem margin_enc_lower (p : Cell) (h : margin1 p) : W ≤ enc p ∧ 1 ≤ enc p := by
  unfold W enc margin1 at *; omega

theorem degBits_enc (s : Bits) (t : State) (h : rep s t) (p : Cell) (hp : margin1 p) :
    degBits s (enc p) = degree t p := by
  have hbox := margin_box _ hp
  have hu := step_enc p 1 hbox (margin_step_box _ _ hp) (by decide)
  have hd := step_enc p 0 hbox (margin_step_box _ _ hp) (by decide)
  have hl := step_enc p 3 hbox (margin_step_box _ _ hp) (by decide)
  have hr := step_enc p 2 hbox (margin_step_box _ _ hp) (by decide)
  simp [step] at hu hd hl hr
  have hmin := margin_enc_lower p hp
  have hU : upper s (enc p) = (Q s).testBit (enc (add p (delta 1))) := by
    simp [upper,Nat.testBit_shiftLeft,hmin.1,hu]
  have hD : lower s (enc p) = (Q s).testBit (enc (add p (delta 0))) := by
    simp [lower,Nat.testBit_shiftRight,Nat.add_comm W (enc p),hd]
  have hL : left s (enc p) = (Q s).testBit (enc (add p (delta 3))) := by
    simp [left,Nat.testBit_shiftLeft,hmin.2,hl]
  have hR : right s (enc p) = (Q s).testBit (enc (add p (delta 2))) := by
    simp [right,Nat.testBit_shiftRight,Nat.add_comm 1 (enc p),hr]
  unfold degBits
  rw [hU,hD,hL,hR]
  rw [free_enc _ _ h _ (margin_step_box _ _ hp),free_enc _ _ h _ (margin_step_box _ _ hp),
    free_enc _ _ h _ (margin_step_box _ _ hp),free_enc _ _ h _ (margin_step_box _ _ hp)]
  simp only [degree,DominoSquare10.neighbors,add,delta,List.countP_cons,List.countP_nil]
  simp
  -- CountP accumulates in the opposite order; the four Boolean indicators coincide.
  simp only [Int.sub_eq_add_neg]
  split <;> split <;> split <;> split <;> simp_all [Bool.toNat] <;> omega

theorem near_margin (p q : Cell) (hq : safeCell q) (ha : DominoSquare10.Adj p q) : margin1 p := by
  unfold safeCell at hq; unfold DominoSquare10.Adj at ha; unfold margin1; omega

theorem degree_outside (t : State) (hs : ∀ q∈t.occ, safeCell q) (p : Cell) (hp : ¬ margin1 p) : degree t p=4 := by
  have hm : ∀ q∈DominoSquare10.neighbors p, q∉t.occ := by
    intro q hq ho
    have ha := (DominoSquare10.neighbors_spec q p).mp hq
    have hsym : DominoSquare10.Adj p q := by
      unfold DominoSquare10.Adj at *; omega
    exact hp (near_margin p q (hs q ho) hsym)
  have he : degree t p = (DominoSquare10.neighbors p).length := by
    unfold degree; apply List.countP_eq_length.mpr
    intro q hq
    have hq' := hm q hq
    simp [hq']
  rw [he]; rfl

theorem Q_support {s : Bits} {t : State} (h : rep s t) (i : Nat) (hi : (Q s).testBit i=true) :
    ∃ p∈t.occ, enc p=i := by
  rw [Q_testBit _ (head_bit h),Bool.and_eq_true,h.1,mask_spec] at hi
  exact hi.1

theorem neighbor_bit_margin {s : Bits} {t : State} (h : rep s t) (i : Nat)
    (hb : upper s i=true ∨ lower s i=true ∨ left s i=true ∨ right s i=true) : margin1 (dec i) := by
  have aux (p : Cell) (d : Nat) (hd4 : d<4) (hp : p∈t.occ) (he : i=step (enc p) d) : margin1 (dec i) := by
    have hs := h.2.2.2.2.1 p hp
    have hd := delta_bounds d
    have hm : margin1 (add p (delta d)) := by unfold margin1 add; unfold safeCell at hs; simp; omega
    rw [he,step_enc p d (safe_inBox _ (h.2.2.2.2.1 p hp)) (margin_box _ hm) hd4,dec_enc _ (margin_box _ hm)]
    exact hm
  rcases hb with hu | hd | hl | hr
  · simp only [upper,Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq] at hu
    obtain ⟨p,hp,he⟩ := Q_support h _ hu.2
    exact aux p 0 (by decide) hp (by simp [step,he] <;> omega)
  · simp only [lower,Nat.testBit_shiftRight] at hd
    obtain ⟨p,hp,he⟩ := Q_support h _ hd
    exact aux p 1 (by decide) hp (by simp [step,he] <;> omega)
  · simp only [left,Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq] at hl
    obtain ⟨p,hp,he⟩ := Q_support h _ hl.2
    exact aux p 2 (by decide) hp (by simp [step,he] <;> omega)
  · simp only [right,Nat.testBit_shiftRight] at hr
    obtain ⟨p,hp,he⟩ := Q_support h _ hr
    exact aux p 3 (by decide) hp (by simp [step,he] <;> omega)

theorem low_index_margin {s : Bits} {t : State} (h : rep s t) (i : Nat) (hi : degBits s i ≤ 1) : margin1 (dec i) := by
  apply neighbor_bit_margin h i
  cases hu : upper s i <;> cases hd : lower s i <;> cases hl : left s i <;> cases hr : right s i <;> simp_all [degBits]

theorem parity_enc (p : Cell) (hp : inBox p) : (parityIndex (enc p) : Int)=parity p := by
  have ⟨hr,hc⟩ := enc_rc p hp
  unfold parityIndex W parity
  rw [hr,hc]
  unfold inBox at hp
  omega

def GoodGrid (t : State) : Prop :=
  (∀ p, p∉t.occ → degree t p ≠ 0) ∧
  (∀ p, p∉t.occ → degree t p ≤ 1 → parity p=parity t.highlight ∧
    ∀ q, q∉t.occ → degree t q ≤ 1 → q=p)

theorem occ_false {s : Bits} {t : State} (h : rep s t) (p : Cell) (hp : inBox p) :
  s.occ.testBit (enc p)=false ↔ p∉t.occ := by
  have he := rep_mem h p hp
  cases hh : s.occ.testBit (enc p) <;> simp_all

theorem goodGrid_rep (s : Bits) (t : State) (h : rep s t) : goodBits s = true ↔ GoodGrid t := by
  rw [goodBits_spec]
  have hph : (parityIndex s.h : Int)=parity t.highlight := by
    rw [h.2.1]; exact parity_enc _ (safe_inBox _ (rep_head_safe h))
  constructor
  · intro hg
    refine ⟨?_,?_⟩
    · intro p ho hd
      by_cases hp : margin1 p
      · have ho' := (occ_false h p (margin_box _ hp)).mpr ho
        have hd' := degBits_enc s t h p hp
        exact hg.1 _ ho' (hd'.trans hd)
      · rw [degree_outside t h.2.2.2.2.1 p hp] at hd; contradiction
    · intro p ho hd
      have hp : margin1 p := by
        by_cases hp : margin1 p
        · exact hp
        · rw [degree_outside t h.2.2.2.2.1 p hp] at hd; omega
      have hpbox := margin_box _ hp
      obtain ⟨hp',hu⟩ := hg.2 (enc p) ((occ_false h p hpbox).mpr ho) (by rw [degBits_enc s t h p hp]; exact hd)
      refine ⟨?_,?_⟩
      · rw [← parity_enc p hpbox,← hph,hp']
      · intro q hq hdq
        have hqm : margin1 q := by
          by_cases hq : margin1 q
          · exact hq
          · rw [degree_outside t h.2.2.2.2.1 q hq] at hdq; omega
        have hqb := margin_box _ hqm
        exact (enc_injective q p hqb hpbox).mp (hu _ ((occ_false h q hqb).mpr hq) (by rw [degBits_enc s t h q hqm]; exact hdq))
  · intro hg
    refine ⟨?_,?_⟩
    · intro i ho hd
      have hm := low_index_margin h i (by omega : degBits s i ≤ 1)
      have hb := margin_box _ hm
      have ho' := (occ_false h (dec i) hb).mp (by rwa [enc_dec])
      have hd' := degBits_enc s t h (dec i) hm
      rw [enc_dec] at hd'
      exact hg.1 _ ho' (hd'.symm.trans hd)
    · intro i ho hd
      have hm := low_index_margin h i hd
      have hb := margin_box _ hm
      have ho' := (occ_false h (dec i) hb).mp (by rwa [enc_dec])
      have hd' := degBits_enc s t h (dec i) hm
      rw [enc_dec] at hd'
      obtain ⟨hp,hu⟩ := hg.2 (dec i) ho' (by omega)
      refine ⟨?_,?_⟩
      · have hpi := parity_enc (dec i) hb
        rw [enc_dec] at hpi
        omega
      · intro j hjo hjd
        have hjm := low_index_margin h j hjd
        have hjb := margin_box _ hjm
        have hjo' := (occ_false h (dec j) hjb).mp (by rwa [enc_dec])
        have hjd' := degBits_enc s t h (dec j) hjm
        rw [enc_dec] at hjd'
        have he := hu (dec j) hjo' (by omega)
        have he' := congrArg enc he
        simpa [enc_dec] using he'

#print axioms Q_testBit
#print axioms degBits_enc
#print axioms low_index_margin
#print axioms goodGrid_rep

/-! ## Finite 653-state transition certificate -/
def table : List (Nat × List Nat × Nat) := [
  (0, [], 1082400),
  (0, [3], 1082401),
  (0, [3, 0], 1082401),
  (0, [3, 0, 13], 1082401),
  (0, [3, 0, 13, 15], 1082401),
  (0, [3, 0, 13, 15, 6], 1082401),
  (0, [3, 12], 1082401),
  (0, [3, 12, 8], 1082401),
  (0, [3, 12, 8, 3], 1082401),
  (0, [3, 12, 8, 10], 1082401),
  (0, [3, 12, 8, 10, 3], 1082401),
  (0, [3, 12, 8, 10, 3, 0], 1082401),
  (0, [3, 12, 8, 10, 3, 0, 13], 1082401),
  (0, [3, 12, 13], 1082401),
  (0, [3, 12, 13, 15], 1082401),
  (0, [3, 12, 13, 15, 6], 1082401),
  (0, [3, 12, 13, 15, 6, 5], 1082401),
  (0, [3, 12, 13, 15, 6, 5, 8], 1082401),
  (0, [3, 12, 13, 15, 6, 5, 9], 1082400),
  (0, [3, 12, 13, 15, 6, 5, 9, 7], 1082400),
  (0, [6], 1082400),
  (0, [6, 8], 1082400),
  (0, [6, 9], 1082400),
  (0, [6, 9, 8], 1082400),
  (0, [6, 9, 8, 10], 1082400),
  (0, [6, 9, 8, 10, 3], 1082400),
  (0, [6, 9, 8, 10, 3, 0], 1082400),
  (0, [6, 9, 8, 10, 3, 0, 13], 1082400),
  (1, [], 32472030),
  (1, [3], 32472030),
  (1, [3, 12], 32472030),
  (1, [3, 12, 13], 32472030),
  (1, [3, 12, 13, 15], 32472030),
  (1, [3, 12, 13, 15, 6], 32472030),
  (1, [3, 12, 13, 15, 6, 5], 32472030),
  (1, [3, 12, 13, 15, 6, 5, 8], 32472030),
  (1, [3, 13], 32472030),
  (1, [6], 32472030),
  (1, [6, 5], 30307230),
  (1, [6, 5, 8], 30307230),
  (1, [6, 5, 8, 10], 30307230),
  (1, [6, 5, 8, 10, 2], 30307228),
  (1, [6, 5, 8, 10, 3], 30307230),
  (1, [6, 5, 8, 10, 3, 12], 2),
  (2, [], 32472000),
  (2, [3], 32472000),
  (2, [3, 0], 32472000),
  (2, [3, 0, 13], 32472000),
  (2, [3, 0, 13, 15], 32472000),
  (2, [3, 0, 13, 15, 6], 32472000),
  (2, [3, 0, 13, 15, 7], 32472000),
  (2, [3, 0, 13, 15, 7, 12], 2164800),
  (2, [6], 32472000),
  (2, [6, 8], 32472000),
  (2, [6, 9], 32472000),
  (2, [6, 9, 8], 32472000),
  (2, [6, 9, 8, 10], 32472000),
  (2, [6, 9, 8, 10, 3], 32472000),
  (2, [6, 9, 8, 10, 3, 0], 32472000),
  (2, [6, 9, 8, 10, 3, 0, 13], 32472000)
]
def allowed (n : Node) : Bool := n.a ≤ 4 && n.b ≤ 4 && table.any fun (t,w,m) => n.typ == t && n.tail == w && m.testBit (5*n.a+n.b)
def group (e : Nat × List Nat × Nat) : List Node := let (t,w,m) := e; (List.range 5).flatMap fun a => ((List.range 5).filter fun b => m.testBit (5*a+b)).map fun b => ⟨a,t,b,w⟩
def nodes : List Node := table.flatMap group
theorem nodes_len : nodes.length = 653 := by decide
theorem start_allowed : allowed ⟨0,0,0,[3]⟩ = true := by decide
theorem group0 : (group (0, [], 1082400)).all (checkBits allowed) = true := by decide
theorem group1 : (group (0, [3], 1082401)).all (checkBits allowed) = true := by decide
theorem group2 : (group (0, [3, 0], 1082401)).all (checkBits allowed) = true := by decide
theorem group3 : (group (0, [3, 0, 13], 1082401)).all (checkBits allowed) = true := by decide
theorem group4 : (group (0, [3, 0, 13, 15], 1082401)).all (checkBits allowed) = true := by decide
theorem group5 : (group (0, [3, 0, 13, 15, 6], 1082401)).all (checkBits allowed) = true := by decide
theorem group6 : (group (0, [3, 12], 1082401)).all (checkBits allowed) = true := by decide
theorem group7 : (group (0, [3, 12, 8], 1082401)).all (checkBits allowed) = true := by decide
theorem group8 : (group (0, [3, 12, 8, 3], 1082401)).all (checkBits allowed) = true := by decide
theorem group9 : (group (0, [3, 12, 8, 10], 1082401)).all (checkBits allowed) = true := by decide
theorem group10 : (group (0, [3, 12, 8, 10, 3], 1082401)).all (checkBits allowed) = true := by decide
theorem group11 : (group (0, [3, 12, 8, 10, 3, 0], 1082401)).all (checkBits allowed) = true := by decide
theorem group12 : (group (0, [3, 12, 8, 10, 3, 0, 13], 1082401)).all (checkBits allowed) = true := by decide
theorem group13 : (group (0, [3, 12, 13], 1082401)).all (checkBits allowed) = true := by decide
theorem group14 : (group (0, [3, 12, 13, 15], 1082401)).all (checkBits allowed) = true := by decide
theorem group15 : (group (0, [3, 12, 13, 15, 6], 1082401)).all (checkBits allowed) = true := by decide
theorem group16 : (group (0, [3, 12, 13, 15, 6, 5], 1082401)).all (checkBits allowed) = true := by decide
theorem group17 : (group (0, [3, 12, 13, 15, 6, 5, 8], 1082401)).all (checkBits allowed) = true := by decide
theorem group18 : (group (0, [3, 12, 13, 15, 6, 5, 9], 1082400)).all (checkBits allowed) = true := by decide
theorem group19 : (group (0, [3, 12, 13, 15, 6, 5, 9, 7], 1082400)).all (checkBits allowed) = true := by decide
theorem group20 : (group (0, [6], 1082400)).all (checkBits allowed) = true := by decide
theorem group21 : (group (0, [6, 8], 1082400)).all (checkBits allowed) = true := by decide
theorem group22 : (group (0, [6, 9], 1082400)).all (checkBits allowed) = true := by decide
theorem group23 : (group (0, [6, 9, 8], 1082400)).all (checkBits allowed) = true := by decide
theorem group24 : (group (0, [6, 9, 8, 10], 1082400)).all (checkBits allowed) = true := by decide
theorem group25 : (group (0, [6, 9, 8, 10, 3], 1082400)).all (checkBits allowed) = true := by decide
theorem group26 : (group (0, [6, 9, 8, 10, 3, 0], 1082400)).all (checkBits allowed) = true := by decide
theorem group27 : (group (0, [6, 9, 8, 10, 3, 0, 13], 1082400)).all (checkBits allowed) = true := by decide
theorem group28 : (group (1, [], 32472030)).all (checkBits allowed) = true := by decide
theorem group29 : (group (1, [3], 32472030)).all (checkBits allowed) = true := by decide
theorem group30 : (group (1, [3, 12], 32472030)).all (checkBits allowed) = true := by decide
theorem group31 : (group (1, [3, 12, 13], 32472030)).all (checkBits allowed) = true := by decide
theorem group32 : (group (1, [3, 12, 13, 15], 32472030)).all (checkBits allowed) = true := by decide
theorem group33 : (group (1, [3, 12, 13, 15, 6], 32472030)).all (checkBits allowed) = true := by decide
theorem group34 : (group (1, [3, 12, 13, 15, 6, 5], 32472030)).all (checkBits allowed) = true := by decide
theorem group35 : (group (1, [3, 12, 13, 15, 6, 5, 8], 32472030)).all (checkBits allowed) = true := by decide
theorem group36 : (group (1, [3, 13], 32472030)).all (checkBits allowed) = true := by decide
theorem group37 : (group (1, [6], 32472030)).all (checkBits allowed) = true := by decide
theorem group38 : (group (1, [6, 5], 30307230)).all (checkBits allowed) = true := by decide
theorem group39 : (group (1, [6, 5, 8], 30307230)).all (checkBits allowed) = true := by decide
theorem group40 : (group (1, [6, 5, 8, 10], 30307230)).all (checkBits allowed) = true := by decide
theorem group41 : (group (1, [6, 5, 8, 10, 2], 30307228)).all (checkBits allowed) = true := by decide
theorem group42 : (group (1, [6, 5, 8, 10, 3], 30307230)).all (checkBits allowed) = true := by decide
theorem group43 : (group (1, [6, 5, 8, 10, 3, 12], 2)).all (checkBits allowed) = true := by decide
theorem group44 : (group (2, [], 32472000)).all (checkBits allowed) = true := by decide
theorem group45 : (group (2, [3], 32472000)).all (checkBits allowed) = true := by decide
theorem group46 : (group (2, [3, 0], 32472000)).all (checkBits allowed) = true := by decide
theorem group47 : (group (2, [3, 0, 13], 32472000)).all (checkBits allowed) = true := by decide
theorem group48 : (group (2, [3, 0, 13, 15], 32472000)).all (checkBits allowed) = true := by decide
theorem group49 : (group (2, [3, 0, 13, 15, 6], 32472000)).all (checkBits allowed) = true := by decide
theorem group50 : (group (2, [3, 0, 13, 15, 7], 32472000)).all (checkBits allowed) = true := by decide
theorem group51 : (group (2, [3, 0, 13, 15, 7, 12], 2164800)).all (checkBits allowed) = true := by decide
theorem group52 : (group (2, [6], 32472000)).all (checkBits allowed) = true := by decide
theorem group53 : (group (2, [6, 8], 32472000)).all (checkBits allowed) = true := by decide
theorem group54 : (group (2, [6, 9], 32472000)).all (checkBits allowed) = true := by decide
theorem group55 : (group (2, [6, 9, 8], 32472000)).all (checkBits allowed) = true := by decide
theorem group56 : (group (2, [6, 9, 8, 10], 32472000)).all (checkBits allowed) = true := by decide
theorem group57 : (group (2, [6, 9, 8, 10, 3], 32472000)).all (checkBits allowed) = true := by decide
theorem group58 : (group (2, [6, 9, 8, 10, 3, 0], 32472000)).all (checkBits allowed) = true := by decide
theorem group59 : (group (2, [6, 9, 8, 10, 3, 0, 13], 32472000)).all (checkBits allowed) = true := by decide
theorem table_closed : table.all (fun e => (group e).all (checkBits allowed)) = true := by
  simp only [table, List.all_cons, List.all_nil, group0, group1, group2, group3, group4, group5, group6, group7, group8, group9, group10, group11, group12, group13, group14, group15, group16, group17, group18, group19, group20, group21, group22, group23, group24, group25, group26, group27, group28, group29, group30, group31, group32, group33, group34, group35, group36, group37, group38, group39, group40, group41, group42, group43, group44, group45, group46, group47, group48, group49, group50, group51, group52, group53, group54, group55, group56, group57, group58, group59, Bool.true_and]
theorem closed : nodes.all (checkBits allowed) = true := by
  simpa [nodes, List.all_flatMap] using table_closed
#print axioms nodes_len
#print axioms start_allowed
#print axioms closed

/-! ## Semantic closure theorem and small-square exclusion -/
open DominoSquare10 (Cell Move State)

theorem group_mem (n : Node) (t : Nat) (w : List Nat) (m : Nat) :
  n∈group (t,w,m) ↔ n.a<5 ∧ n.b<5 ∧ n.typ=t ∧ n.tail=w ∧ m.testBit (5*n.a+n.b)=true := by
  rcases n with ⟨a,u,b,v⟩
  simp only [group,List.mem_flatMap,List.mem_range,List.mem_map,List.mem_filter,Node.mk.injEq]
  constructor
  · rintro ⟨a',ha,b',⟨hb,hm⟩,rfl,rfl,rfl,rfl⟩
    exact ⟨ha,hb,rfl,rfl,hm⟩
  · rintro ⟨ha,hb,rfl,rfl,hm⟩
    exact ⟨a,ha,b,⟨hb,hm⟩,rfl,rfl,rfl,rfl⟩

theorem allowed_mem (n : Node) : allowed n=true ↔ n∈nodes := by
  unfold allowed nodes
  simp only [Bool.and_eq_true,decide_eq_true_eq,List.any_eq_true,List.mem_flatMap]
  constructor
  · rintro ⟨⟨ha,hb⟩,⟨⟨t,w,m⟩,he,h⟩⟩
    simp only [Bool.and_eq_true,beq_iff_eq] at h
    exact ⟨(t,w,m),he,(group_mem _ _ _ _).mpr ⟨by omega,by omega,h.1.1,h.1.2,h.2⟩⟩
  · rintro ⟨⟨t,w,m⟩,he,hn⟩
    obtain ⟨ha,hb,ht,hw,hm⟩ := (group_mem _ _ _ _).mp hn
    exact ⟨⟨by omega,by omega⟩,⟨(t,w,m),he,by simp [ht,hw,hm]⟩⟩

theorem labels_cycle (t : Nat) (l : Nat) (h : l∈cycle t) : l<16 := by
  unfold cycle at h
  split at h
  · simp [B] at h; omega
  · split at h
    · simp [C] at h; omega
    · simp at h

theorem labels_word (n : Node) (h : n.tail.all (· < 16)=true) (l : Nat) (hl : l∈word n) : l<16 := by
  simp only [word,List.mem_append,List.mem_flatten,List.mem_replicate] at hl
  rcases hl with (⟨ls,⟨_,rfl⟩,hmem⟩ | ⟨ls,⟨_,rfl⟩,hmem⟩) | ht
  · simp [A] at hmem; omega
  · exact labels_cycle _ _ hmem
  · exact of_decide_eq_true (List.all_eq_true.mp h l ht)

theorem checked (n : Node) (hn : allowed n=true) : checkBits allowed n=true :=
  List.all_eq_true.mp closed n ((allowed_mem n).mp hn)

theorem checked_parts (n : Node) (hn : allowed n=true) :
    validNode n=true ∧ (stateBits (word n)).ok=true ∧ goodBits (stateBits (word n))=true ∧
    (∀ l<16, interior (hmove (stateBits (word n)) l).1=true ∧ interior (hmove (stateBits (word n)) l).2=true) ∧
    (∀ l∈choicesBits (stateBits (word n)), goodBits (advanceBits (stateBits (word n)) l)=true →
       allowed (capped (word n++[l]))=true) := by
  have h := checked n hn
  simp only [checkBits,Bool.and_eq_true,List.all_eq_true,List.mem_range,Bool.or_eq_true,Bool.not_eq_true'] at h
  refine ⟨h.1.1.1.1,h.1.1.1.2,h.1.1.2,?_,?_⟩
  · intro l hl; exact h.1.2 l hl
  · intro l hl hg
    rcases h.2 l hl with hf | ha
    · rw [hg] at hf; contradiction
    · exact ha

theorem allowed_rep (n : Node) (hn : allowed n=true) : rep (stateBits (word n)) (state (word n)) := by
  obtain ⟨hv,hok,_,_,_⟩ := checked_parts n hn
  simp only [validNode,Bool.and_eq_true] at hv
  exact state_rep _ (labels_word n hv.1.1.2) hok

theorem allowed_tailBound (n : Node) (hn : allowed n=true) : tailBound n=true := by
  have h := (checked_parts n hn).1
  simp only [validNode,Bool.and_eq_true] at h
  exact h.2

-- The kernel-checked finite transition theorem uses the literal source rule.
-- No finite-board assumption occurs in Legal or in GoodGrid.
theorem finiteClosure (n : Node) (hn : allowed n=true) (l : Nat) (hl : l<16)
    (hlegal : DominoSquare10.Legal (state (word n)) (move (state (word n)) l))
    (hgood : GoodGrid (DominoSquare10.advance (state (word n)) (move (state (word n)) l))) :
    allowed (capped (word n++[l]))=true := by
  let s := stateBits (word n)
  let t := state (word n)
  have hr := allowed_rep n hn
  obtain ⟨_,_,_,hp,hc⟩ := checked_parts n hn
  have hchoice : l∈choicesBits s := (choicesBits_spec s t l hr).mpr ⟨hl,hlegal⟩
  obtain ⟨hx,hy⟩ := hp l hl
  have hra := advance_rep s t l hr hl hx hy
  have hg := (goodGrid_rep _ _ hra).mpr hgood
  exact hc l hchoice hg

def tooWide4 (S : List Cell) : Bool := S.any fun p => S.any fun q => (p.1-q.1).natAbs>3 || (p.2-q.2).natAbs>3

def smallCheck (n : Node) : Bool := if n.a==0 && n.b==0 && n.tail.length==7 then tooWide4 (state (word n)).occ else true

theorem allSmall : nodes.all smallCheck=true := by decide

theorem noSmallSquare (n : Node) (hn : allowed n=true) (ha : n.a=0) (hb : n.b=0) (ht : n.tail.length=7)
  (r c : Int) (hbox : ∀ p∈(state (word n)).occ, r≤p.1 ∧ p.1<r+4 ∧ c≤p.2 ∧ p.2<c+4) : False := by
  have h := List.all_eq_true.mp allSmall n ((allowed_mem n).mp hn)
  simp only [smallCheck,ha,hb,ht,beq_self_eq_true,Bool.true_and,ite_true] at h
  unfold tooWide4 at h
  obtain ⟨p,hp,q,hq,hw⟩ := by simpa only [List.any_eq_true] using h
  have h1 := hbox p hp
  have h2 := hbox q hq
  simp only [Bool.or_eq_true,decide_eq_true_eq] at hw
  omega

#print axioms allowed_mem
#print axioms allowed_tailBound
#print axioms finiteClosure
#print axioms noSmallSquare

end DominoClosure40
