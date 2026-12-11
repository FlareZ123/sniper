import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace SupportingLines86

-- All modular arithmetic is on the integer exponents, including negative ones.
def differences (n a b c : Int) : List Int :=
  [b-a,c-a,a-b,c-b,a-c,b-c].map (fun d => d % n)

def translations (n a b c : Int) : List Int :=
  [a+b-c,a+c-b,b+c-a,-(a+b-c),-(a+c-b),-(b+c-a)].map
    (fun d => d % n)

def isolated (n a b c k : Int) : Bool :=
  (differences n a b c).count k == 1 && !(translations n a b c).contains k

theorem planar_residues :
    isolated 7 1 2 6 1 = true ∧ isolated 10 1 3 7 2 = true ∧
    isolated 24 1 5 13 4 = true ∧ differences 16 1 5 9 = [4,8,12,4,8,12] := by decide

theorem quadratic_residues :
    isolated 11 1 3 4 3 = true ∧ isolated 13 1 4 9 3 = true ∧
    isolated 15 1 2 4 2 = true ∧ isolated 15 1 4 7 6 = true ∧
    isolated 21 1 4 16 3 = true ∧ isolated 27 1 4 7 6 = true := by decide

private theorem smallNegMod (n k : Int) (hk : 0 < k) (hkn : k < n) :
    (-k) % n = n-k := by
  have h := (Int.ediv_emod_unique (a := -k) (b := n) (r := n-k) (q := -1) (by omega)).2
  exact (h (by simp; omega)).2

-- Uniform, not a bounded census: three squares 1,4,9 suffice for n >= 17.
theorem large_odd_isolation (n : Int) (hn : 17 ≤ n) : isolated n 1 4 9 3 = true := by
  have p3 : (3:Int) % n = 3 := Int.emod_eq_of_lt (by decide) (by omega)
  have p4 : (4:Int) % n = 4 := Int.emod_eq_of_lt (by decide) (by omega)
  have p5 : (5:Int) % n = 5 := Int.emod_eq_of_lt (by decide) (by omega)
  have p6 : (6:Int) % n = 6 := Int.emod_eq_of_lt (by decide) (by omega)
  have p8 : (8:Int) % n = 8 := Int.emod_eq_of_lt (by decide) (by omega)
  have p12 : (12:Int) % n = 12 := Int.emod_eq_of_lt (by decide) (by omega)
  have m3 := smallNegMod n 3 (by decide) (by omega)
  have m4 := smallNegMod n 4 (by decide) (by omega)
  have m5 := smallNegMod n 5 (by decide) (by omega)
  have m6 := smallNegMod n 6 (by decide) (by omega)
  have m8 := smallNegMod n 8 (by decide) (by omega)
  have m12 := smallNegMod n 12 (by decide) (by omega)
  have h3 : n-3 ≠ 3 := by omega
  have h4 : n-4 ≠ 3 := by omega
  have h5 : n-5 ≠ 3 := by omega
  have h6 : n-6 ≠ 3 := by omega
  have h8 : n-8 ≠ 3 := by omega
  have h12 : n-12 ≠ 3 := by omega
  simp [isolated, differences, translations, p3,p4,p5,p6,p8,p12,m3,m4,m5,m6,m8,m12,
    h3,h5,h8, Ne.symm h4, Ne.symm h6, Ne.symm h12]

-- With three positive circular gaps, absence of an antipodal pair and
-- of an isolated directed difference forces all gaps equal.  The integer
-- statement is uniform in the modulus; no finite-size bound is assumed.
theorem unequal_gaps_isolate (n x y z : Int) (hx : 0 < x) (hy : 0 < y)
    (hz : 0 < z) (hs : x+y+z=n) (hx2 : 2*x ≠ n) (hy2 : 2*y ≠ n)
    (hz2 : 2*z ≠ n) (hne : ¬ (x=y ∧ y=z)) :
    ∃ k : Int, [x,n-x,y,n-y,z,n-z].count k = 1 := by
  by_cases hxy : x=y
  · have hxz : x ≠ z := by intro h; exact hne ⟨hxy, hxy.symm.trans h⟩
    have hyz : y ≠ z := by omega
    have h1 : n-x ≠ z := by omega
    have h2 : n-y ≠ z := by omega
    have h3 : n-z ≠ z := by omega
    exact ⟨z, by simp [hxz,hyz,h1,h2,h3]⟩
  · by_cases hxz : x=z
    · have hzy : z ≠ y := by omega
      have h1 : n-x ≠ y := by omega
      have h2 : n-y ≠ y := by omega
      have h3 : n-z ≠ y := by omega
      exact ⟨y, by simp [hxy,hzy,h1,h2,h3]⟩
    · have hyx : y ≠ x := Ne.symm hxy
      have hzx : z ≠ x := Ne.symm hxz
      have h1 : n-x ≠ x := by omega
      have h2 : n-y ≠ x := by omega
      have h3 : n-z ≠ x := by omega
      exact ⟨x, by simp [hyx,hzx,h1,h2,h3]⟩

-- Sorted representatives a<b<c give gaps x=b-a, y=c-b, z=n+a-c.
theorem ordered_gaps (n a b c : Int) (ha : 0 ≤ a) (hab : a<b)
    (hbc : b<c) (hcn : c<n) :
    differences n a b c = [b-a,c-a,n-(b-a),c-b,n-(c-a),n-(c-b)] := by
  have p1 : (b-a)%n=b-a := Int.emod_eq_of_lt (by omega) (by omega)
  have p2 : (c-a)%n=c-a := Int.emod_eq_of_lt (by omega) (by omega)
  have p3 : (c-b)%n=c-b := Int.emod_eq_of_lt (by omega) (by omega)
  have m1 : (a-b)%n=n-(b-a) := by
    rw [show a-b = -(b-a) by omega]; exact smallNegMod n (b-a) (by omega) (by omega)
  have m2 : (a-c)%n=n-(c-a) := by
    rw [show a-c = -(c-a) by omega]; exact smallNegMod n (c-a) (by omega) (by omega)
  have m3 : (b-c)%n=n-(c-b) := by
    rw [show b-c = -(c-b) by omega]; exact smallNegMod n (c-b) (by omega) (by omega)
  simp [differences,p1,p2,p3,m1,m2,m3]

-- Polynomial normal form in Z[X]/Phi_n(X) for n=p*m a prime power.
-- The primitive-root relation is sum_{k=0}^{p-1} X^(km)=0.
-- We first reduce exponents modulo n, then eliminate the last m coefficients.
abbrev Poly := List Int

def canon (n m : Nat) (a : Poly) : Poly :=
  (List.range n).map fun i =>
    if i < n-m then a.getD i 0 - a.getD (n-m+i%m) 0 else 0

def scalar (n m : Nat) (v : Int) : Poly :=
  canon n m ((List.range n).map fun i => if i=0 then v else 0)

def addP (n m : Nat) (a b : Poly) : Poly :=
  canon n m ((List.range n).map fun i => a.getD i 0+b.getD i 0)

def scaleP (n m : Nat) (v : Int) (a : Poly) : Poly :=
  canon n m (a.map (v*·))

def mulP (n m : Nat) (a b : Poly) : Poly :=
  canon n m ((List.range n).map fun k =>
    (List.range n).foldl (fun s i => s + a.getD i 0 * b.getD ((n+k-i)%n) 0) 0)

def rootP (n m : Nat) (j : Nat) : Poly :=
  canon n m ((List.range n).map fun i => if i=j%n then 1 else 0)

def barP (n m : Nat) (a : Poly) : Poly :=
  canon n m ((List.range n).map fun i => a.getD ((n-i)%n) 0)

def twiceReal (n m : Nat) (a : Poly) : Poly := addP n m a (barP n m a)

def g7 : Poly := [0,1,1,0,1,0,0]

def b7 : Poly := [-628438524,-1040207571,-485578686,-145990323,-912259710,-737931618,0]
def u7 : Poly := [-2587116945034692,-19084985716470632,-6665659347444930,2632881193190640,-12527502672686260,-18131284629356752,0]
def d7 : Int := 4153837194491439

def contacts7 : List (Int × Int) :=
 [(-297813614,210654248),(694120448,1138177922),(-642738845,-216533380),
  (952405882,-593689906),(-426574190,-387113692),(242360986,233892050),
  (363050548,-88031062)]

def z7 (j : Nat) : Poly :=
  let (a,b) := contacts7.getD j (0,0)
  addP 7 1 (scalar 7 1 a) (scaleP 7 1 b g7)

-- g7 generates the imaginary quadratic subfield of Q(zeta_7).
theorem quadratic7 : twiceReal 7 1 g7 = scalar 7 1 (-1) ∧
    mulP 7 1 g7 (barP 7 1 g7) = scalar 7 1 2 := by decide

-- b=b7/d7, u=u7/d7, contact z_j=z7(j)/21.
-- This is exactly the original equation after multiplying by 21*d7.
def equation7 (j : Nat) : Prop :=
    addP 7 1 (twiceReal 7 1 (mulP 7 1 (mulP 7 1 b7 (rootP 7 1 (7-j))) (z7 j)))
      (scaleP 7 1 (-21) (twiceReal 7 1 (mulP 7 1 u7 (rootP 7 1 (7-j)))))
    = scalar 7 1 (42*d7)

theorem heptagon_literal : b7 ≠ scalar 7 1 0 ∧ d7 > 0 ∧
    ∀ j : Fin 7, equation7 j.val := by unfold equation7; decide

-- eta primitive ninth root, omega=eta^3, b=1+eta-eta^2.
-- The first three contacts have denominator 3, then rotate by omega.
def b9 : Poly := [1,1,-1,0,0,0,0,0,0]
def base9 : List Poly :=
  [[0,0,0,-6,0,0,0,0,0],[3,0,0,0,0,0,0,0,0],[-2,0,0,2,0,0,0,0,0]]
def z9 (j : Nat) : Poly := mulP 9 3 (base9.getD (j%3) []) (rootP 9 3 (3*(j/3)))
def equation9 (j : Nat) : Prop :=
    twiceReal 9 3 (mulP 9 3 (mulP 9 3 b9 (rootP 9 3 (9-j))) (z9 j)) = scalar 9 3 6

theorem nonagon_literal : b9 ≠ scalar 9 3 0 ∧ ∀ j : Fin 9, equation9 j.val := by unfold equation9; decide

-- Twice the six coefficients b*zeta_12^(-j), represented as
-- (real constant, real sqrt(3), imaginary constant, imaginary sqrt(3)).
abbrev Q3 := Int × Int × Int × Int

def mulQ3 (a b : Q3) : Q3 :=
  let (x,y,z,w) := a
  let (u,v,r,s) := b
  (x*u+3*y*v-z*r-3*w*s,
   x*v+y*u-z*s-w*r,
   x*r+3*y*s+z*u+3*w*v,
   x*s+y*r+z*v+w*u)

def scaleQ3 (k : Int) (a : Q3) : Q3 :=
  let (x,y,z,w) := a; (k*x,k*y,k*z,k*w)

def coeff12 : List Q3 :=
  [(-2,-2,-2,0),(-4,-1,1,0),(-1,-2,2,1),(-2,0,2,2),
   (1,0,4,1),(2,1,1,2)]
def contacts12 : List Q3 :=
  [(0,0,3,0),(0,0,-6,0),(2,0,-4,0),(-3,0,0,0),(6,0,0,0),(4,0,2,0)]

theorem dodecagon_rotation :
    ∀ j : Fin 5, mulQ3 (coeff12.getD j.val (0,0,0,0)) (0,1,-1,0) =
      scaleQ3 2 (coeff12.getD (j.val+1) (0,0,0,0)) := by decide

theorem dodecagon_contacts :
    ∀ j : Fin 6, let p := mulQ3 (coeff12.getD j.val (0,0,0,0)) (contacts12.getD j.val (0,0,0,0))
      p.1=6 ∧ p.2.1=0 := by decide

-- Exact residue checks behind the rational three-square obstruction for 7.
theorem no_seven_mod8 : ∀ a b c : Fin 8,
    (a.val*a.val+b.val*b.val+c.val*c.val)%8 ≠ 7 := by decide

theorem divisible_four_squares : ∀ a b c : Fin 4,
    (a.val*a.val+b.val*b.val+c.val*c.val)%4=0 →
    a.val%2=0 ∧ b.val%2=0 ∧ c.val%2=0 := by decide

-- Pluecker identity for four-dimensional rational planes, and conversion to
-- a sum of three rational squares.  Only polynomial identities are claimed.
theorem pluecker (a b c d e f g h : Int) :
    (a*f-b*e)*(c*h-d*g) - (a*g-c*e)*(b*h-d*f) +
    (a*h-d*e)*(b*g-c*f) = 0 := by grind

theorem three_squares (p q r s t u : Int) (H : p*u-q*t+r*s=0) :
    (p+u)^2+(q-t)^2+(r+s)^2 = p^2+q^2+r^2+s^2+t^2+u^2 := by grind

#print axioms planar_residues
#print axioms quadratic_residues
#print axioms large_odd_isolation
#print axioms unequal_gaps_isolate
#print axioms ordered_gaps
#print axioms quadratic7
#print axioms heptagon_literal
#print axioms nonagon_literal
#print axioms dodecagon_rotation
#print axioms dodecagon_contacts
#print axioms no_seven_mod8
#print axioms divisible_four_squares
#print axioms pluecker
#print axioms three_squares

end SupportingLines86
