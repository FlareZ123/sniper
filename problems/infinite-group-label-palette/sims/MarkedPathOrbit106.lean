import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace MarkedPathOrbit106
structure Algebra where
  ini : List Nat
  p0 : List Nat
  p1 : List Nat

def k2 : Algebra := ⟨[132,4], [128,64,32,16,1,2,4,8], [128,64,32,16,0,0,0,0]⟩
def k3 : Algebra := ⟨[8320,128], [1040,2080,520,4224,8448,4160,514,2052,1025,10,17,36,192,256], [1040,2080,520,4224,8448,4160,514,2052,1025,0,0,0,0,0]⟩
def k4 : Algebra := ⟨[16640,256], [1044,2082,4168,1041,8576,16896,8320,1029,4104,2050,21,34,72,384,512], [1044,2082,4168,1041,8576,16896,8320,1029,4104,2050,0,0,0,0,0]⟩
def k5 : Algebra := ⟨[16640,256], [1045,2082,4168,1041,8576,16896,8320,1029,4104,2050,21,34,72,384,512], [1045,2082,4168,1041,8576,16896,8320,1029,4104,2050,0,0,0,0,0]⟩

def applyMask (x : Nat) : List Nat → Nat
  | [] => 0
  | p :: ps => (if x &&& p == 0 then 0 else 1) + 2 * applyMask x ps

def step (a : Algebra) (x : Nat) (b : Bool) : Nat := applyMask x (if b then a.p1 else a.p0)
def ext (a : Algebra) (xs : List Nat) : List Nat :=
  (xs ++ xs.flatMap (fun x => [step a x false, step a x true])).eraseDups

def init (a : Algebra) (ret : Bool) : List Nat :=
  if ret then (a.ini.flatMap (fun x => [step a x false, step a x true])).eraseDups else a.ini

def levels (a : Algebra) (ret : Bool) : Nat → List Nat
  | 0 => init a ret
  | n+1 => ext a (levels a ret n)

def closed (a : Algebra) (xs : List Nat) : Bool :=
  xs.all fun x => xs.contains (step a x false) && xs.contains (step a x true)

def closedTable (a : Algebra) (ret : Bool) (n : Nat) : Bool := closed a (levels a ret n)


theorem closure2 : closedTable k2 false 4 = true := by decide
theorem closure3 : closedTable k3 false 9 = true := by decide
theorem closure4 : closedTable k4 false 5 = true := by decide
theorem closure5 : closedTable k5 false 4 = true := by decide
theorem return2 : closedTable k2 true 3 = true := by decide
theorem return3 : closedTable k3 true 8 = true := by decide
theorem return4 : closedTable k4 true 4 = true := by decide
theorem return5 : closedTable k5 true 3 = true := by decide

theorem closedStep {a : Algebra} {xs : List Nat} (h : closed a xs = true) {x : Nat} (hx : x ∈ xs) (b : Bool) : step a x b ∈ xs := by
  have hh := List.all_eq_true.mp h x hx
  cases b <;> simp_all [Bool.and_eq_true]

theorem foldClosed {a : Algebra} {xs : List Nat} (h : closed a xs = true) (w : List Bool) (x : Nat) (hx : x ∈ xs) : w.foldl (step a) x ∈ xs := by
  induction w generalizing x with
  | nil => exact hx
  | cons b w ih => exact ih _ (closedStep h hx b)

theorem initSubset (a : Algebra) (ret : Bool) (n : Nat) : ∀ x ∈ init a ret, x ∈ levels a ret n := by
  induction n with
  | zero => intro x hx; exact hx
  | succ n ih =>
    intro x hx
    have h := ih x hx
    simp only [levels, ext, List.mem_eraseDups, List.mem_append]
    exact Or.inl h

theorem allWords {a : Algebra} {ret : Bool} {n : Nat} (h : closedTable a ret n = true) (x : Nat) (hx : x ∈ init a ret) (w : List Bool) : w.foldl (step a) x ∈ levels a ret n :=
  foldClosed h w x (initSubset a ret n x hx)

-- Every level entry has an actual representative of bounded additional length.
theorem levelWitness (a : Algebra) (ret : Bool) (n : Nat) : ∀ y ∈ levels a ret n,
    ∃ x ∈ init a ret, ∃ w : List Bool, w.length ≤ n ∧ w.foldl (step a) x = y := by
  induction n with
  | zero =>
    intro y hy
    exact ⟨y,hy,[],by simp,rfl⟩
  | succ n ih =>
    intro y hy
    simp only [levels, ext, List.mem_eraseDups, List.mem_append, List.mem_flatMap] at hy
    rcases hy with hy | ⟨z,hz,hy⟩
    · obtain ⟨x,hx,w,hw,heq⟩ := ih y hy
      exact ⟨x,hx,w,by omega,heq⟩
    · obtain ⟨x,hx,w,hw,heq⟩ := ih z hz
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with h0 | h1
      · exact ⟨x,hx,w++[false],by simp; omega,by simpa [List.foldl_append,heq] using h0.symm⟩
      · exact ⟨x,hx,w++[true],by simp; omega,by simpa [List.foldl_append,heq] using h1.symm⟩

theorem counts : (levels k2 false 4).length = 13 ∧ (levels k3 false 9).length = 131 ∧ (levels k4 false 5).length = 34 ∧ (levels k5 false 4).length = 22 := by decide
theorem returnCounts : (levels k2 true 3).length = 13 ∧ (levels k3 true 8).length = 130 ∧ (levels k4 true 4).length = 32 ∧ (levels k5 true 3).length = 20 := by decide

theorem sharp2 : 128 ∈ levels k2 false 4 ∧ 128 ∉ levels k2 false 3 := by decide
theorem sharp3 : 8191 ∈ levels k3 false 9 ∧ 8191 ∉ levels k3 false 8 := by decide
theorem sharp4 : 32511 ∈ levels k4 false 5 ∧ 32511 ∉ levels k4 false 4 := by decide
theorem sharp5 : 32767 ∈ levels k5 false 4 ∧ 32767 ∉ levels k5 false 3 := by decide

theorem returnSharp2 : 128 ∈ levels k2 true 3 ∧ 128 ∉ levels k2 true 2 := by decide
theorem returnSharp3 : 8191 ∈ levels k3 true 8 ∧ 8191 ∉ levels k3 true 7 := by decide
theorem returnSharp4 : 32511 ∈ levels k4 true 4 ∧ 32511 ∉ levels k4 true 3 := by decide
theorem returnSharp5 : 32767 ∈ levels k5 true 3 ∧ 32767 ∉ levels k5 true 2 := by decide

-- Exact equality-pattern encoding and checks of the literal tables.
def sig (a b c d : Nat) : Nat :=
  (if a=b then 1 else 0) + (if a=c then 2 else 0) +
  (if a=d then 4 else 0) + (if b=c then 8 else 0) +
  (if b=d then 16 else 0) + (if c=d then 32 else 0)
def ps2 : List Nat := [11,12,18,21,33,38,56,63]
def ps3 : List Nat := [1,2,4,8,11,12,16,18,21,32,33,38,56,63]
def ps4 : List Nat := [0,1,2,4,8,11,12,16,18,21,32,33,38,56,63]
def index (ps : List Nat) (a b c d : Nat) : Nat := ps.idxOf (sig a b c d)
def prec (ps : List Nat) (a b c d : Nat) (m : Bool) (xs : List Nat) : Nat :=
  xs.foldr (fun x acc => if d != x && (!m || d != c) then (2 ^ index ps a b x c) ||| acc else acc) 0

def first (al : Algebra) (m : Bool) : Nat := al.ini[if m then 1 else 0]!
def preList (al : Algebra) (m : Bool) : List Nat := if m then al.p1 else al.p0

def Valid (k : Nat) (ps : List Nat) (al : Algebra) : Prop :=
  ∀ (a b c d : Fin k) (m : Bool),
    let i := index ps a b c d
    i < (preList al m).length ∧
    ((first al m).testBit i = true ↔ a=c ∧ b=d ∧ (m=false ∨ a≠b)) ∧
    (preList al m)[i]! = prec ps a b c d m (List.range k)

instance (k : Nat) (ps : List Nat) (al : Algebra) : Decidable (Valid k ps al) :=
  inferInstanceAs (Decidable (∀ (a b c d : Fin k) (m : Bool), _))

theorem valid2 : Valid 2 ps2 k2 := by decide
theorem valid3 : Valid 3 ps3 k3 := by decide
theorem valid4 : Valid 4 ps4 k4 := by decide
theorem valid5 : Valid 5 ps4 k5 := by decide

theorem applyBit (x : Nat) (ps : List Nat) (i : Nat) (hi : i < ps.length) :
    (applyMask x ps).testBit i = decide (x &&& ps[i]! ≠ 0) := by
  induction ps generalizing i with
  | nil => simp at hi
  | cons p ps ih =>
    have hb : (if x &&& p == 0 then 0 else 1 : Nat) < 2^1 := by split <;> decide
    change ((if x &&& p == 0 then 0 else 1) + 2 * applyMask x ps).testBit i = _
    rw [Nat.add_comm]
    change (2^1 * applyMask x ps + (if x &&& p == 0 then 0 else 1)).testBit i = _
    rw [Nat.testBit_two_pow_mul_add _ hb]
    cases i with
    | zero =>
      simp only [Nat.zero_lt_succ, Nat.reducePow, Nat.reduceLT, ite_true, List.getElem!_cons_zero]
      by_cases h : x &&& p = 0 <;> simp [h]
    | succ i =>
      have hn : i < ps.length := by simpa using hi
      have hh : ¬ i.succ < 1 := by omega
      simp [hh, ih i hn, Nat.succ_sub_one]

theorem andNonzero (x y : Nat) : x &&& y ≠ 0 ↔ ∃ i, x.testBit i = true ∧ y.testBit i = true := by
  constructor
  · intro h
    obtain ⟨i,hi⟩ := Nat.exists_testBit_of_ne_zero h
    exact ⟨i,by simpa using hi⟩
  · rintro ⟨i,hx,hy⟩ h
    have hb : (x &&& y).testBit i = true := by simp [hx,hy]
    rw [h] at hb
    simp at hb

theorem precBit (ps : List Nat) (a b c d i : Nat) (m : Bool) (xs : List Nat) :
    (prec ps a b c d m xs).testBit i = true ↔
    ∃ x ∈ xs, d ≠ x ∧ (m=false ∨ d≠c) ∧ index ps a b x c = i := by
  induction xs with
  | nil => simp [prec]
  | cons x xs ih =>
    unfold prec at *
    simp only [List.foldr_cons]
    by_cases h : d ≠ x ∧ (m=false ∨ d≠c)
    · have hb : (d != x && (!m || d != c)) = true := by simpa using h
      simp only [hb, ite_true, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq, ih, List.mem_cons]
      constructor
      · rintro (he|he)
        · exact ⟨x,Or.inl rfl,h.1,h.2,he⟩
        · obtain ⟨y,hy,h1,h2,h3⟩ := he
          exact ⟨y,Or.inr hy,h1,h2,h3⟩
      · rintro ⟨y,hy,h1,h2,h3⟩
        rcases hy with he|he
        · subst y; exact Or.inl h3
        · exact Or.inr ⟨y,he,h1,h2,h3⟩
    · have hb : (d != x && (!m || d != c)) = false := by simpa using h
      simp only [hb, Bool.false_eq_true, ite_false, ih, List.mem_cons]
      constructor
      · rintro ⟨y,hy,h1,h2,h3⟩
        exact ⟨y,Or.inr hy,h1,h2,h3⟩
      · rintro ⟨y,hy,h1,h2,h3⟩
        rcases hy with he|he
        · subst y; exact False.elim (h ⟨h1,h2⟩)
        · exact ⟨y,he,h1,h2,h3⟩

def Accept (ps : List Nat) (x : Nat) {k : Nat} (a b c d : Fin k) : Prop :=
  x.testBit (index ps a b c d) = true

theorem stepSemantic {k : Nat} {ps : List Nat} {al : Algebra} (h : Valid k ps al)
    (x : Nat) (a b c d : Fin k) (m : Bool) :
    Accept ps (step al x m) a b c d ↔
    ∃ y : Fin k, Accept ps x a b y c ∧ d ≠ y ∧ (m=false ∨ d≠c) := by
  obtain ⟨hi,_,hp⟩ := h a b c d m
  unfold Accept step
  change (applyMask x (preList al m)).testBit (index ps a b c d) = true ↔ _
  rw [applyBit _ _ _ hi, decide_eq_true_eq, hp, andNonzero]
  constructor
  · rintro ⟨i,hx,hy⟩
    obtain ⟨y,hy0,h1,h2,h3⟩ := (precBit ps a b c d i m (List.range k)).mp hy
    have hlt : y < k := List.mem_range.mp hy0
    refine ⟨⟨y,hlt⟩, ?_, ?_, ?_⟩
    · simpa [h3] using hx
    · intro he; exact h1 (congrArg Fin.val he)
    · rcases h2 with he|he
      · exact Or.inl he
      · exact Or.inr (fun q => he (congrArg Fin.val q))
  · rintro ⟨y,hx,h1,h2⟩
    refine ⟨index ps a b y c,hx,?_⟩
    apply (precBit ps a b c d (index ps a b y c) m (List.range k)).mpr
    exact ⟨y,List.mem_range.mpr y.isLt,fun q => h1 (Fin.ext q),h2.imp id (fun hn q => hn (Fin.ext q)),rfl⟩

-- A reverse list of subsequent mark bits gives the recursive path relation.
def PathRel (k : Nat) (m : Bool) : List Bool → Fin k → Fin k → Fin k → Fin k → Prop
  | [],a,b,c,d => a=c ∧ b=d ∧ (m=false ∨ a≠b)
  | t::ts,a,b,c,d => ∃ y : Fin k, PathRel k m ts a b y c ∧ d≠y ∧ (t=false ∨ d≠c)

def runRev (al : Algebra) (m : Bool) : List Bool → Nat
  | [] => first al m
  | t::ts => step al (runRev al m ts) t

theorem runSemantic {k : Nat} {ps : List Nat} {al : Algebra} (h : Valid k ps al)
    (m : Bool) (w : List Bool) (a b c d : Fin k) :
    Accept ps (runRev al m w) a b c d ↔ PathRel k m w a b c d := by
  induction w generalizing a b c d with
  | nil => exact (h a b c d m).2.1
  | cons t ts ih =>
    simp only [runRev, PathRel, stepSemantic h]
    constructor
    · rintro ⟨y,hy,h1,h2⟩; exact ⟨y,(ih a b y c).mp hy,h1,h2⟩
    · rintro ⟨y,hy,h1,h2⟩; exact ⟨y,(ih a b y c).mpr hy,h1,h2⟩

-- Every finite certificate entry is a reachable path; bounded levels cover all
-- words, not only the words used to construct the certificate.
theorem revFold (al : Algebra) (m : Bool) (w : List Bool) :
    runRev al m w = w.reverse.foldl (step al) (first al m) := by
  induction w with
  | nil => rfl
  | cons t ts ih => simp [runRev, ih, List.reverse_cons, List.foldl_append]

theorem revFoldAppend (al : Algebra) (m t : Bool) (w : List Bool) :
    runRev al m (w++[t]) = w.reverse.foldl (step al) (step al (first al m) t) := by
  induction w with
  | nil => rfl
  | cons b w ih => simp [runRev, ih, List.reverse_cons, List.foldl_append]

theorem initFirst (al : Algebra) (hi : al.ini = [first al false, first al true]) (m : Bool) : first al m ∈ al.ini := by
  rw [hi]; cases m <;> simp

theorem initialWord {al : Algebra} (hi : al.ini = [first al false, first al true]) {x : Nat} (hx : x ∈ al.ini) : ∃ m, x = first al m := by
  rw [hi] at hx
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with h|h
  · exact ⟨false,h⟩
  · exact ⟨true,h⟩

theorem openReduction {k : Nat} {ps : List Nat} {al : Algebra} {n : Nat}
    (hv : Valid k ps al) (hc : closedTable al false n = true)
    (hi : al.ini = [first al false, first al true]) (m : Bool) (w : List Bool) :
    ∃ (m' : Bool) (w' : List Bool), w'.length ≤ n ∧ ∀ a b c d : Fin k,
      PathRel k m w a b c d ↔ PathRel k m' w' a b c d := by
  have hr := allWords hc (first al m) (initFirst al hi m) w.reverse
  obtain ⟨x,hx,v,hvlen,heq⟩ := levelWitness al false n _ hr
  obtain ⟨m',hm'⟩ := initialWord hi hx
  refine ⟨m',v.reverse,by simpa using hvlen,?_⟩
  intro a b c d
  rw [← runSemantic hv m w, ← runSemantic hv m' v.reverse, revFold, revFold, List.reverse_reverse, ← hm', heq]

theorem returnReduction {k : Nat} {ps : List Nat} {al : Algebra} {n : Nat}
    (hv : Valid k ps al) (hc : closedTable al true n = true)
    (hi : al.ini = [first al false, first al true]) (m t : Bool) (w : List Bool) :
    ∃ (m' t' : Bool) (w' : List Bool), w'.length ≤ n ∧ ∀ a b c d : Fin k,
      PathRel k m (w++[t]) a b c d ↔ PathRel k m' (w'++[t']) a b c d := by
  have hinit : step al (first al m) t ∈ init al true := by
    simp only [init, ite_true, List.mem_eraseDups, List.mem_flatMap]
    refine ⟨first al m,initFirst al hi m,?_⟩
    cases t <;> simp
  have hr := allWords hc _ hinit w.reverse
  obtain ⟨x,hx,v,hvlen,heq⟩ := levelWitness al true n _ hr
  simp only [init, ite_true, List.mem_eraseDups, List.mem_flatMap] at hx
  obtain ⟨z,hz,hx⟩ := hx
  obtain ⟨m',hm'⟩ := initialWord hi hz
  have hstep : ∃ t', x = step al z t' := by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with h|h
    · exact ⟨false,h⟩
    · exact ⟨true,h⟩
  obtain ⟨t',ht'⟩ := hstep
  refine ⟨m',t',v.reverse,by simpa using hvlen,?_⟩
  intro a b c d
  rw [← runSemantic hv m (w++[t]), ← runSemantic hv m' (v.reverse++[t']), revFoldAppend, revFoldAppend, List.reverse_reverse, ← hm', ← ht', heq]

-- Literal unbounded three-color boundary-equivalence theorem.
theorem actualOpen3 (m : Bool) (w : List Bool) :
    ∃ (m' : Bool) (w' : List Bool), w'.length ≤ 9 ∧ ∀ a b c d : Fin 3,
      PathRel 3 m w a b c d ↔ PathRel 3 m' w' a b c d :=
  openReduction valid3 closure3 (by decide) m w

theorem actualReturn3 (m t : Bool) (w : List Bool) :
    ∃ (m' t' : Bool) (w' : List Bool), w'.length ≤ 8 ∧ ∀ a b c d : Fin 3,
      PathRel 3 m (w++[t]) a b c d ↔ PathRel 3 m' (w'++[t']) a b c d :=
  returnReduction valid3 return3 (by decide) m t w

-- The other finite palette sizes are literal as well.
theorem actualOpen2 (m : Bool) (w : List Bool) :
    ∃ (m' : Bool) (w' : List Bool), w'.length ≤ 4 ∧ ∀ a b c d : Fin 2,
      PathRel 2 m w a b c d ↔ PathRel 2 m' w' a b c d :=
  openReduction valid2 closure2 (by decide) m w

theorem actualOpen4 (m : Bool) (w : List Bool) :
    ∃ (m' : Bool) (w' : List Bool), w'.length ≤ 5 ∧ ∀ a b c d : Fin 4,
      PathRel 4 m w a b c d ↔ PathRel 4 m' w' a b c d :=
  openReduction valid4 closure4 (by decide) m w

theorem actualOpen5 (m : Bool) (w : List Bool) :
    ∃ (m' : Bool) (w' : List Bool), w'.length ≤ 4 ∧ ∀ a b c d : Fin 5,
      PathRel 5 m w a b c d ↔ PathRel 5 m' w' a b c d :=
  openReduction valid5 closure5 (by decide) m w

theorem actualReturn2 (m t : Bool) (w : List Bool) :
    ∃ (m' t' : Bool) (w' : List Bool), w'.length ≤ 3 ∧ ∀ a b c d : Fin 2,
      PathRel 2 m (w++[t]) a b c d ↔ PathRel 2 m' (w'++[t']) a b c d :=
  returnReduction valid2 return2 (by decide) m t w

theorem actualReturn4 (m t : Bool) (w : List Bool) :
    ∃ (m' t' : Bool) (w' : List Bool), w'.length ≤ 4 ∧ ∀ a b c d : Fin 4,
      PathRel 4 m (w++[t]) a b c d ↔ PathRel 4 m' (w'++[t']) a b c d :=
  returnReduction valid4 return4 (by decide) m t w

theorem actualReturn5 (m t : Bool) (w : List Bool) :
    ∃ (m' t' : Bool) (w' : List Bool), w'.length ≤ 3 ∧ ∀ a b c d : Fin 5,
      PathRel 5 m (w++[t]) a b c d ↔ PathRel 5 m' (w'++[t']) a b c d :=
  returnReduction valid5 return5 (by decide) m t w

-- The actual two-color incidence lists, not just abstract transitions.
def unit {k : Nat} (a x : Fin k) : Int := if a=x then 1 else 0
def pairProfile {k : Nat} (a b x : Fin k) : Int := unit a x + unit b x
def primitive {k : Nat} (p q : Fin k → Int) : Prop :=
  ∀ z : Int, 2 ≤ z → ¬ ∀ x, z ∣ p x-q x

theorem actualDegreeTwo {k : Nat} (a b c : Fin k) :
    primitive (pairProfile a b) (pairProfile b c) ↔ a ≠ c := by
  constructor
  · intro h he
    subst c
    apply h 2 (by decide)
    intro x
    have hz : pairProfile a b x - pairProfile b a x = 0 := by unfold pairProfile; omega
    simp [hz]
  · intro h z hz hall
    have hu : pairProfile a b a - pairProfile b c a = 1 := by
      simp [pairProfile, unit, Ne.symm h]
    have hd := hall a
    rw [hu] at hd
    have hn : z = 1 := Int.eq_one_of_dvd_one (by omega) hd
    omega

#print axioms actualDegreeTwo
#print axioms actualOpen2
#print axioms actualOpen4
#print axioms actualOpen5
#print axioms actualReturn2
#print axioms actualReturn4
#print axioms actualReturn5
#print axioms actualOpen3
#print axioms actualReturn3
#print axioms valid2
#print axioms valid3
#print axioms valid4
#print axioms valid5
#print axioms runSemantic
#print axioms closure3
#print axioms allWords
#print axioms levelWitness
#print axioms counts
#print axioms sharp3
end MarkedPathOrbit106
