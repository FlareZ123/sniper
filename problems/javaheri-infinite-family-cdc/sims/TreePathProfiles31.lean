import Std

namespace TreePathProfiles31

structure Bounds where
  low : Int
  high : Int
  valid : 0 ≤ low ∧ low ≤ high
  parity : low % 2 = high % 2

def Bounds.mem (B : Bounds) (n : Int) : Prop :=
  B.low ≤ n ∧ n ≤ B.high ∧ n % 2 = B.high % 2

-- x and y are the two interface split counts. C is the common path group,
-- L and R are the two exclusive path groups. z is the XOR cardinality of C.
def CommonOK (C L R : Bounds) (x y z : Int) : Prop :=
  C.mem z ∧ L.low ≤ x+z ∧ x ≤ z+L.high ∧ z ≤ x+L.high ∧
  R.low ≤ y+z ∧ y ≤ z+R.high ∧ z ≤ y+R.high

def PairOK (C L R : Bounds) (x y : Int) : Prop :=
  0 ≤ x ∧ 0 ≤ y ∧
  x % 2 = (C.high+L.high)%2 ∧ y % 2 = (C.high+R.high)%2 ∧
  C.low ≤ x+L.high ∧ L.low ≤ x+C.high ∧ x ≤ C.high+L.high ∧
  C.low ≤ y+R.high ∧ R.low ≤ y+C.high ∧ y ≤ C.high+R.high ∧
  L.low ≤ x+y+R.high ∧ R.low ≤ x+y+L.high ∧
  x ≤ y+L.high+R.high ∧ y ≤ x+L.high+R.high

-- A maximum of same-parity integers preserves their parity.
theorem max_parity (a b p : Int) (ha : a%2=p%2) (hb : b%2=p%2) :
    (max a b)%2=p%2 := by
  by_cases h : a ≤ b
  · rw [Int.max_eq_right h]; exact hb
  · rw [Int.max_eq_left (by omega : b ≤ a)]; exact ha

-- Exact elimination of the latent common path cardinality.
theorem common_eliminate (C L R : Bounds) (x y : Int) :
    PairOK C L R x y ↔
      (0 ≤ x ∧ 0 ≤ y ∧ x%2=(C.high+L.high)%2 ∧ y%2=(C.high+R.high)%2 ∧
        ∃ z, CommonOK C L R x y z) := by
  have hC := C.valid
  have hL := L.valid
  have hR := R.valid
  have pC := C.parity
  have pL := L.parity
  have pR := R.parity
  constructor
  · intro h
    rcases h with ⟨hx,hy,px,py,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10⟩
    let z := max C.low (max (L.low-x) (max (x-L.high) (max (R.low-y) (y-R.high))))
    have hp1 : (L.low-x)%2=C.high%2 := by omega
    have hp2 : (x-L.high)%2=C.high%2 := by omega
    have hp3 : (R.low-y)%2=C.high%2 := by omega
    have hp4 : (y-R.high)%2=C.high%2 := by omega
    have hzpar : z%2=C.high%2 :=
      max_parity _ _ _ pC (max_parity _ _ _ hp1 (max_parity _ _ _ hp2 (max_parity _ _ _ hp3 hp4)))
    have hzc : z ≤ C.high := by
      dsimp [z]; simp only [Int.max_le]; exact ⟨by omega,by omega,by omega,by omega,by omega⟩
    have hzx : z ≤ x+L.high := by
      dsimp [z]; simp only [Int.max_le]; exact ⟨by omega,by omega,by omega,by omega,by omega⟩
    have hzy : z ≤ y+R.high := by
      dsimp [z]; simp only [Int.max_le]; exact ⟨by omega,by omega,by omega,by omega,by omega⟩
    have hzlo : C.low ≤ z ∧ L.low-x ≤ z ∧ x-L.high ≤ z ∧ R.low-y ≤ z ∧ y-R.high ≤ z := by
      dsimp [z]
      exact ⟨Int.le_max_left _ _,
        Int.le_trans (Int.le_max_left _ _) (Int.le_max_right _ _),
        Int.le_trans (Int.le_max_left _ _) (Int.le_trans (Int.le_max_right _ _) (Int.le_max_right _ _)),
        Int.le_trans (Int.le_max_left _ _) (Int.le_trans (Int.le_max_right _ _) (Int.le_trans (Int.le_max_right _ _) (Int.le_max_right _ _))),
        Int.le_trans (Int.le_max_right _ _) (Int.le_trans (Int.le_max_right _ _) (Int.le_trans (Int.le_max_right _ _) (Int.le_max_right _ _)))⟩
    refine ⟨hx,hy,px,py,z,⟨⟨hzlo.1,hzc,hzpar⟩,?_,?_,hzx,?_,?_,hzy⟩⟩ <;> omega
  · rintro ⟨hx,hy,px,py,z,hz⟩
    rcases hz with ⟨⟨hlo,hhi,_⟩,h1,h2,h3,h4,h5,h6⟩
    exact ⟨hx,hy,px,py,by omega,by omega,by omega,by omega,by omega,by omega,
      by omega,by omega,by omega,by omega⟩

-- To minimize intersection with the common set, use the largest available
-- exclusive XOR distance. Alpha is the intersection size with the common set.
def alpha (x z u : Int) : Int := max 0 ((x+z-u)/2)

theorem exclusive_optimum (B : Bounds) (x z : Int) (hx : 0 ≤ x) (hz : 0 ≤ z)
    (hlo : B.low ≤ x+z) (hd1 : x ≤ z+B.high) (hd2 : z ≤ x+B.high)
    (hp : (x+z)%2=B.high%2) :
    B.mem (min B.high (x+z)) ∧
    0 ≤ alpha x z B.high ∧ alpha x z B.high ≤ x ∧ alpha x z B.high ≤ z ∧
    x+z-2*alpha x z B.high = min B.high (x+z) := by
  have hB := B.valid
  unfold alpha Bounds.mem
  omega

-- The optimal overlap inside the common set is max(0,alpha+beta-z).
-- No outside overlap is needed; the answer does not depend on z.
theorem min_through (x y z u v : Int)
    (_hx : 0 ≤ x) (_hy : 0 ≤ y) (hz : 0 ≤ z)
    (_hu : 0 ≤ u) (_hv : 0 ≤ v)
    (hxu : x ≤ z+u) (hyv : y ≤ z+v)
    (px : (x+z)%2=u%2) (py : (y+z)%2=v%2) :
    max 0 (alpha x z u + alpha y z v - z) = max 0 ((x+y-u-v)/2) := by
  unfold alpha
  by_cases ha : x+z ≤ u
  · have h1 : (x+z-u)/2 ≤ 0 := by omega
    rw [Int.max_eq_left h1]
    by_cases hb : y+z ≤ v
    · have h2 : (y+z-v)/2 ≤ 0 := by omega
      rw [Int.max_eq_left h2]
      omega
    · have h2 : 0 ≤ (y+z-v)/2 := by omega
      rw [Int.max_eq_right h2]
      omega
  · have h1 : 0 ≤ (x+z-u)/2 := by omega
    rw [Int.max_eq_right h1]
    by_cases hb : y+z ≤ v
    · have h2 : (y+z-v)/2 ≤ 0 := by omega
      rw [Int.max_eq_left h2]
      omega
    · have h2 : 0 ≤ (y+z-v)/2 := by omega
      rw [Int.max_eq_right h2]
      have he : (x+z-u)/2+(y+z-v)/2-z=(x+y-u-v)/2 := by omega
      rw [he]

-- The numerical death formula and parity. `through` is the minimum overlap.
theorem death_formula (x y u v : Int) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (_hu : 0 ≤ u) (_hv : 0 ≤ v)
    (hd1 : x ≤ y+u+v) (hd2 : y ≤ x+u+v)
    (hp : (x+y)%2=(u+v)%2) :
    let t := max 0 ((x+y-u-v)/2)
    let eta := min (x+y) (u+v)
    0 ≤ t ∧ t ≤ x ∧ t ≤ y ∧
    x+y-2*t=eta ∧ 2*(x-t)+y=x+eta := by
  dsimp
  omega

-- Necessity of the lower through bound from |X xor Y| ≤ u+v.
theorem through_lower (x y u v t : Int)
    (ht : 0 ≤ t) (h : x+y-2*t ≤ u+v) :
    max 0 ((x+y-u-v)/2) ≤ t := by omega

#print axioms max_parity
#print axioms common_eliminate
#print axioms exclusive_optimum
#print axioms min_through
#print axioms death_formula
#print axioms through_lower

end TreePathProfiles31
