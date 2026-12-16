import Std

namespace NBVirtualRank34

-- The graph-combinatorial hypotheses are analytic in the companion manuscript.
theorem virtual_rank_arithmetic (u m B L z S : Rat)
    (h1 : u - 2*m + 3*L ≤ S)
    (h2 : S ≤ 2*B + L - 2 - 2*z)
    (hz : 0 ≤ z) (hL : 0 ≤ L) (hL2 : 2-B ≤ L) :
    u/2+1-B ≤ m ∧ u/2+3-2*B ≤ m := by grind

theorem remove_bridge_deficit (u d b s m : Rat)
    (h : d = b+2*s) (hb : 0 ≤ b)
    (h1 : u/2+1-(b+s) ≤ m)
    (h2 : u/2+3-2*(b+s) ≤ m) :
    u/2+1-d/2-b ≤ m ∧ u/2+3-d-b ≤ m := by grind

theorem singleton_quota (N k L D D1 : Rat)
    (hD : D = k+4*(N-1)-2*L)
    (h1 : D1 ≤ k+2*(N-1)+2*L) :
    6-2*k ≤ 6*N-D-D1 := by grind

theorem mixed_edges (q t n x k L : Rat)
    (h : 4*n-k ≤ 6*L+4*(q-t-n)+x) :
    8*n-4*(q-t)-6*L-k ≤ x := by grind

-- Convex support, in a denominator-cleared form.
theorem chord_support (a b w l : Rat)
    (ha : 0 ≤ a) (hl : l ≤ w) (hw : w ≤ 1) :
    a*w*w+b*w ≤ (a*(l+1)+b)*w-a*l := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg ha (show 0 ≤ w-l by grind)) (show 0 ≤ 1-w by grind)
  grind

theorem class_convexity (a b c s : Rat)
    (ha : 0 ≤ a) (hs : 0 ≤ s) (hs1 : s ≤ 1) :
    a*s*s+b*s+c ≤ (1-s)*c+s*(a+b+c) := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg ha hs) (show 0 ≤ 1-s by grind)
  grind

-- Kantorovich numerator bound for [1/2,3/5].
theorem resistance_square (r : Rat) (h1 : 1/2 ≤ r) (h2 : r ≤ 3/5) :
    r*r ≤ 11*r/10-3/10 := by
  have h := Rat.mul_nonneg (show 0 ≤ r-1/2 by grind) (show 0 ≤ 3/5-r by grind)
  grind

theorem kantorovich_cleared (l S U : Rat)
    (hl : 0 ≤ l) (hU : U ≤ 11*S/10-3*l/10) :
    120*l*U ≤ 121*S*S := by
  have h := Rat.mul_le_mul_of_nonneg_left hU (show 0 ≤ 120*l by grind)
  have hs : 0 ≤ (11*S-6*l)*(11*S-6*l) := by
    by_cases h : 0 ≤ 11*S-6*l
    · exact Rat.mul_nonneg h h
    · have hp : 0 ≤ -(11*S-6*l) := by grind
      have hh := Rat.mul_nonneg hp hp
      grind
  grind

def rho : Rat := 16651/73260
def lambda : Rat := 19147/73260
def eps : Rat := 1/215
def aq : Rat := -115948531217/3591876750000
def atc : Rat := 20786534147/582466500000
def an : Rat := 254365056263/1456166250000
def ad : Rat := -52953125821/1941555000000
def alow : Rat := -1028313779/48538875000
def ar : Rat := -102457/1980000
def nu : Rat := 21/2500
def mu : Rat := 8/625
def K : Rat := -2668025199929/35918767500000
def C : Rat := 30170718182669/53878151250000

def vrank (u d : Rat) : Rat := max 0 (max (u/2+1-d/2) (u/2+3-d))
def localLarge (j u d : Rat) : Rat := aq*j+atc*u+an+ad*d+ar*vrank u d+nu*(6-d)

-- The breakpoints are d=2, d=3+u/2, d=4, and d=u+2.
-- Grind proves the large-profile bound directly from the three lower bounds on rank.
theorem large_profile (j u d r : Rat)
    (hj : 8 ≤ j) (hu : 0 ≤ u) (huj : u ≤ j) (hd : 2 ≤ d)
    (hr : 0 ≤ r) (hr1 : u/2+1-d/2 ≤ r) (hr2 : u/2+3-d ≤ r) :
    aq*j+atc*u+an+ad*d+ar*r+nu*(6-d) < -j/215 := by
  unfold aq atc an ad ar nu
  by_cases hu2 : u ≤ 2
  · by_cases hd2 : d ≤ 3+u/2 <;> grind
  · by_cases hd2 : d ≤ 4
    · grind
    · by_cases hd3 : d ≤ u+2 <;> grind

def denseRank (j u d : Nat) : Nat :=
  let missing := j*(j-1)/2 - (4*j+u-d)/2
  if j < 5 then 0 else
    if missing ≤ j-5 then j-1
    else if missing ≤ 2*j-8 then j-1-2*missing/(j-4)
    else 0

def smallRank (j u d : Nat) : Rat :=
  max (denseRank j u d : Rat) (vrank (u : Rat) (d : Rat))

def localSmall (j u d : Nat) : Rat :=
  aq*(j:Rat)+atc*(u:Rat)+an+ad*(d:Rat)+alow*(if j==1 && u==0 then 1 else 0)
    +ar*smallRank j u d+nu*(6-(d:Rat)-(if j==1 then (d:Rat) else 0))
    -mu*(if j==1 && u==1 then 1 else 0)

def validSmall (j u d : Nat) : Bool :=
  decide (2 ≤ d ∧ d % 2 = u % 2 ∧
    (Int.ofNat j)*(5-Int.ofNat j)+Int.ofNat u ≤ Int.ofNat d)

def smallCert : Bool := (List.range 7).all fun j0 =>
  let j := j0+1
  (List.range (j+1)).all fun u =>
    (List.range (4*j+u+1)).all fun d =>
      !validSmall j u d || decide (localSmall j u d < -(j:Rat)/215)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small_certificate : smallCert = true := by decide +kernel

theorem affine_range (q k V : Rat) (hq : 9 ≤ q)
    (hV : V ≤ C+K*k-q/215)
    (hcase : (105 ≤ q ∧ 1 ≤ k) ∨ 8 ≤ k) : V < 0 := by
  unfold C K at hV
  rcases hcase with h | h <;> grind

theorem actual_root (q k V : Rat) (hq : 0 ≤ q) (hk : 0 ≤ k)
    (hV : V ≤ C+K*k-q/215-3/4) : V < 0 := by
  unfold C K at hV
  grind

#print axioms virtual_rank_arithmetic
#print axioms remove_bridge_deficit
#print axioms singleton_quota
#print axioms mixed_edges
#print axioms chord_support
#print axioms class_convexity
#print axioms resistance_square
#print axioms kantorovich_cleared
#print axioms large_profile
#print axioms small_certificate
#print axioms affine_range
#print axioms actual_root
end NBVirtualRank34
