import Std

def defect (wp wc a b : Int) : Int := 1 - wp + wc + a - b

theorem defect_bound (wp wc a b : Int) (hp : 1 ≤ wp ∧ wp ≤ 2)
    (hc : 1 ≤ wc ∧ wc ≤ 2) (ha : 0 ≤ a ∧ a ≤ 1) (hb : 1 ≤ b ∧ b ≤ 2) :
    defect wp wc a b ≤ 2 := by unfold defect; omega

theorem heavy_start_bound (wc a b : Int) (hc : 1 ≤ wc ∧ wc ≤ 2)
    (ha : 0 ≤ a ∧ a ≤ 1) (hb : 1 ≤ b ∧ b ≤ 2) :
    defect 2 wc a b ≤ 1 := by unfold defect; omega

theorem even_nonincreasing (wp wc a b : Int) (hp : 1 ≤ wp ∧ wp ≤ 2)
    (hc : 1 ≤ wc ∧ wc ≤ wp) (ha : 0 ≤ a ∧ a ≤ 1) (hb : 1 ≤ b ∧ b ≤ 2)
    (light : wp = 1 → defect wp wc a b = 0)
    (heavy : wp = 2 → wc = 2 → a = 0) :
    defect wp wc a b ≤ 0 := by
  by_cases h : wp = 1
  · omega
  · by_cases h' : wc = 2
    · have h'' := heavy (by omega) h'
      unfold defect; omega
    · unfold defect; omega

theorem even_nondecreasing (wp wc a b r k tail j : Int)
    (hp : 1 ≤ wp ∧ wp ≤ 2) (hc : wp ≤ wc ∧ wc ≤ 2)
    (ha : 0 ≤ a ∧ a ≤ 1) (hb : 1 ≤ b ∧ b ≤ 2)
    (hr : r = 2*k) (hTail : wc = 2 → tail = 2*j)
    (hRight : b = wc + tail - r) : defect wp wc a b ≤ 1 := by
  by_cases h : wc = 2
  · have := hTail h
    unfold defect; omega
  · unfold defect; omega

theorem directional_pair (u v j s : Nat) (A B : Int)
    (sbin : s ≤ 1) (ha : A ≤ 2) (hb : B ≤ 2)
    (hEven0 : u = 0 → A ≤ 0)
    (hOdd0 : s = 0 → v = 0 → B ≤ 0)
    (hOddHeavy : s = 1 → B ≤ 1)
    (hPure : u + v + j = 0 → s = 1 → A ≤ -1)
    (hOne : u + v + j ≤ 1 → s = 1 → A ≤ 1) :
    A+B ≤ 2*((u+v+j : Nat) : Int) := by
  by_cases h0 : u + v + j = 0
  · by_cases hs : s = 1
    · have := hPure h0 hs
      have := hOddHeavy hs
      omega
    · have := hEven0 (by omega)
      have := hOdd0 (by omega) (by omega)
      omega
  · by_cases h1 : u + v + j = 1
    · by_cases hs : s = 1
      · have := hOne (by omega) hs
        have := hOddHeavy hs
        omega
      · by_cases hu : u = 0
        · have := hEven0 hu
          omega
        · have := hOdd0 (by omega) (by omega)
          omega
    · omega

theorem directional_min (u d e : Int) (hu : 0 ≤ u) (hd : 0 ≤ d)
    (he : e = u-d ∨ e = d-u) (he0 : 0 ≤ e) :
    2 * min u d = u+d-e := by
  by_cases h : u ≤ d
  · rw [Int.min_eq_left h]; omega
  · rw [Int.min_eq_right (by omega)]; omega

def bonus (r odd m : Int) : Int := m - (2*r+2-odd)

theorem local_transition_bonus (r odd m hx hy hc t : Int)
    (hOdd : 0 ≤ odd ∧ odd ≤ 1)
    (hxB : 0 ≤ hx ∧ hx ≤ 1) (hyB : 0 ≤ hy ∧ hy ≤ 1)
    (hcB : 0 ≤ hc ∧ hc ≤ 1) (ht : 0 ≤ t)
    (hm : m ≤ 2*r+1+hx+hy-hc)
    (hMismatch : hx ≠ hy → 1 ≤ t)
    (hMix : hx = 1 → hy = 1 → hc = 0 → 2 ≤ t)
    (hPure : t = 0 → hx = 1 → hy = 1 → odd = 1 → m ≤ 2*r) :
    bonus r odd m ≤ t ∧ 2*bonus r odd m ≤ t+2*odd-(2-hx-hy) := by
  unfold bonus
  omega

theorem local_positive_endpoint_cap (r odd m hx hy hc ell : Int)
    (hOdd : 0 ≤ odd ∧ odd ≤ 1) (hcB : 0 ≤ hc)
    (hEll : ell ≤ 2-hx-hy)
    (hm : m ≤ 2*r+1+hx+hy-hc) :
    bonus r odd m ≤ 1+odd-ell := by unfold bonus; omega

theorem local_zero_endpoint_cap (m h ell : Int)
    (hb : 0 ≤ h ∧ h ≤ 1) (hm : m = 1+h) (he : ell ≤ 1-h) :
    bonus 0 0 m ≤ -ell := by unfold bonus; omega

theorem lp_envelope (B E O R ell S : Int)
    (h1 : S ≤ B*B+E+R)
    (h2 : 2*(S-(B*B+E)) ≤ R+2*O-ell)
    (h3 : S ≤ B*B+E+2*O+E-1-ell) :
    S ≤ B*B+E+min R (min ((R+2*O-ell)/2) (2*O+E-1-ell)) := by
  simp only [Int.min_def]
  split <;> split <;> omega

theorem augmentation (B E R e S : Int)
    (hLP : S ≤ B*B+E+R)
    (h : 2*R-e ≤ 2*B+1-E) : S+R-e ≤ (B+1)*(B+1) := by
  have hsq : (B+1)*(B+1) = B*B+2*B+1 := by
    simp [Int.add_mul, Int.mul_add]; omega
  omega

#print axioms defect_bound
#print axioms heavy_start_bound
#print axioms even_nonincreasing
#print axioms even_nondecreasing
#print axioms directional_pair
#print axioms directional_min
#print axioms local_transition_bonus
#print axioms local_positive_endpoint_cap
#print axioms local_zero_endpoint_cap
#print axioms lp_envelope
#print axioms augmentation
