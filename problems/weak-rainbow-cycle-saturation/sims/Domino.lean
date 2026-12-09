import Std

namespace WeakRainbowDomino

def Rainbow (a b c : Nat) : Prop := a ≠ b ∧ a ≠ c ∧ b ≠ c

def initialColor (x y : Nat) : Option Nat :=
  match (min x y, max x y) with
  | (0, 1) => some 1
  | (0, 3) => some 2
  | (0, 5) => some 3
  | (1, 2) => some 4
  | (2, 3) => some 3
  | (3, 4) => some 1
  | (4, 5) => some 4
  | _ => none

def addedIndex (x y : Nat) : Option (Fin 8) :=
  match (min x y, max x y) with
  | (0, 2) => some 0
  | (0, 4) => some 1
  | (1, 3) => some 2
  | (3, 5) => some 3
  | (1, 5) => some 4
  | (2, 4) => some 5
  | (1, 4) => some 6
  | (2, 5) => some 7
  | _ => none

def addedEdge (s : Fin 8) : Nat × Nat :=
  match s.val with
  | 0 => (0, 2)
  | 1 => (0, 4)
  | 2 => (1, 3)
  | 3 => (3, 5)
  | 4 => (1, 5)
  | 5 => (2, 4)
  | 6 => (1, 4)
  | _ => (2, 5)

def edgeColorBefore (c : Fin 8 → Nat) (s : Fin 8) (x y : Nat) : Option Nat :=
  match initialColor x y with
  | some a => some a
  | none =>
    match addedIndex x y with
    | some i => if i < s then some (c i) else none
    | none => none

def Witness (c : Fin 8 → Nat) (s : Fin 8) (z : Nat) : Prop :=
  let (x,y) := addedEdge s
  z < 6 ∧ z ≠ x ∧ z ≠ y ∧
  ∃ a b, edgeColorBefore c s x z = some a ∧
    edgeColorBefore c s y z = some b ∧ Rainbow (c s) a b

private theorem hpair (c : Fin 8 → Nat) (hc : Function.Injective c)
    (i j : Fin 8) (h : i ≠ j) : c i ≠ c j :=
  fun h' => h (hc h')

-- Fixed insertion order; existential third vertex is allowed to depend on colors.
theorem universalWitness (c : Fin 8 → Nat) (hc : Function.Injective c)
    (s : Fin 8) : ∃ z, Witness c s z := by
  have hs : s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 ∨ s = 4 ∨ s = 5 ∨ s = 6 ∨ s = 7 := by omega
  rcases hs with h | h | h | h | h | h | h | h
  · subst s
    have H : Rainbow (c 0) 1 4 ∨ Rainbow (c 0) 2 3 := by unfold Rainbow; omega
    rcases H with H | H
    · exact ⟨1, by decide, by decide, by decide, 1, 4, rfl, rfl, H⟩
    · exact ⟨3, by decide, by decide, by decide, 2, 3, rfl, rfl, H⟩
  · subst s
    have H : Rainbow (c 1) 2 1 ∨ Rainbow (c 1) 3 4 := by unfold Rainbow; omega
    rcases H with H | H
    · exact ⟨3, by decide, by decide, by decide, 2, 1, rfl, rfl, H⟩
    · exact ⟨5, by decide, by decide, by decide, 3, 4, rfl, rfl, H⟩
  · subst s
    have H : Rainbow (c 2) 1 2 ∨ Rainbow (c 2) 4 3 := by unfold Rainbow; omega
    rcases H with H | H
    · exact ⟨0, by decide, by decide, by decide, 1, 2, rfl, rfl, H⟩
    · exact ⟨2, by decide, by decide, by decide, 4, 3, rfl, rfl, H⟩
  · subst s
    have H : Rainbow (c 3) 2 3 ∨ Rainbow (c 3) 1 4 := by unfold Rainbow; omega
    rcases H with H | H
    · exact ⟨0, by decide, by decide, by decide, 2, 3, rfl, rfl, H⟩
    · exact ⟨4, by decide, by decide, by decide, 1, 4, rfl, rfl, H⟩
  · subst s
    have H : Rainbow (c 4) (c 2) (c 3) := ⟨hpair c hc 4 2 (by decide), hpair c hc 4 3 (by decide), hpair c hc 2 3 (by decide)⟩
    exact ⟨3, by decide, by decide, by decide, c 2, c 3, rfl, rfl, H⟩
  · subst s
    have H : Rainbow (c 5) (c 0) (c 1) := ⟨hpair c hc 5 0 (by decide), hpair c hc 5 1 (by decide), hpair c hc 0 1 (by decide)⟩
    exact ⟨0, by decide, by decide, by decide, c 0, c 1, rfl, rfl, H⟩
  · subst s
    have h61 := hpair c hc 6 1 (by decide)
    have h62 := hpair c hc 6 2 (by decide)
    have h64 := hpair c hc 6 4 (by decide)
    have h65 := hpair c hc 6 5 (by decide)
    have h12 := hpair c hc 1 2 (by decide)
    have h45 := hpair c hc 4 5 (by decide)
    have H : Rainbow (c 6) 1 (c 1) ∨ Rainbow (c 6) 4 (c 5) ∨ Rainbow (c 6) (c 2) 1 ∨ Rainbow (c 6) (c 4) 4 := by unfold Rainbow; omega
    rcases H with H | H | H | H
    · exact ⟨0, by decide, by decide, by decide, 1, c 1, rfl, rfl, H⟩
    · exact ⟨2, by decide, by decide, by decide, 4, c 5, rfl, rfl, H⟩
    · exact ⟨3, by decide, by decide, by decide, c 2, 1, rfl, rfl, H⟩
    · exact ⟨5, by decide, by decide, by decide, c 4, 4, rfl, rfl, H⟩
  · subst s
    have h70 := hpair c hc 7 0 (by decide)
    have h74 := hpair c hc 7 4 (by decide)
    have h73 := hpair c hc 7 3 (by decide)
    have h75 := hpair c hc 7 5 (by decide)
    have h03 := hpair c hc 0 3 (by decide)
    have h45 := hpair c hc 4 5 (by decide)
    have H : Rainbow (c 7) (c 0) 3 ∨ Rainbow (c 7) 4 (c 4) ∨ Rainbow (c 7) 3 (c 3) ∨ Rainbow (c 7) (c 5) 4 := by unfold Rainbow; omega
    rcases H with H | H | H | H
    · exact ⟨0, by decide, by decide, by decide, c 0, 3, rfl, rfl, H⟩
    · exact ⟨1, by decide, by decide, by decide, 4, c 4, rfl, rfl, H⟩
    · exact ⟨3, by decide, by decide, by decide, 3, c 3, rfl, rfl, H⟩
    · exact ⟨4, by decide, by decide, by decide, c 5, 4, rfl, rfl, H⟩

-- Every unordered nonloop pair of vertices is either initially present or is
-- one of the eight distinct scheduled edges (and never both).
theorem completeEnumeration (x y : Fin 6) (h : x ≠ y) :
    (initialColor x.val y.val).isSome ≠ (addedIndex x.val y.val).isSome := by
  have hx : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5 := by omega
  have hy : y = 0 ∨ y = 1 ∨ y = 2 ∨ y = 3 ∨ y = 4 ∨ y = 5 := by omega
  rcases hx with a|a|a|a|a|a <;> rcases hy with b|b|b|b|b|b <;> subst x <;> subst y <;> first | contradiction | decide

theorem scheduleCorrect (s : Fin 8) :
    addedIndex (addedEdge s).1 (addedEdge s).2 = some s := by
  have hs : s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 ∨ s = 4 ∨ s = 5 ∨ s = 6 ∨ s = 7 := by omega
  rcases hs with h|h|h|h|h|h|h|h <;> subst s <;> decide

#print axioms universalWitness
#print axioms completeEnumeration
#print axioms scheduleCorrect


-- For the rainbow-recoloring obstruction, represent an arbitrary injective
-- recoloring of the seven original edges by p : Fin 7 -> Nat.
def initialIndex (x y : Nat) : Option (Fin 7) :=
  match (min x y, max x y) with
  | (0,1) => some 0
  | (0,3) => some 1
  | (0,5) => some 2
  | (1,2) => some 3
  | (2,3) => some 4
  | (3,4) => some 5
  | (4,5) => some 6
  | _ => none

-- All six same-part nonedges may be present, but neither cross-part
-- nonedge 14 or 25 is yet present. Any actual first-cross state is a subgraph.
def colorMax (p : Fin 7 → Nat) (c : Fin 8 → Nat) (x y : Nat) : Option Nat :=
  match initialIndex x y with
  | some i => some (p i)
  | none =>
    match addedIndex x y with
    | some j => if j.val < 6 then some (c j) else none
    | none => none

def copy14 (i : Fin 8) : Option (Fin 7) :=
  match i.val with
  | 1 => some 0
  | 5 => some 3
  | 2 => some 5
  | 4 => some 6
  | _ => none

def copy25 (i : Fin 8) : Option (Fin 7) :=
  match i.val with
  | 0 => some 2
  | 4 => some 3
  | 3 => some 4
  | 5 => some 6
  | _ => none

-- These finite partial maps are injective on their defined values.
private theorem copy14Unique : ∀ (i j : Fin 8) (q : Fin 7),
    copy14 i = some q → copy14 j = some q → i = j := by decide

private theorem copy25Unique : ∀ (i j : Fin 8) (q : Fin 7),
    copy25 i = some q → copy25 j = some q → i = j := by decide

def blocker (idx : Fin 8 → Option (Fin 7)) (p : Fin 7 → Nat) (M : Nat)
    (i : Fin 8) : Nat :=
  match idx i with
  | some q => p q
  | none => M + i.val

private theorem blockerInjective (idx : Fin 8 → Option (Fin 7))
    (unique : ∀ i j q, idx i = some q → idx j = some q → i = j)
    (p : Fin 7 → Nat) (hp : Function.Injective p) (M : Nat)
    (hM : ∀ q, p q < M) : Function.Injective (blocker idx p M) := by
  intro i j h
  cases hi : idx i with
  | none =>
    cases hj : idx j with
    | none =>
      simp [blocker,hi,hj] at h
      exact Fin.ext h
    | some q =>
      simp [blocker,hi,hj] at h
      have H := hM q
      omega
  | some q =>
    cases hj : idx j with
    | none =>
      simp [blocker,hi,hj] at h
      have H := hM q
      omega
    | some r =>
      simp [blocker,hi,hj] at h
      have e := hp h
      subst r
      exact unique i j q hi hj

def MaxWitness (p : Fin 7 → Nat) (c : Fin 8 → Nat) (s : Fin 8) (z : Nat) : Prop :=
  let (x,y) := addedEdge s
  z < 6 ∧ z ≠ x ∧ z ≠ y ∧
  ∃ a b, colorMax p c x z = some a ∧ colorMax p c y z = some b ∧ Rainbow (c s) a b

private theorem block14NoWitness (p : Fin 7 → Nat) (M : Nat) (z : Nat) :
    ¬ MaxWitness p (blocker copy14 p M) 6 z := by
  intro h
  rcases h with ⟨hz,hx,hy,a,b,ha,hb,hR⟩
  have H : z = 0 ∨ z = 1 ∨ z = 2 ∨ z = 3 ∨ z = 4 ∨ z = 5 := by omega
  rcases H with h|h|h|h|h|h
  · subst z
    change some (p 0) = some a at ha
    change some (p 0) = some b at hb
    exact hR.2.2 ((Option.some.inj ha).symm.trans (Option.some.inj hb))
  · subst z
    exact hx rfl
  · subst z
    change some (p 3) = some a at ha
    change some (p 3) = some b at hb
    exact hR.2.2 ((Option.some.inj ha).symm.trans (Option.some.inj hb))
  · subst z
    change some (p 5) = some a at ha
    change some (p 5) = some b at hb
    exact hR.2.2 ((Option.some.inj ha).symm.trans (Option.some.inj hb))
  · subst z
    exact hy rfl
  · subst z
    change some (p 6) = some a at ha
    change some (p 6) = some b at hb
    exact hR.2.2 ((Option.some.inj ha).symm.trans (Option.some.inj hb))

private theorem block25NoWitness (p : Fin 7 → Nat) (M : Nat) (z : Nat) :
    ¬ MaxWitness p (blocker copy25 p M) 7 z := by
  intro h
  rcases h with ⟨hz,hx,hy,a,b,ha,hb,hR⟩
  have H : z = 0 ∨ z = 1 ∨ z = 2 ∨ z = 3 ∨ z = 4 ∨ z = 5 := by omega
  rcases H with h|h|h|h|h|h
  · subst z
    change some (p 2) = some a at ha
    change some (p 2) = some b at hb
    exact hR.2.2 ((Option.some.inj ha).symm.trans (Option.some.inj hb))
  · subst z
    change some (p 3) = some a at ha
    change some (p 3) = some b at hb
    exact hR.2.2 ((Option.some.inj ha).symm.trans (Option.some.inj hb))
  · subst z
    exact hx rfl
  · subst z
    change some (p 4) = some a at ha
    change some (p 4) = some b at hb
    exact hR.2.2 ((Option.some.inj ha).symm.trans (Option.some.inj hb))
  · subst z
    change some (p 6) = some a at ha
    change some (p 6) = some b at hb
    exact hR.2.2 ((Option.some.inj ha).symm.trans (Option.some.inj hb))
  · subst z
    exact hy rfl

-- Given ANY rainbow recoloring of the initial graph, either possible first
-- cross-part missing edge has an adversarial injective added-edge coloring.
theorem rainbowRecoloringBlocked (p : Fin 7 → Nat) (hp : Function.Injective p)
    (s : Fin 8) (hs : s = 6 ∨ s = 7) :
    ∃ c : Fin 8 → Nat, Function.Injective c ∧ ∀ z, ¬ MaxWitness p c s z := by
  let M := p 0 + p 1 + p 2 + p 3 + p 4 + p 5 + p 6 + 1
  have hM : ∀ q : Fin 7, p q < M := by
    intro q
    have H : q = 0 ∨ q = 1 ∨ q = 2 ∨ q = 3 ∨ q = 4 ∨ q = 5 ∨ q = 6 := by omega
    rcases H with h|h|h|h|h|h|h <;> subst q <;> dsimp [M] <;> omega
  rcases hs with h|h <;> subst s
  · exact ⟨blocker copy14 p M, blockerInjective copy14 copy14Unique p hp M hM, block14NoWitness p M⟩
  · exact ⟨blocker copy25 p M, blockerInjective copy25 copy25Unique p hp M hM, block25NoWitness p M⟩

#print axioms rainbowRecoloringBlocked

end WeakRainbowDomino
