import Std

/-! All-length local strategies for a single double-guesser on a low-hatness cycle.
The open-problem negative branches are not assumed as axioms here.
A path interior is a list of four-color (two-bit) hats. Each internal
vertex guesses from exactly its two adjacent hats. -/
namespace CzechCycle78
abbrev Bits := Bool × Bool
abbrev Three := Fin 3

set_option maxHeartbeats 4000000
set_option maxRecDepth 10000

def firstLeft (ps : List Bits) (r : Bool) : Bool :=
  match ps with
  | [] => r
  | p :: _ => p.1

def lastRight (l : Bool) (ps : List Bits) : Bool :=
  match ps with
  | [] => l
  | p :: rest => lastRight p.2 rest

def innerGuess (l r : Bool) : Bits := (!l, r)

def pathHit (l : Bool) (ps : List Bits) (r : Bool) : Prop :=
  match ps with
  | [] => False
  | p :: rest => p = innerGuess l (firstLeft rest r) ∨ pathHit p.2 rest r

/-- The recursive predicate is exactly a correct local guess at an actual interior vertex. -/
theorem pathHit_iff (l r : Bool) (ps : List Bits) :
    pathHit l ps r ↔
    ∃ (pre : List Bits) (p : Bits) (post : List Bits),
      ps = pre ++ p :: post ∧ p = innerGuess (lastRight l pre) (firstLeft post r) := by
  induction ps generalizing l with
  | nil => simp [pathHit]
  | cons p rest ih =>
    constructor
    · intro h
      rcases h with hp | ht
      · exact ⟨[], p, rest, rfl, hp⟩
      · rcases (ih p.2).mp ht with ⟨pre,q,post,he,hq⟩
        exact ⟨p :: pre,q,post,by simp [he],hq⟩
    · rintro ⟨pre,q,post,he,hq⟩
      cases pre with
      | nil =>
        simp at he
        rcases he with ⟨rfl,rfl⟩
        exact Or.inl hq
      | cons u us =>
        simp at he
        rcases he with ⟨rfl,he⟩
        exact Or.inr ((ih p.2).mpr ⟨us,q,post,he,hq⟩)

/-- If the first edge points right and the last edge points left,
there is an internal sink. This includes the empty-list boundary case. -/
theorem path_sink (l r : Bool) (ps : List Bits)
    (hl : l ≠ firstLeft ps r) (hr : lastRight l ps = r) :
    pathHit l ps r := by
  induction ps generalizing l with
  | nil => exact False.elim (hl hr)
  | cons p rest ih =>
    change l ≠ p.1 at hl
    have hb : p.1 = !l := by
      rcases p with ⟨a,b⟩
      cases l <;> cases a <;> simp_all
    by_cases h : p.2 = firstLeft rest r
    · exact Or.inl (Prod.ext hb h)
    · exact Or.inr (ih p.2 h hr)

def triBit (c : Three) : Bool := c == 1

def highTriBit (c : Three) : Bool := c == 2

def bitTri (b : Bool) : Three := if b then 1 else 0

def flipParity (p : Bits) : Bits := (p.1, !p.2)

def zero4 : Bits := (false,false)
def one4 : Bits := (true,true)

/-- Exactly two distinct colors, the complement of the omitted ternary color. -/
def threeGuess (o : Three) (j : Bool) : Three :=
  if o == 0 then (if j then 2 else 1)
  else if o == 1 then (if j then 2 else 0)
  else (if j then 1 else 0)

theorem threeGuess_cover : ∀ a o : Three,
    (∃ j : Bool, threeGuess o j = a) ↔ a ≠ o := by
  try simp only [Prod.forall]
  decide

theorem threeGuess_distinct : ∀ o : Three, threeGuess o false ≠ threeGuess o true := by
  try simp only [Prod.forall]
  decide

/-- A binary effective guess lifts to exactly two original four-color guesses. -/
def pairGuess (b j : Bool) : Bits := (b,j)

theorem pairGuess_cover : ∀ (a : Bits) (b : Bool),
    (∃ j : Bool, pairGuess b j = a) ↔ a.1 = b := by
  try simp only [Prod.forall]
  decide

theorem pairGuess_distinct : ∀ b : Bool, pairGuess b false ≠ pairGuess b true := by
  try simp only [Prod.forall]
  decide

/-! Case I: A has 3 colors, all other palettes can be 4. -/
def a3Omit (b z : Bits) : Three :=
  if b == zero4 || z == zero4 then 0
  else if b == one4 || z == one4 then 1 else 2

def a3BGuess (a : Three) (l : Bool) : Bits :=
  if a == 0 then zero4 else if a == 1 then one4 else (!l,l)

def a3ZGuess (r : Bool) (a : Three) : Bits :=
  if a == 0 then zero4 else if a == 1 then one4 else (!r,r)

theorem a3_boundary : ∀ (a : Three) (b z : Bits) (l r : Bool),
    a = a3Omit b z → b ≠ a3BGuess a l → z ≠ a3ZGuess r a →
    b.2 ≠ l ∧ r = z.1 := by
  try simp only [Prod.forall]
  decide

/-- Literal cycle A--B--(arbitrary middle)--Z--A, central h=3, g=2. -/
theorem a3_win (a : Three) (b z : Bits) (ps : List Bits) :
    (∃ j : Bool, threeGuess (a3Omit b z) j = a) ∨
    b = a3BGuess a (firstLeft ps z.1) ∨
    z = a3ZGuess (lastRight b.2 ps) a ∨ pathHit b.2 ps z.1 := by
  by_cases ha : a = a3Omit b z
  · by_cases hb : b = a3BGuess a (firstLeft ps z.1)
    · exact Or.inr (Or.inl hb)
    · by_cases hz : z = a3ZGuess (lastRight b.2 ps) a
      · exact Or.inr (Or.inr (Or.inl hz))
      · have h := a3_boundary a b z _ _ ha hb hz
        exact Or.inr (Or.inr (Or.inr (path_sink _ _ _ h.1 h.2)))
  · exact Or.inl ((threeGuess_cover a _).mpr ha)

/-! Case II: A has 4 colors, both immediate neighbors have 3. -/
def both3AGuess (b z : Three) : Bool := b == 0 || z == 0

def both3BGuess (a l : Bool) : Three :=
  if a then (if l then 2 else 1) else 0

def both3ZGuess (r a : Bool) : Three :=
  if a then (if r then 1 else 2) else 0

theorem both3_boundary : ∀ (a : Bool) (b z : Three) (l r : Bool),
    a ≠ both3AGuess b z → b ≠ both3BGuess a l → z ≠ both3ZGuess r a →
    highTriBit b ≠ l ∧ r = highTriBit z := by
  try simp only [Prod.forall]
  decide

/-- All arbitrary-length cycles with two ternary neighbors of a four-color double-guesser. -/
theorem both3_win (a : Bits) (b z : Three) (ps : List Bits) :
    (∃ j : Bool, pairGuess (both3AGuess b z) j = a) ∨
    b = both3BGuess a.1 (firstLeft ps (highTriBit z)) ∨
    z = both3ZGuess (lastRight (highTriBit b) ps) a.1 ∨
    pathHit (highTriBit b) ps (highTriBit z) := by
  by_cases ha : a.1 = both3AGuess b z
  · exact Or.inl ((pairGuess_cover a _).mpr ha)
  · by_cases hb : b = both3BGuess a.1 (firstLeft ps (highTriBit z))
    · exact Or.inr (Or.inl hb)
    · by_cases hz : z = both3ZGuess (lastRight (highTriBit b) ps) a.1
      · exact Or.inr (Or.inr (Or.inl hz))
      · have h := both3_boundary a.1 b z _ _ ha hb hz
        exact Or.inr (Or.inr (Or.inr (path_sink _ _ _ h.1 h.2)))

/-! Case III: consecutive ternary vertices B,C, other neighbor Z has four colors. -/
def mixedAGuess (b : Three) (z : Bits) : Bool :=
  if b == 0 then !z.2 else b == 1

def mixedBGuess (a : Bool) (c : Three) : Three :=
  if c == 0 then 0 else if a then 2 else 1

def mixedCGuess (b : Three) (l : Bool) : Three :=
  if b == 0 then (if l then 2 else 1) else 0

def mixedZGuess (r a : Bool) : Bits := (!r,a)

theorem mixed_boundary : ∀ (a : Bool) (b c : Three) (z : Bits) (l r : Bool),
    a ≠ mixedAGuess b z → b ≠ mixedBGuess a c →
    c ≠ mixedCGuess b l → z ≠ mixedZGuess r a →
    highTriBit c ≠ l ∧ r = z.1 := by
  try simp only [Prod.forall]
  decide

/-- A--B--C--(arbitrary middle)--Z--A, including empty middle. -/
theorem mixed_win (a : Bits) (b c : Three) (z : Bits) (ps : List Bits) :
    (∃ j : Bool, pairGuess (mixedAGuess b z) j = a) ∨
    b = mixedBGuess a.1 c ∨
    c = mixedCGuess b (firstLeft ps z.1) ∨
    z = mixedZGuess (lastRight (highTriBit c) ps) a.1 ∨
    pathHit (highTriBit c) ps z.1 := by
  by_cases ha : a.1 = mixedAGuess b z
  · exact Or.inl ((pairGuess_cover a _).mpr ha)
  · by_cases hb : b = mixedBGuess a.1 c
    · exact Or.inr (Or.inl hb)
    · by_cases hc : c = mixedCGuess b (firstLeft ps z.1)
      · exact Or.inr (Or.inr (Or.inl hc))
      · by_cases hz : z = mixedZGuess (lastRight (highTriBit c) ps) a.1
        · exact Or.inr (Or.inr (Or.inr (Or.inl hz)))
        · have h := mixed_boundary a.1 b c z _ _ ha hb hc hz
          exact Or.inr (Or.inr (Or.inr (Or.inr (path_sink _ _ _ h.1 h.2))))

/-! Case IV: four-color A,B,Z with two disjoint ternary pairs C,D and X,Y. -/
def a4Omits (a b z : Bits) : Prop :=
  if b = z then a = b ∨ a = flipParity b else a = b ∨ a = z

def a4CentralGuess (b z : Bits) (j : Bool) : Bits :=
  if b.1 == z.1 then (!b.1,j)
  else (j, !(if j == b.1 then b.2 else z.2))

theorem a4_cover : ∀ a b z : Bits,
    (∃ j : Bool, a4CentralGuess b z j = a) ↔ ¬a4Omits a b z := by
  simp only [Prod.forall,a4Omits]
  decide

theorem a4_distinct : ∀ b z : Bits,
    a4CentralGuess b z false ≠ a4CentralGuess b z true := by
  try simp only [Prod.forall]
  decide

def a4EndGuess (a : Bits) (c : Three) : Bits :=
  if c == bitTri a.2 then flipParity a else a

def a4OuterGuess (b : Bits) (d : Three) : Three :=
  if d == 2 then 2 else bitTri b.2

def a4DGuess (c : Three) (l : Bool) : Three :=
  if c == 2 then bitTri l else 2

def a4XGuess (r : Bool) (y : Three) : Three :=
  if y == 2 then bitTri (!r) else 2

theorem a4_left : ∀ (a b : Bits) (c d : Three) (l : Bool),
    (b = a ∨ b = flipParity a) →
    b ≠ a4EndGuess a c → c ≠ a4OuterGuess b d → d ≠ a4DGuess c l →
    b = flipParity a ∧ c = 2 ∧ d ≠ 2 ∧ triBit d ≠ l := by
  try simp only [Prod.forall]
  decide

theorem a4_right : ∀ (a z : Bits) (x y : Three) (r : Bool),
    (z = a ∨ z = flipParity a) →
    z ≠ a4EndGuess a y → y ≠ a4OuterGuess z x → x ≠ a4XGuess r y →
    z = flipParity a ∧ y = 2 ∧ x ≠ 2 ∧ r = triBit x := by
  try simp only [Prod.forall]
  decide

theorem a4_omit_cases : ∀ a b z : Bits, a4Omits a b z →
    b = a ∨ z = a ∨ (b = flipParity a ∧ z = flipParity a) := by
  simp only [Prod.forall,a4Omits]
  decide

theorem flip_ne : ∀ a : Bits, a ≠ flipParity a := by
  try simp only [Prod.forall]
  decide

/-- If all seven named local players fail, the remaining path must win. -/
theorem a4_middle (a b z : Bits) (c d x y : Three) (ps : List Bits)
    (ha : a4Omits a b z) (hb : b ≠ a4EndGuess a c) (hz : z ≠ a4EndGuess a y)
    (hc : c ≠ a4OuterGuess b d) (hy : y ≠ a4OuterGuess z x)
    (hd : d ≠ a4DGuess c (firstLeft ps (triBit x)))
    (hx : x ≠ a4XGuess (lastRight (triBit d) ps) y) :
    pathHit (triBit d) ps (triBit x) := by
  rcases a4_omit_cases a b z ha with h | h | ⟨h1,h2⟩
  · have hh := a4_left a b c d _ (Or.inl h) hb hc hd
    exact False.elim (flip_ne a (h.symm.trans hh.1))
  · have hh := a4_right a z x y _ (Or.inl h) hz hy hx
    exact False.elim (flip_ne a (h.symm.trans hh.1))
  · have hl := a4_left a b c d _ (Or.inr h1) hb hc hd
    have hr := a4_right a z x y _ (Or.inr h2) hz hy hx
    exact path_sink _ _ _ hl.2.2.2 hr.2.2.2

/-- Literal cycle A,B,C,D, middle..., X,Y,Z (all seven distinct).
The theorem is over every middle list, with no bound on its length. -/
theorem a4_win (a b z : Bits) (c d x y : Three) (ps : List Bits) :
    (∃ j : Bool, a4CentralGuess b z j = a) ∨
    b = a4EndGuess a c ∨ z = a4EndGuess a y ∨
    c = a4OuterGuess b d ∨ y = a4OuterGuess z x ∨
    d = a4DGuess c (firstLeft ps (triBit x)) ∨
    x = a4XGuess (lastRight (triBit d) ps) y ∨
    pathHit (triBit d) ps (triBit x) := by
  by_cases ha : a4Omits a b z
  · by_cases hb : b = a4EndGuess a c
    · exact Or.inr (Or.inl hb)
    · by_cases hz : z = a4EndGuess a y
      · exact Or.inr (Or.inr (Or.inl hz))
      · by_cases hc : c = a4OuterGuess b d
        · exact Or.inr (Or.inr (Or.inr (Or.inl hc)))
        · by_cases hy : y = a4OuterGuess z x
          · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hy))))
          · by_cases hd : d = a4DGuess c (firstLeft ps (triBit x))
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hd)))))
            · by_cases hx : x = a4XGuess (lastRight (triBit d) ps) y
              · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hx))))))
              · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (a4_middle a b z c d x y ps ha hb hz hc hy hd hx)))))))
  · exact Or.inl ((a4_cover a b z).mpr ha)

/-! Palette restriction for local deterministic guess functions, independent of graph.
Each guess has its own slot; padding coincident guesses is harmless. -/
def LocalStrategy (V : Type) (H : V → Type) (N : V → Type)
    (neighbor : (v : V) → N v → V) (budget : V → Nat) :=
  (v : V) → ((i : N v) → H (neighbor v i)) → Fin (budget v) → H v

def Winning {V : Type} {H : V → Type} {N : V → Type}
    {neighbor : (v : V) → N v → V} {budget : V → Nat}
    (s : LocalStrategy V H N neighbor budget) : Prop :=
  ∀ c : (v : V) → H v, ∃ (v : V) (j : Fin (budget v)),
    s v (fun i => c (neighbor v i)) j = c v

def restrictStrategy {V : Type} {H K : V → Type} {N : V → Type}
    {neighbor : (v : V) → N v → V} {budget : V → Nat}
    (s : LocalStrategy V H N neighbor budget)
    (embed : (v : V) → K v → H v) (project : (v : V) → H v → K v) :
    LocalStrategy V K N neighbor budget :=
  fun v view j => project v (s v (fun i => embed (neighbor v i) (view i)) j)

theorem winning_restrict {V : Type} {H K : V → Type} {N : V → Type}
    {neighbor : (v : V) → N v → V} {budget : V → Nat}
    (s : LocalStrategy V H N neighbor budget)
    (embed : (v : V) → K v → H v) (project : (v : V) → H v → K v)
    (leftInv : ∀ v (x : K v), project v (embed v x) = x)
    (hw : Winning s) : Winning (restrictStrategy s embed project) := by
  intro c
  obtain ⟨v,j,hv⟩ := hw (fun v => embed v (c v))
  exact ⟨v,j,by simp only [restrictStrategy, hv, leftInv]⟩

/-- Effective two-color strategy at a single vertex scales to four colors
by a pair of guesses, while all other local views use just the first bit.
The above explicit constructions already carry the full lifted colors. -/
theorem bit_lift_exact (a : Bits) (g : Bool) :
    (∃ j : Bool, pairGuess g j = a) ↔ a.1 = g := pairGuess_cover a g

#print axioms pathHit_iff
#print axioms path_sink
#print axioms threeGuess_cover
#print axioms threeGuess_distinct
#print axioms pairGuess_cover
#print axioms pairGuess_distinct
#print axioms a3_win
#print axioms both3_win
#print axioms mixed_win
#print axioms a4_cover
#print axioms a4_distinct
#print axioms a4_win
#print axioms winning_restrict
#print axioms bit_lift_exact
end CzechCycle78
