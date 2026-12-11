import Std
set_option warningAsError true
namespace CircularWalk50

inductive Step where
  | up | down | flat
  deriving DecidableEq, BEq, ReflBEq, LawfulBEq, Repr

-- A row of the circular area diagram: current height i, next height j.
-- A marked corner is allowed iff it is addable at the ceiling h.
def valid (h i j : Nat) (marked : Bool) : Prop :=
  i ≤ h ∧ j ≤ h ∧ i ≤ j+1 ∧ (marked = true → i < h ∧ i ≤ j)

-- The addable corner characterization follows from exactly the affected
-- inequalities: the bound, incoming edge, and outgoing edge.
theorem addable_iff (h prev i j : Nat)
    (_hi : i ≤ h) (hin : prev ≤ i+1) (_hout : i ≤ j+1) :
    (i+1 ≤ h ∧ prev ≤ (i+1)+1 ∧ i+1 ≤ j+1) ↔
    i < h ∧ i ≤ j := by omega

-- Shift heights by one: allowed strip is 0,...,h+1.
-- The bottom 0 is not a row-start height. Flat steps allowed only inside.
def step (h : Nat) (x : Nat) (s : Step) : Option Nat :=
  match s with
  | .up => if x < h+1 then some (x+1) else none
  | .down => if 0 < x ∧ x ≤ h+1 then some (x-1) else none
  | .flat => if 0 < x ∧ x ≤ h then some x else none

def walk (h : Nat) (x : Nat) : List Step → Option Nat
  | [] => some x
  | s::ss => (step h x s).bind (fun y => walk h y ss)

theorem walk_append (h x : Nat) (a b : List Step) :
    walk h x (a++b) = (walk h x a).bind (fun y => walk h y b) := by
  induction a generalizing x with
  | nil => rfl
  | cons s ss ih =>
    simp only [List.cons_append, walk]
    cases hs : step h x s with
    | none => rfl
    | some y => exact ih y

theorem walk_ups (h x k : Nat) (hx : x ≤ h+1) :
    walk h x (List.replicate k Step.up) =
      if x+k ≤ h+1 then some (x+k) else none := by
  induction k generalizing x with
  | zero => simp [walk,hx]
  | succ k ih =>
    rw [List.replicate_succ]
    simp only [walk, step]
    by_cases hc : x < h+1
    · simp [hc, ih (x+1) (by omega : x+1 ≤ h+1)]
      rw [show x+1+k = x+(k+1) by omega]
    · have hnot : ¬ x+(k+1) ≤ h+1 := by omega
      simp [hc,hnot]

def block (i j : Nat) (marked : Bool) : List Step :=
  if marked then Step.flat :: List.replicate (j-i) Step.up
  else Step.down :: List.replicate (j+1-i) Step.up

theorem block_walk (h i j : Nat) (marked : Bool)
    (hv : valid h i j marked) :
    walk h (i+1) (block i j marked) = some (j+1) := by
  obtain ⟨hi,hj,hij,hm⟩ := hv
  cases marked
  · have hh : i+1 ≤ h+1 := by omega
    have hu : i+(j+1-i) = j+1 := by omega
    simp [block,walk,step,hh,walk_ups h i (j+1-i) (by omega),hu,hj]
  · have ⟨hil,hij'⟩ := hm rfl
    have hh : i+1 ≤ h := by omega
    have hu : i+1+(j-i) = j+1 := by omega
    simp [block,walk,step,hh,walk_ups h (i+1) (j-i) (by omega),hu,hj]

def ups (s : List Step) := s.count Step.up
def downs (s : List Step) := s.count Step.down
def flats (s : List Step) := s.count Step.flat

theorem block_stats (i j : Nat) (marked : Bool) (hv : i ≤ j+1)
    (hm : marked = true → i ≤ j) :
    ups (block i j marked) + i = downs (block i j marked) + j ∧
    downs (block i j marked) + flats (block i j marked) = 1 ∧
    flats (block i j marked) = (if marked then 1 else 0) := by
  cases marked
  · simp [block,ups,downs,flats,List.count_replicate]
    omega
  · have h := hm rfl
    simp [block,ups,downs,flats,List.count_replicate]
    omega

-- Each pure block code uniquely determines its next height and mark,
-- given its row start and the admissibility inequalities.
theorem block_injective (i j k : Nat) (m n : Bool)
    (hij : i ≤ j+1) (hik : i ≤ k+1)
    (hm : m = true → i ≤ j) (hn : n = true → i ≤ k)
    (he : block i j m = block i k n) : j = k ∧ m = n := by
  have a := block_stats i j m hij hm
  have b := block_stats i k n hik hn
  rw [he] at a
  have hjk : j = k := by omega
  have hmn : m = n := by cases m <;> cases n <;> simp_all
  exact ⟨hjk,hmn⟩

abbrev Row := Nat × Bool

def encode (i : Nat) : List Row → List Step
  | [] => []
  | (j,m)::rs => block i j m ++ encode j rs

def rowsValid (h i : Nat) : List Row → Prop
  | [] => i ≤ h
  | (j,m)::rs => valid h i j m ∧ rowsValid h j rs

def endpoint (i : Nat) : List Row → Nat
  | [] => i
  | (j,_)::rs => endpoint j rs

def marks : List Row → Nat
  | [] => 0
  | (_,m)::rs => (if m then 1 else 0) + marks rs

theorem encode_walk (h i : Nat) (rs : List Row) (hv : rowsValid h i rs) :
    walk h (i+1) (encode i rs) = some (endpoint i rs + 1) := by
  induction rs generalizing i with
  | nil => rfl
  | cons r rs ih =>
    rcases r with ⟨j,m⟩
    obtain ⟨hb,hr⟩ := hv
    simp [encode,endpoint,walk_append,block_walk h i j m hb,ih j hr]

theorem encode_stats (h i : Nat) (rs : List Row) (hv : rowsValid h i rs) :
    ups (encode i rs) + i = downs (encode i rs) + endpoint i rs ∧
    downs (encode i rs) + flats (encode i rs) = rs.length ∧
    flats (encode i rs) = marks rs := by
  induction rs generalizing i with
  | nil => simp [encode,endpoint,ups,downs,flats,marks]
  | cons r rs ih =>
    rcases r with ⟨j,m⟩
    obtain ⟨hb,hr⟩ := hv
    have h1 := block_stats i j m hb.2.2.1 (fun hm => (hb.2.2.2 hm).2)
    have h2 := ih j hr
    simp only [encode,endpoint,marks,List.length_cons,ups,downs,flats,List.count_append] at h1 h2 ⊢
    omega

theorem count_partition (ss : List Step) :
    ups ss + downs ss + flats ss = ss.length := by
  induction ss with
  | nil => rfl
  | cons s ss ih => cases s <;> simp [ups,downs,flats] at ih ⊢ <;> omega

theorem closed_counts (h i : Nat) (rs : List Row)
    (hv : rowsValid h i rs) (hc : endpoint i rs = i) :
    ups (encode i rs) = rs.length - marks rs ∧
    downs (encode i rs) = rs.length - marks rs ∧
    flats (encode i rs) = marks rs ∧
    (encode i rs).length + marks rs = 2*rs.length := by
  have hh := encode_stats h i rs hv
  have hp := count_partition (encode i rs)
  omega

#print axioms addable_iff
#print axioms walk_append
#print axioms walk_ups
#print axioms block_walk
#print axioms block_stats
#print axioms block_injective
#print axioms encode_walk
#print axioms encode_stats
#print axioms closed_counts

abbrev Code := Bool × Nat

def renderCode (c : Code) : List Step :=
  (if c.1 then Step.flat else Step.down) :: List.replicate c.2 Step.up

def renderCodes : List Code → List Step
  | [] => []
  | c::cs => renderCode c ++ renderCodes cs

-- Unique decomposition into a leading run of ups and rows.
def unpack : List Step → Nat × List Code
  | [] => (0,[])
  | .up::ss => let (k,cs) := unpack ss; (k+1,cs)
  | .down::ss => let (k,cs) := unpack ss; (0,(false,k)::cs)
  | .flat::ss => let (k,cs) := unpack ss; (0,(true,k)::cs)

theorem render_unpack (ss : List Step) :
    List.replicate (unpack ss).1 Step.up ++ renderCodes (unpack ss).2 = ss := by
  induction ss with
  | nil => rfl
  | cons s ss ih =>
    cases hu : unpack ss with
    | mk k cs =>
      simp only [hu] at ih
      cases s <;> simp [unpack,hu,renderCodes,renderCode,List.replicate_succ,ih]

theorem unpack_ups (k : Nat) (cs : List Step) :
    unpack (List.replicate k Step.up ++ cs) = ((unpack cs).1+k,(unpack cs).2) := by
  induction k with
  | zero => simp
  | succ k ih =>
    simp [List.replicate_succ,unpack,ih,Nat.add_assoc]

theorem unpack_codes (cs : List Code) :
    unpack (renderCodes cs) = (0,cs) := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    rcases c with ⟨m,k⟩
    cases m <;> simp [renderCodes,renderCode,unpack,unpack_ups,ih]

def next (i : Nat) (c : Code) : Nat :=
  if c.1 then i+c.2 else i+c.2-1

def decodeRows (i : Nat) : List Code → List Row
  | [] => []
  | c::cs => (next i c,c.1)::decodeRows (next i c) cs

theorem no_zero_start (h : Nat) (c : Code) (cs : List Code) :
    walk h 0 (renderCodes (c::cs)) = none := by
  rcases c with ⟨m,k⟩
  cases m <;> simp [renderCodes,renderCode,walk,step]

theorem code_walk (h i : Nat) (c : Code) (y : Nat)
    (hi : i ≤ h) (hy : 0 < y)
    (hw : walk h (i+1) (renderCode c) = some y) :
    y = next i c + 1 ∧ valid h i (next i c) c.1 ∧
    block i (next i c) c.1 = renderCode c := by
  rcases c with ⟨m,k⟩
  cases m
  · have hh : i+1 ≤ h+1 := by omega
    simp [renderCode,walk,step,hh,walk_ups h i k (by omega)] at hw
    have hk : i+k-1+1-i = k := by omega
    refine ⟨by simp [next]; omega, ?_, ?_⟩
    · simp [valid,next]
      omega
    · simp [block,next,renderCode,hk]
  · simp [renderCode,walk,step] at hw
    split at hw
    · rename_i hflat
      have hh : i+1 ≤ h+1 := by omega
      simp [walk_ups h (i+1) k hh] at hw
      refine ⟨by simp [next]; omega, ?_, ?_⟩
      · simp [valid,next]
        omega
      · simp [block,next,renderCode]
    · simp at hw

theorem decode_valid (h i z : Nat) (cs : List Code) (hi : i ≤ h)
    (hw : walk h (i+1) (renderCodes cs) = some (z+1)) :
    rowsValid h i (decodeRows i cs) ∧ endpoint i (decodeRows i cs) = z ∧
    encode i (decodeRows i cs) = renderCodes cs := by
  induction cs generalizing i with
  | nil =>
    simp [renderCodes,walk] at hw
    simp [decodeRows,rowsValid,endpoint,encode,renderCodes,hw]
    omega
  | cons c cs ih =>
    simp only [renderCodes,walk_append] at hw
    cases hb : walk h (i+1) (renderCode c) with
    | none => simp [hb] at hw
    | some y =>
      simp [hb] at hw
      have hy : 0 < y := by
        cases y with
        | zero =>
          cases cs with
          | nil => simp [renderCodes,walk] at hw
          | cons d ds => rw [no_zero_start h d ds] at hw; simp at hw
        | succ y => omega
      obtain ⟨hyj,hvalid,hcode⟩ := code_walk h i c y hi hy hb
      rw [hyj] at hw
      obtain ⟨hrows,hend,henc⟩ := ih (next i c) hvalid.2.1 hw
      simp [decodeRows,rowsValid,endpoint,encode,renderCodes,hvalid,hrows,hend,henc,hcode]

theorem encode_codes (i : Nat) (rs : List Row) :
    ∃ cs : List Code, encode i rs = renderCodes cs := by
  induction rs generalizing i with
  | nil => exact ⟨[],rfl⟩
  | cons r rs ih =>
    rcases r with ⟨j,m⟩
    obtain ⟨cs,hcs⟩ := ih j
    refine ⟨(m,if m then j-i else j+1-i)::cs,?_⟩
    cases m <;> simp [encode,renderCodes,renderCode,block,hcs]

theorem decode_encode (h i : Nat) (rs : List Row) (hv : rowsValid h i rs) :
    decodeRows i (unpack (encode i rs)).2 = rs := by
  induction rs generalizing i with
  | nil => rfl
  | cons r rs ih =>
    rcases r with ⟨j,m⟩
    obtain ⟨hb,hr⟩ := hv
    obtain ⟨cs,hcs⟩ := encode_codes j rs
    have hc : unpack (encode j rs) = (0,cs) := by rw [hcs,unpack_codes]
    have htail : decodeRows j cs = rs := by simpa [hc] using ih j hr
    cases m
    · have hij : i ≤ j+1 := hb.2.2.1
      have he : i+(j+1-i)-1=j := by omega
      simp [encode,block,unpack,unpack_ups,hc,decodeRows,next,he,htail]
    · have hij : i ≤ j := (hb.2.2.2 rfl).2
      have he : i+(j-i)=j := by omega
      simp [encode,block,unpack,unpack_ups,hc,decodeRows,next,he,htail]

-- Exact surjectivity on closed strip words starting at a row cut.
-- The empty word is allowed too; initial prefix ups must be zero.
theorem closed_word_bijection (h i : Nat) (ss : List Step) (hi : i ≤ h)
    (hc : walk h (i+1) ss = some (i+1)) (hcut : (unpack ss).1 = 0) :
    ∃ rs : List Row, (rowsValid h i rs ∧ endpoint i rs = i ∧ encode i rs = ss) ∧
      ∀ rs' : List Row, (rowsValid h i rs' ∧ endpoint i rs' = i ∧ encode i rs' = ss) → rs' = rs := by
  have hh := render_unpack ss
  rw [hcut] at hh
  simp at hh
  refine ⟨decodeRows i (unpack ss).2, ?_, ?_⟩
  · have hw : walk h (i+1) (renderCodes (unpack ss).2) = some (i+1) := by rw [hh]; exact hc
    obtain ⟨hv,he,henc⟩ := decode_valid h i i (unpack ss).2 hi hw
    exact ⟨hv,he,henc.trans hh⟩
  · intro rs hr
    have hdec := decode_encode h i rs hr.1
    rw [hr.2.2] at hdec
    exact hdec.symm

#print axioms render_unpack
#print axioms unpack_codes
#print axioms code_walk
#print axioms decode_valid
#print axioms decode_encode
#print axioms closed_word_bijection

end CircularWalk50
