import Std

namespace FareyEuler4

structure Vec where
  x : Int
  y : Int
  deriving DecidableEq, Repr

def det (p q : Vec) : Int := p.x*q.y-p.y*q.x

def adj (p q : Vec) : Bool := decide (det p q = 1 ∨ det p q = -1)

def add (p q : Vec) : Vec := ⟨p.x+q.x,p.y+q.y⟩

-- The integer determinant identity governing the unique lower neighbor of each sign.
theorem det_identity (p r s : Vec) :
    det p r * s.x - det p s * r.x = -p.x * det r s := by
  simp [det]
  grind

-- A nonzero integer multiple of a positive integer cannot lie strictly between its negation and itself.
theorem small_multiple (a b : Int) (ha : 0 < a) (hlo : -a < a*b) (hhi : a*b < a) : b = 0 := by
  by_cases hn : b = 0
  · exact hn
  · have hb : b ≤ -1 ∨ 1 ≤ b := by omega
    rcases hb with hb | hb
    · have hm := Int.mul_le_mul_of_nonneg_left hb (Int.le_of_lt ha)
      simp at hm
      omega
    · have hm := Int.mul_le_mul_of_nonneg_left hb (Int.le_of_lt ha)
      simp at hm
      omega

-- On each signed side of p, at most one neighbor has a positive first coordinate smaller than p.x.
theorem same_sign_unique (p r s : Vec) (hp : 0 < p.x)
    (hr : 0 < r.x) (hs : 0 < s.x) (hr' : r.x < p.x) (hs' : s.x < p.x)
    (hd : det p r = det p s) (hu : det p r = 1 ∨ det p r = -1) : r = s := by
  have hid := det_identity p r s
  rw [Int.neg_mul] at hid
  have hz : det r s = 0 := by
    apply small_multiple p.x (det r s) hp
    all_goals rcases hu with hu | hu <;> rw [← hd, hu] at hid <;> omega
  have hx : r.x = s.x := by
    rcases hu with hu | hu <;> rw [← hd, hu, hz] at hid <;> omega
  have hy : r.y = s.y := by
    have he : p.x * (r.y-s.y) = 0 := by
      simp [det] at hd
      rw [hx] at hd
      grind
    have : r.y-s.y = 0 := (Int.mul_eq_zero.mp he).resolve_left (by omega)
    omega
  cases r; cases s; simp_all

-- When p.x>1 a neighbor with first coordinate at most p.x is strictly smaller.
theorem neighbor_strict (p r : Vec) (hp : 1 < p.x) (hr : r.x ≤ p.x)
    (hu : det p r = 1 ∨ det p r = -1) : r.x < p.x := by
  by_cases hn : r.x < p.x
  · exact hn
  · have hx : r.x = p.x := by omega
    have he : det p r = p.x * (r.y-p.y) := by simp [det, hx]; grind
    have hzero : r.y-p.y=0 := by
      apply small_multiple p.x (r.y-p.y) (by omega)
      all_goals rw [← he]; rcases hu with hu | hu <;> omega
    simp [he,hzero] at hu

-- The two signed lower neighbors, if present, sum to p.
theorem opposite_neighbors_sum (p r s : Vec) (hp : 1 < p.x)
    (hr : 0 < r.x) (hs : 0 < s.x) (hr' : r.x ≤ p.x) (hs' : s.x ≤ p.x)
    (hd : det p r = 1) (he : det p s = -1) : add r s = p := by
  have hrlt := neighbor_strict p r hp hr' (Or.inl hd)
  have hslt := neighbor_strict p s hp hs' (Or.inr he)
  have hid := det_identity p r s
  rw [hd, he] at hid
  have hprod : p.x * (-det r s-1) = r.x+s.x-p.x := by grind
  have hz : -det r s-1=0 := by
    apply small_multiple p.x (-det r s-1) (by omega) <;> rw [hprod] <;> omega
  have hx : r.x+s.x=p.x := by
    rw [hz] at hprod; omega
  have hlin : p.x*(r.y+s.y-p.y)=0 := by
    simp [det] at hd he
    grind
  have hy0 : r.y+s.y-p.y=0 := (Int.mul_eq_zero.mp hlin).resolve_left (by omega)
  have hy : r.y+s.y=p.y := by omega
  cases p; cases r; cases s; simp_all [add]

theorem opposite_neighbors_adjacent (p r s : Vec) (hp : 1 < p.x)
    (hr : 0 < r.x) (hs : 0 < s.x) (hr' : r.x ≤ p.x) (hs' : s.x ≤ p.x)
    (hd : det p r = 1) (he : det p s = -1) : det r s = -1 := by
  have h := opposite_neighbors_sum p r s hp hr hs hr' hs' hd he
  have hx : r.x+s.x=p.x := congrArg Vec.x h
  have hy : r.y+s.y=p.y := congrArg Vec.y h
  simp [det] at hd ⊢
  grind

-- First-coordinate-one rows form ordinary paths.
theorem first_one_adj (p r : Vec) (hp : p.x = 1) (hr : r.x = 1) :
    (adj p r = true) ↔ (r.y=p.y+1 ∨ r.y=p.y-1) := by
  simp [adj,det,hp,hr]; omega

-- An abstract local Euler-removal identity. The three permitted cases correspond to
-- isolated vertex, one remaining neighbor, or two mutually adjacent neighbors.
theorem removal_euler (V E T C d t c : Int)
    (h : (d=0 ∧ t=0 ∧ c=1) ∨ (d=1 ∧ t=0 ∧ c=0) ∨ (d=2 ∧ t=1 ∧ c=0))
    (old : V-E+T=C) : (V+1)-(E+d)+(T+t)=C+c := by
  rcases h with h | h | h <;> obtain ⟨a,b,c⟩ := h <;> omega

#print axioms det_identity
#print axioms small_multiple
#print axioms same_sign_unique
#print axioms neighbor_strict
#print axioms opposite_neighbors_sum
#print axioms opposite_neighbors_adjacent
#print axioms first_one_adj
#print axioms removal_euler

end FareyEuler4
