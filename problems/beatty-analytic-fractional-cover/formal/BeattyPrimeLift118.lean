import Std

namespace BeattyPrimeLift118

-- A correction bounded by the local spare margin keeps the phase box.
theorem box_correction (x w c s : Rat)
    (hl : c <= x) (hu : x <= 1-c) (_hm : s <= c)
    (hwl : -(c-s) <= w) (hwu : w <= c-s) :
    s <= x-w ∧ x-w <= 1-s := by grind

-- Proportional correction: s is the local slack, D total slack, t the
-- allocated fraction, and w one coordinate of the aggregate lattice lift.
theorem allocate_margin (s D R t w : Rat)
    (ht : 0 <= t) (hD : R <= D) (hw1 : -R <= w) (hw2 : w <= R)
    (halloc : t*D=s) : -s <= t*w ∧ t*w <= s := by
  have hlo : -D <= w := by grind
  have hhi : w <= D := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hlo ht
  have h2 := Rat.mul_le_mul_of_nonneg_left hhi ht
  have he : t*(-D) = -s := by grind
  rw [he] at h1
  rw [halloc] at h2
  exact ⟨h1,h2⟩

theorem sum_correction (l : List Rat) (w : Rat) :
    (l.map (fun t => t*w)).sum = l.sum*w := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [List.map_cons,List.sum_cons,ih]; grind

-- The two triangular-grid formulas imply the same uniform slack bound.
-- p=2h+1; t is the nearest-grid distance, 0 <= t <= 1/(2p).
-- H is h^2/p, J is h(h+1)/p, L is h/p.
-- We avoid division by giving exact cross-multiplied identities.
theorem increasing_slack (p h t H J : Rat)
    (hp : p=2*h+1) (hh : 0 <= h) (_ht : 0 <= t)
    (ht2 : 2*p*t <= 1) (hH : p*H=h*h)
    (hJ : p*J=h*(h+1)) :
    H <= J-(p-1)*t := by
  have hpos : 0 < p := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_left ht2 hh
  have heq : p*((p-1)*t) = h*(2*p*t) := by grind
  have hl : p*((p-1)*t) <= h := by rw [heq]; simpa using hmul
  have heq2 : p*(J-(p-1)*t) = p*J-p*((p-1)*t) := by grind
  have htarget : p*H <= p*(J-(p-1)*t) := by
    rw [heq2,hH,hJ]
    have he : h*(h+1) = h*h+h := by grind
    rw [he]
    grind
  exact Rat.le_of_mul_le_mul_left htarget hpos

theorem decreasing_slack (p h t H J L : Rat)
    (hp : p=2*h+1) (hh : 0 <= h) (ht : 0 <= t)
    (hH : p*H=h*h) (hJ : p*J=h*(h+1)) (hL : p*L=h) :
    H <= p*(L+t)-(J+t) := by
  have hpos : 0 < p := by grind
  have hmul := Rat.mul_nonneg (show 0 <= p-1 by grind) ht
  have he : p*(L+t)-(J+t) = h-J+(p-1)*t := by grind
  have he2 : p*(h-J) = p*h-p*J := by grind
  have he3 : p*h-h*(h+1) = h*h := by grind
  have he4 : p*(h-J) = p*H := by rw [he2,hJ,he3,hH]
  have he5 : h-J = H := by
    have hl := Rat.le_of_mul_le_mul_left (show p*(h-J) <= p*H by rw [he4]; grind) hpos
    have hr := Rat.le_of_mul_le_mul_left (show p*H <= p*(h-J) by rw [he4]; grind) hpos
    grind
  rw [he,he5]
  grind

-- If p >= A+2 then (p-1)^2 >= A*p, with an integer slack of one.
theorem prime_size (p A : Int) (hA : 0 <= A) (hp : A+2 <= p) :
    A*p+1 <= (p-1)*(p-1) := by
  have h1 : 0 <= p := by omega
  have h2 : 0 <= p-A-2 := by omega
  have hm := Int.mul_nonneg h1 h2
  grind

-- Exact sufficient prime size for the three dossier base laws.
theorem bound30 (p : Int) (hp : 122 <= p) :
    120*p+1 <= (p-1)*(p-1) := prime_size p 120 (by decide) hp

theorem bound210 (p : Int) (hp : 29402 <= p) :
    29400*p+1 <= (p-1)*(p-1) := prime_size p 29400 (by decide) hp

theorem bound2310 (p : Int) (hp : 2910602 <= p) :
    2910600*p+1 <= (p-1)*(p-1) := prime_size p 2910600 (by decide) hp

#print axioms box_correction
#print axioms allocate_margin
#print axioms sum_correction
#print axioms increasing_slack
#print axioms decreasing_slack
#print axioms prime_size
#print axioms bound30
#print axioms bound210
#print axioms bound2310
end BeattyPrimeLift118
