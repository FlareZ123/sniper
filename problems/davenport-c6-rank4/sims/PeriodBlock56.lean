import Std

/-! Finite certificate for the rank-three normal form in Agent17's C10
Davenport analysis. The abstract support-lifting argument is in the companion
manuscript; no Mathlib or external axioms are required for these finite facts. -/
namespace PeriodBlock56
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
abbrev V := Fin 125
abbrev K := Fin 5

def coord (v : V) (i : Fin 3) : K :=
  ⟨v.val / (5 ^ i.val) % 5, Nat.mod_lt _ (by decide)⟩

def encode (x y z : K) : V := ⟨x.val + 5*y.val + 25*z.val, by
  have hx := x.isLt; have hy := y.isLt; have hz := z.isLt; omega⟩

def addv (a b : V) : V := encode (coord a 0 + coord b 0)
  (coord a 1 + coord b 1) (coord a 2 + coord b 2)
def smul (k : K) (a : V) : V := encode (k * coord a 0)
  (k * coord a 1) (k * coord a 2)

def ys : Array V := #[17,17,23,23,55,55,80,80,68,68,93,93]
def fList : List V := [5,10,14,18,19,23,29,33,36,38,40,42,45,64,69,89,94,104,108,111,113,115,117,120]
def forbidden (v : V) : Bool := fList.contains v

def q (v : V) : K :=
  let w := addv v 1
  let x := coord w 0; let y := coord w 1; let z := coord w 2
  x*x*x + 2*x*x*y + 3*x*z*z + y*y*y + y

def codeword (m : Nat) : Nat := (List.range 12).foldl
  (fun r j => if m.testBit j then r ^^^ (j+4) else r) 0
def oddsum (m : Nat) : V := (List.range 12).foldl
  (fun r j => if m.testBit j then addv r ys[j]! else r) 0

def properForbidden (m : Nat) : Bool := 0 < m && m < 4095 && codeword m == 0

theorem forbidden_complete : ∀ m : Fin 4096,
    properForbidden m.val = true → forbidden (smul 4 (oddsum m.val)) = true := by decide

def fMasks : Array Nat := #[0,0,0,0,0,15,0,0,0,0,255,0,0,0,324,0,0,0,3840,477,0,0,0,1388,0,0,0,0,0,60,0,0,0,780,0,0,51,0,1020,0,273,0,3900,0,0,375,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,816,0,0,0,0,831,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3264,0,0,0,0,3279,0,0,0,0,0,0,0,0,0,204,0,0,0,3084,0,0,195,0,3324,0,1089,0,4044,0,0,1239,0,0,0,0]
def fMask (v : V) : Nat := fMasks[v.val]!
theorem forbidden_sound : ∀ v : V, forbidden v = true →
  properForbidden (fMask v) = true ∧ smul 4 (oddsum (fMask v)) = v := by decide

theorem support_count : ((List.finRange 125).filter (fun v => q v != 0)).length = 94 := by decide
 theorem forbidden_count : fList.length = 24 := by decide
 theorem support_disjoint : ∀ v : V, forbidden v = true → q v = 0 := by decide
 theorem sum_total : smul 4 (oddsum 4095) = 3 := by decide

-- Componentwise algebra, needed to connect the line witness to arbitrary translates.
theorem coord_encode (x y z : K) :
  coord (encode x y z) 0 = x ∧ coord (encode x y z) 1 = y ∧ coord (encode x y z) 2 = z := by
  revert x y z; decide
 theorem add_assoc_k : ∀ a b c : K, (a+b)+c = a+(b+c) := by decide
 theorem add_mul_k : ∀ a b c : K, (a+b)*c = a*c+b*c := by decide
 theorem add_assoc_v (a b c : V) : addv (addv a b) c = addv a (addv b c) := by
  unfold addv
  simp only [(coord_encode _ _ _).1, (coord_encode _ _ _).2.1, (coord_encode _ _ _).2.2, add_assoc_k]
 theorem smul_add (a b : K) (u : V) : smul (a+b) u = addv (smul a u) (smul b u) := by
  unfold addv smul
  simp only [(coord_encode _ _ _).1, (coord_encode _ _ _).2.1, (coord_encode _ _ _).2.2, add_mul_k]
 theorem add_cancel_k : ∀ a b c : K, a+b = a+c → b=c := by decide

def witnesses : Array (V × K × K) := #[
  (0,0,0), (11,3,4), (11,2,4), (11,1,3), (11,1,2), (0,1,2), (11,2,4), (0,2,4), (7,1,2), (1,1,2),
  (0,1,3), (7,1,3), (11,1,2), (1,1,3), (0,1,2), (0,2,4), (0,3,4), (1,1,2), (11,3,4), (7,2,4),
  (0,3,4), (1,2,3), (7,3,4), (0,1,3), (11,1,3), (8,1,4), (12,1,2), (13,3,4), (13,1,2), (12,1,3),
  (9,2,4), (1,3,4), (6,1,4), (0,1,3), (62,2,4), (28,3,4), (6,1,3), (8,1,3), (0,1,4), (72,2,4),
  (25,3,4), (56,2,4), (0,1,4), (8,2,4), (6,1,2), (9,1,3), (66,2,4), (0,2,4), (6,1,4), (1,1,2),
  (8,2,3), (13,1,3), (12,1,2), (12,2,3), (13,2,4), (25,2,4), (8,1,2), (56,1,2), (6,1,2), (0,2,3),
  (9,1,2), (0,3,4), (1,2,4), (62,1,2), (6,2,3), (9,3,4), (6,2,3), (66,1,2), (1,1,3), (0,1,2),
  (28,2,4), (0,2,3), (6,2,3), (72,1,2), (8,3,4), (8,2,3), (13,1,3), (12,1,2), (12,2,3), (13,2,4),
  (28,1,3), (8,1,2), (72,3,4), (6,1,2), (0,2,3), (9,1,2), (0,3,4), (1,2,4), (66,3,4), (6,2,3),
  (9,3,4), (6,2,3), (62,3,4), (1,1,3), (0,1,2), (25,1,3), (0,2,3), (6,2,3), (56,3,4), (8,3,4),
  (8,1,4), (12,1,2), (13,3,4), (13,1,2), (12,1,3), (9,2,4), (1,3,4), (6,1,4), (0,1,3), (66,1,3),
  (25,1,2), (6,1,3), (8,1,3), (0,1,4), (56,1,3), (28,1,2), (72,1,3), (0,1,4), (8,2,4), (6,1,2),
  (9,1,3), (62,1,3), (0,2,4), (6,1,4), (1,1,2)
]

def witness (u : V) : V × K × K := witnesses[u.val]!

theorem all_directions : ∀ u : V, u ≠ 0 →
  q (witness u).1 ≠ 0 ∧
  (witness u).2.1 ≠ (witness u).2.2 ∧
  forbidden (addv (witness u).1 (smul (witness u).2.1 u)) = true ∧
  forbidden (addv (witness u).1 (smul (witness u).2.2 u)) = true := by decide

-- Any support consisting of four points of a projected affine line cannot
-- cover every required q-support point while avoiding the forbidden set.
theorem four_point_line_obstruction (u : V) (hu : u ≠ 0) :
    ∃ v : V, q v ≠ 0 ∧ ∀ (b : V) (m j : K),
      v = addv b (smul j u) →
      ∃ k : K, k ≠ m ∧ forbidden (addv b (smul k u)) = true := by
  let w := witness u
  obtain ⟨hq, hd, h1, h2⟩ := all_directions u hu
  refine ⟨w.1,hq,?_⟩
  intro b m j hv
  by_cases he : j + w.2.1 = m
  · refine ⟨j+w.2.2, ?_, ?_⟩
    · intro he2
      exact hd (add_cancel_k j _ _ (he.trans he2.symm))
    · rw [smul_add, ← add_assoc_v, ← hv]
      exact h2
  · refine ⟨j+w.2.1,he,?_⟩
    rw [smul_add, ← add_assoc_v, ← hv]
    exact h1

#print axioms forbidden_sound
#print axioms forbidden_complete
#print axioms support_count
#print axioms four_point_line_obstruction
end PeriodBlock56
