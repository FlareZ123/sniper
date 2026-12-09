import Std

namespace JointGreenCover62
set_option maxHeartbeats 800000
set_option linter.unusedSimpArgs false
set_option linter.constructorNameAsVariable false

/-- External tokens: B chooses a green slot; Y chooses this center;
    X is one parity-repair clone. -/
inductive Port where
  | b | y | x | vacant
  deriving DecidableEq, Repr

abbrev Counts := Nat × Nat × Nat

def countPorts (ps : List Port) : Counts :=
  (ps.count .b, ps.count .y, ps.count .x)

def byPorts : List Port := [.b, .y]
def yx : List Port := [.y, .x]
def bOpt : List Port := [.b, .vacant]
def byx : List Port := [.b, .y, .x]

/-- Each row gives the exterior options at slots left after the chosen
    internal matching. Required slots cannot be vacant. The three strict-odd
    slots are S1,S2,P, internal edge S2-P. The four strict-even slots
    S1,S2,P,Q have internal edges P-Q and S2-Q, sharing Q. -/
def oddSlots : List (List (List Port)) :=
  [[byPorts], [byPorts, byPorts, yx]]

def evenSlots : List (List (List Port)) :=
  [[byPorts, byPorts], [byPorts, yx], [byPorts, byPorts, yx, [.y]]]

/-- Conditional parity gadget S1,S2,P, S1/P required, S2 optional.
    Internal edge S2-P; S2 is not a Y port. -/
def condSlots : List (List (List Port)) :=
  [[byPorts], [byPorts, bOpt, [.y]]]

/-- Loose gadgets: independent optional singleton outlets for remaining Ys. -/
def looseSlots : List (List (List Port)) := [[byPorts, byx]]
def goodSlots : List (List (List Port)) := [[byPorts, bOpt]]

def allChoices : List (List Port) → List (List Port)
  | [] => [[]]
  | xs :: xss => xs.flatMap (fun x => (allChoices xss).map (fun ys => x :: ys))

def patterns (ss : List (List (List Port))) : List Counts :=
  (ss.flatMap allChoices).map countPorts

/-- Local paired Y outlets use 2k distinct Y tokens. These patterns count
    precisely the external singles, so y is unbounded, not a census bound. -/
def PairFit (ss : List (List (List Port))) (b y x : Nat) : Prop :=
  ∃ (p : Counts), p ∈ patterns ss ∧
    p.1 = b ∧ p.2.1 ≤ y ∧ (y-p.2.1)%2 = 0 ∧ p.2.2 = x

/-- Optional singleton Y outlets allow every remaining Y independently. -/
def FreeFit (ss : List (List (List Port))) (b y x : Nat) : Prop :=
  ∃ (p : Counts), p ∈ patterns ss ∧ p.1 = b ∧ p.2.1 ≤ y ∧ p.2.2 = x

theorem pairs_iff (y s : Nat) : s ≤ y ∧ (y-s)%2 = 0 ↔ ∃ k : Nat, s+2*k=y := by
  constructor
  · intro h
    exact ⟨(y-s)/2, by omega⟩
  · rintro ⟨k,h⟩
    omega

theorem oddPatterns : patterns oddSlots = [(1, 0, 0), (0, 1, 0), (2, 1, 0), (2, 0, 1), (1, 2, 0), (1, 1, 1), (1, 2, 0), (1, 1, 1), (0, 3, 0), (0, 2, 1)] := by decide
theorem evenPatterns : patterns evenSlots = [(2, 0, 0), (1, 1, 0), (1, 1, 0), (0, 2, 0), (1, 1, 0), (1, 0, 1), (0, 2, 0), (0, 1, 1), (2, 2, 0), (2, 1, 1), (1, 3, 0), (1, 2, 1), (1, 3, 0), (1, 2, 1), (0, 4, 0), (0, 3, 1)] := by decide
theorem condPatterns : patterns condSlots = [(1, 0, 0), (0, 1, 0), (2, 1, 0), (1, 1, 0), (1, 2, 0), (0, 2, 0)] := by decide
theorem loosePatterns : patterns looseSlots = [(2, 0, 0), (1, 1, 0), (1, 0, 1), (1, 1, 0), (0, 2, 0), (0, 1, 1)] := by decide
theorem goodPatterns : patterns goodSlots = [(2, 0, 0), (1, 0, 0), (1, 1, 0), (0, 1, 0)] := by decide

theorem odd_exact (b y x : Nat) : PairFit oddSlots b y x ↔
    b ≤ 2 ∧ x ≤ 1 ∧ 1 ≤ b+y ∧ (b+y+x)%2 = 1 := by
  constructor
  · rintro ⟨p,h,hb,hy,hp,hx⟩
    rw [oddPatterns] at h
    simp only [List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with h | h | h | h | h | h | h | h | h | h <;> subst p <;> simp only [Prod.fst, Prod.snd] at * <;> omega
  · rintro ⟨hb,hx,hn,hp⟩
    by_cases h0 : x = 0
    · by_cases hb0 : b = 0
      · refine ⟨(0,1,0), ?_, ?_, ?_, ?_, ?_⟩ <;> first | (rw [oddPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
      · by_cases hb1 : b = 1
        · refine ⟨(1,0,0), ?_, ?_, ?_, ?_, ?_⟩ <;> first | (rw [oddPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
        · refine ⟨(2,1,0), ?_, ?_, ?_, ?_, ?_⟩ <;> first | (rw [oddPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
    · by_cases hb0 : b = 0
      · refine ⟨(0,2,1), ?_, ?_, ?_, ?_, ?_⟩ <;> first | (rw [oddPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
      · by_cases hb1 : b = 1
        · refine ⟨(1,1,1), ?_, ?_, ?_, ?_, ?_⟩ <;> first | (rw [oddPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
        · refine ⟨(2,0,1), ?_, ?_, ?_, ?_, ?_⟩ <;> first | (rw [oddPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)

theorem even_exact (b y x : Nat) : PairFit evenSlots b y x ↔
    b ≤ 2 ∧ x ≤ 1 ∧ 1 ≤ b+y ∧ (b+y+x)%2 = 0 := by
  constructor
  · rintro ⟨p,h,hb,hy,hp,hx⟩
    rw [evenPatterns] at h
    simp only [List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h <;> subst p <;> simp only [Prod.fst, Prod.snd] at * <;> omega
  · intro h
    rcases h with ⟨hb,hx,hn,hp⟩
    by_cases h0 : x = 0
    · by_cases hb0 : b = 0
      · refine ⟨(0,2,0), ?_, ?_, ?_,  ?_, ?_⟩ <;> first | (rw [evenPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
      · by_cases hb1 : b = 1
        · refine ⟨(1,1,0), ?_, ?_, ?_,  ?_, ?_⟩ <;> first | (rw [evenPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
        · refine ⟨(2,0,0), ?_, ?_, ?_,  ?_, ?_⟩ <;> first | (rw [evenPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
    · by_cases hb0 : b = 0
      · refine ⟨(0,1,1), ?_, ?_, ?_,  ?_, ?_⟩ <;> first | (rw [evenPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
      · by_cases hb1 : b = 1
        · refine ⟨(1,0,1), ?_, ?_, ?_,  ?_, ?_⟩ <;> first | (rw [evenPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
        · refine ⟨(2,1,1), ?_, ?_, ?_,  ?_, ?_⟩ <;> first | (rw [evenPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)

theorem cond_exact (b y x : Nat) : PairFit condSlots b y x ↔
    b ≤ 2 ∧ x = 0 ∧ 1 ≤ b+y ∧ (b = 2 → y%2 = 1) := by
  constructor
  · rintro ⟨p,h,hb,hy,hp,hx⟩
    rw [condPatterns] at h
    simp only [List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with h | h | h | h | h | h <;> subst p <;> simp only [Prod.fst, Prod.snd] at * <;> omega
  · intro h
    rcases h with ⟨hb,hx,hn,hp⟩
    by_cases h0 : b = 0
    · by_cases he : y%2 = 0
      · refine ⟨(0,2,0), ?_, ?_, ?_,  ?_, ?_⟩ <;> first | (rw [condPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
      · refine ⟨(0,1,0), ?_, ?_, ?_,  ?_, ?_⟩ <;> first | (rw [condPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
    · by_cases h1 : b = 1
      · by_cases he : y%2 = 0
        · refine ⟨(1,0,0), ?_, ?_, ?_,  ?_, ?_⟩ <;> first | (rw [condPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
        · refine ⟨(1,1,0), ?_, ?_, ?_,  ?_, ?_⟩ <;> first | (rw [condPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
      · refine ⟨(2,1,0), ?_, ?_, ?_,  ?_, ?_⟩ <;> first | (rw [condPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)

theorem loose_exact (b y x : Nat) : FreeFit looseSlots b y x ↔
    b ≤ 2 ∧ x ≤ 1 ∧ 1 ≤ b+y ∧ 2 ≤ b+y+x ∧ b+x ≤ 2 := by
  constructor
  · rintro ⟨p,h,hb,hy,hx⟩
    rw [loosePatterns] at h
    simp only [List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with h | h | h | h | h | h <;> subst p <;> simp only [Prod.fst, Prod.snd] at * <;> omega
  · intro h
    rcases h with ⟨hb,hx,hn,hp,hbx⟩
    by_cases h0 : x = 0
    · by_cases hb0 : b = 0
      · refine ⟨(0,2,0), ?_, ?_, ?_, ?_⟩ <;> first | (rw [loosePatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
      · by_cases hb1 : b = 1
        · refine ⟨(1,1,0), ?_, ?_, ?_, ?_⟩ <;> first | (rw [loosePatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
        · refine ⟨(2,0,0), ?_, ?_, ?_, ?_⟩ <;> first | (rw [loosePatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
    · by_cases hb0 : b = 0
      · refine ⟨(0,1,1), ?_, ?_, ?_, ?_⟩ <;> first | (rw [loosePatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
      · refine ⟨(1,0,1), ?_, ?_, ?_, ?_⟩ <;> first | (rw [loosePatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)

theorem good_exact (b y x : Nat) : FreeFit goodSlots b y x ↔
    b ≤ 2 ∧ x = 0 ∧ 1 ≤ b+y := by
  constructor
  · rintro ⟨p,h,hb,hy,hx⟩
    rw [goodPatterns] at h
    simp only [List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with h | h | h | h <;> subst p <;> simp only [Prod.fst, Prod.snd] at * <;> omega
  · intro h
    rcases h with ⟨hb,hx,hn⟩
    by_cases hb0 : b = 0
    · refine ⟨(0,1,0), ?_, ?_, ?_, ?_⟩ <;> first | (rw [goodPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
    · by_cases hb1 : b = 1
      · refine ⟨(1,0,0), ?_, ?_, ?_, ?_⟩ <;> first | (rw [goodPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)
      · refine ⟨(2,0,0), ?_, ?_, ?_, ?_⟩ <;> first | (rw [goodPatterns]; decide) | (simp only [Prod.fst,Prod.snd]; omega)

/-- Strict centers require corrected red parity g-1. Reserving r Y
    tokens gives g=b+r. The target becomes independent of r. -/
theorem strict_normalize (a b y r g x : Nat)
    (hr : r ≤ y) (hg : g = b+r) (h1 : 1 ≤ g) (h2 : g ≤ 2) :
    (a+(y-r)+x)%2 = g-1 ↔ (a+b+y+x)%2 = 1 := by
  omega

/-- A nonempty assignment with at most two B tokens admits the normalized
    green count max 1 b, by reserving zero or one Y token. -/
theorem reserve_min (b y : Nat) (hb : b ≤ 2) (hn : 1 ≤ b+y) :
    ∃ r : Nat, r ≤ y ∧ b+r = max 1 b ∧ 1 ≤ b+r ∧ b+r ≤ 2 := by
  refine ⟨1-b, ?_, ?_, ?_, ?_⟩ <;> omega

/-- With at least two supply tokens, a loose-odd center can choose g=2
    and avoid repairs altogether. -/
theorem reserve_two (b y : Nat) (hb : b ≤ 2) (hn : 2 ≤ b+y) :
    ∃ r : Nat, r ≤ y ∧ b+r = 2 := by
  exact ⟨2-b, by omega, by omega⟩

end JointGreenCover62

#print axioms JointGreenCover62.pairs_iff
#print axioms JointGreenCover62.odd_exact
#print axioms JointGreenCover62.even_exact
#print axioms JointGreenCover62.cond_exact
#print axioms JointGreenCover62.loose_exact
#print axioms JointGreenCover62.good_exact
#print axioms JointGreenCover62.strict_normalize
#print axioms JointGreenCover62.reserve_min
#print axioms JointGreenCover62.reserve_two
