import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace BlowupSemantic1

abbrev Arc := Nat → Nat → Bool

def Tournament (n : Nat) (A : Arc) : Prop :=
  (∀ i : Fin n, A i.val i.val = false) ∧
  (∀ i j : Fin n, i≠j → A i.val j.val = !(A j.val i.val))

/-- A tournament is acyclic iff its arc relation is transitive. -/
def Transitive (n : Nat) (A : Arc) : Prop :=
  ∀ i j k : Fin n, A i.val j.val = true → A j.val k.val = true → A i.val k.val = true

def TriangleFree (n : Nat) (A : Arc) : Prop :=
  ∀ i j k : Fin n, ¬(A i.val j.val = true ∧ A j.val k.val = true ∧ A k.val i.val = true)

instance (n : Nat) (A : Arc) : Decidable (Tournament n A) := by unfold Tournament; infer_instance
instance (n : Nat) (A : Arc) : Decidable (Transitive n A) := by unfold Transitive; infer_instance
instance (n : Nat) (A : Arc) : Decidable (TriangleFree n A) := by unfold TriangleFree; infer_instance

theorem transitiveIffTriangleFree (n : Nat) (A : Arc) (h : Tournament n A) : Transitive n A ↔ TriangleFree n A := by
  rcases h with ⟨loop,comp⟩
  constructor
  · intro trans i j k hc
    have h1 := trans i j k hc.1 hc.2.1
    by_cases he : i=k
    · subst k; rw [loop] at h1; contradiction
    · have h2 := comp i k he
      rw [h1,hc.2.2] at h2
      contradiction
  · intro free i j k hij hjk
    by_cases he : i=k
    · subst k
      by_cases hj : i=j
      · subst j; rw [loop] at hij; contradiction
      · have h := comp i j hj
        rw [hij,hjk] at h
        contradiction
    · cases hk : A i.val k.val with
      | true => rfl
      | false =>
        have h := comp i k he
        rw [hk] at h
        have hk' : A k.val i.val = true := by
          cases h2 : A k.val i.val with
          | true => rfl
          | false => rw [h2] at h; contradiction
        exact False.elim (free i j k ⟨hij,hjk,hk'⟩)

/-- A member of Fin (2^n) encodes exactly one subset of the n labelled vertices. -/
def flip (n : Nat) (s : Fin (2^n)) (A : Arc) : Arc := fun i j =>
  xor (A i j) (i != j && s.val.testBit i && s.val.testBit j)

def applyFamily (n : Nat) (A : Arc) (F : List (Fin (2^n))) : Arc :=
  F.foldl (fun B s => flip n s B) A

def Decycling (n : Nat) (A : Arc) (F : List (Fin (2^n))) : Prop :=
  Transitive n (applyFamily n A F)

instance (n : Nat) (A : Arc) (F : List (Fin (2^n))) : Decidable (Decycling n A F) := by unfold Decycling; infer_instance

def ExactInv (n : Nat) (A : Arc) (k : Nat) : Prop :=
  (∃ F : List (Fin (2^n)), F.length=k ∧ Decycling n A F) ∧
  (∀ F : List (Fin (2^n)), F.length<k → ¬Decycling n A F)

/-- Definition-level semantic preservation under each inversion. -/
theorem flipTournament (n : Nat) (A : Arc) (s : Fin (2^n)) (h : Tournament n A) : Tournament n (flip n s A) := by
  rcases h with ⟨loop,comp⟩
  constructor
  · intro i; simp [flip,loop]
  · intro i j hij
    have hij' : i.val ≠ j.val := fun h => hij (Fin.ext h)
    have hji' : j.val ≠ i.val := Ne.symm hij'
    have hc := comp i j hij
    have hb1 : (i.val != j.val) = true := bne_iff_ne.mpr hij'
    have hb2 : (j.val != i.val) = true := bne_iff_ne.mpr hji'
    simp only [flip,hb1,hb2,Bool.true_and]
    rw [hc]
    cases a : A j.val i.val <;> cases b : s.val.testBit i.val <;> cases c : s.val.testBit j.val <;> decide

theorem familyTournament (n : Nat) (A : Arc) (F : List (Fin (2^n))) (h : Tournament n A) : Tournament n (applyFamily n A F) := by
  induction F generalizing A with
  | nil => exact h
  | cons s F ih => exact ih (flip n s A) (flipTournament n A s h)

/-- Base: the only reversed arcs in the natural order are (0,2),(0,4). -/
def base : Arc := fun i j =>
  if i=j then false else if i<j then !(i==0 && (j==2 || j==4)) else (j==0 && (i==2 || i==4))

theorem baseTournament : Tournament 5 base := by decide

theorem baseNoSingle : ∀ s : Fin 32, ¬Decycling 5 base [s] := by decide

theorem baseExact : ExactInv 5 base 2 := by
  constructor
  · exact ⟨[21,20],by decide,by decide⟩
  · intro F hlen
    cases F with
    | nil => decide
    | cons s ss =>
      cases ss with
      | nil => exact baseNoSingle s
      | cons t ts => simp at hlen; omega

def cycle : Arc := fun i j => (i+1)%3==j

def factors (b : Nat) : Arc := if b=0 then (fun i j => cycle j i) else cycle

theorem cycleTournament : Tournament 3 cycle := by decide
theorem reverseCycleTournament : Tournament 3 (fun i j => cycle j i) := by decide

theorem factorExact (b : Nat) : ExactInv 3 (factors b) 1 := by
  unfold factors
  split
  · constructor
    · exact ⟨[5],by decide,by decide⟩
    · intro F h; have hz : F=[] := List.length_eq_zero_iff.mp (by omega); subst F; decide
  · constructor
    · exact ⟨[5],by decide,by decide⟩
    · intro F h; have hz : F=[] := List.length_eq_zero_iff.mp (by omega); subst F; decide

def blowup (T : Arc) (D : Nat → Arc) : Arc := fun i j =>
  if i/3=j/3 then D (i/3) (i%3) (j%3) else T (i/3) (j/3)

def six : List (Fin (2^15)) := [29162,29165,47,320,2560,20480]

theorem blowupTournament : Tournament 15 (blowup base factors) := by decide

theorem sixDecycles : Decycling 15 (blowup base factors) six := by decide

/-- Literal counterexample to the triangle-factor subclass of Conjecture 1.15.
    No finite search over six-inversion families is used: six is explicit. -/
theorem counterexample : Tournament 5 base ∧ ExactInv 5 base 2 ∧
    (∀ i : Fin 5, Tournament 3 (factors i.val) ∧ ExactInv 3 (factors i.val) 1) ∧
    (∃ F : List (Fin (2^15)), F.length < 5+2 ∧ Decycling 15 (blowup base factors) F) := by
  refine ⟨baseTournament,baseExact,?_,⟨six,by decide,sixDecycles⟩⟩
  intro i
  constructor
  · unfold factors; split
    · exact reverseCycleTournament
    · exact cycleTournament
  · exact factorExact i.val

/-- The asserted equality would in particular imply the following uniform
    three-vertex-factor subclass; the theorem refutes that literal subclass. -/
def ConjectureTriangleSubclass : Prop := ∀ n k : Nat, 2<=k → k%2=0 →
  ∀ T : Arc, Tournament n T → ExactInv n T k →
  ∀ D : Nat → Arc, (∀ i : Fin n, Tournament 3 (D i.val) ∧ ExactInv 3 (D i.val) 1) →
  ExactInv (3*n) (blowup T D) (n+k)

theorem refuteConjecture : ¬ConjectureTriangleSubclass := by
  intro h
  have c := h 5 2 (by decide) (by decide) base baseTournament baseExact factors counterexample.2.2.1
  exact c.2 six (by decide) sixDecycles

/-- The six independently oriented edges of a labelled four-vertex tournament. -/
def upper4 (a b c d e f : Bool) (i j : Nat) : Bool :=
  if i=0 then (if j=1 then a else if j=2 then b else c)
  else if i=1 then (if j=2 then d else e) else f

def arcs4 (a b c d e f : Bool) : Arc := fun i j =>
  if i=j then false else if i<j then upper4 a b c d e f i j else !(upper4 a b c d e f j i)

theorem allFour : ∀ a b c d e f : Bool,
    ∃ s : Fin 16, Decycling 4 (arcs4 a b c d e f) [s] := by decide

theorem upperEncoding4 (A : Arc) (i j : Fin 4) (hlt : i.val<j.val) :
    upper4 (A 0 1) (A 0 2) (A 0 3) (A 1 2) (A 1 3) (A 2 3) i.val j.val = A i.val j.val := by
  have hi : i.val=0 ∨ i.val=1 ∨ i.val=2 ∨ i.val=3 := by omega
  have hj : j.val=0 ∨ j.val=1 ∨ j.val=2 ∨ j.val=3 := by omega
  rcases hi with hi|hi|hi|hi <;> rcases hj with hj|hj|hj|hj <;>
    first | (exfalso; omega) | simp [upper4,hi,hj]

theorem encoding4 (A : Arc) (h : Tournament 4 A) (i j : Fin 4) :
    arcs4 (A 0 1) (A 0 2) (A 0 3) (A 1 2) (A 1 3) (A 2 3) i.val j.val = A i.val j.val := by
  by_cases he : i=j
  · subst j; simp [arcs4,h.1]
  · have hn : i.val≠j.val := fun e => he (Fin.ext e)
    by_cases hl : i.val<j.val
    · simp [arcs4,hn,hl,upperEncoding4 A i j hl]
    · have hr : j.val<i.val := by omega
      simp only [arcs4,ite_eq_right hn,ite_eq_right hl,upperEncoding4 A j i hr]
      exact (h.2 i j he).symm

theorem arbitraryFour (A : Arc) (h : Tournament 4 A) : ∃ s : Fin 16, Decycling 4 A [s] := by
  obtain ⟨s,hs⟩ := allFour (A 0 1) (A 0 2) (A 0 3) (A 1 2) (A 1 3) (A 2 3)
  refine ⟨s,?_⟩
  unfold Decycling Transitive applyFamily at hs ⊢
  simp only [List.foldl_cons,List.foldl_nil,flip] at hs ⊢
  intro i j k hij hjk
  have h1 := hs i j k
  rw [encoding4 A h i j,encoding4 A h j k,encoding4 A h i k] at h1
  exact h1 hij hjk

/-- Extend an arbitrary smaller tournament by appending transitive vertices. -/
def extend (n : Nat) (A : Arc) : Arc := fun i j => if i<n ∧ j<n then A i j else decide (i<j)

theorem extendTournament (n : Nat) (A : Arc) (h : Tournament n A) : Tournament 4 (extend n A) := by
  constructor
  · intro i
    by_cases hi : i.val<n
    · have h1 := h.1 ⟨i.val,hi⟩
      simpa [extend,hi] using h1
    · simp [extend,hi]
  · intro i j hne
    have hv : i.val≠j.val := fun e => hne (Fin.ext e)
    by_cases hh : i.val<n ∧ j.val<n
    · have h1 := h.2 ⟨i.val,hh.1⟩ ⟨j.val,hh.2⟩ (fun e => hv (congrArg (fun x : Fin n => x.val) e))
      have hr : j.val<n ∧ i.val<n := ⟨hh.2,hh.1⟩
      simpa [extend,hh,hr] using h1
    · have hr : ¬(j.val<n ∧ i.val<n) := fun h => hh ⟨h.2,h.1⟩
      simp only [extend,ite_eq_right hh,ite_eq_right hr]
      by_cases hl : i.val<j.val
      · have hh2 : ¬j.val<i.val := by omega
        simp [hl,hh2]
      · have hh2 : j.val<i.val := by omega
        simp [hl,hh2]

theorem smallTournament (n : Nat) (hn : n<=4) (A : Arc) (h : Tournament n A) :
    ∃ s : Fin (2^n), Decycling n A [s] := by
  obtain ⟨s,hs⟩ := arbitraryFour (extend n A) (extendTournament n A h)
  let t : Fin (2^n) := ⟨s.val % 2^n,Nat.mod_lt _ (Nat.two_pow_pos _)⟩
  refine ⟨t,?_⟩
  unfold Decycling Transitive applyFamily at hs ⊢
  simp only [List.foldl_cons,List.foldl_nil,flip] at hs ⊢
  intro i j k hij hjk
  have h1 := hs ⟨i.val,by omega⟩ ⟨j.val,by omega⟩ ⟨k.val,by omega⟩
  simp only [extend,i.isLt,j.isLt,k.isLt,true_and,ite_true] at h1
  simp only [t,Nat.testBit_mod_two_pow,i.isLt,j.isLt,k.isLt,decide_true,Bool.true_and] at hij hjk ⊢
  exact h1 hij hjk

/-- No base of order at most four can satisfy the original k>=2 premise. -/
theorem minimumBase (n k : Nat) (hn : n<=4) (hk : 2<=k) (A : Arc) (h : Tournament n A) : ¬ExactInv n A k := by
  intro he
  obtain ⟨s,hs⟩ := smallTournament n hn A h
  exact he.2 [s] (by simp; omega) hs

#print axioms transitiveIffTriangleFree
#print axioms flipTournament
#print axioms familyTournament
#print axioms baseExact
#print axioms factorExact
#print axioms sixDecycles
#print axioms counterexample
#print axioms refuteConjecture
#print axioms allFour
#print axioms arbitraryFour
#print axioms smallTournament
#print axioms minimumBase

end BlowupSemantic1
