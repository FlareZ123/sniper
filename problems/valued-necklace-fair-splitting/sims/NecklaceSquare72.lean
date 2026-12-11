import Std
namespace NecklaceSquare72

-- The range of an affine square coordinate is the sum of the two move sizes.
theorem affine_range_le_two (a d e : Int)
    (hd : -1 ≤ d ∧ d ≤ 1) (he : -1 ≤ e ∧ e ≤ 1) :
    max (max a (a+d)) (max (a+e) (a+d+e)) ≤
      min (min a (a+d)) (min (a+e) (a+d+e)) + 2 := by omega

-- If the top corner exceeds the minimum by two, both moves increase it by one.
theorem extreme_top (a d e m : Int)
    (hd : -1 ≤ d ∧ d ≤ 1) (he : -1 ≤ e ∧ e ≤ 1)
    (htop : a+d+e=m+2)
    (hmin : min (min a (a+d)) (min (a+e) (a+d+e)) ≤ m) :
    a=m ∧ d=1 ∧ e=1 := by omega

-- A nonzero binary incidence move increasing A cannot increase B or C.
theorem other_coordinates_nonpositive (b c : Int)
    (hb : -1 ≤ b ∧ b ≤ 1) (hc : -1 ≤ c ∧ c ≤ 1)
    (hs : 1+b+c=0) : b ≤ 0 ∧ c ≤ 0 := by omega

-- If a second bundle reaches the same maximum at the opposite corner,
-- it too must have two units of variation in the opposite direction.
theorem extreme_bottom (b d e m : Int)
    (hd : -1 ≤ d ∧ d ≤ 1) (he : -1 ≤ e ∧ e ≤ 1)
    (hbot : b=m+2)
    (hmin : min (min b (b+d)) (min (b+e) (b+d+e)) ≤ m) :
    d= -1 ∧ e= -1 := by omega

theorem third_fixed (d e : Int) (hd : 1+(-1)+d=0) (he : 1+(-1)+e=0) :
    d=0 ∧ e=0 := by omega

-- Once both moves are opposite transfers, both middle corners accept A and B;
-- the third is accepted there exactly if its count is m, never at the extremes.
theorem extreme_mask (m c : Int) (hc : c ≤ m) :
    max (m+2) (max m c)=m+2 ∧
    ¬ (m ≥ (m+2)-1) ∧ ¬ (c ≥ (m+2)-1) ∧
    max (m+1) (max (m+1) c)=m+1 ∧
    (c ≥ (m+1)-1 ↔ c=m) := by omega

-- At most three agents: if both diagonal classes occur, one is a singleton.
theorem singleton_diagonal (r s : Nat) (hr : 0<r) (hs : 0<s) (h : r+s≤3) :
    r=1 ∨ s=1 := by omega

-- An explicit nonbinary obstruction to the canonical square boundary map.
-- Coordinates are multiplied by six: sum of three probability vectors minus (1,1,1).
abbrev P := Int × Int

def boundary : Fin 8 → P
  | 0 => (6,-6)
  | 1 => (12,-6)
  | 2 => (3,3)
  | 3 => (-6,12)
  | 4 => (-6,6)
  | 5 => (-6,0)
  | 6 => (-3,-3)
  | 7 => (0,-6)

def cross (p q : P) : Int := p.1*q.2-p.2*q.1

def crossing (p q : P) : Int :=
  if p.2≤0 ∧ q.2>0 ∧ cross p q>0 then 1
  else if p.2>0 ∧ q.2≤0 ∧ cross p q<0 then -1 else 0

theorem nonbinary_winding :
    ((List.finRange 8).map (fun i => crossing (boundary i) (boundary (i+1)))).sum=1 := by decide

#print axioms affine_range_le_two
#print axioms extreme_top
#print axioms other_coordinates_nonpositive
#print axioms extreme_bottom
#print axioms third_fixed
#print axioms extreme_mask
#print axioms singleton_diagonal
#print axioms nonbinary_winding
end NecklaceSquare72
