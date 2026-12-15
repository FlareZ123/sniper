import Std

set_option autoImplicit false
set_option maxRecDepth 4096
set_option maxHeartbeats 0

namespace RankEightSidon80

-- Parity-even binary quadruples have the announced two-cover structure.
theorem evenQuad (a b c d : Nat)
    (ha : a ≤ 1) (hb : b ≤ 1) (hc : c ≤ 1) (hd : d ≤ 1)
    (h : (a+b+c+d)%2=0) : a=b ∨ a+b=c+d := by omega

theorem equalPairSums (a b c d : Nat)
    (ha : a ≤ 1) (hb : b ≤ 1) (hc : c ≤ 1) (hd : d ≤ 1)
    (h : a+b=c+d) : a=c ∨ a=d := by omega

-- If a Sidon 22-set existed in the 8-dimensional binary group, count
-- triples: 1540 > 6*(256-22)+22.
theorem tripleCountMargin : 22*21*20/6 > 6*(256-22)+22 := by decide

-- The two-dimensional Gram component argument from the previous note
-- excludes either hard dimension <= 16, before the Sidon bounds.
theorem nonAntipodalMargin (N D : Nat) (hN : 16 ≤ N) (hD : D ≤ 9) :
    3*D < 2*N := by omega

-- Pairwise inner products x=n-2d for binary distances 8..12.
-- (x-a)(b-x)>=0, with a=n-24, b=n-16, gives
-- x^2 <= (2*n-40)*x + (24-n)*(n-16).
theorem intervalSquare (n d : Int) (hn : 17 ≤ n ∧ n ≤ 20)
    (hd : 8 ≤ d ∧ d ≤ 12) :
    (n-2*d)*(n-2*d) ≤ (2*n-40)*(n-2*d)+(24-n)*(n-16) := by
  have hn' : n=17 ∨ n=18 ∨ n=19 ∨ n=20 := by omega
  have hd' : d=8 ∨ d=9 ∨ d=10 ∨ d=11 ∨ d=12 := by omega
  rcases hn' with h|h|h|h <;> subst n <;>
    rcases hd' with h|h|h|h|h <;> subst d <;> decide

-- Arithmetic after the trace-rank inequality and PSD total sum bound.
theorem traceMargin (n N : Nat) (hn : 17 ≤ n ∧ n ≤ 20) (hN : 18 ≤ N) :
    9 * (n*n + (40-2*n)*n + (24-n)*(n-16)*(N-1)) < N*n*n := by
  have hn' : n=17 ∨ n=18 ∨ n=19 ∨ n=20 := by omega
  rcases hn' with h|h|h|h <;> subst n <;> simp <;> omega

-- A normalized Sidon family contains zero and the seven unit vectors.
-- All vectors are encoded as naturals in [0,127]. A bit of `used` marks
-- the corresponding unordered-pair XOR. Adding a new point is legal
-- iff none of its differences from the existing points are already used.
def base : List Nat := [0,1,2,4,8,16,32,64]
def newMask (p : List Nat) (x : Nat) : Nat :=
  p.foldl (fun u y => Nat.lor u (Nat.shiftLeft 1 (Nat.xor x y))) 0

def pairMask : List Nat → Nat
  | [] => 0
  | x::xs => Nat.lor (newMask xs x) (pairMask xs)

def legal (p : List Nat) (used x : Nat) : Bool :=
  !(p.contains x) && Nat.land used (newMask p x) == 0

def tailsWithHead : List Nat → List (Nat × List Nat)
  | [] => []
  | x::xs => (x,xs)::tailsWithHead xs

-- The candidates supplied to this function are already legal and sorted.
-- Each recursive branch selects the least member of a prospective
-- extension, then filters all future choices against the expanded mask.
def search : Nat → List Nat → Nat → List Nat → Bool
  | 0, _, _, _ => true
  | k+1,p,used,allowed =>
    if allowed.length < k+1 then false else
      (tailsWithHead allowed).any fun (x,rest) =>
        let p' := x::p
        let used' := Nat.lor used (newMask p x)
        search k p' used' (rest.filter (legal p' used'))

-- Formal completeness of the filtered enumeration.  `allLegal` is the
-- prefix condition guaranteed by a Sidon extension: at each prefix,
-- every remaining chosen point has no collision against that prefix.
def allLegal : List Nat → List Nat → Nat → Prop
  | [], _, _ => True
  | x::xs,p,u =>
    (∀ y ∈ x::xs, legal p u y = true) ∧
      allLegal xs (x::p) (Nat.lor u (newMask p x))

theorem chooseSuffix (x : Nat) (xs allowed : List Nat)
    (h : (x::xs).Sublist allowed) :
    ∃ rest, (x,rest) ∈ tailsWithHead allowed ∧ xs.Sublist rest := by
  induction allowed with
  | nil => cases h
  | cons y ys ih =>
    rcases List.sublist_cons_iff.mp h with h | ⟨r, hr, hsub⟩
    · obtain ⟨rest,hm,hs⟩ := ih h
      exact ⟨rest, List.mem_cons_of_mem _ hm, hs⟩
    · have he : x=y := (List.cons.inj hr).1
      have he' : xs=r := (List.cons.inj hr).2
      subst y; subst r
      exact ⟨ys, List.mem_cons_self, hsub⟩

theorem legalTail (xs p : List Nat) (u : Nat) (h : allLegal xs p u) :
    ∀ y ∈ xs, legal p u y = true := by
  cases xs with
  | nil => simp
  | cons x xs => exact h.1

theorem searchComplete (xs p allowed : List Nat) (u : Nat)
    (hsub : xs.Sublist allowed) (hlegal : allLegal xs p u) :
    search xs.length p u allowed = true := by
  induction xs generalizing p allowed u with
  | nil => rfl
  | cons x xs ih =>
    have hl := hsub.length_le
    simp only [List.length_cons] at hl
    obtain ⟨rest,hm,hs⟩ := chooseSuffix x xs allowed hsub
    let u' := Nat.lor u (newMask p x)
    have htail : allLegal xs (x::p) u' := hlegal.2
    have hf : xs.filter (legal (x::p) u') = xs :=
      List.filter_eq_self.mpr (legalTail xs (x::p) u' htail)
    have hs' := hs.filter (legal (x::p) u')
    rw [hf] at hs'
    have hr := ih (x::p) (rest.filter (legal (x::p) u')) u' hs' htail
    simp only [List.length_cons, search]
    split
    · omega
    · apply List.any_eq_true.mpr
      exact ⟨(x,rest),hm,hr⟩

def candidates : List Nat := (List.range 128).filter (legal base (pairMask base))

theorem candidateCount : candidates.length = 64 := by decide

def canonicalSearch (x : Nat) : Bool :=
  let p := x::base
  let used := Nat.lor (pairMask base) (newMask base x)
  search 4 p used (candidates.filter fun y => decide (x<y) && legal p used y)

theorem noWeightFourExtension : canonicalSearch 15 = false := by decide
theorem noWeightFiveExtension : canonicalSearch 31 = false := by decide
theorem noWeightSixExtension : canonicalSearch 63 = false := by decide
theorem noWeightSevenExtension : canonicalSearch 127 = false := by decide

-- No four further sorted points can extend any normalized minimum-weight
-- nonbase point while keeping every prefix collision-free.
theorem noCanonicalChain (x : Nat) (hx : x=15 ∨ x=31 ∨ x=63 ∨ x=127)
    (xs : List Nat) (hlen : xs.length=4)
    (hsub : xs.Sublist (candidates.filter fun y =>
      decide (x<y) && legal (x::base) (Nat.lor (pairMask base) (newMask base x)) y))
    (hlegal : allLegal xs (x::base) (Nat.lor (pairMask base) (newMask base x))) : False := by
  have h := searchComplete xs (x::base) _ _ hsub hlegal
  rw [hlen] at h
  change canonicalSearch x = true at h
  have hn : canonicalSearch x = false := by
    rcases hx with h|h|h|h <;> subst x
    · exact noWeightFourExtension
    · exact noWeightFiveExtension
    · exact noWeightSixExtension
    · exact noWeightSevenExtension
  rw [hn] at h
  contradiction

#print axioms evenQuad
#print axioms equalPairSums
#print axioms tripleCountMargin
#print axioms nonAntipodalMargin
#print axioms intervalSquare
#print axioms traceMargin
#print axioms chooseSuffix
#print axioms legalTail
#print axioms searchComplete
#print axioms candidateCount
#print axioms noWeightFourExtension
#print axioms noWeightFiveExtension
#print axioms noWeightSixExtension
#print axioms noWeightSevenExtension
#print axioms noCanonicalChain
end RankEightSidon80
