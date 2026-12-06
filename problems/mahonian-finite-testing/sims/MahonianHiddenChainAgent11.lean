import Std
set_option maxRecDepth 10000
set_option maxSynthPendingDepth 100
set_option linter.unusedSimpArgs false

/-! Literal auxiliary-bit degree-ten construction. The all-length dependency
obstruction below uses equality of the two-bit linear forms (codes 0..3)
at each block, rather than enumerating permutations. -/
namespace MahonianHiddenChain11
abbrev Word := List Nat

def val (w : Word) (i : Nat) : Nat := w[i]?.getD 0
abbrev marker (w : Word) (i : Nat) : Prop :=
  0 < i ∧ i+3 < w.length ∧
  val w (i-1)<val w i ∧ val w (i-1)<val w (i+1) ∧ val w (i-1)<val w (i+2) ∧
  val w (i+3)<val w i ∧ val w (i+3)<val w (i+1) ∧ val w (i+3)<val w (i+2)

def indicator (p : Prop) [Decidable p] : Nat := if p then 1 else 0

def inv3 (w : Word) (i : Nat) : Nat :=
  indicator (val w (i+1)<val w i) + indicator (val w (i+2)<val w i) +
  indicator (val w (i+2)<val w (i+1))

abbrev active (w : Word) (i : Nat) : Prop := marker w i ∧ (inv3 w i=1 ∨ inv3 w i=2)
instance activeDec (w : Word) (i : Nat) : Decidable (active w i) := by unfold active marker; infer_instance

def isB (w : Word) (i : Nat) : Bool := decide (val w (i-1)<val w (i+3))

def rank3 (w : Word) (i x : Nat) : Nat :=
  indicator (val w i<x)+indicator (val w (i+1)<x)+indicator (val w (i+2)<x)

def symbol (w : Word) (i : Nat) : Nat :=
  let a := val w (i+4); let b := val w (i+5); let c := val w (i+6)
  let lo := min a (min b c); let hi := max a (max b c)
  let mid := a+b+c-lo-hi
  if rank3 w i lo=0 ∧ rank3 w i mid=0 then rank3 w i hi else 9

inductive Mode where
  | idle | start | one | two | three | four
  deriving DecidableEq, Repr, Inhabited

def own : Mode → Nat
  | .idle => 1 | .start => 0 | .one => 2 | .two => 2 | .three => 3 | .four => 3

def incoming : Mode → Nat
  | .idle => 0 | .start => 2 | .one => 2 | .two => 3 | .three => 3 | .four => 1

def fromB : Mode → Bool
  | .start | .two | .four => true
  | _ => false

def toB : Mode → Bool
  | .one | .three => true
  | _ => false

def nextMode : Mode → Mode
  | .start => .one | .one => .two | .two => .three | .three => .four | .four => .idle
  | .idle => .idle

def chooseMode (b c : Bool) (s : Nat) : Mode :=
  match b,c,s with
  | true,false,0 => .start
  | false,true,0 => .one
  | true,false,1 => .two
  | false,true,1 => .three
  | true,false,2 => .four
  | _,_,_ => .idle

def mode (w : Word) (i : Nat) : Mode :=
  if active w i ∧ active w (i+4) ∧ val w (i+7)<val w (i-1) then
    chooseMode (isB w i) (isB w (i+4)) (symbol w i)
  else .idle

theorem choose_info (b c : Bool) (s : Nat) (h : chooseMode b c s ≠ .idle) :
    fromB (chooseMode b c s)=b ∧ toB (chooseMode b c s)=c := by
  cases b <;> cases c <;> cases s <;> try simp_all [chooseMode,fromB,toB]
  all_goals rename_i s; cases s <;> try simp_all [chooseMode,fromB,toB]
  all_goals rename_i s; cases s <;> simp_all [chooseMode,fromB,toB]

theorem nonidle_info {w : Word} {i : Nat} (h : mode w i ≠ .idle) :
    active w i ∧ active w (i+4) ∧ val w (i+7)<val w (i-1) ∧
    fromB (mode w i)=isB w i ∧ toB (mode w i)=isB w (i+4) := by
  by_cases ht : active w i ∧ active w (i+4) ∧ val w (i+7)<val w (i-1)
  · simp only [mode,if_pos ht] at h ⊢
    exact ⟨ht.1,ht.2.1,ht.2.2,choose_info _ _ _ h⟩
  · simp only [mode,if_neg ht] at h
    exact False.elim (h rfl)

theorem marker_spacing (w : Word) (i j : Nat) (hi : marker w i) (hj : marker w j)
    (hij : i<j) : i+4≤j := by
  by_cases h : i+4≤j
  · exact h
  have e : j=i+1 ∨ j=i+2 ∨ j=i+3 := by omega
  rcases e with e|e|e <;> subst j
  · have a := hi.2.2.2.2.2.1
    have b := hj.2.2.2.2.1
    rw [show i+1-1=i by omega, show i+1+2=i+3 by omega] at b
    omega
  · have a := hi.2.2.2.2.2.2.1
    have b := hj.2.2.2.1
    rw [show i+2-1=i+1 by omega, show i+2+1=i+3 by omega] at b
    omega
  · have a := hi.2.2.2.2.2.2.2
    have b := hj.2.2.1
    rw [show i+3-1=i+2 by omega] at b
    omega

-- In a selected XOR sum, the coefficient at the two variables of block i is
-- zero precisely when the selected own and predecessor forms agree.
def Balanced (w : Word) (s : Nat → Bool) : Prop :=
  ∀ i, (if s i then own (mode w i) else 0) =
    (if 4≤i ∧ s (i-4)=true then incoming (mode w (i-4)) else 0)

theorem own_zero (m : Mode) : own m=0 ↔ m=.start := by cases m <;> decide

theorem outgoing_nonzero (m : Mode) (h : m≠.idle) : incoming m≠0 := by
  cases m <;> simp_all [incoming]

theorem deterministic_next (m n : Mode) (hm : m≠.idle) (he : incoming m=own n)
    (hs : n≠.idle → toB m=fromB n) : n=nextMode m := by
  cases m <;> cases n <;> simp_all [incoming,own,fromB,toB,nextMode]

theorem start_exists (w : Word) (s : Nat → Bool) (bal : Balanced w s)
    (i : Nat) (hi : s i=true) : ∃ j, s j=true ∧ mode w j=.start := by
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases h : mode w i=.start
    · exact ⟨i,hi,h⟩
    have hb := bal i
    rw [hi,if_pos rfl] at hb
    by_cases hp : 4≤i ∧ s (i-4)=true
    · exact ih (i-4) (by omega) hp.2
    · rw [if_neg hp] at hb
      exact False.elim (h ((own_zero _).mp hb))

theorem forced_next {w : Word} {s : Nat → Bool} (bal : Balanced w s)
    {i : Nat} {m : Mode} (hi : s i=true) (hm : mode w i=m) (hn : m≠.idle) :
    s (i+4)=true ∧ mode w (i+4)=nextMode m := by
  have h := bal (i+4)
  have hc : 4≤i+4 ∧ s (i+4-4)=true := ⟨by omega,by simpa only [Nat.add_sub_cancel] using hi⟩
  rw [if_pos hc,show i+4-4=i by omega,hm] at h
  have nz := outgoing_nonzero m hn
  have hj : s (i+4)=true := by
    by_cases htrue : s (i+4)=true
    · exact htrue
    · rw [if_neg htrue] at h
      exact False.elim (nz h.symm)
  have he : own (mode w (i+4))=incoming m := by
    simpa only [if_pos hj] using h
  have mi := nonidle_info (show mode w i≠.idle by rw [hm];exact hn)
  have hs : mode w (i+4)≠.idle → toB m=fromB (mode w (i+4)) := by
    intro h'
    have mj := nonidle_info h'
    rw [← hm,mi.2.2.2.2,mj.2.2.2.1]
  exact ⟨hj,deterministic_next m _ hn he.symm hs⟩

/-- Every nonzero dependency contains the six prescribed, consecutive rows. -/
theorem dependency_six (w : Word) (s : Nat → Bool) (bal : Balanced w s)
    (nonempty : ∃ i, s i=true) :
    ∃ j, s j=true ∧ mode w j=.start ∧
      s (j+4)=true ∧ mode w (j+4)=.one ∧
      s (j+8)=true ∧ mode w (j+8)=.two ∧
      s (j+12)=true ∧ mode w (j+12)=.three ∧
      s (j+16)=true ∧ mode w (j+16)=.four ∧
      s (j+20)=true ∧ mode w (j+20)=.idle := by
  obtain ⟨i,hi⟩ := nonempty
  obtain ⟨j,hj,h0⟩ := start_exists w s bal i hi
  obtain ⟨s1,m1⟩ := forced_next bal hj h0 (by decide)
  obtain ⟨s2,m2⟩ := forced_next bal s1 m1 (by decide)
  obtain ⟨s3,m3⟩ := forced_next bal s2 m2 (by decide)
  obtain ⟨s4,m4⟩ := forced_next bal s3 m3 (by decide)
  obtain ⟨s5,m5⟩ := forced_next bal s4 m4 (by decide)
  exact ⟨j,hj,h0,s1,m1,s2,m2,s3,m3,s4,m4,s5,m5⟩

/-- Literal no-short-dependency theorem, universal in the word and selection. -/
theorem no_literal_short_dependency (w : Word) (s : Nat → Bool)
    (valid : ∀ i, s i=true → active w i) (bal : Balanced w s)
    (hn : w.length<25) : ∀ i, s i=false := by
  intro i
  cases e : s i with
  | false => rfl
  | true =>
    obtain ⟨j,hj,_,_,_,_,_,_,_,_,_,h5,_⟩ := dependency_six w s bal ⟨i,e⟩
    have a := (valid j hj).1.1
    have b := (valid (j+20) h5).1.2.1
    omega

-- Exact local coefficient budget. Orientation bit a has two possible values.
theorem correction_range (a y : Nat) (ha : a≤1) (hy : y≤1) :
    0≤(1:Int)+(y:Int)-(a:Int) ∧ (1:Int)+(y:Int)-(a:Int)≤2 := by omega

-- A second bit distinguishes the two permutations at each active weight.
def bbit (w : Word) (i : Nat) : Nat :=
  indicator (val w (i+1)<val w i ∧ val w (i+1)<val w (i+2))

def abit (w : Word) (i : Nat) : Nat := inv3 w i-1

def formValue (f a b : Nat) : Nat :=
  if f=0 then 0 else if f=1 then a else if f=2 then b else (a+b)%2

theorem form_bound (f a b : Nat) (ha : a≤1) (hb : b≤1) : formValue f a b≤1 := by
  unfold formValue; split <;> (try split) <;> (try split) <;> omega

theorem active_abit_bound {w : Word} {i : Nat} (h : active w i) : abit w i≤1 := by
  unfold abit
  rcases h.2 with h|h <;> omega

theorem bbit_bound (w : Word) (i : Nat) : bbit w i≤1 := by
  unfold bbit indicator; split <;> omega

def outputBit (w : Word) (i : Nat) : Nat :=
  (formValue (own (mode w i)) (abit w i) (bbit w i) +
   formValue (incoming (mode w i)) (abit w (i+4)) (bbit w (i+4)))%2

def localCoefficient (w : Word) (i : Nat) : Int :=
  (indicator (val w (i+7)<val w (i-1)):Int) +
  (if mode w i=.idle then 0 else (outputBit w i:Int)-(abit w i:Int))

theorem literal_coefficient_range (w : Word) (i : Nat) :
    0≤localCoefficient w i ∧ localCoefficient w i≤2 := by
  by_cases hm : mode w i=.idle
  · simp only [localCoefficient,if_pos hm,Int.add_zero]
    unfold indicator; split <;> decide
  · obtain ⟨ha,_,hp,_,_⟩ := nonidle_info hm
    have hb := active_abit_bound ha
    have hy : outputBit w i≤1 := by unfold outputBit; omega
    simp only [localCoefficient,if_neg hm,indicator,if_pos hp,Int.natCast_one]
    omega

def orbitWords : List Word := [[0,2,4,3,1],[0,3,2,4,1],[0,3,4,2,1],[0,4,2,3,1]]

theorem active_digit_table : orbitWords.all (fun w => decide (active w 1)) = true ∧
    orbitWords.map (fun w => (abit w 1,bbit w 1)) = [(0,0),(0,1),(1,0),(1,1)] := by decide +kernel

-- The literal witness and all six rows, no externally provided certificate.
def witness : Word := [6,23,25,24,7,20,22,21,4,16,19,18,5,13,17,15,2,10,14,11,3,8,12,9,1]

theorem witness_is_permutation : witness.length=25 ∧ witness.Nodup ∧
    witness.all (fun x => decide (1≤x ∧ x≤25)) = true := by decide +kernel

theorem witness_active : (List.range 25).filter (fun i => decide (active witness i)) = [1,5,9,13,17,21] := by decide +kernel

theorem witness_modes : [1,5,9,13,17,21].map (mode witness) =
    [.start,.one,.two,.three,.four,.idle] := by decide +kernel

theorem witness_rows : [1,5,9,13,17,21].map (fun i => (own (mode witness i),incoming (mode witness i))) =
    [(0,2),(2,2),(2,3),(3,3),(3,1),(1,0)] := by decide +kernel

#print axioms choose_info
#print axioms nonidle_info
#print axioms marker_spacing
#print axioms deterministic_next
#print axioms start_exists
#print axioms forced_next
#print axioms dependency_six
#print axioms no_literal_short_dependency
#print axioms correction_range
#print axioms form_bound
#print axioms literal_coefficient_range
#print axioms active_digit_table
#print axioms witness_is_permutation
#print axioms witness_active
#print axioms witness_modes
#print axioms witness_rows
end MahonianHiddenChain11
