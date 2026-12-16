import Std

set_option maxHeartbeats 400000
namespace RectangularLiveness31

/- The seven nonzero unoriented cut types of four terminals, ordered
   a|bcd, b|acd, c|abd, d|abc, ab|cd, ac|bd, ad|bc. -/
structure Cuts where
  a : Int
  b : Int
  c : Int
  d : Int
  p : Int
  q : Int
  r : Int

def Cuts.nonneg (s : Cuts) : Prop :=
  0 ≤ s.a ∧ 0 ≤ s.b ∧ 0 ≤ s.c ∧ 0 ≤ s.d ∧
  0 ≤ s.p ∧ 0 ≤ s.q ∧ 0 ≤ s.r

def Cuts.left (s : Cuts) : Int := s.a + s.b + s.q + s.r
def Cuts.right (s : Cuts) : Int := s.c + s.d + s.q + s.r
def Cuts.ac (s : Cuts) : Int := s.a + s.c + s.p + s.r
def Cuts.ad (s : Cuts) : Int := s.a + s.d + s.p + s.q
def Cuts.bc (s : Cuts) : Int := s.b + s.c + s.p + s.q
def Cuts.bd (s : Cuts) : Int := s.b + s.d + s.p + s.r
def Cuts.through (s : Cuts) : Int := s.q + s.r
def Cuts.death (s : Cuts) : Int := s.a + s.b

def absI (x : Int) : Int := max x (-x)

def fits (s : Cuts) (x y A B C D : Int) : Prop :=
  s.nonneg ∧ s.left = x ∧ s.right = y ∧
  s.ac = A ∧ s.ad = B ∧ s.bc = C ∧ s.bd = D

def lo (x y delta halfQ : Int) : Int := max (absI delta) (x + y - halfQ)
def hi (x y u v : Int) : Int := min (x - absI u) (y - absI v)

/-- For a cut multiset, the three signed balances and half the cross sum
    determine all seven multiplicities from the through count. -/
theorem balances (s : Cuts) :
    2 * (s.a - s.b) = s.ac + s.ad - s.bc - s.bd ∧
    2 * (s.c - s.d) = s.ac + s.bc - s.ad - s.bd ∧
    2 * (s.q - s.r) = s.ad + s.bc - s.ac - s.bd ∧
    s.ac + s.ad + s.bc + s.bd =
      2 * (s.left + s.right - s.through + 2 * s.p) := by
  simp [Cuts.left, Cuts.right, Cuts.ac, Cuts.ad, Cuts.bc, Cuts.bd, Cuts.through]
  omega

/-- Necessity of exact signed-balance bounds and parity. -/
theorem through_necessary (s : Cuts) (x y A B C D u v delta halfQ : Int)
    (hf : fits s x y A B C D)
    (hu : 2*u = A+B-C-D) (hv : 2*v = A+C-B-D)
    (hd : 2*delta = B+C-A-D) (hQ : 2*halfQ = A+B+C+D) :
    lo x y delta halfQ ≤ s.through ∧
    s.through ≤ hi x y u v ∧
    s.through % 2 = delta % 2 := by
  rcases hf with ⟨hn,hx,hy,hA,hB,hC,hD⟩
  rcases hn with ⟨ha,hb,hc,hd0,hp,hq,hr⟩
  have he := balances s
  rcases he with ⟨e1,e2,e3,e4⟩
  simp only [lo, hi, absI, Cuts.through, Cuts.left, Cuts.right, Cuts.ac,
    Cuts.ad, Cuts.bc, Cuts.bd] at *
  omega

/-- Explicit reconstruction with exact parity and nonnegativity. -/
def mkCuts (x y u v delta halfQ S : Int) : Cuts :=
  ⟨(x-S+u)/2, (x-S-u)/2, (y-S+v)/2, (y-S-v)/2,
   (halfQ-x-y+S)/2, (S+delta)/2, (S-delta)/2⟩

theorem reconstruct (x y A B C D u v delta halfQ S : Int)
    (hu : 2*u = A+B-C-D) (hv : 2*v = A+C-B-D)
    (hd : 2*delta = B+C-A-D) (hQ : 2*halfQ = A+B+C+D)
    (hlo : lo x y delta halfQ ≤ S) (hhi : S ≤ hi x y u v)
    (px : (x-u)%2 = S%2) (py : (y-v)%2 = S%2)
    (pd : delta%2 = S%2) (pq : (x+y-halfQ)%2 = S%2) :
    fits (mkCuts x y u v delta halfQ S) x y A B C D ∧
    (mkCuts x y u v delta halfQ S).through = S := by
  have hl1 : delta ≤ S := by simp only [lo, absI] at hlo; omega
  have hl2 : -delta ≤ S := by simp only [lo, absI] at hlo; omega
  have hl3 : x+y-halfQ ≤ S := by simp only [lo, absI] at hlo; omega
  have hu1 : S ≤ x-u := by simp only [hi, absI] at hhi; omega
  have hu2 : S ≤ x+u := by simp only [hi, absI] at hhi; omega
  have hv1 : S ≤ y-v := by simp only [hi, absI] at hhi; omega
  have hv2 : S ≤ y+v := by simp only [hi, absI] at hhi; omega
  let c := mkCuts x y u v delta halfQ S
  have ea : 2*c.a = x-S+u := by dsimp [c, mkCuts]; omega
  have eb : 2*c.b = x-S-u := by dsimp [c, mkCuts]; omega
  have ec : 2*c.c = y-S+v := by dsimp [c, mkCuts]; omega
  have ed : 2*c.d = y-S-v := by dsimp [c, mkCuts]; omega
  have ep : 2*c.p = halfQ-x-y+S := by dsimp [c, mkCuts]; omega
  have eq : 2*c.q = S+delta := by dsimp [c, mkCuts]; omega
  have er : 2*c.r = S-delta := by dsimp [c, mkCuts]; omega
  change fits c x y A B C D ∧ c.through = S
  simp only [fits, Cuts.nonneg, Cuts.left, Cuts.right, Cuts.ac, Cuts.ad,
    Cuts.bc, Cuts.bd, Cuts.through]
  refine ⟨⟨⟨?_,?_,?_,?_,?_,?_,?_⟩,?_,?_,?_,?_,?_,?_⟩,?_⟩ <;> omega

/-- Triangle intervals for the missing left and right interface edges. -/
def leftOK (x A B C D : Int) : Prop :=
  absI (A-C) ≤ x ∧ absI (B-D) ≤ x ∧ x ≤ A+C ∧ x ≤ B+D ∧
  x % 2 = (A+C)%2 ∧ x % 2 = (B+D)%2

def rightOK (y A B C D : Int) : Prop :=
  absI (A-B) ≤ y ∧ absI (C-D) ≤ y ∧ y ≤ A+B ∧ y ≤ C+D ∧
  y % 2 = (A+B)%2 ∧ y % 2 = (C+D)%2

theorem triangle_necessary (s : Cuts) (x y A B C D : Int)
    (hf : fits s x y A B C D) : leftOK x A B C D ∧ rightOK y A B C D := by
  rcases hf with ⟨hn,hx,hy,hA,hB,hC,hD⟩
  rcases hn with ⟨ha,hb,hc,hd,hp,hq,hr⟩
  simp only [leftOK, rightOK, absI, Cuts.left, Cuts.right, Cuts.ac, Cuts.ad,
    Cuts.bc, Cuts.bd] at *
  omega

theorem rectangle_min_bound (x y A B C D u v delta halfQ : Int)
    (hx : leftOK x A B C D) (hy : rightOK y A B C D)
    (hu : 2*u = A+B-C-D) (hv : 2*v = A+C-B-D)
    (hd : 2*delta = B+C-A-D) (hQ : 2*halfQ = A+B+C+D) :
    lo x y delta halfQ ≤ hi x y u v := by
  rcases hx with ⟨l1,l2,l3,l4,l5,l6⟩
  rcases hy with ⟨r1,r2,r3,r4,r5,r6⟩
  simp only [absI, Int.max_le] at l1 l2 r1 r2
  rcases l1 with ⟨l11,l12⟩
  rcases l2 with ⟨l21,l22⟩
  rcases r1 with ⟨r11,r12⟩
  rcases r2 with ⟨r21,r22⟩
  have t1 : lo x y delta halfQ ≤ x-u := by
    simp only [lo, absI, Int.max_le]
    exact ⟨⟨by omega,by omega⟩,by omega⟩
  have t2 : lo x y delta halfQ ≤ x+u := by
    simp only [lo, absI, Int.max_le]
    exact ⟨⟨by omega,by omega⟩,by omega⟩
  have t3 : lo x y delta halfQ ≤ y-v := by
    simp only [lo, absI, Int.max_le]
    exact ⟨⟨by omega,by omega⟩,by omega⟩
  have t4 : lo x y delta halfQ ≤ y+v := by
    simp only [lo, absI, Int.max_le]
    exact ⟨⟨by omega,by omega⟩,by omega⟩
  apply Int.le_min.mpr
  constructor
  · unfold absI
    by_cases h : u ≥ 0
    · rw [Int.max_eq_left (by omega : -u ≤ u)]; exact t1
    · rw [Int.max_eq_right (by omega : u ≤ -u)]; omega
  · unfold absI
    by_cases h : v ≥ 0
    · rw [Int.max_eq_left (by omega : -v ≤ v)]; exact t3
    · rw [Int.max_eq_right (by omega : v ≤ -v)]; omega

/-- The two interfaces are independent: any left and right triangle-admissible
    distances have a common cut representation of the four fixed cross edges.
    The witness minimizes through count. -/
theorem rectangle_exact (x y A B C D : Int)
    (hx : leftOK x A B C D) (hy : rightOK y A B C D) :
    ∃ s : Cuts, fits s x y A B C D ∧
      s.through = lo x y ((B+C-A-D)/2) ((A+B+C+D)/2) := by
  have hx0 := hx
  have hy0 := hy
  rcases hx with ⟨l1,l2,l3,l4,l5,l6⟩
  rcases hy with ⟨r1,r2,r3,r4,r5,r6⟩
  clear l1 l2 l3 l4 r1 r2 r3 r4
  let u := (A+B-C-D)/2
  let v := (A+C-B-D)/2
  let delta := (B+C-A-D)/2
  let halfQ := (A+B+C+D)/2
  have hu : 2*u = A+B-C-D := by dsimp [u]; omega
  have hv : 2*v = A+C-B-D := by dsimp [v]; omega
  have hd : 2*delta = B+C-A-D := by dsimp [delta]; omega
  have hQ : 2*halfQ = A+B+C+D := by dsimp [halfQ]; omega
  let S := lo x y delta halfQ
  have hS : S ≤ hi x y u v := rectangle_min_bound x y A B C D u v delta halfQ hx0 hy0 hu hv hd hQ
  have p1 : (absI delta)%2 = delta%2 := by
    unfold absI
    by_cases h : delta ≥ 0
    · rw [Int.max_eq_left (by omega : -delta ≤ delta)]
    · rw [Int.max_eq_right (by omega : delta ≤ -delta)]; omega
  have p2 : (x+y-halfQ)%2 = delta%2 := by omega
  have ps : S%2 = delta%2 := by
    unfold S lo
    by_cases h : absI delta ≥ x+y-halfQ
    · rw [Int.max_eq_left h]; exact p1
    · rw [Int.max_eq_right (by omega : absI delta ≤ x+y-halfQ)]; exact p2
  have px : (x-u)%2 = S%2 := by omega
  have py : (y-v)%2 = S%2 := by omega
  have pd : delta%2 = S%2 := by omega
  have pq : (x+y-halfQ)%2 = S%2 := by omega
  obtain ⟨hf,hs⟩ := reconstruct x y A B C D u v delta halfQ S hu hv hd hQ
    (Int.le_refl S) hS px py pd pq
  exact ⟨mkCuts x y u v delta halfQ S, hf, hs⟩

theorem fixed_cross_iff (x y A B C D : Int) :
    (∃ s : Cuts, fits s x y A B C D) ↔ leftOK x A B C D ∧ rightOK y A B C D := by
  constructor
  · rintro ⟨s,h⟩
    exact triangle_necessary s x y A B C D h
  · rintro ⟨hx,hy⟩
    obtain ⟨s,h,_⟩ := rectangle_exact x y A B C D hx hy
    exact ⟨s,h⟩

theorem max_death (x y A B C D : Int)
    (hx : leftOK x A B C D) (hy : rightOK y A B C D) :
    ∃ s : Cuts, fits s x y A B C D ∧
      s.death = min (x - absI ((B+C-A-D)/2)) ((A+B+C+D)/2-y) ∧
      ∀ t : Cuts, fits t x y A B C D → t.death ≤ s.death := by
  obtain ⟨s,hf,hs⟩ := rectangle_exact x y A B C D hx hy
  have ha : s.death = x - s.through := by
    have hl := hf.2.1
    simp only [Cuts.death, Cuts.left, Cuts.through] at *
    omega
  refine ⟨s,hf,?_,?_⟩
  · simp only [ha, hs, lo]; omega
  · intro t ht
    have hb := balances t
    let u := (A+B-C-D)/2
    let v := (A+C-B-D)/2
    let delta := (B+C-A-D)/2
    let halfQ := (A+B+C+D)/2
    rcases hx with ⟨_,_,_,_,l5,l6⟩
    rcases hy with ⟨_,_,_,_,r5,r6⟩
    have hu : 2*u = A+B-C-D := by dsimp [u]; omega
    have hv : 2*v = A+C-B-D := by dsimp [v]; omega
    have hd : 2*delta = B+C-A-D := by dsimp [delta]; omega
    have hQ : 2*halfQ = A+B+C+D := by dsimp [halfQ]; omega
    have h := (through_necessary t x y A B C D u v delta halfQ ht hu hv hd hQ).1
    have htd : t.death = x - t.through := by
      have hl := ht.2.1
      simp only [Cuts.death, Cuts.left, Cuts.through] at *
      omega
    change s.through = lo x y delta halfQ at hs
    omega

#print axioms balances
#print axioms through_necessary
#print axioms reconstruct
#print axioms triangle_necessary
#print axioms rectangle_min_bound
#print axioms rectangle_exact
#print axioms fixed_cross_iff
#print axioms max_death

end RectangularLiveness31
