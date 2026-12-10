import Lean

/- Exact all-depth symbolic center certificate for the base-eight boundary of
   E(6,4,3;1/8). No finite-depth approximation is assumed. The real bridge
   (bounded carries, telescope, finite branching) is in the manuscript. -/
namespace CenterSafety92

abbrev Digit := Fin 5
abbrev Bit := Fin 2
abbrev Mask := Fin 4
abbrev PairCode := Fin 16
abbrev State := List PairCode

def val (d : Digit) : Int := [0,1,3,5,6][d.val]!
def carry (plus : Bool) (k : Bit) : Int :=
  if plus then (k.val : Int)-1 else (k.val : Int)
def has (m : Mask) (k : Bit) : Bool :=
  if k.val = 0 then m.val % 2 = 1 else m.val / 2 = 1

def bits (b0 b1 : Bool) : Mask :=
  if b0 then (if b1 then 3 else 1) else (if b1 then 2 else 0)

theorem has_bits (b0 b1 : Bool) (k : Bit) :
    has (bits b0 b1) k = (if k.val = 0 then b0 else b1) := by
  have hk : k = 0 ∨ k = 1 := by
    have h : k.val = 0 ∨ k.val = 1 := by omega
    rcases h with h | h
    · left; apply Fin.ext; exact h
    · right; apply Fin.ext; exact h
  rcases hk with h | h <;> subst k <;> cases b0 <;> cases b1 <;> decide

def moveTest (plus : Bool) (x e : Digit) (m : Mask) (k : Bit) : Bool :=
  (List.finRange 2).any fun c => has m c &&
    (List.finRange 5).any fun y =>
      decide (8 * carry plus c + val x + (if plus then val e else -val e) - val y = carry plus k)

def move (plus : Bool) (x e : Digit) (m : Mask) : Mask :=
  bits (moveTest plus x e m 0) (moveTest plus x e m 1)

theorem moveTest_spec (plus : Bool) (x e : Digit) (m : Mask) (k : Bit) :
    moveTest plus x e m k = true ↔ ∃ c : Bit, has m c = true ∧
      ∃ y : Digit, 8 * carry plus c + val x + (if plus then val e else -val e) - val y = carry plus k := by
  simp [moveTest, List.any_eq_true]

theorem move_spec (plus : Bool) (x e : Digit) (m : Mask) (k : Bit) :
    has (move plus x e m) k = true ↔ ∃ c : Bit, has m c = true ∧
      ∃ y : Digit, 8 * carry plus c + val x + (if plus then val e else -val e) - val y = carry plus k := by
  have hk : k = 0 ∨ k = 1 := by
    have h : k.val = 0 ∨ k.val = 1 := by omega
    rcases h with h | h
    · left; apply Fin.ext; exact h
    · right; apply Fin.ext; exact h
  rcases hk with h | h <;> subst k <;> simp only [move, has_bits] <;> change moveTest _ _ _ _ _ = true ↔ _ <;> exact moveTest_spec _ _ _ _ _

-- A path chooses the neighbor's digits, with bounded carries at each step.
inductive CarryPath (plus : Bool) : Bit → List (Digit × Digit) → Bit → Prop where
  | nil (c : Bit) : CarryPath plus c [] c
  | cons (c k f : Bit) (x e y : Digit) (w : List (Digit × Digit)) :
      8 * carry plus c + val x + (if plus then val e else -val e) - val y = carry plus k →
      CarryPath plus k w f → CarryPath plus c ((x,e)::w) f

def runMask (plus : Bool) (m : Mask) : List (Digit × Digit) → Mask
  | [] => m
  | (x,e)::w => runMask plus (move plus x e m) w

theorem runMask_spec (plus : Bool) (w : List (Digit × Digit)) (m : Mask) (k : Bit) :
    has (runMask plus m w) k = true ↔ ∃ c, has m c = true ∧ CarryPath plus c w k := by
  induction w generalizing m with
  | nil =>
    constructor
    · intro h; exact ⟨k,h,CarryPath.nil k⟩
    · rintro ⟨c,h,hp⟩; cases hp; exact h
  | cons p w ih =>
    rcases p with ⟨x,e⟩
    simp only [runMask, ih]
    constructor
    · rintro ⟨mid,hm,hp⟩
      obtain ⟨c,hc,y,hy⟩ := (move_spec plus x e m mid).mp hm
      exact ⟨c,hc,CarryPath.cons c mid k x e y w hy hp⟩
    · rintro ⟨c,hc,hp⟩
      cases hp with
      | cons _ mid _ _ _ y _ hy ht =>
        exact ⟨mid,(move_spec plus x e m mid).mpr ⟨c,hc,y,hy⟩,ht⟩

def pos (p : PairCode) : Mask := ⟨p.val % 4, Nat.mod_lt _ (by decide)⟩
def neg (p : PairCode) : Mask := ⟨p.val / 4, by omega⟩
def pair (p n : Mask) : PairCode := ⟨p.val + 4*n.val, by omega⟩

theorem pos_pair (p n : Mask) : pos (pair p n) = p := by
  apply Fin.ext; simp [pos,pair] <;> omega

theorem neg_pair (p n : Mask) : neg (pair p n) = n := by
  apply Fin.ext; simp [neg,pair] <;> omega

def movePair (p : PairCode) (x e : Digit) : PairCode :=
  pair (move true x e (pos p)) (move false x e (neg p))

def step (S : State) (e : Digit) : State :=
  (List.finRange 16).filter fun r => S.any fun p =>
    (List.finRange 5).any fun x => decide (movePair p x e = r)

theorem step_spec (S : State) (e : Digit) (r : PairCode) :
    r ∈ step S e ↔ ∃ p ∈ S, ∃ x : Digit, movePair p x e = r := by
  simp [step, List.any_eq_true]

inductive PairPath : PairCode → List Digit → PairCode → Prop where
  | nil (p : PairCode) : PairPath p [] p
  | cons (p r : PairCode) (x e : Digit) (es : List Digit) :
      PairPath (movePair p x e) es r → PairPath p (e::es) r

def runStates (S : State) : List Digit → State
  | [] => S
  | e::es => runStates (step S e) es

theorem runStates_spec (S : State) (es : List Digit) (r : PairCode) :
    r ∈ runStates S es ↔ ∃ p ∈ S, PairPath p es r := by
  induction es generalizing S with
  | nil =>
    constructor
    · intro h; exact ⟨r,h,PairPath.nil r⟩
    · rintro ⟨p,h,hp⟩; cases hp; exact h
  | cons e es ih =>
    simp only [runStates,ih]
    constructor
    · rintro ⟨mid,hm,hp⟩
      obtain ⟨p,hpS,x,hx⟩ := (step_spec S e mid).mp hm
      rw [← hx] at hp
      exact ⟨p,hpS,PairPath.cons p r x e es hp⟩
    · rintro ⟨p,hpS,hp⟩
      cases hp with
      | cons _ _ x _ _ ht =>
        exact ⟨movePair p x e,(step_spec S e _).mpr ⟨p,hpS,x,rfl⟩,ht⟩

-- Same adversarial x digits are used for both signs; the two masks never
-- get independently paired after quantification over x.
def runPair (p : PairCode) : List (Digit × Digit) → PairCode
  | [] => p
  | (x,e)::w => runPair (movePair p x e) w

theorem runPair_pos (p : PairCode) (w : List (Digit × Digit)) :
    pos (runPair p w) = runMask true (pos p) w := by
  induction w generalizing p with
  | nil => rfl
  | cons a w ih =>
    rcases a with ⟨x,e⟩
    simp only [runPair,runMask,ih,movePair,pos_pair]

theorem runPair_neg (p : PairCode) (w : List (Digit × Digit)) :
    neg (runPair p w) = runMask false (neg p) w := by
  induction w generalizing p with
  | nil => rfl
  | cons a w ih =>
    rcases a with ⟨x,e⟩
    simp only [runPair,runMask,ih,movePair,neg_pair]

theorem pairPath_spec (p r : PairCode) (es : List Digit) :
    PairPath p es r ↔ ∃ w : List (Digit × Digit), w.map Prod.snd = es ∧ runPair p w = r := by
  constructor
  · intro h
    induction h with
    | nil p => exact ⟨[],rfl,rfl⟩
    | cons p r x e es h ih =>
      obtain ⟨w,hw,hr⟩ := ih
      exact ⟨(x,e)::w,by simp [hw],hr⟩
  · rintro ⟨w,hw,hr⟩
    induction w generalizing p es r with
    | nil => simp [runPair] at hr; subst r; subst es; exact PairPath.nil p
    | cons a w ih =>
      rcases a with ⟨x,e⟩
      simp only [List.map_cons] at hw
      subst es
      exact PairPath.cons p r x e _ (ih _ _ _ rfl hr)

-- Initial masks from integer parts x0,e0 and allowed y0.
def startTest (A : List Int) (plus : Bool) (x0 e0 : Int) (k : Bit) : Bool :=
  A.any fun y0 => decide (x0 + (if plus then e0 else -e0) - y0 = carry plus k)
def startMask (A : List Int) (plus : Bool) (x0 e0 : Int) : Mask :=
  bits (startTest A plus x0 e0 0) (startTest A plus x0 e0 1)
def startPair (A : List Int) (x0 e0 : Int) : PairCode :=
  pair (startMask A true x0 e0) (startMask A false x0 e0)
def startState (A : List Int) (e0 : Int) : State :=
  (List.finRange 16).filter fun p => A.any fun x0 => decide (startPair A x0 e0 = p)

theorem startMask_spec (A : List Int) (plus : Bool) (x0 e0 : Int) (k : Bit) :
    has (startMask A plus x0 e0) k = true ↔ ∃ y0 ∈ A,
      x0 + (if plus then e0 else -e0) - y0 = carry plus k := by
  have hk : k = 0 ∨ k = 1 := by
    have h : k.val = 0 ∨ k.val = 1 := by omega
    rcases h with h | h
    · left; apply Fin.ext; exact h
    · right; apply Fin.ext; exact h
  rcases hk with h | h <;> subst k <;>
    simp [startMask,has_bits,startTest,List.any_eq_true]

theorem startState_spec (A : List Int) (e0 : Int) (p : PairCode) :
    p ∈ startState A e0 ↔ ∃ x0 ∈ A, startPair A x0 e0 = p := by
  simp [startState,List.any_eq_true]

-- A bad wordPrefix (pair 0) means both signs have no bounded carry path.
def Safe (S : State) : Prop := (0 : PairCode) ∉ S
instance (S : State) : Decidable (Safe S) := inferInstanceAs (Decidable ((0 : PairCode) ∉ S))

def tail (t : Nat → Digit) : Nat → Digit := fun i => t (i+1)
def wordPrefix (t : Nat → Digit) : Nat → List Digit
  | 0 => []
  | n+1 => t 0 :: wordPrefix (tail t) n

def Good (S : State) (t : Nat → Digit) : Prop := ∀ n, Safe (runStates S (wordPrefix t n))

theorem good_safe {S : State} {t : Nat → Digit} (h : Good S t) : Safe S := h 0

theorem good_tail {S : State} {t : Nat → Digit} (h : Good S t) :
    Good (step S (t 0)) (tail t) := fun n => h (n+1)

theorem good_cons {S : State} {t : Nat → Digit} (hs : Safe S)
    (ht : Good (step S (t 0)) (tail t)) : Good S t := by
  intro n; cases n with
  | zero => exact hs
  | succ n => exact ht n

def deadAt : Nat → State → Bool
  | 0,S => S.contains 0
  | n+1,S => (List.finRange 5).all fun e => deadAt n (step S e)

theorem dead_not_good (n : Nat) (S : State) (hd : deadAt n S = true) (t : Nat → Digit) : ¬ Good S t := by
  induction n generalizing S t with
  | zero =>
    intro h
    have hm : (0 : PairCode) ∈ S := by simpa [deadAt] using hd
    exact good_safe h hm
  | succ n ih =>
    intro h
    have hall : ∀ e : Digit, deadAt n (step S e) = true := by
      simpa [deadAt,List.all_eq_true] using hd
    exact ih _ (hall (t 0)) _ (good_tail h)

-- Exact quantifier bridge: zero masks are equivalent to no carry, and
-- pair 0 means no possible neighbor for the same fixed adversarial word.
theorem mask_nonzero (m : Mask) : m ≠ 0 ↔ ∃ k : Bit, has m k = true := by decide +revert

theorem pair_nonzero (p : PairCode) : p ≠ 0 ↔ pos p ≠ 0 ∨ neg p ≠ 0 := by decide +revert

theorem pair_path_nonzero (p : PairCode) (w : List (Digit × Digit)) :
    runPair p w ≠ 0 ↔
    (∃ c k : Bit, has (pos p) c = true ∧ CarryPath true c w k) ∨
    (∃ c k : Bit, has (neg p) c = true ∧ CarryPath false c w k) := by
  rw [pair_nonzero,runPair_pos,runPair_neg,mask_nonzero,mask_nonzero]
  constructor
  · intro h
    rcases h with ⟨k,hk⟩ | ⟨k,hk⟩
    · obtain ⟨c,hc,hp⟩ := (runMask_spec true w (pos p) k).mp hk
      exact Or.inl ⟨c,k,hc,hp⟩
    · obtain ⟨c,hc,hp⟩ := (runMask_spec false w (neg p) k).mp hk
      exact Or.inr ⟨c,k,hc,hp⟩
  · intro h
    rcases h with ⟨c,k,hc,hp⟩ | ⟨c,k,hc,hp⟩
    · exact Or.inl ⟨k,(runMask_spec true w (pos p) k).mpr ⟨c,hc,hp⟩⟩
    · exact Or.inr ⟨k,(runMask_spec false w (neg p) k).mpr ⟨c,hc,hp⟩⟩

-- A single finite word of x-digits is quantified over for both signs.
theorem finite_quantifiers (A : List Int) (e0 : Int) (es : List Digit) :
    Safe (runStates (startState A e0) es) ↔
      ∀ x0 ∈ A, ∀ w : List (Digit × Digit), w.map Prod.snd = es →
        ∃ plus : Bool, ∃ y0 ∈ A, ∃ c k : Bit,
          x0 + (if plus then e0 else -e0) - y0 = carry plus c ∧ CarryPath plus c w k := by
  constructor
  · intro hs x0 hx w hw
    let p := startPair A x0 e0
    have hp : p ∈ startState A e0 := (startState_spec A e0 p).mpr ⟨x0,hx,rfl⟩
    have hr : runPair p w ∈ runStates (startState A e0) es :=
      (runStates_spec _ _ _).mpr ⟨p,hp,(pairPath_spec _ _ _).mpr ⟨w,hw,rfl⟩⟩
    have hn : runPair p w ≠ 0 := fun h => hs (h ▸ hr)
    rcases (pair_path_nonzero p w).mp hn with ⟨c,k,hc,hp⟩ | ⟨c,k,hc,hp⟩
    · change has (pos (pair (startMask A true x0 e0) (startMask A false x0 e0))) c = true at hc
      rw [pos_pair] at hc
      obtain ⟨y0,hy,hq⟩ := (startMask_spec A true x0 e0 c).mp hc
      exact ⟨true,y0,hy,c,k,hq,hp⟩
    · change has (neg (pair (startMask A true x0 e0) (startMask A false x0 e0))) c = true at hc
      rw [neg_pair] at hc
      obtain ⟨y0,hy,hq⟩ := (startMask_spec A false x0 e0 c).mp hc
      exact ⟨false,y0,hy,c,k,hq,hp⟩
  · intro h hz
    obtain ⟨p,hp,hpath⟩ := (runStates_spec _ _ _).mp hz
    obtain ⟨x0,hx,hx0⟩ := (startState_spec A e0 p).mp hp
    obtain ⟨w,hw,hr⟩ := (pairPath_spec p 0 es).mp hpath
    obtain ⟨plus,y0,hy,c,k,hq,hc⟩ := h x0 hx w hw
    have hn : runPair p w ≠ 0 := by
      apply (pair_path_nonzero p w).mpr
      cases plus with
      | false =>
        apply Or.inr
        refine ⟨c,k,?_,hc⟩
        rw [← hx0]
        unfold startPair; rw [neg_pair]
        exact (startMask_spec A false x0 e0 c).mpr ⟨y0,hy,hq⟩
      | true =>
        apply Or.inl
        refine ⟨c,k,?_,hc⟩
        rw [← hx0]
        unfold startPair; rw [pos_pair]
        exact (startMask_spec A true x0 e0 c).mpr ⟨y0,hy,hq⟩
    exact hn hr

-- Elementary finite-choice compactness lemma. If a finite list supplies
-- witnesses for arbitrarily long compatible prefixes, one witness works
-- at all depths. This supplies a formal finitely branching path theorem.
theorem finite_forever {α : Type} (L : List α) (P : Nat → α → Prop)
    (mono : ∀ m n, m ≤ n → ∀ a, P n a → P m a)
    (h : ∀ n, ∃ a ∈ L, P n a) : ∃ a ∈ L, ∀ n, P n a := by
  classical
  induction L with
  | nil => obtain ⟨a,ha,_⟩ := h 0; simp at ha
  | cons a L ih =>
    by_cases ha : ∀ n, P n a
    · exact ⟨a,by simp,ha⟩
    · simp only [Classical.not_forall] at ha
      obtain ⟨m,hm⟩ := ha
      have hL : ∀ n, ∃ b ∈ L, P n b := by
        intro n
        obtain ⟨b,hb,hp⟩ := h (m+n)
        simp only [List.mem_cons] at hb
        rcases hb with hab | hb
        · subst b; exact False.elim (hm (mono m (m+n) (by omega) a hp))
        · exact ⟨b,hb,mono n (m+n) (by omega) b hp⟩
      obtain ⟨b,hb,hp⟩ := ih hL
      exact ⟨b,by simp [hb],hp⟩

def relation (plus : Bool) (x e y : Digit) (c k : Bit) : Prop :=
  8 * carry plus c + val x + (if plus then val e else -val e) - val y = carry plus k

def pairedWord (x t : Nat → Digit) : Nat → Nat → List (Digit × Digit)
  | 0,_ => []
  | n+1,i => (x i,t i)::pairedWord x t n (i+1)

def Can (plus : Bool) (x t : Nat → Digit) : Nat → Nat → Bit → Prop
  | 0,_,_ => True
  | n+1,i,c => ∃ k : Bit, ∃ y : Digit, relation plus (x i) (t i) y c k ∧ Can plus x t n (i+1) k

theorem can_path (plus : Bool) (x t : Nat → Digit) (n i : Nat) (c : Bit) :
    Can plus x t n i c ↔ ∃ k, CarryPath plus c (pairedWord x t n i) k := by
  induction n generalizing i c with
  | zero =>
    constructor
    · intro _; exact ⟨c,CarryPath.nil c⟩
    · intro _; exact True.intro
  | succ n ih =>
    constructor
    · rintro ⟨k,y,hq,hc⟩
      obtain ⟨f,hp⟩ := (ih (i+1) k).mp hc
      exact ⟨f,CarryPath.cons c k f (x i) (t i) y (pairedWord x t n (i+1)) hq hp⟩
    · rintro ⟨f,hp⟩
      change CarryPath plus c ((x i,t i)::pairedWord x t n (i+1)) f at hp
      cases hp with
      | cons _ k _ _ _ y _ hq hp => exact ⟨k,y,hq,(ih (i+1) k).mpr ⟨f,hp⟩⟩

theorem can_nested (plus : Bool) (x t : Nat → Digit) (n i : Nat) (c : Bit) :
    Can plus x t (n+1) i c → Can plus x t n i c := by
  induction n generalizing i c with
  | zero => intro _; exact True.intro
  | succ n ih =>
    rintro ⟨k,y,hq,hc⟩
    exact ⟨k,y,hq,ih (i+1) k hc⟩

theorem can_mono (plus : Bool) (x t : Nat → Digit) (m n : Nat) (h : m ≤ n) (i : Nat) (c : Bit) :
    Can plus x t n i c → Can plus x t m i c := by
  induction n with
  | zero =>
    have hm : m = 0 := by omega
    subst m
    exact id
  | succ n ih =>
    intro hc
    by_cases hm : m = n+1
    · subst m; exact hc
    · exact ih (by omega) (can_nested plus x t n i c hc)

def Forever (plus : Bool) (x t : Nat → Digit) (i : Nat) (c : Bit) : Prop :=
  ∀ n, Can plus x t n i c

theorem forever_next (plus : Bool) (x t : Nat → Digit) (i : Nat) (c : Bit)
    (h : Forever plus x t i c) : ∃ k : Bit, ∃ y : Digit,
      relation plus (x i) (t i) y c k ∧ Forever plus x t (i+1) k := by
  have hw : ∀ n, ∃ k ∈ List.finRange 2,
      (∃ y : Digit, relation plus (x i) (t i) y c k) ∧ Can plus x t n (i+1) k := by
    intro n
    obtain ⟨k,y,hq,hc⟩ := h (n+1)
    exact ⟨k,by simp,⟨y,hq⟩,hc⟩
  obtain ⟨k,_,hk⟩ := finite_forever (List.finRange 2)
    (fun n k => (∃ y : Digit, relation plus (x i) (t i) y c k) ∧ Can plus x t n (i+1) k)
    (fun m n h k hp => ⟨hp.1,can_mono plus x t m n h (i+1) k hp.2⟩) hw
  obtain ⟨y,hy⟩ := (hk 0).1
  exact ⟨k,y,hy,fun n => (hk n).2⟩

noncomputable def nextCarry (plus : Bool) (x t : Nat → Digit) (i : Nat)
    (c : {c : Bit // Forever plus x t i c}) : {k : Bit // Forever plus x t (i+1) k} :=
  ⟨Classical.choose (forever_next plus x t i c.val c.property),
    (Classical.choose_spec (Classical.choose_spec (forever_next plus x t i c.val c.property))).2⟩

noncomputable def foreverStream (plus : Bool) (x t : Nat → Digit) (c : Bit)
    (h : Forever plus x t 0 c) : (i : Nat) → {k : Bit // Forever plus x t i k}
  | 0 => ⟨c,h⟩
  | i+1 => nextCarry plus x t i (foreverStream plus x t c h i)

theorem forever_stream (plus : Bool) (x t : Nat → Digit) (c : Bit) (h : Forever plus x t 0 c) :
    ∃ cs : Nat → Bit, ∃ ys : Nat → Digit, cs 0 = c ∧
      ∀ i, relation plus (x i) (t i) (ys i) (cs i) (cs (i+1)) := by
  let cs := foreverStream plus x t c h
  have he : ∀ i, ∃ y : Digit, relation plus (x i) (t i) y (cs i).val (cs (i+1)).val := by
    intro i
    change ∃ y : Digit, relation plus (x i) (t i) y (cs i).val (nextCarry plus x t i (cs i)).val
    exact ⟨Classical.choose (Classical.choose_spec (forever_next plus x t i (cs i).val (cs i).property)),
      (Classical.choose_spec (Classical.choose_spec (forever_next plus x t i (cs i).val (cs i).property))).1⟩
  exact ⟨fun i => (cs i).val,fun i => Classical.choose (he i),rfl,fun i => Classical.choose_spec (he i)⟩

theorem pairedWord_snd (x t : Nat → Digit) (n i : Nat) :
    (pairedWord x t n i).map Prod.snd = wordPrefix (fun k => t (i+k)) n := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    simp only [pairedWord,List.map_cons,wordPrefix,ih,Nat.add_zero]
    congr 1
    congr 1
    funext k
    unfold tail
    congr 1
    omega

def SymbolicNeighbor (A : List Int) (e0 x0 : Int) (t x : Nat → Digit) : Prop :=
  ∃ plus : Bool, ∃ y0 ∈ A, ∃ cs : Nat → Bit, ∃ ys : Nat → Digit,
    x0 + (if plus then e0 else -e0) - y0 = carry plus (cs 0) ∧
    ∀ i, relation plus (x i) (t i) (ys i) (cs i) (cs (i+1))

theorem good_symbolic_neighbor (A : List Int) (e0 : Int) (t : Nat → Digit)
    (h : Good (startState A e0) t) (x0 : Int) (hx : x0 ∈ A) (x : Nat → Digit) :
    SymbolicNeighbor A e0 x0 t x := by
  let L : List (Bool × Bit) := [(false,0),(false,1),(true,0),(true,1)]
  have hL : ∀ p : Bool × Bit, p ∈ L := by
    rintro ⟨s,c⟩
    cases s <;> have hc : c = 0 ∨ c = 1 := by
      have hc : c.val = 0 ∨ c.val = 1 := by omega
      rcases hc with h0 | h1
      · left; apply Fin.ext; exact h0
      · right; apply Fin.ext; exact h1
    all_goals rcases hc with hc | hc <;> subst c <;> decide
  let P := fun n (p : Bool × Bit) =>
    (∃ y0 ∈ A, x0 + (if p.1 then e0 else -e0) - y0 = carry p.1 p.2) ∧ Can p.1 x t n 0 p.2
  have hh : ∀ n, ∃ p ∈ L, P n p := by
    intro n
    have hm : (pairedWord x t n 0).map Prod.snd = wordPrefix t n := by
      simpa using pairedWord_snd x t n 0
    obtain ⟨s,y0,hy,c,k,hq,hp⟩ := (finite_quantifiers A e0 (wordPrefix t n)).mp (h n) x0 hx _ hm
    exact ⟨(s,c),hL _,⟨y0,hy,hq⟩,(can_path s x t n 0 c).mpr ⟨k,hp⟩⟩
  obtain ⟨p,_,hp⟩ := finite_forever L P
    (fun m n h p hp => ⟨hp.1,can_mono p.1 x t m n h 0 p.2 hp.2⟩) hh
  obtain ⟨y0,hy,hq⟩ := (hp 0).1
  obtain ⟨cs,ys,hc,hs⟩ := forever_stream p.1 x t p.2 (fun n => (hp n).2)
  refine ⟨p.1,y0,hy,cs,ys,?_,hs⟩
  rw [hc]; exact hq

theorem pairedWord_tail (x t : Nat → Digit) (n i : Nat) :
    pairedWord x t n (i+1) = pairedWord (tail x) (tail t) n i := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    simp only [pairedWord,tail]
    rw [ih (i+1)]

def prepend (d : Digit) (x : Nat → Digit) : Nat → Digit
  | 0 => d
  | i+1 => x i

theorem tail_prepend (d : Digit) (x : Nat → Digit) : tail (prepend d x) = x := rfl

theorem extend_finite_word (t : Nat → Digit) (n : Nat) (w : List (Digit × Digit))
    (hw : w.map Prod.snd = wordPrefix t n) : ∃ x : Nat → Digit, pairedWord x t n 0 = w := by
  induction n generalizing t w with
  | zero =>
    cases w with
    | nil => exact ⟨fun _ => 0,rfl⟩
    | cons a w => simp [wordPrefix] at hw
  | succ n ih =>
    cases w with
    | nil => simp [wordPrefix] at hw
    | cons a w =>
      rcases a with ⟨d,e⟩
      simp only [List.map_cons,wordPrefix,List.cons.injEq] at hw
      obtain ⟨x,hx⟩ := ih (tail t) w hw.2
      refine ⟨prepend d x,?_⟩
      simp only [pairedWord,prepend,pairedWord_tail,tail_prepend,hx]
      rw [hw.1]

theorem stream_can (plus : Bool) (x t : Nat → Digit) (cs : Nat → Bit) (ys : Nat → Digit)
    (hs : ∀ i, relation plus (x i) (t i) (ys i) (cs i) (cs (i+1))) (n i : Nat) :
    Can plus x t n i (cs i) := by
  induction n generalizing i with
  | zero => exact True.intro
  | succ n ih => exact ⟨cs (i+1),ys i,hs i,ih (i+1)⟩

-- Full equivalence: the exact safety condition is the universal real-digit
-- neighbor statement, with one sign and one compatible infinite y word.
theorem symbolic_center_iff (A : List Int) (e0 : Int) (t : Nat → Digit) :
    Good (startState A e0) t ↔ ∀ x0 ∈ A, ∀ x : Nat → Digit, SymbolicNeighbor A e0 x0 t x := by
  constructor
  · intro h x0 hx x; exact good_symbolic_neighbor A e0 t h x0 hx x
  · intro h n
    apply (finite_quantifiers A e0 (wordPrefix t n)).mpr
    intro x0 hx w hw
    obtain ⟨x,he⟩ := extend_finite_word t n w hw
    obtain ⟨s,y0,hy,cs,ys,hq,hs⟩ := h x0 hx x
    obtain ⟨k,hp⟩ := (can_path s x t n 0 (cs 0)).mp (stream_can s x t cs ys hs n 0)
    rw [he] at hp
    exact ⟨s,y0,hy,cs 0,k,hq,hp⟩

-- Concrete state tables. Fin 5 digit indices 0,1,2,3,4 encode 0,1,3,5,6.
def C0 : State := [6]
def Z : State := [6,7,14]
def K0 : State := [7,14]
def K1 : State := [2,4]
def R : State := [2,3,4,12]
def F : State := [2,3,4,5,7,10,12,14]
def G : State := [2,3,4,6,7,12,14]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem concrete_starts : startState [0] 0 = C0 ∧ startState [0,1] 0 = K0 ∧ startState [0,1] 1 = K1 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem zero_loops : step Z 0 = Z ∧ step R 0 = R ∧ step G 0 = G := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem initial_moves : step C0 0 = Z ∧ step K0 0 = Z ∧ step K0 3 = F ∧ step F 0 = G ∧ step K1 0 = R := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem safe_states : Safe C0 ∧ Safe Z ∧ Safe K0 ∧ Safe K1 ∧ Safe R ∧ Safe F ∧ Safe G := by decide

-- All other digits force an actual bad wordPrefix immediately or after one
-- further arbitrary digit. No infinite continuation from such a state.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem forbidden_C0 : ∀ e : Digit, e ≠ 0 → deadAt 1 (step C0 e) = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem forbidden_Z : ∀ e : Digit, e ≠ 0 → deadAt 1 (step Z e) = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem forbidden_K0 : ∀ e : Digit, e ≠ 0 → e ≠ 3 → deadAt 1 (step K0 e) = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem forbidden_K1 : ∀ e : Digit, e ≠ 0 → deadAt 0 (step K1 e) = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem forbidden_R : ∀ e : Digit, e ≠ 0 → deadAt 0 (step R e) = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem forbidden_F : ∀ e : Digit, e ≠ 0 → deadAt 0 (step F e) = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem forbidden_G : ∀ e : Digit, e ≠ 0 → deadAt 0 (step G e) = true := by decide

-- Unbounded stream consequences, not a bounded-word search.
theorem good_head_zero {S : State} {t : Nat → Digit} {n : Nat}
    (forbid : ∀ e : Digit, e ≠ 0 → deadAt n (step S e) = true)
    (h : Good S t) : t 0 = 0 := by
  by_cases hn : t 0 = 0
  · exact hn
  · exact False.elim (dead_not_good n _ (forbid _ hn) _ (good_tail h))

theorem good_zero_loop {S : State} {t : Nat → Digit} {depth : Nat}
    (hl : step S 0 = S)
    (forbid : ∀ e : Digit, e ≠ 0 → deadAt depth (step S e) = true)
    (h : Good S t) : ∀ n, t n = 0 := by
  intro n
  induction n generalizing t with
  | zero => exact good_head_zero forbid h
  | succ n ih =>
    have he := good_head_zero forbid h
    have ht := good_tail h
    rw [he,hl] at ht
    exact ih ht

theorem good_zero_loop_reverse {S : State} {t : Nat → Digit}
    (hs : Safe S) (hl : step S 0 = S) (hz : ∀ n, t n = 0) : Good S t := by
  intro n
  induction n generalizing t with
  | zero => exact hs
  | succ n ih =>
    change Safe (runStates (step S (t 0)) (wordPrefix (tail t) n))
    rw [hz 0,hl]
    exact ih (fun i => hz (i+1))

theorem good_C0 (t : Nat → Digit) : Good C0 t ↔ ∀ n, t n = 0 := by
  constructor
  · intro h
    have h0 := good_head_zero forbidden_C0 h
    have ht := good_tail h
    rw [h0,initial_moves.1] at ht
    intro n; cases n with
    | zero => exact h0
    | succ n => exact good_zero_loop zero_loops.1 forbidden_Z ht n
  · intro hz
    apply good_cons safe_states.1
    rw [hz 0,initial_moves.1]
    exact good_zero_loop_reverse safe_states.2.1 zero_loops.1 (fun i => hz (i+1))

theorem good_K1 (t : Nat → Digit) : Good K1 t ↔ ∀ n, t n = 0 := by
  constructor
  · intro h
    have h0 := good_head_zero forbidden_K1 h
    have ht := good_tail h
    rw [h0,initial_moves.2.2.2.2] at ht
    intro n; cases n with
    | zero => exact h0
    | succ n => exact good_zero_loop zero_loops.2.1 forbidden_R ht n
  · intro hz
    apply good_cons safe_states.2.2.2.1
    rw [hz 0,initial_moves.2.2.2.2]
    exact good_zero_loop_reverse safe_states.2.2.2.2.1 zero_loops.2.1 (fun i => hz (i+1))

theorem good_F (t : Nat → Digit) : Good F t ↔ ∀ n, t n = 0 := by
  constructor
  · intro h
    have h0 := good_head_zero forbidden_F h
    have ht := good_tail h
    rw [h0,initial_moves.2.2.2.1] at ht
    intro n; cases n with
    | zero => exact h0
    | succ n => exact good_zero_loop zero_loops.2.2 forbidden_G ht n
  · intro hz
    apply good_cons safe_states.2.2.2.2.2.1
    rw [hz 0,initial_moves.2.2.2.1]
    exact good_zero_loop_reverse safe_states.2.2.2.2.2.2 zero_loops.2.2 (fun i => hz (i+1))

theorem good_K0 (t : Nat → Digit) : Good K0 t ↔
    (t 0 = 0 ∨ t 0 = 3) ∧ ∀ n, t (n+1) = 0 := by
  constructor
  · intro h
    have h0 : t 0 = 0 ∨ t 0 = 3 := by
      by_cases h0 : t 0 = 0
      · exact Or.inl h0
      by_cases h3 : t 0 = 3
      · exact Or.inr h3
      exact False.elim (dead_not_good 1 _ (forbidden_K0 _ h0 h3) _ (good_tail h))
    refine ⟨h0,?_⟩
    have ht := good_tail h
    rcases h0 with h0 | h3
    · rw [h0,initial_moves.2.1] at ht
      exact good_zero_loop zero_loops.1 forbidden_Z ht
    · rw [h3,initial_moves.2.2.1] at ht
      exact (good_F _).mp ht
  · rintro ⟨h0,hz⟩
    apply good_cons safe_states.2.2.1
    rcases h0 with h0 | h3
    · rw [h0,initial_moves.2.1]
      exact good_zero_loop_reverse safe_states.2.1 zero_loops.1 hz
    · rw [h3,initial_moves.2.2.1]
      exact (good_F _).mpr hz

-- Literal input integer-part lists, not an assumed abstract automaton.
theorem literal_single (t : Nat → Digit) : Good (startState [0] 0) t ↔ ∀ n, t n = 0 := by
  rw [concrete_starts.1]; exact good_C0 t

theorem literal_double_zero (t : Nat → Digit) : Good (startState [0,1] 0) t ↔
    (t 0 = 0 ∨ t 0 = 3) ∧ ∀ n, t (n+1) = 0 := by
  rw [concrete_starts.2.1]; exact good_K0 t

theorem literal_double_one (t : Nat → Digit) : Good (startState [0,1] 1) t ↔ ∀ n, t n = 0 := by
  rw [concrete_starts.2.2]; exact good_K1 t

theorem symbolic_single (t : Nat → Digit) :
    (∀ x0 ∈ ([0] : List Int), ∀ x : Nat → Digit, SymbolicNeighbor [0] 0 x0 t x) ↔ ∀ n, t n = 0 := by
  rw [← symbolic_center_iff]; exact literal_single t

theorem symbolic_double_zero (t : Nat → Digit) :
    (∀ x0 ∈ ([0,1] : List Int), ∀ x : Nat → Digit, SymbolicNeighbor [0,1] 0 x0 t x) ↔
    (t 0 = 0 ∨ t 0 = 3) ∧ ∀ n, t (n+1) = 0 := by
  rw [← symbolic_center_iff]; exact literal_double_zero t

theorem symbolic_double_one (t : Nat → Digit) :
    (∀ x0 ∈ ([0,1] : List Int), ∀ x : Nat → Digit, SymbolicNeighbor [0,1] 1 x0 t x) ↔ ∀ n, t n = 0 := by
  rw [← symbolic_center_iff]; exact literal_double_one t

#print axioms move_spec
#print axioms runMask_spec
#print axioms step_spec
#print axioms runStates_spec
#print axioms runPair_pos
#print axioms runPair_neg
#print axioms pairPath_spec
#print axioms startMask_spec
#print axioms startState_spec
#print axioms dead_not_good
#print axioms finite_quantifiers
#print axioms finite_forever
#print axioms forever_next
#print axioms forever_stream
#print axioms good_symbolic_neighbor
#print axioms symbolic_center_iff
#print axioms concrete_starts
#print axioms zero_loops
#print axioms initial_moves
#print axioms forbidden_C0
#print axioms forbidden_Z
#print axioms forbidden_K0
#print axioms forbidden_K1
#print axioms forbidden_R
#print axioms forbidden_F
#print axioms forbidden_G
#print axioms literal_single
#print axioms literal_double_zero
#print axioms literal_double_one
#print axioms symbolic_single
#print axioms symbolic_double_zero
#print axioms symbolic_double_one

end CenterSafety92
