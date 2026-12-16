import Std

namespace ClassThreeObstruction92
abbrev F := Fin 3

theorem add_zero3 : ∀ a : F, a + 0 = a := by decide
theorem zero_add3 : ∀ a : F, 0 + a = a := by decide
theorem mul_zero3 : ∀ a : F, a * 0 = 0 := by decide
theorem zero_mul3 : ∀ a : F, 0 * a = 0 := by decide
theorem neg_zero3 : -(0 : F) = 0 := by decide
theorem sub_eq_zero3 : ∀ a b : F, a - b = 0 → a = b := by decide
theorem mul_eq_zero3 : ∀ a b : F, a*b=0 → a=0 ∨ b=0 := by decide

structure Quad where
  a : F
  b : F
  c : F
  t : F
  deriving DecidableEq

structure Cubic where
  a : F
  b : F
  c : F
  d : F
  extra : F
  deriving DecidableEq

def zeroQ : Quad := ⟨0,0,0,0⟩
def zeroC : Cubic := ⟨0,0,0,0,0⟩

/-- Bases: x^2, xy, y^2, Q and x^3,x^2y,xy^2,y^3,fifth.
    The root equations xQ=-x^3 and yQ=-y^3 are encoded here. -/
def mx (u : Quad) : Cubic := ⟨u.a-u.t,u.b,u.c,0,0⟩
def my (u : Quad) : Cubic := ⟨0,u.a,u.b,u.c-u.t,0⟩

def addC (u v : Cubic) : Cubic :=
  ⟨u.a+v.a,u.b+v.b,u.c+v.c,u.d+v.d,u.extra+v.extra⟩
def scaleC (f : F) (u : Cubic) : Cubic :=
  ⟨f*u.a,f*u.b,f*u.c,f*u.d,f*u.extra⟩
def negC (u : Cubic) : Cubic := ⟨-u.a,-u.b,-u.c,-u.d,-u.extra⟩

def zmul (zx2 zxy zy2 zq : Cubic) (u : Quad) : Cubic :=
  addC (addC (scaleC u.a zx2) (scaleC u.b zxy))
       (addC (scaleC u.c zy2) (scaleC u.t zq))

/-- Q cannot already lie in the binary quadratic span when binary cubics are independent. -/
theorem Q_not_binary : ∀ a b c : F,
    ¬ (mx ⟨a,b,c,0⟩ = ⟨2,0,0,0,0⟩ ∧ my ⟨a,b,c,0⟩ = ⟨0,0,0,2,0⟩) := by
  decide

/-- Associativity y(xz)=x(yz) determines the two products after subtracting ax+by. -/
theorem normalize_products (u v : Quad) (h : my u = mx v) :
    v.a=v.t ∧ v.b=u.a ∧ v.c=u.b ∧ u.c=u.t := by
  have ha := congrArg Cubic.a h
  have hb := congrArg Cubic.b h
  have hc := congrArg Cubic.c h
  have hd := congrArg Cubic.d h
  exact ⟨sub_eq_zero3 _ _ ha.symm, hb.symm, hc.symm, sub_eq_zero3 _ _ hd⟩

theorem common_kernel_zero (w : Quad) (hx : mx w = zeroC) (hy : my w = zeroC) : w=zeroQ := by
  have ha : w.a=0 := congrArg Cubic.b hy
  have hb : w.b=0 := congrArg Cubic.b hx
  have hc : w.c=0 := congrArg Cubic.c hx
  have ht : w.a=w.t := sub_eq_zero3 _ _ (congrArg Cubic.a hx)
  cases w
  simp_all [zeroQ]

/-- This is the coordinate form of the four-dimensional cubic obstruction.
    zx2,zxy,zy2,zq are the four products of normalized z with the quadratic basis.
    w represents z^2. The hypotheses are only the associativity and power identities
    used in the proof, not a rank or support assumption on the unknown fifth coordinate. -/
theorem fifth_coordinate_zero (t s : F) (w : Quad) (zx2 zxy zy2 zq : Cubic)
    (hx2 : zx2 = mx ⟨0,0,t,t⟩)
    (_hxy : zxy = my ⟨0,0,t,t⟩)
    (hy2 : zy2 = my ⟨s,0,0,s⟩)
    (hx : mx w = scaleC t (addC zy2 zq))
    (hy : my w = scaleC s (addC zx2 zq))
    (hroot : zq = negC (zmul zx2 zxy zy2 zq w)) : zq.extra=0 := by
  have h1 := congrArg Cubic.extra hx
  have h2 := congrArg Cubic.extra hy
  simp only [mx, my, scaleC, addC, hx2, hy2, zero_add3] at h1 h2
  rcases mul_eq_zero3 t zq.extra h1.symm with ht | hq
  · rcases mul_eq_zero3 s zq.extra h2.symm with hs | hq
    · have hscale : ∀ u : Cubic, scaleC 0 u = zeroC := by
        intro u; cases u; simp [scaleC, zeroC, zero_mul3]
      have hw : w=zeroQ := common_kernel_zero w
        (by simpa only [ht,hscale] using hx)
        (by simpa only [hs,hscale] using hy)
      have hzero : zmul zx2 zxy zy2 zq zeroQ=zeroC := by
        simp [zmul, zeroQ, hscale, zeroC, addC]
      have hq := congrArg Cubic.extra hroot
      simpa only [hw,hzero,negC,zeroC,Cubic.extra,neg_zero3] using hq
    · exact hq
  · exact hq

/-- Numerical loop/edge/triangle bounds for four distinct standard quadrics.
    `binary` means two looped vertices joined by an edge.  All premises are the
    elementary graph-count constraints, before using any algebraic relation. -/
theorem graph_four (loops edges inc triangles : Nat) (binary : Prop)
    (he : loops+edges=4)
    (ht : triangles≤1) (ht0 : edges≤2 → triangles=0)
    (hi : inc≤2*edges) (hi0 : loops=0 → inc=0)
    (hi1 : loops=1 → inc≤edges)
    (hiTri : loops=1 → triangles=1 → inc≤2)
    (hDistinct : loops=2 → inc≤3)
    (hnobinary : ¬binary → inc≤edges) :
    loops+inc+triangles≤5 ∧ (5≤loops+inc+triangles → binary) := by
  constructor
  · by_cases h0 : loops=0
    · have hh:=hi0 h0; omega
    · by_cases h1 : loops=1
      · have hh:=hi1 h1
        by_cases hT : triangles=1
        · have hh2:=hiTri h1 hT; omega
        · omega
      · by_cases h2 : loops=2
        · have hh:=hDistinct h2; have hz:=ht0 (by omega); omega
        · have hz:=ht0 (by omega); omega
  · intro h
    by_cases hb : binary
    · exact hb
    · exfalso
      have hh:=hnobinary hb
      by_cases h0 : loops=0
      · have hh2:=hi0 h0; omega
      · by_cases h1 : loops=1
        · by_cases hT : triangles=1
          · have hh2:=hiTri h1 hT; omega
          · omega
        · have hz:=ht0 (by omega); omega

/-- Elementary upper bounds on cubic monomials, avoiding Macaulay's theorem.
    `inc` counts loop-edge incidences and `tri` triangles. Each triangle uses
    three pairs of distinct edges and no pair of edges belongs to two triangles. -/
theorem shadow_large (b l e inc tri : Nat) (hb : 7 ≤ b) (he : l+e=b)
    (htri : 6*tri ≤ e*(e-1))
    (hi : inc≤2*e) (hi0 : l=0 → inc=0)
    (hi1 : l=1 → inc≤e) (hi2 : l=2 → inc≤e+1) :
    4*(l+inc+tri)<b*b+4 := by
  obtain ⟨r, hr⟩ := Nat.exists_eq_add_of_le hb
  subst b
  rw [hr]
  by_cases h0 : l=0
  · have hinc := hi0 h0
    have hprod : e*(e-1)≤e*e := Nat.mul_le_mul (by omega) (by omega)
    have heq : e=7+r := by omega
    rw [heq] at hprod htri
    simp only [Nat.add_mul, Nat.mul_add] at hprod htri ⊢
    omega
  · by_cases h1 : l=1
    · have hinc := hi1 h1
      have heq : e=6+r := by omega
      have heq1 : e-1=5+r := by omega
      rw [heq1,heq] at htri
      simp only [Nat.add_mul, Nat.mul_add] at htri ⊢
      omega
    · by_cases h2 : l=2
      · have hinc := hi2 h2
        have heq : e=5+r := by omega
        have heq1 : e-1=4+r := by omega
        rw [heq1,heq] at htri
        simp only [Nat.add_mul, Nat.mul_add] at htri ⊢
        omega
      · have hprod : e*(e-1) ≤ (4+r)*(3+r) :=
          Nat.mul_le_mul (by omega) (by omega)
        simp only [Nat.add_mul, Nat.mul_add] at hprod ⊢
        omega

/-- Six quadrics support at most ten cubic monomials, by the same edge-pair argument. -/
theorem shadow_six (l e inc tri : Nat) (he : l+e=6)
    (htri : 6*tri ≤ e*(e-1)) (hi : inc≤2*e)
    (hi0 : l=0 → inc=0) (hi1 : l=1 → inc≤e)
    (hi2 : l=2 → inc≤e+1) : l+inc+tri≤10 := by
  by_cases h0 : l=0
  · have hh:=hi0 h0
    have h : e=6 := by omega
    rw [h] at htri
    omega
  · by_cases h1 : l=1
    · have hh:=hi1 h1
      have h : e=5 := by omega
      rw [h] at htri
      omega
    · by_cases h2 : l=2
      · have hh:=hi2 h2
        have h : e=4 := by omega
        rw [h] at htri
        omega
      · by_cases h3 : l=3
        · have h : e=3 := by omega
          rw [h] at htri
          omega
        · have h : e≤2 := by omega
          have hp : e*(e-1)≤2*1 := Nat.mul_le_mul h (by omega)
          omega

#print axioms Q_not_binary
#print axioms normalize_products
#print axioms common_kernel_zero
#print axioms fifth_coordinate_zero
#print axioms graph_four
#print axioms shadow_large
#print axioms shadow_six
end ClassThreeObstruction92
