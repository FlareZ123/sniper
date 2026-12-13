import Std
open Lean.Grind
namespace CircleDeficit68

-- The discrete supporting line works for EVERY integer k, not just nonnegative k.
theorem support_line (k r : Int) :
    2*(r-1)*k-r*(r-1) ≤ k*(k-1) := by
  have hc : k ≤ r-1 ∨ r ≤ k := by omega
  have hid : k*(k-1)-(2*(r-1)*k-r*(r-1)) =
      (k-(r-1))*(k-r) := by grind
  rcases hc with h | h
  · have hh := Int.mul_nonneg_of_nonpos_of_nonpos (show k-(r-1)≤0 by omega) (show k-r≤0 by omega)
    omega
  · have hh := Int.mul_nonneg (show 0≤k-(r-1) by omega) (show 0≤k-r by omega)
    omega

theorem support_sum (r : Int) (xs : List Int) :
    2*(r-1)*xs.sum-(xs.length : Int)*r*(r-1) ≤
      (xs.map (fun k => k*(k-1))).sum := by
  induction xs with
  | nil => simp
  | cons k ks ih =>
    have hk := support_line k r
    simp only [List.sum_cons, List.length_cons, Int.natCast_succ, List.map_cons]
    grind

def evenN (m : Int) := m*(m-2)*(m+8)
def oddN (m : Int) := (m-1)*(m-2)*(m+9)
def actualN (m t : Int) := 4*m*(m-1)*(m-2)-12*t

-- s is the number of missing antipodal pairs relative to floor(m/2).
theorem even_deficit (p s : Int) (xs : List Int) (hp : 1≤p)
    (hlen : (xs.length : Int)=2*p)
    (hs : xs.sum≥2*p*(p-1)+s) :
    actualN (2*p) ((xs.map (fun k => k*(k-1))).sum) ≤
      evenN (2*p)-24*(p-1)*s := by
  have hh := support_sum p xs
  have hpos := Int.mul_nonneg (show 0≤2*(p-1) by omega)
      (show 0≤xs.sum-(2*p*(p-1)+s) by omega)
  rw [hlen] at hh
  have hid : 2*(p-1)*xs.sum - (2*p)*p*(p-1) =
      2*p*(p-1)*(p-2)+2*(p-1)*s+2*(p-1)*(xs.sum-(2*p*(p-1)+s)) := by grind
  rw [hid] at hh
  have hb : 2*p*(p-1)*(p-2)+2*(p-1)*s ≤ (xs.map (fun k => k*(k-1))).sum := by omega
  have hid2 : actualN (2*p) ((xs.map (fun k => k*(k-1))).sum) -
      (evenN (2*p)-24*(p-1)*s) =
      -12*((xs.map (fun k => k*(k-1))).sum - (2*p*(p-1)*(p-2)+2*(p-1)*s)) := by
    unfold actualN evenN
    grind
  omega

theorem odd_deficit (p s : Int) (xs : List Int) (hp : 1≤p)
    (hlen : (xs.length : Int)=2*p+1)
    (hs : xs.sum≥2*p*p+s) :
    actualN (2*p+1) ((xs.map (fun k => k*(k-1))).sum) ≤
      oddN (2*p+1)-24*(p-1)*s := by
  have hh := support_sum p xs
  have hpos := Int.mul_nonneg (show 0≤2*(p-1) by omega)
      (show 0≤xs.sum-(2*p*p+s) by omega)
  rw [hlen] at hh
  have hid : 2*(p-1)*xs.sum - (2*p+1)*p*(p-1) =
      p*(p-1)*(2*p-1)+2*(p-1)*s+2*(p-1)*(xs.sum-(2*p*p+s)) := by grind
  rw [hid] at hh
  have hb : p*(p-1)*(2*p-1)+2*(p-1)*s ≤ (xs.map (fun k => k*(k-1))).sum := by omega
  have hid2 : actualN (2*p+1) ((xs.map (fun k => k*(k-1))).sum) -
      (oddN (2*p+1)-24*(p-1)*s) =
      -12*((xs.map (fun k => k*(k-1))).sum - (p*(p-1)*(2*p-1)+2*(p-1)*s)) := by
    unfold actualN oddN
    grind
  omega

-- Three cases q=0,1,2. q=1 uses at most one unit edge per antipodal pair.
-- q=2 uses paired contributions at most 3 per pair, 2 per singleton,
-- and loses at least 3 in total at the two unit vertices.
theorem even_mixed (p s e q : Int) (hp : 3≤p) (hs : 0≤s)
    (hq0 : 0≤q) (hq2 : q≤2)
    (h0 : q=0 → e≤2*p)
    (h1 : q=1 → 2*e≤5*p+s-3)
    (h2 : q=2 → 2*e≤6*p+2*s-6) :
    e≤3*p+s-3 := by
  have hc : q=0 ∨ q=1 ∨ q=2 := by omega
  rcases hc with h | h | h
  · have hh := h0 h
    omega
  · have hh := h1 h
    omega
  · have hh := h2 h
    omega

theorem odd_mixed (p s e q : Int) (hp : 2≤p) (hs : 0≤s)
    (hq0 : 0≤q) (hq2 : q≤2)
    (h0 : q=0 → e≤2*p+1)
    (h1 : q=1 → 2*e≤5*p+s)
    (h2 : q=2 → 2*e≤6*p+2*s-2) :
    e≤3*p+s-1 := by
  have hc : q=0 ∨ q=1 ∨ q=2 := by omega
  rcases hc with h | h | h
  · have hh := h0 h
    omega
  · have hh := h1 h
    omega
  · have hh := h2 h
    omega

theorem even_total (p s c f e : Int) (hp : 3≤p) (hs : 0≤s)
    (hf : f≤c-(p-1)*s) (he : e≤3*p+s-3) :
    f+e≤c+3*p-3-(p-2)*s := by grind

theorem odd_total (p s c f e : Int) (hp : 2≤p) (hs : 0≤s)
    (hf : f≤c-(p-1)*s) (he : e≤3*p+s-1) :
    f+e≤c+3*p-1-(p-2)*s := by grind

theorem even_outlier_gap (p : Int) :
    oddN (2*p+1) - evenN (2*p) - 24*(3*p-3) =
       12*(p-2)*(p-3) := by
  unfold evenN oddN
  grind

theorem odd_outlier_gap (p : Int) :
    evenN (2*p+2) - oddN (2*p+1) - 24*(3*p-1) =
       12*(p*p-p+2) := by
  unfold evenN oddN
  grind

#print axioms support_line
#print axioms support_sum
#print axioms even_deficit
#print axioms odd_deficit
#print axioms even_mixed
#print axioms odd_mixed
#print axioms even_total
#print axioms odd_total
#print axioms even_outlier_gap
#print axioms odd_outlier_gap
end CircleDeficit68
