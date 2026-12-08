import Std

namespace AdaptiveMixed54
abbrev C := Fin 3
abbrev R := Fin 6
abbrev Profile := C → Int
structure State where
  r : R
  a : Fin 3
  b : Fin 3
  deriving DecidableEq, Repr

def states : List State := (List.finRange 6).flatMap fun r =>
  (List.finRange 3).flatMap fun a => (List.finRange 3).map fun b => ⟨r,a,b⟩

def qa (s : State) : Nat := s.a.val+1
def qb (s : State) : Nat := s.b.val+1

def f (b : C) : C := ⟨(b.val+1)%3, by omega⟩
def g (b : C) : C := ⟨(b.val+2)%3, by omega⟩
def count (bulk : C) (s : State) (d : Int) (i : C) : Int :=
  if i=bulk then d-(qa s : Int)-(qb s : Int)
  else if i=f bulk then qa s else qb s

def base (bulk : C) (s : State) : Profile := count bulk s s.r.val
def actual (bulk : C) (s : State) (d : Nat) : Profile := count bulk s d

def hit (a i : C) : Int := if i=a then 1 else 0
def pair (a z : C) (i : C) : Int := hit a i + hit z i
def triple (a z l : C) (i : C) : Int := hit a i + hit z i + hit l i

def Primitive (P Q : Profile) : Prop :=
  ∀ p : Nat, 2≤p → ¬ ∀ i : C, (p : Int) ∣ P i-Q i
def Cert (P Q : Profile) (s : C) : Prop :=
  P s-Q s ≠ 0 ∧ -3 ≤ P s-Q s ∧ P s-Q s ≤ 3 ∧
  (∃ i : C, (P i-Q i)%2 ≠ 0) ∧ (∃ i : C, (P i-Q i)%3 ≠ 0)
instance (P Q : Profile) (s : C) : Decidable (Cert P Q s) := by unfold Cert; infer_instance

def LocalOK (bulk : C) (s : State) (Q : Profile) : Prop :=
  ∃ i : C, i≠bulk ∧ Cert (base bulk s) Q i
instance (bulk : C) (s : State) (Q : Profile) : Decidable (LocalOK bulk s Q) := by unfold LocalOK; infer_instance

def HasTwo (A : C → Prop) : Prop := ∀ x : C, ∃ y : C, A y ∧ y≠x

def Good (s : State) : Prop :=
  LocalOK 0 s (hit 0) ∧ LocalOK 0 s (pair 0 1) ∧ LocalOK 0 s (pair 0 2) ∧
  (∀ a : C, HasTwo (fun z => LocalOK 0 s (pair a z))) ∧
  ¬ (s.r.val=3 ∧ ((qa s=1 ∧ qb s=3) ∨ (qa s=3 ∧ qb s=1)))
instance (s : State) : Decidable (Good s) := by unfold Good HasTwo; infer_instance

def BothDecor (p q : State) : Prop :=
  ∀ a z : C, a≠z → ∃ l : C, LocalOK 0 p (triple a z l) ∧ LocalOK 1 q (triple a z l)
instance (p q : State) : Decidable (BothDecor p q) := by unfold BothDecor; infer_instance

-- Oriented edge is from bulk i to bulk i+1, in its cyclic colour frame.
-- d=1 means the direct skeleton edge exists; d=0 means it does not.
def Rel (p q : State) (d : Bool) : Prop :=
  Good p ∧ Good q ∧ (d=true → Cert (base 0 p) (base 1 q) 2) ∧ BothDecor p q ∧
  ¬ (d=false ∧ p.r.val%2=1 ∧ q.r.val%2=1 ∧ qb p=2 ∧ qa q=2 ∧
      qa p%2=1 ∧ qb q%2=1 ∧ (qa p=1 ∨ qb q=1))
instance (p q : State) (d : Bool) : Decidable (Rel p q d) := by unfold Rel; infer_instance

-- Root witnesses: endpoint pair 3*x+y, two per cyclic bundle 01,12,20.
-- Direct colours: digit 3 is absent. Marker quotas are encoded as six digits.
def rootWords : List Nat := [112657,121216,111315,111216,111656,121137,111313,111137,111327,111637,121167,111323,111167,111613,121116,111713,111667,111313,111636,111337,111316,111666,111635,111637]
def rootDirects : List Nat := [333,233,323,223,331,230,322,220,323,332,230,321,220,332,230,200,233,223,231,220,223,231,120,230]
def rootQuotas : List Nat := [111111,112211,111122,112211,111113,112213,111122,112213,111121,111112,112212,111123,112212,111122,112222,112233,112111,112122,112113,112122,112121,112112,112123,112122]
-- Index by parity of root1, then root2 type (even non2, odd, residue2), then mask.
def rootLookup : List Nat := [0,1,2,3,4,5,6,7, 0,1,8,3,9,10,11,12, 0,1,2,3,13,14,6,15,
  0,16,2,17,4,18,6,19, 0,16,8,20,9,21,11,22, 0,16,2,17,13,23,6,19]
def digits (k n : Nat) : List Nat := (List.range k).map fun i => n / 10^(k-1-i)%10
def rootType (s : R) : Nat := if s.val%2=1 then 1 else if s.val=2 then 2 else 0
def rootIdx (s t : R) (m : Fin 8) : Nat := rootLookup[24*(s.val%2)+8*rootType t+m.val]!
def rootFlag (m : Fin 8) (i : Nat) : Bool := m.val / 2^i %2 = 1
def rootState (r : R) (q : List Nat) (i : Nat) : State :=
  ⟨r,⟨(q[2*i]!-1)%3,by omega⟩,⟨(q[2*i+1]!-1)%3,by omega⟩⟩
def rootCount (w cs : List Nat) (b c : Nat) : Nat :=
  ((List.range 6).map fun j =>
    (if j/2=b ∧ w[j]!/3=c then 1 else 0) +
    (if (j/2+1)%3=b ∧ w[j]!%3=c then 1 else 0)).sum +
  ((List.range 3).map fun i => if (i=b ∨ (i+1)%3=b) ∧ cs[i]! = c then 1 else 0).sum

def rootOK (r s t : R) (m : Fin 8) : Prop :=
  let k := rootIdx s t m
  let w := digits 6 rootWords[k]!
  let cs := digits 3 rootDirects[k]!
  let qs := digits 6 rootQuotas[k]!
  let p := rootState r qs 0
  let q := rootState s qs 1
  let z := rootState t qs 2
  (∀ i : Fin 3, cs[i.val]! ≤ 3 ∧ (cs[i.val]! < 3 ↔ rootFlag m i.val=true)) ∧
  (∀ i : Fin 6, w[i.val]! < 9 ∧ w[i.val]!/3 ≠ w[i.val]!%3) ∧
  rootCount w cs 0 1=qa p ∧ rootCount w cs 0 2=qb p ∧
  rootCount w cs 1 2=qa q ∧ rootCount w cs 1 0=qb q ∧
  rootCount w cs 2 0=qa z ∧ rootCount w cs 2 1=qb z ∧
  Rel p q (rootFlag m 0) ∧ Rel q z (rootFlag m 1) ∧ Rel z p (rootFlag m 2)
instance (r s t : R) (m : Fin 8) : Decidable (rootOK r s t m) := by unfold rootOK; infer_instance
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_0_0 : ∀ t : R, ∀ m : Fin 8, rootOK 0 0 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_0_1 : ∀ t : R, ∀ m : Fin 8, rootOK 0 1 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_0_2 : ∀ t : R, ∀ m : Fin 8, rootOK 0 2 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_0_3 : ∀ t : R, ∀ m : Fin 8, rootOK 0 3 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_0_4 : ∀ t : R, ∀ m : Fin 8, rootOK 0 4 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_0_5 : ∀ t : R, ∀ m : Fin 8, rootOK 0 5 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_1_0 : ∀ t : R, ∀ m : Fin 8, rootOK 1 0 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_1_1 : ∀ t : R, ∀ m : Fin 8, rootOK 1 1 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_1_2 : ∀ t : R, ∀ m : Fin 8, rootOK 1 2 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_1_3 : ∀ t : R, ∀ m : Fin 8, rootOK 1 3 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_1_4 : ∀ t : R, ∀ m : Fin 8, rootOK 1 4 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_1_5 : ∀ t : R, ∀ m : Fin 8, rootOK 1 5 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_2_0 : ∀ t : R, ∀ m : Fin 8, rootOK 2 0 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_2_1 : ∀ t : R, ∀ m : Fin 8, rootOK 2 1 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_2_2 : ∀ t : R, ∀ m : Fin 8, rootOK 2 2 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_2_3 : ∀ t : R, ∀ m : Fin 8, rootOK 2 3 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_2_4 : ∀ t : R, ∀ m : Fin 8, rootOK 2 4 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_2_5 : ∀ t : R, ∀ m : Fin 8, rootOK 2 5 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_3_0 : ∀ t : R, ∀ m : Fin 8, rootOK 3 0 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_3_1 : ∀ t : R, ∀ m : Fin 8, rootOK 3 1 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_3_2 : ∀ t : R, ∀ m : Fin 8, rootOK 3 2 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_3_3 : ∀ t : R, ∀ m : Fin 8, rootOK 3 3 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_3_4 : ∀ t : R, ∀ m : Fin 8, rootOK 3 4 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_3_5 : ∀ t : R, ∀ m : Fin 8, rootOK 3 5 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_4_0 : ∀ t : R, ∀ m : Fin 8, rootOK 4 0 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_4_1 : ∀ t : R, ∀ m : Fin 8, rootOK 4 1 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_4_2 : ∀ t : R, ∀ m : Fin 8, rootOK 4 2 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_4_3 : ∀ t : R, ∀ m : Fin 8, rootOK 4 3 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_4_4 : ∀ t : R, ∀ m : Fin 8, rootOK 4 4 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_4_5 : ∀ t : R, ∀ m : Fin 8, rootOK 4 5 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_5_0 : ∀ t : R, ∀ m : Fin 8, rootOK 5 0 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_5_1 : ∀ t : R, ∀ m : Fin 8, rootOK 5 1 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_5_2 : ∀ t : R, ∀ m : Fin 8, rootOK 5 2 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_5_3 : ∀ t : R, ∀ m : Fin 8, rootOK 5 3 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_5_4 : ∀ t : R, ∀ m : Fin 8, rootOK 5 4 t m := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_5_5 : ∀ t : R, ∀ m : Fin 8, rootOK 5 5 t m := by decide
theorem root_all (r s t : R) (m : Fin 8) : rootOK r s t m := by
  have hs : ∀ r : R, r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 := by decide
  rcases hs r with h|h|h|h|h|h
  · rw [h]; rcases hs s with k|k|k|k|k|k
    · rw [k]; exact root_0_0 t m
    · rw [k]; exact root_0_1 t m
    · rw [k]; exact root_0_2 t m
    · rw [k]; exact root_0_3 t m
    · rw [k]; exact root_0_4 t m
    · rw [k]; exact root_0_5 t m
  · rw [h]; rcases hs s with k|k|k|k|k|k
    · rw [k]; exact root_1_0 t m
    · rw [k]; exact root_1_1 t m
    · rw [k]; exact root_1_2 t m
    · rw [k]; exact root_1_3 t m
    · rw [k]; exact root_1_4 t m
    · rw [k]; exact root_1_5 t m
  · rw [h]; rcases hs s with k|k|k|k|k|k
    · rw [k]; exact root_2_0 t m
    · rw [k]; exact root_2_1 t m
    · rw [k]; exact root_2_2 t m
    · rw [k]; exact root_2_3 t m
    · rw [k]; exact root_2_4 t m
    · rw [k]; exact root_2_5 t m
  · rw [h]; rcases hs s with k|k|k|k|k|k
    · rw [k]; exact root_3_0 t m
    · rw [k]; exact root_3_1 t m
    · rw [k]; exact root_3_2 t m
    · rw [k]; exact root_3_3 t m
    · rw [k]; exact root_3_4 t m
    · rw [k]; exact root_3_5 t m
  · rw [h]; rcases hs s with k|k|k|k|k|k
    · rw [k]; exact root_4_0 t m
    · rw [k]; exact root_4_1 t m
    · rw [k]; exact root_4_2 t m
    · rw [k]; exact root_4_3 t m
    · rw [k]; exact root_4_4 t m
    · rw [k]; exact root_4_5 t m
  · rw [h]; rcases hs s with k|k|k|k|k|k
    · rw [k]; exact root_5_0 t m
    · rw [k]; exact root_5_1 t m
    · rw [k]; exact root_5_2 t m
    · rw [k]; exact root_5_3 t m
    · rw [k]; exact root_5_4 t m
    · rw [k]; exact root_5_5 t m
#print axioms root_all
end AdaptiveMixed54
