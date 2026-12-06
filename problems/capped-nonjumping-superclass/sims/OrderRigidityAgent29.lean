import Std

set_option maxHeartbeats 2000000

namespace OrderRigidityAgent29

inductive Row where
  | a : Nat -> Row
  | c : Nat -> Row
  | b : Nat -> Row

inductive Col where
  | t : Nat -> Col
  | l : Nat -> Col
  | s : Nat -> Col

def validRow (m : Nat) : Row -> Prop
  | .a i | .c i | .b i => i < m

def validCol (m : Nat) : Col -> Prop
  | .t i | .l i | .s i => i < m

def rowRank (m : Nat) : Row -> Nat
  | .a i => i
  | .c i => m+i
  | .b i => 2*m+i

def colRank (m : Nat) : Col -> Nat
  | .t j => j
  | .l j => m+2*j
  | .s j => m+2*j+1

def entry : Row -> Col -> Prop
  | .a _, .t _ => False
  | .c i, .t j => i < j
  | .b _, .t _ => True
  | .a i, .l j => i < j
  | .c _, .l _ => True
  | .b i, .l j => j <= i
  | .a i, .s j => i <= j
  | .c _, .s _ => False
  | .b i, .s j => j <= i

-- Literal all-order-pairs check of the original construction.
theorem canonical_avoids (m : Nat) (u v : Row) (x y : Col)
    (hu : validRow m u) (hv : validRow m v)
    (hx : validCol m x) (hy : validCol m y)
    (hr : rowRank m u < rowRank m v) (hc : colRank m x < colRank m y) :
    Not (entry u x /\ Not (entry u y) /\ Not (entry v x) /\ entry v y) := by
  cases u <;> cases v <;> cases x <;> cases y <;>
    simp [validRow, validCol, rowRank, colRank, entry] at * <;> omega

-- A surviving anti-diagonal imposes equality of the two order flips.
def isDiagonal (a b c d : Bool) : Prop := a = true /\ b = false /\ c = false /\ d = true

def permutedAnti (r c : Bool) : Prop :=
  isDiagonal (r != c) (r == c) (r == c) (r != c)

theorem flip_equivalence (r c : Bool) : Not (permutedAnti r c) <-> r = c := by
  cases r <;> cases c <;> simp [permutedAnti, isDiagonal]

def anti (u v : Row) (x y : Col) : Prop :=
  Not (entry u x) /\ entry u y /\ entry v x /\ Not (entry v y)

-- All required local anti-diagonal patterns (before any sparse perturbation).
theorem high_low_a (i j t r : Nat) (h1 : i <= t) (h2 : t <= j) :
    anti (.a t) (.c r) (.l i) (.s j) := by
  simp [anti, entry, h1, h2]

theorem low_high_b (j k t r : Nat) (h1 : j <= t) (h2 : t < k) :
    anti (.c r) (.b t) (.s j) (.l k) := by
  simp [anti, entry, h1, Nat.not_le.mpr h2]

theorem high_low_ab (i j t u : Nat) (h1 : i <= t) (h2 : t <= j)
    (h3 : i <= u) (h4 : u < j) : anti (.a t) (.b u) (.l i) (.s j) := by
  simp [anti, entry, h1, h2, h3, Nat.not_le.mpr h4]

theorem t_high_ab (h k t u : Nat) (h1 : t < k) (h2 : u < k) :
    anti (.a t) (.b u) (.t h) (.l k) := by
  simp [anti, entry, h1, Nat.not_le.mpr h2]

theorem t_high_cb (h k r u : Nat) (h1 : h <= r) (h2 : u < k) :
    anti (.c r) (.b u) (.t h) (.l k) := by
  simp [anti, entry, h1, Nat.not_le.mpr h2]

-- Scaled arithmetic of the robust good-window count:
-- dw=d*#windows, dl=d*#lost, dk=d*#good.
theorem window_bound (m d dw dl dk B : Nat)
    (hm : 1024*d <= m) (hw : m <= 64*dw+128*d)
    (hl : 8*dl <= B) (hb : 64*B <= m+64*d)
    (hp : dw = dl+dk) : m <= 128*dk := by omega

theorem degree_gap (m d hi lo : Nat) (hm : 1024*d <= m) (hd : 1 <= d)
    (hh : 2*m <= hi+d) (hl : lo <= m+1+d) : m <= 2*(hi-lo) := by omega

def absZ (z : Int) : Int := if 0 <= z then z else -z

theorem smoothing_gap (a b x y : Int) :
    absZ (a-b) <= absZ (x-y)+absZ (a-x)+absZ (b-y) := by
  unfold absZ
  split <;> split <;> split <;> split <;> omega

-- Opposite-direction compensation across two nonoverlapping gaps
-- forces a return among nonzero row differences.
def oppGap (w u : Nat -> Bool) (i j : Nat) : Prop :=
  w i ≠ w j /\ u i ≠ w i /\ u j ≠ w j

theorem two_opposite_gaps_force_return (w u : Nat -> Bool) (i j k l : Nat)
    (hij : i < j) (hjk : j <= k) (hkl : k < l)
    (h1 : oppGap w u i j) (h2 : oppGap w u k l) :
    Exists fun a => Exists fun b => Exists fun c =>
      a < b /\ b < c /\ w a ≠ u a /\ w b ≠ u b /\ w c ≠ u c /\
      w a = w c /\ w a ≠ w b := by
  rcases h1 with ⟨h1w,h1i,h1j⟩
  rcases h2 with ⟨h2w,h2k,h2l⟩
  by_cases h : w i = w k
  · have hjk' : j < k := by
      by_cases he : j = k
      · subst k
        exact False.elim (h1w h)
      · omega
    exact ⟨i,j,k,hij,hjk',Ne.symm h1i,Ne.symm h1j,Ne.symm h2k,h,h1w⟩
  · have hwl : w i = w l := by
      cases hi : w i <;> cases hk : w k <;> cases hl : w l <;> simp_all
    exact ⟨i,j,l,hij,by omega,Ne.symm h1i,Ne.symm h1j,Ne.symm h2l,hwl,h1w⟩

#print axioms canonical_avoids
#print axioms flip_equivalence
#print axioms high_low_a
#print axioms low_high_b
#print axioms high_low_ab
#print axioms t_high_ab
#print axioms t_high_cb
#print axioms window_bound
#print axioms degree_gap
#print axioms smoothing_gap
#print axioms two_opposite_gaps_force_return

end OrderRigidityAgent29
