import Std

set_option maxHeartbeats 0
set_option maxRecDepth 20000

namespace CloitrePhase46

-- All field coordinates are scaled by six: (a,b) means (a+b/sqrt(3))/6.
abbrev Q3 := Int × Int

def add (p q : Q3) : Q3 := (p.1+q.1,p.2+q.2)
def sub (p q : Q3) : Q3 := (p.1-q.1,p.2-q.2)
def scaleEta (p : Q3) : Q3 := (2*p.1-p.2,2*p.2-3*p.1)
def psi (p : Q3) : Q3 := add (46,-78) (scaleEta p)
def trans (p : Q3) (n m : Int) : Q3 := add p (-6*m,6*n)

def pos (p : Q3) : Bool :=
  if p.1 >= 0 then
    if p.2 >= 0 then p.1 > 0 || p.2 > 0
    else 3*p.1*p.1 > p.2*p.2
  else if p.2 <= 0 then false
    else p.2*p.2 > 3*p.1*p.1

def lt (p q : Q3) : Bool := pos (sub q p)
def le (p q : Q3) : Bool := !lt q p

def score (m : Nat) : Nat := 3*((2*m+1)*(2*m+1))
def target (n : Nat) : Nat := (2*n+5)*(2*n+5)

def findFloor (n : Nat) : Nat → Nat
  | 0 => 0
  | m+1 => if score (m+1) ≤ target n then m+1 else findFloor n m

def beatty (n : Nat) : Nat := findFloor n (n+3)

theorem score_mono (a b : Nat) (h : a ≤ b) : score a ≤ score b := by
  have h' : 2*a+1 ≤ 2*b+1 := by omega
  have hs := Nat.mul_self_le_mul_self_iff.mpr h'
  unfold score
  omega

theorem score_strict (a b : Nat) (h : a < b) : score a < score b := by
  have h' : 2*a+1 < 2*b+1 := by omega
  have hs := Nat.mul_self_lt_mul_self_iff.mpr h'
  unfold score
  omega

theorem zero_good (n : Nat) : score 0 ≤ target n := by
  have h : 5 ≤ 2*n+5 := by omega
  have h' := Nat.mul_self_le_mul_self_iff.mpr h
  unfold score target
  omega

theorem findFloor_exact (n m : Nat) (h : target n < score (m+1)) :
    score (findFloor n m) ≤ target n ∧ target n < score (findFloor n m + 1) := by
  induction m with
  | zero => exact ⟨zero_good n, h⟩
  | succ m ih =>
    rw [findFloor]
    split
    · rename_i hgood
      exact ⟨hgood,h⟩
    · rename_i hbad
      exact ih (by omega)

theorem beatty_exact (n : Nat) :
    score (beatty n) ≤ target n ∧ target n < score (beatty n+1) := by
  apply findFloor_exact
  have h : 2*n+5 < 2*(n+3+1)+1 := by omega
  have h' := Nat.mul_self_lt_mul_self_iff.mpr h
  unfold score target
  omega

-- The square inequalities have a unique natural solution, hence characterize floor.
theorem beatty_unique (n m : Nat) (h : score m ≤ target n ∧ target n < score (m+1)) :
    m = beatty n := by
  have hb := beatty_exact n
  by_cases hm : m < beatty n
  · have hh := score_mono (m+1) (beatty n) (by omega)
    omega
  · by_cases hm' : beatty n < m
    · have hh := score_mono (beatty n+1) m (by omega)
      omega
    · omega

def defect (n : Nat) : Bool := beatty (beatty n + beatty (n-1) + beatty (n-2)) != n

def phase (n : Nat) : Q3 := (-3-6*(beatty n : Int),6*(n : Int)+15)

def J (p : Q3) : Bool := le (-6,12) p && lt p (-2,6)

def initDefects : List Nat := (List.range 189).map (·+3) |>.filter defect

def expected : List Nat := [16,23,42,49,61,68,87,94,113,120,139,146,158,165,184,191]

def prefixWord : List Nat := [7,19,7,12,7,19,7,19,7,19,7,12,7,19,7]

def gapList (xs : List Nat) : List Nat := xs.zipWith (fun a b => b-a) xs.tail

theorem literal_initial_defects : initDefects = expected := by decide

theorem literal_prefix : gapList initDefects = prefixWord := by decide

theorem literal_endpoint_window_prefix :
    ((List.range 189).map (·+3)).all (fun n => defect n == J (phase n)) = true := by decide

theorem initial_phase : phase 16 = (-63,111) := by decide

theorem return_phase : phase 191 = psi (psi (phase 16)) := by decide

theorem phase_shift_175 : psi (psi (phase 16)) = trans (phase 16) 175 101 := by decide

theorem shift_in_window : J (phase 16) = true ∧ J (psi (psi (phase 16))) = true := by decide

abbrev I := Q3 × Q3

def whole : I := ((-6,12),(-2,6))
def atom7 : I := ((-6,12),(22,-36))
def atom19 : I := ((22,-36),(36,-60))
def atom12 : I := ((36,-60),(-2,6))

def image (p : I) (n m : Int) : I := (trans p.1 n m,trans p.2 n m)
def psiI (p : I) : I := (psi p.1,psi p.2)
def inside (p q : I) : Bool := le q.1 p.1 && le p.2 q.2
def nonempty (p : I) : Bool := lt p.1 p.2
def disjoint (p q : I) : Bool := le p.2 q.1 || le q.2 p.1

def atoms : List (Nat × Int × I) := [(7,4,atom7),(19,11,atom19),(12,7,atom12)]
def earlier (g : Nat) (p : I) : Bool :=
  (List.range (g-1)).all fun k =>
    (List.range (k+3)).all fun m => disjoint (image p (k+1 : Nat) m) whole

def validAtom (row : Nat × Int × I) : Bool :=
  nonempty row.2.2 && inside row.2.2 whole && earlier row.1 row.2.2 &&
    inside (image row.2.2 row.1 row.2.1) whole

theorem first_returns : atoms.all validAtom = true := by decide

theorem exact_partition : atom7.1 = whole.1 ∧ atom7.2 = atom19.1 ∧
    atom19.2 = atom12.1 ∧ atom12.2 = whole.2 := by decide

def subst (g : Nat) : List Nat :=
  if g == 7 then [19,7] else if g == 19 then [19,7,12,7,7,12,7]
  else if g == 12 then [19,7,12,7] else []

def data (g : Nat) : I × Int :=
  if g == 7 then (atom7,4) else if g == 19 then (atom19,11) else (atom12,7)

def walk : I → List Nat → Bool
  | p, [] => inside p atom19
  | p, g::gs => inside p (data g).1 &&
      (if gs.isEmpty then true else disjoint (image p g (data g).2) atom19) &&
      walk (image p g (data g).2) gs

def walkEnd : I → List Nat → I
  | p, [] => p
  | p, g::gs => walkEnd (image p g (data g).2) gs

def validWord (g : Nat) : Bool :=
  let p := (data g).1
  let w := subst g
  walk (psiI p) w && (walkEnd (psiI p) w == psiI (image p g (data g).2))

theorem self_induction : psiI whole = atom19 ∧ ([7,19,12] : List Nat).all validWord = true := by decide

-- Algebraic commutation of psi with integer rotation-time translations.
theorem psi_translation (p : Q3) (n m : Int) :
  psi (trans p n m) = trans (psi p) (2*n+3*m) (n+2*m) := by
  cases p
  simp [psi,trans,add,scaleEta]
  constructor <;> omega

-- Exact physical-time growth of the square substitution.
def subWord (w : List Nat) : List Nat := w.flatMap subst
def sub2 (w : List Nat) : List Nat := subWord (subWord w)
def goodWord (w : List Nat) : Prop := ∀ g ∈ w, g = 7 ∨ g = 19 ∨ g = 12

theorem prefix_total : prefixWord.sum = 175 := by decide

theorem first_expansion_block : (sub2 prefixWord).length = 217 := by decide

theorem prefix_physical_time_recurrence : (sub2 prefixWord).sum = 2437 := by decide

def wrapOf (g : Nat) : Nat := if g == 7 then 4 else if g == 19 then 11 else 7

def weights : List Nat → Nat × Nat
  | [] => (0,0)
  | g::gs => (g + (weights gs).1, wrapOf g + (weights gs).2)

def pellStep (p : Nat × Nat) : Nat × Nat := (2*p.1+3*p.2,p.1+2*p.2)

theorem weights_append (u v : List Nat) :
  weights (u++v) = ((weights u).1+(weights v).1,(weights u).2+(weights v).2) := by
  induction u with
  | nil => simp [weights]
  | cons g gs ih =>
    simp [weights, ih, Nat.add_assoc]

theorem good_subst (w : List Nat) (hw : goodWord w) : goodWord (subWord w) := by
  intro x hx
  simp [subWord] at hx
  obtain ⟨g,hg,hx⟩ := hx
  rcases hw g hg with rfl | rfl | rfl <;> simp [subst] at hx <;> omega

theorem weights_subst (w : List Nat) (hw : goodWord w) :
    weights (subWord w) = pellStep (weights w) := by
  induction w with
  | nil => decide
  | cons g gs ih =>
    have hg := hw g (by simp)
    have hgs : goodWord gs := by intro x hx; exact hw x (by simp [hx])
    simp only [subWord,List.flatMap_cons,weights_append]
    have hrest := ih hgs
    change weights (gs.flatMap subst) = pellStep (weights gs) at hrest
    rw [hrest]
    rcases hg with rfl | rfl | rfl <;>
      simp [subst,weights,wrapOf,pellStep] <;> omega

def blocks : Nat → List Nat
  | 0 => prefixWord
  | k+1 => sub2 (blocks k)

theorem blocks_good (k : Nat) : goodWord (blocks k) := by
  induction k with
  | zero => intro g hg; simp [blocks,prefixWord] at hg; omega
  | succ k ih => exact good_subst _ (good_subst _ ih)

theorem weights_blocks (k : Nat) :
  weights (blocks (k+1)) = pellStep (pellStep (weights (blocks k))) := by
  change weights (subWord (subWord (blocks k))) = _
  rw [weights_subst _ (good_subst _ (blocks_good k)), weights_subst _ (blocks_good k)]

theorem block_time_recurrence (k : Nat) :
    (weights (blocks (k+2))).1 + (weights (blocks k)).1 =
      14*(weights (blocks (k+1))).1 := by
  rw [weights_blocks (k+1),weights_blocks k]
  simp [pellStep]
  omega

theorem block_time_initial : weights (blocks 0) = (175,101) ∧
  weights (blocks 1) = (2437,1407) := by decide

#print axioms beatty_exact
#print axioms beatty_unique
#print axioms literal_initial_defects
#print axioms literal_prefix
#print axioms literal_endpoint_window_prefix
#print axioms initial_phase
#print axioms return_phase
#print axioms phase_shift_175
#print axioms shift_in_window
#print axioms first_returns
#print axioms exact_partition
#print axioms self_induction
#print axioms psi_translation
#print axioms prefix_total
#print axioms first_expansion_block
#print axioms prefix_physical_time_recurrence
#print axioms weights_subst
#print axioms blocks_good
#print axioms weights_blocks
#print axioms block_time_recurrence
#print axioms block_time_initial

end CloitrePhase46
