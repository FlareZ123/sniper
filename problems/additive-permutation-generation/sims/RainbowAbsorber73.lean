import Std

namespace RainbowAbsorber73

/-- For a cut of the subdivided core, each terminal on the small side
is either incident to a distinct core component or isolated. -/
theorem terminal_cut_slack (k j components isolated cut : Nat)
    (hk : k ≤ components + isolated) (hcut : 3*components + 2*isolated ≤ cut)
    (hj : 1 ≤ j ∧ j ≤ k) : j + 1 ≤ cut := by omega

/-- For a cographic projection, only subdivided rungs may contribute
an extra internal arc. At most nine such rungs exist. -/
theorem projection_global (f c rho b j : Nat)
    (hr : rho+c = f+1) (hc : 3*c ≤ 2*f) (hb : b ≤ 9)
    (hj : j = f+b) : j ≤ 3*rho+6 := by omega

/-- A connected complement has rank equal to the selected core size. -/
theorem projection_connected (f rho b j : Nat)
    (hr : rho=f) (hb : b ≤ f) (hj : j=f+b) : j ≤ 2*rho := by omega

/-- Without a double rung, the overlap count has the ordinary
3-edge-connected cographic bound, with an extra unit of rank. -/
theorem projection_no_double (f c rho j : Nat)
    (hr : rho+c=f+1) (hc : 3*c ≤ 2*f) (hj : j=f) : j+3 ≤ 3*rho := by omega

/-- Deficits from double rungs joining two small components are charged
injectively to surplus ordinary boundary edges of their clusters. -/
theorem charged_boundary (smallEdges crossing doubleInside otherCost boundary : Nat)
    (hcharge : doubleInside ≤ crossing)
    (hboundary : boundary = 2*smallEdges + crossing)
    : boundary ≤ 2*smallEdges+2*crossing+otherCost-doubleInside := by omega

/-- From the compensated boundary inequality and 3-connectivity,
small-rank projections obey the exact j<=3rho estimate. -/
theorem projection_small (f c rho b j boundary : Nat)
    (hr : rho+c=f+1) (hj : j=f+b)
    (hcut : 3*(c-1) ≤ boundary) (hcharge : b+boundary ≤ 2*f)
    (hc : 1 ≤ c) : j ≤ 3*rho := by omega

/-- If all components are small but their union is large, the first
prefix of component sizes exceeding B lies in (B,2B]. -/
theorem small_component_prefix (B x y total : Nat)
    (hx : x ≤ B) (hy : y ≤ B) (hxy : B < x+y)
    (htotal : 3*B < total) : B < x+y ∧ B < total-(x+y) := by omega

/-- For epsilon=1/M, M>=4, scale the exponent rho-(1/3-epsilon)j
by 3M. In the small-rank case the result is at least 3. -/
theorem small_exponent (M rho j : Nat)
    (hM : 4 ≤ M) (hr : 1 ≤ rho) (hj : j ≤ 3*rho) :
    3 ≤ 3*M*rho-(M-3)*j := by
  have h1 : (M-3)*j ≤ (M-3)*(3*rho) := Nat.mul_le_mul_left _ hj
  have hm : 3*M*rho = (M-3)*(3*rho)+9*rho := by
    have he : 3*M=3*(M-3)+9 := by omega
    rw [he, Nat.add_mul]
    rw [Nat.mul_comm 3 (M-3), Nat.mul_assoc]
  omega

/-- Scaling by 3M in the large-rank case; rank>=M is sufficient. -/
theorem large_exponent (M rho j : Nat)
    (hM : 4 ≤ M) (hr : M ≤ rho) (hj : j ≤ 3*rho+6) :
    3 ≤ 3*M*rho-(M-3)*j := by
  have h1 : (M-3)*j ≤ (M-3)*(3*rho+6) := Nat.mul_le_mul_left _ hj
  rw [Nat.mul_add, Nat.mul_comm (M-3) 6] at h1
  have hm : 3*M*rho = (M-3)*(3*rho)+9*rho := by
    have he : 3*M=3*(M-3)+9 := by omega
    rw [he, Nat.add_mul]
    rw [Nat.mul_comm 3 (M-3), Nat.mul_assoc]
  omega

/-- An overlap specifying both signed values of a terminal's two internal
arcs determines its prescribed label. This is the cross-family saving. -/
theorem double_rung_identifies (x y d d' : Int)
    (h : x+y+d=0) (h' : x+y+d'=0) : d=d' := by omega

/-- If a terminal slot has no repeated signed value across requests,
a fully specified subdivided rung belongs to at most one request. -/
theorem double_rung_unique_request {ι : Type} (label : ι → Int)
    (hinj : ∀ i j, label i = label j → i=j) (i j : ι) (x y : Int)
    (hi : x+y+label i=0) (hj : x+y+label j=0) : i=j := by
  exact hinj i j (double_rung_identifies x y (label i) (label j) hi hj)

/-- Each gadget has equal numbers of pair supports in all three colors;
ordinary rungs use L/3-3 per color, each ring L/3, and special halves six. -/
theorem color_balance (u : Nat) (hu : 3 ≤ u) :
    2*u+(u-3)+6=3*u+3 ∧ 3+2*(3*u+3)=2*(3*u)+9 := by omega

/-- Chain/padding: every k-row construction uses exactly (L+4)k+1
pairs per part, and an adequate opposite-edge stock leaves enough padding. -/
theorem padding_budget (L k K m used stock killed : Nat)
    (hk : k ≤ K) (hm : m=(L+5)*K+1)
    (hused : used=(L+4)*k+1) (hstock : stock ≥ 4*m)
    (hkill : killed ≤ 3*used) : used ≤ m ∧ m-used ≤ stock-killed := by
  have hl := Nat.mul_le_mul_left (L+4) hk
  have hL : (L+5)*K=(L+4)*K+K := by
    rw [show L+5=(L+4)+1 by omega,Nat.add_mul,Nat.one_mul]
  omega

/-- A maximal packing of at most E(t-1) supports has a hitting set
of size at most E^2(t-1), the precise (conservative) Haxell budget. -/
theorem haxell_budget (E t packed cover : Nat)
    (hp : packed ≤ E*(t-1)) (hc : cover ≤ E*packed) : cover ≤ E*E*(t-1) := by
  have h := Nat.mul_le_mul_left E hp
  rw [← Nat.mul_assoc] at h
  omega

#print axioms terminal_cut_slack
#print axioms projection_global
#print axioms projection_connected
#print axioms projection_no_double
#print axioms charged_boundary
#print axioms projection_small
#print axioms small_component_prefix
#print axioms small_exponent
#print axioms large_exponent
#print axioms double_rung_identifies
#print axioms double_rung_unique_request
#print axioms color_balance
#print axioms padding_budget
#print axioms haxell_budget

end RainbowAbsorber73
