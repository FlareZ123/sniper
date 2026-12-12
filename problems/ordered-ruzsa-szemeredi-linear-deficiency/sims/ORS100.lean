import Std
namespace ORS100
abbrev Live := Nat → Prop
def erase (S : Live) (c : Nat) : Live := fun x => S x ∧ x ≠ c
def erase2 (S : Live) (c d : Nat) : Live := fun x => S x ∧ x ≠ c ∧ x ≠ d
def interval (m : Nat) : Live := fun x => 1 ≤ x ∧ x ≤ m
def hole (L : Nat) : Live := fun x => 1 ≤ x ∧ x ≤ L ∧ x ≠ L-3
def two (a b : Nat) : Live := fun x => x = a ∨ x = b

-- The cost index records single-class AP operations, which may leave at most
-- one or two individual edges depending on the order; parallelograms cost zero.
inductive DStep : Live → Live → Nat → Prop
| pair (S : Live) (a b : Nat) (ha : 0 < a) (hab : a < b)
    (hd : b-a ≠ a) (h1 : S a) (h2 : S b) (h3 : S (a+b)) (h4 : S (b-a)) :
    DStep S (erase2 S (a+b) (b-a)) 0
| ap (S : Live) (d : Nat) (hd : 0 < d)
    (hd2 : d = 1 ∨ d = 2) (h1 : S d) (h2 : S (2*d)) (h3 : S (3*d)) : DStep S (erase S (2*d)) 1

inductive Chain : Live → Live → Nat → Prop
| nil (S : Live) : Chain S S 0
| cons {S T U : Live} {k l : Nat} : DStep S T k → Chain T U l → Chain S U (k+l)

theorem Chain.trans {S T U : Live} {k l : Nat} (h : Chain S T k) (h' : Chain T U l) :
    Chain S U (k+l) := by
  induction h with
  | nil => simpa using h'
  | @cons S T V k' l' hstep htail ih =>
    rw [Nat.add_assoc]
    exact .cons hstep (ih h')

theorem init_hole (m : Nat) (hm : 9 ≤ m) : DStep (interval m) (hole (m-1)) 0 := by
  have h : DStep (interval m) (erase2 (interval m) (2+(m-2)) ((m-2)-2)) 0 := by
    apply DStep.pair (a := 2) (b := m-2) <;> (try simp [interval]) <;> omega
  have he : erase2 (interval m) (2+(m-2)) ((m-2)-2) = hole (m-1) := by
    funext x; apply propext; simp [erase2, interval, hole]; omega
  exact he ▸ h

theorem hole_reduce (L : Nat) (hL : 12 ≤ L) : Chain (hole L) (hole (L-4)) 0 := by
  let S := erase2 (hole L) (1+(L-1)) ((L-1)-1)
  have h1 : DStep (hole L) S 0 := by
    apply DStep.pair (a := 1) (b := L-1) <;> (try simp [hole]) <;> omega
  have h2 : DStep S (erase2 S (3+(L-4)) ((L-4)-3)) 0 := by
    apply DStep.pair (a := 3) (b := L-4) <;> (try simp [S, erase2, hole]) <;> omega
  have he : erase2 S (3+(L-4)) ((L-4)-3) = hole (L-4) := by
    funext x; apply propext; simp [S, erase2, hole]; omega
  rw [he] at h2
  exact .cons h1 (.cons h2 (.nil _))

-- It is easier to write the live predicates explicitly and identify final
-- predicates by extensional equality; we leave the cost sum in normal form.
theorem terminal8 : Chain (hole 8) (two 3 4) 1 := by
  let S1 := erase (hole 8) (2*1)
  let S2 := erase2 S1 (1+7) (7-1)
  let S3 := erase2 S2 (3+4) (4-3)
  have h1 : DStep (hole 8) S1 1 := by apply DStep.ap (d:=1) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have h2 : DStep S1 S2 0 := by apply DStep.pair (a:=1) (b:=7) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have h3 : DStep S2 S3 0 := by apply DStep.pair (a:=3) (b:=4) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have he : S3 = two 3 4 := by funext x; apply propext; simp [S3,S2,S1,erase,erase2,hole,two]; omega
  rw [he] at h3
  exact .cons h1 (.cons h2 (.cons h3 (.nil _)))

theorem terminal9 : Chain (hole 9) (two 1 4) 0 := by
  let S1 := erase2 (hole 9) (1+8) (8-1)
  let S2 := erase2 S1 (3+5) (5-3)
  let S3 := erase2 S2 (1+4) (4-1)
  have h1 : DStep (hole 9) S1 0 := by apply DStep.pair (a:=1) (b:=8) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have h2 : DStep S1 S2 0 := by apply DStep.pair (a:=3) (b:=5) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have h3 : DStep S2 S3 0 := by apply DStep.pair (a:=1) (b:=4) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have he : S3 = two 1 4 := by funext x; apply propext; simp [S3,S2,S1,erase2,hole,two]; omega
  rw [he] at h3
  exact .cons h1 (.cons h2 (.cons h3 (.nil _)))

theorem terminal10 : Chain (hole 10) (two 3 5) 1 := by
  let S1 := erase2 (hole 10) (4+5) (5-4)
  let S2 := erase S1 (2*2)
  let S3 := erase2 S2 (2+8) (8-2)
  let S4 := erase2 S3 (3+5) (5-3)
  have h1 : DStep (hole 10) S1 0 := by apply DStep.pair (a:=4) (b:=5) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have h2 : DStep S1 S2 1 := by apply DStep.ap (d:=2) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have h3 : DStep S2 S3 0 := by apply DStep.pair (a:=2) (b:=8) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have h4 : DStep S3 S4 0 := by apply DStep.pair (a:=3) (b:=5) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have he : S4 = two 3 5 := by funext x; apply propext; simp [S4,S3,S2,S1,erase,erase2,hole,two]; omega
  rw [he] at h4
  exact .cons h1 (.cons h2 (.cons h3 (.cons h4 (.nil _))))

theorem terminal11 : Chain (hole 11) (two 1 5) 0 := by
  let S1 := erase2 (hole 11) (1+10) (10-1)
  let S2 := erase2 S1 (2+5) (5-2)
  let S3 := erase2 S2 (4+6) (6-4)
  let S4 := erase2 S3 (1+5) (5-1)
  have h1 : DStep (hole 11) S1 0 := by apply DStep.pair (a:=1) (b:=10) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have h2 : DStep S1 S2 0 := by apply DStep.pair (a:=2) (b:=5) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have h3 : DStep S2 S3 0 := by apply DStep.pair (a:=4) (b:=6) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have h4 : DStep S3 S4 0 := by apply DStep.pair (a:=1) (b:=5) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have he : S4 = two 1 5 := by funext x; apply propext; simp [S4,S3,S2,S1,erase2,hole,two]; omega
  rw [he] at h4
  exact .cons h1 (.cons h2 (.cons h3 (.cons h4 (.nil _))))

theorem all_holes (L : Nat) (h : 8 ≤ L) : ∃ a b, Chain (hole L) (two a b) (if L%2=0 then 1 else 0) := by
  induction L using Nat.strongRecOn with
  | ind L ih =>
    by_cases hL : 12 ≤ L
    · have hsmall : L-4 < L := by omega
      have hmin : 8 ≤ L-4 := by omega
      obtain ⟨a,b,hc⟩ := ih (L-4) hsmall hmin
      have he : (L-4)%2 = L%2 := by omega
      rw [he] at hc
      exact ⟨a,b,by simpa using Chain.trans (hole_reduce L hL) hc⟩
    · have hs : L=8 ∨ L=9 ∨ L=10 ∨ L=11 := by omega
      rcases hs with rfl|rfl|rfl|rfl
      · exact ⟨3,4,terminal8⟩
      · exact ⟨1,4,terminal9⟩
      · exact ⟨3,5,terminal10⟩
      · exact ⟨1,5,terminal11⟩

theorem all_large_intervals (m : Nat) (hm : 9 ≤ m) : ∃ a b, Chain (interval m) (two a b) (if m%2=1 then 1 else 0) := by
  obtain ⟨a,b,hc⟩ := all_holes (m-1) (by omega)
  have he : (if (m-1)%2=0 then (1:Nat) else 0) = (if m%2=1 then 1 else 0) := by split <;> split <;> omega
  rw [he] at hc
  exact ⟨a,b,by simpa using Chain.trans (.cons (init_hole m hm) (.nil _)) hc⟩

-- An independent arithmetic check of the ORIGINAL A45 terminal schedules.
theorem a45_terminal8 : Chain (hole 8) (fun x => x=1 ∨ x=3 ∨ x=7) 0 := by
  let S1 := erase2 (hole 8) (1+3) (3-1)
  let S2 := erase2 S1 (1+7) (7-1)
  have h1 : DStep (hole 8) S1 0 := by apply DStep.pair (a:=1) (b:=3) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have h2 : DStep S1 S2 0 := by apply DStep.pair (a:=1) (b:=7) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have he : S2 = (fun x => x=1 ∨ x=3 ∨ x=7) := by funext x; apply propext; simp [S2,S1,erase2,hole]; omega
  rw [he] at h2
  exact .cons h1 (.cons h2 (.nil _))

theorem a45_terminal10 : Chain (hole 10) (fun x => x=2 ∨ x=3 ∨ x=9) 0 := by
  let S1 := erase2 (hole 10) (1+5) (5-1)
  let S2 := erase2 S1 (1+9) (9-1)
  let S3 := erase2 S2 (2+3) (3-2)
  have h1 : DStep (hole 10) S1 0 := by apply DStep.pair (a:=1) (b:=5) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have h2 : DStep S1 S2 0 := by apply DStep.pair (a:=1) (b:=9) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have h3 : DStep S2 S3 0 := by apply DStep.pair (a:=2) (b:=3) <;> (try dsimp (config := {zetaDelta := true}) [erase,erase2,hole,interval]) <;> decide
  have he : S3 = (fun x => x=2 ∨ x=3 ∨ x=9) := by funext x; apply propext; simp [S3,S2,S1,erase2,hole]; omega
  rw [he] at h3
  exact .cons h1 (.cons h2 (.cons h3 (.nil _)))

-- Abstract graph batch: a move consumes its two targets from the six
-- required edges, and later moves cannot rely on earlier targets.
structure Move (E : Type) where
  required : List E
  removed : List E

def Apply {E : Type} (G : E → Prop) (m : Move E) : E → Prop := fun e => G e ∧ e ∉ m.removed
inductive LegalTrace {E : Type} : (E → Prop) → List (Move E) → (E → Prop) → Prop
| nil (G) : LegalTrace G [] G
| cons {G H : E → Prop} {m : Move E} {ms : List (Move E)} :
  (∀ e ∈ m.required, G e) → LegalTrace (Apply G m) ms H → LegalTrace G (m::ms) H

def survivors {E : Type} (G : E → Prop) (ms : List (Move E)) : E → Prop :=
  fun e => G e ∧ ∀ m ∈ ms, e ∉ m.removed

theorem batch_safe {E : Type} (G : E → Prop) (ms : List (Move E))
    (hreq : ∀ m ∈ ms, ∀ e ∈ m.required, G e)
    (hsep : ms.Pairwise (fun a b => ∀ e ∈ b.required, e ∉ a.removed)) :
    LegalTrace G ms (survivors G ms) := by
  induction ms generalizing G with
  | nil =>
    have he : survivors G [] = G := by funext e; apply propext; simp [survivors]
    rw [he]; exact .nil G
  | cons m ms ih =>
    have hh := List.pairwise_cons.mp hsep
    have hG : ∀ a ∈ ms, ∀ e ∈ a.required, Apply G m e := by
      intro a ha e he
      exact ⟨hreq a (by simp [ha]) e he, hh.1 a ha e he⟩
    have ht := ih (Apply G m) hG hh.2
    have he : survivors (Apply G m) ms = survivors G (m::ms) := by
      funext e; apply propext; simp [survivors, Apply, and_assoc]
    rw [he] at ht
    exact .cons (hreq m (by simp)) ht

-- Same-class AP operation pairs consecutive starting positions in each
-- orbit. The arithmetic bound on unused representatives is 0 for even
-- orbit length and 1 for odd orbit length.
theorem pairs_cover (n : Nat) : 2*(n/2)+(n%2)=n := by omega

theorem remainder_bound (n : Nat) (g : Nat) (hg : g=1) : g*(n%2) ≤ 1 := by subst g; omega

theorem bound_parity (n m : Nat) :
    (if n%2=0 then (n/2)%2 else 0) + (if m%2=1 ∧ n%2=1 then 1 else 0) ≤ 1 := by
  split <;> split <;> omega

#print axioms init_hole
#print axioms hole_reduce
#print axioms terminal8
#print axioms terminal9
#print axioms terminal10
#print axioms terminal11
#print axioms all_holes
#print axioms all_large_intervals
#print axioms a45_terminal8
#print axioms a45_terminal10
#print axioms batch_safe
#print axioms pairs_cover
#print axioms remainder_bound
#print axioms bound_parity
end ORS100
