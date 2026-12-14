import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
set_option linter.unusedVariables false

/- Arithmetic cores of the skew-comparison extension.  These are not a
formalization of the real-polynomial interpolation or dimension argument. -/
namespace ArchdeaconSkew40

def Pairable (a b c d : Int) : Prop :=
  (a = b ∧ c = d) ∨ (a = c ∧ b = d) ∨ (a = d ∧ b = c)

def TwoZero (a b c d : Int) : Prop :=
  let x := a + b - c - d
  let y := a - b + c - d
  let z := a - b - c + d
  (x = 0 ∧ y = 0) ∨ (x = 0 ∧ z = 0) ∨ (y = 0 ∧ z = 0)

theorem pairable_iff_twoZero (a b c d : Int) :
    Pairable a b c d ↔ TwoZero a b c d := by
  unfold Pairable TwoZero
  omega

-- All odd sign masks.  The fourth sign is opposite to the product of the first three.
def pattern : Nat → Int × Int × Int × Int
  | 0 => (-1,-1,-1,1)
  | 1 => (-1,-1,1,-1)
  | 2 => (-1,1,-1,-1)
  | 3 => (-1,1,1,1)
  | 4 => (1,-1,-1,-1)
  | 5 => (1,-1,1,1)
  | 6 => (1,1,-1,1)
  | _ => (1,1,1,-1)

def repair (u v w : Int) (i : Nat) : Prop :=
  let (a,b,c,d) := pattern i
  Pairable (a+u) (b+v) (c+w) d

theorem shift_a (a b c d : Int)
    (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1)
    (hc : c = 1 ∨ c = -1) (hd : d = -(a*b*c)) :
    Pairable (-a) b c d := by
  rcases ha with ha | ha <;> rcases hb with hb | hb <;> rcases hc with hc | hc <;>
    subst a <;> subst b <;> subst c <;> simp [Pairable] at hd ⊢ <;> omega

theorem shift_outsider (a b c d : Int)
    (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1)
    (hc : c = 1 ∨ c = -1) (hd : d = -(a*b*c)) :
    Pairable (a+2*d) (b+2*d) (c+2*d) d := by
  rcases ha with ha | ha <;> rcases hb with hb | hb <;> rcases hc with hc | hc <;>
    subst a <;> subst b <;> subst c <;> simp [Pairable] at hd ⊢ <;> omega

-- One-based indices i,j in the two halves, and 0 <= u < r.
-- K_u(x,y) has x roots A_(u+2)..A_r, B_1..B_u,
-- and y roots A_1..A_u, B_(u+2)..B_r.
theorem triangle_A_hit (r u i j : Nat)
    (hu : u < r) (hj : 1 ≤ j) (hji : j < i) (hi : i ≤ r) :
    u+2 ≤ i ∨ j ≤ u := by omega

theorem triangle_B_hit (r u i j : Nat)
    (hu : u < r) (hi : 1 ≤ i) (hij : i < j) (hj : j ≤ r) :
    i ≤ u ∨ u+2 ≤ j := by omega

def forwardNZ (u i j : Nat) : Prop := i ≤ u+1 ∧ j ≤ u+1
def reverseNZ (u i j : Nat) : Prop := u < i ∧ u < j

-- At u=r-1, forward evaluation is always nonzero; at u=0, reverse always nonzero.
-- At least one off-diagonal evaluation vanishes, proving determinant != 0.
theorem extreme_support (r i j : Nat)
    (hr : 2 ≤ r) (hi0 : 1 ≤ i) (hi : i ≤ r)
    (hj0 : 1 ≤ j) (hj : j ≤ r) :
    forwardNZ (r-1) i j ∧ reverseNZ 0 i j ∧
      (¬ forwardNZ 0 i j ∨ ¬ reverseNZ (r-1) i j) := by
  unfold forwardNZ reverseNZ
  omega

-- Local degree bounds used in the Lagrange and injection arguments.
theorem moment_degree (r : Nat) (hr : 2 ≤ r) :
    1 + (r-2) + (r-1) = 2*r-2 ∧
    (r-2) + (r+1) = 2*r-1 ∧
    2*(r-2)+3 = 2*r-1 ∧ 2*(r-2) < 2*r+1 := by omega

-- For any two different paired groups in the interleaved order
-- A1,...,Ar,B1,...,Br, the comparison mixed difference is +2.
def cmp (x y : Nat) : Int := if x < y then 1 else if y < x then -1 else 0

theorem interleaved_mixed (r i j : Nat) (hij : i < j) (hj : j < r) :
    cmp i j - cmp i (r+j) - cmp (r+i) j + cmp (r+i) (r+j) = 2 := by
  have h1 : i < r+j := by omega
  have h2 : ¬ (r+i < j) := by omega
  have h3 : j < r+i := by omega
  have h4 : r+i < r+j := by omega
  simp [cmp, hij, h1, h2, h3, h4]

-- Literal arithmetic obstructions to repairing all masks with three constant shifts.
-- Four complementary pairs and eight four-mask families are the minimal
-- forbidden sets for the "some coordinate is constant" condition.
theorem forbid_23 (u v w : Int) (h0 : repair u v w 0) (h1 : repair u v w 1) (h2 : repair u v w 2) (h4 : repair u v w 4) : False := by
  simp [repair, pattern, Pairable] at h0 h1 h2 h4
  omega

theorem forbid_24 (u v w : Int) (h3 : repair u v w 3) (h4 : repair u v w 4) : False := by
  simp [repair, pattern, Pairable] at h3 h4
  omega

theorem forbid_36 (u v w : Int) (h2 : repair u v w 2) (h5 : repair u v w 5) : False := by
  simp [repair, pattern, Pairable] at h2 h5
  omega

theorem forbid_43 (u v w : Int) (h0 : repair u v w 0) (h1 : repair u v w 1) (h3 : repair u v w 3) (h5 : repair u v w 5) : False := by
  simp [repair, pattern, Pairable] at h0 h1 h3 h5
  omega

theorem forbid_66 (u v w : Int) (h1 : repair u v w 1) (h6 : repair u v w 6) : False := by
  simp [repair, pattern, Pairable] at h1 h6
  omega

theorem forbid_77 (u v w : Int) (h0 : repair u v w 0) (h2 : repair u v w 2) (h3 : repair u v w 3) (h6 : repair u v w 6) : False := by
  simp [repair, pattern, Pairable] at h0 h2 h3 h6
  omega

theorem forbid_113 (u v w : Int) (h0 : repair u v w 0) (h4 : repair u v w 4) (h5 : repair u v w 5) (h6 : repair u v w 6) : False := by
  simp [repair, pattern, Pairable] at h0 h4 h5 h6
  omega

theorem forbid_129 (u v w : Int) (h0 : repair u v w 0) (h7 : repair u v w 7) : False := by
  simp [repair, pattern, Pairable] at h0 h7
  omega

theorem forbid_142 (u v w : Int) (h1 : repair u v w 1) (h2 : repair u v w 2) (h3 : repair u v w 3) (h7 : repair u v w 7) : False := by
  simp [repair, pattern, Pairable] at h1 h2 h3 h7
  omega

theorem forbid_178 (u v w : Int) (h1 : repair u v w 1) (h4 : repair u v w 4) (h5 : repair u v w 5) (h7 : repair u v w 7) : False := by
  simp [repair, pattern, Pairable] at h1 h4 h5 h7
  omega

theorem forbid_212 (u v w : Int) (h2 : repair u v w 2) (h4 : repair u v w 4) (h6 : repair u v w 6) (h7 : repair u v w 7) : False := by
  simp [repair, pattern, Pairable] at h2 h4 h6 h7
  omega

theorem forbid_232 (u v w : Int) (h3 : repair u v w 3) (h5 : repair u v w 5) (h6 : repair u v w 6) (h7 : repair u v w 7) : False := by
  simp [repair, pattern, Pairable] at h3 h5 h6 h7
  omega

-- Each of the 256 subsets either has a constant coordinate or contains
-- one of the twelve minimal obstructions.  This is a finite exact check,
-- independent of any optimization solver.
def member (m : Fin 256) (i : Fin 8) : Bool := m.val.testBit i.val

def constCoord (m : Fin 256) : Bool :=
  [15, 51, 85, 105, 150, 170, 204, 240].any (fun h => m.val &&& h == m.val)

def hasForbidden (m : Fin 256) : Bool :=
  [23, 24, 36, 43, 66, 77, 113, 129, 142, 178, 212, 232].any
    (fun h => m.val &&& h == h)

theorem mask_dichotomy : ∀ m : Fin 256, constCoord m = true ∨ hasForbidden m = true := by decide

-- Check the explicit seven-vertex rotation system.  All quartets are
-- examined, with raw orientations from the positions in the cyclic rows.
def rows : List (List Nat) :=
  [[1,3,6,5,2,4], [0,5,4,2,3,6], [0,5,1,3,6,4],
   [6,0,5,1,2,4], [0,3,6,1,5,2], [0,1,2,3,6,4], [3,0,5,1,2,4]]

def pos (row : List Nat) (v : Nat) : Nat := row.idxOf v

def raw (v a b c : Nat) : Int :=
  let row := rows[v]!
  let x := pos row a
  let y := pos row b
  let z := pos row c
  cmp x y + cmp y z + cmp z x

def quartetMask (a b c d : Nat) : List Int :=
  [raw a b c d, -(raw b a c d), raw c a b d, -(raw d a b c)]

def odd (a b c d : Nat) : Bool := (quartetMask a b c d).foldl (· * ·) 1 == -1

def allQuads : List (Nat × Nat × Nat × Nat) :=
  (List.range 7).flatMap fun a => (List.range 7).flatMap fun b =>
    (List.range 7).flatMap fun c => (List.range 7).filterMap fun d =>
      if a < b && b < c && c < d then some (a,b,c,d) else none

def oddQuads := allQuads.filter fun (a,b,c,d) => odd a b c d

theorem witness_odd_star : oddQuads = [(0,1,2,3),(0,1,2,4),(0,1,2,5),(0,1,2,6)] := by decide

theorem witness_masks :
    (List.range 4).map (fun i => quartetMask 0 1 2 (i+3)) =
      [[-1,-1,1,-1],[1,1,1,-1],[-1,1,-1,-1],[-1,-1,1,-1]] := by decide

end ArchdeaconSkew40
#print axioms ArchdeaconSkew40.pairable_iff_twoZero
#print axioms ArchdeaconSkew40.shift_a
#print axioms ArchdeaconSkew40.shift_outsider
#print axioms ArchdeaconSkew40.triangle_A_hit
#print axioms ArchdeaconSkew40.triangle_B_hit
#print axioms ArchdeaconSkew40.extreme_support
#print axioms ArchdeaconSkew40.moment_degree
#print axioms ArchdeaconSkew40.interleaved_mixed
#print axioms ArchdeaconSkew40.forbid_23
#print axioms ArchdeaconSkew40.forbid_24
#print axioms ArchdeaconSkew40.forbid_36
#print axioms ArchdeaconSkew40.forbid_43
#print axioms ArchdeaconSkew40.forbid_66
#print axioms ArchdeaconSkew40.forbid_77
#print axioms ArchdeaconSkew40.forbid_113
#print axioms ArchdeaconSkew40.forbid_129
#print axioms ArchdeaconSkew40.forbid_142
#print axioms ArchdeaconSkew40.forbid_178
#print axioms ArchdeaconSkew40.forbid_212
#print axioms ArchdeaconSkew40.forbid_232
#print axioms ArchdeaconSkew40.mask_dichotomy
#print axioms ArchdeaconSkew40.witness_odd_star
#print axioms ArchdeaconSkew40.witness_masks
