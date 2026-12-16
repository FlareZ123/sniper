import Lean

/-! Symbolic coefficient identities for the uniform m=r+2 (r>=2)
  amplification. The ten-entry retraction table is encoded as paired
  indicators of actual monomial occurrence. All parameters r,i,j,b are
  universal; no bounded search in m or b is used. -/
namespace Agent30.CactusAllMAmplifier

set_option maxHeartbeats 0
set_option maxRecDepth 30000

def xy (r i j u v : Nat) : Int := if i < u ∧ u <= i+r+1 ∧ v=j then 1 else 0
def xz (r i j u v : Nat) : Int := if j < v ∧ v <= j+r+1 ∧ u=i then 1 else 0
def yz (r i j u v : Nat) : Int := if i <= u ∧ j <= v ∧ u+v=r+1+i+j then 1 else 0

-- The x-y and x-z edges are root-capped: x<=r; y,z<=r+1.
-- The named indicators are exactly the unique possible polynomial terms.
theorem xy_occurs (r i j u v : Nat) :
    (i < u ∧ u <= i+r+1 ∧ v=j) ↔
    ∃ k : Nat, k<=r ∧ u=i+(r+1-k) ∧ v=j := by
  constructor
  · intro h; refine ⟨r+1+i-u, ?_, ?_, h.2.2⟩ <;> omega
  · rintro ⟨k,hk,hu,hv⟩; omega

theorem xy_unique (r i u k l : Nat) (hk:k<=r) (hl:l<=r)
    (h1:u=i+(r+1-k)) (h2:u=i+(r+1-l)) : k=l := by omega

theorem xz_occurs (r i j u v : Nat) :
    (j < v ∧ v <= j+r+1 ∧ u=i) ↔
    ∃ k : Nat, k<=r ∧ v=j+(r+1-k) ∧ u=i := by
  constructor
  · intro h; refine ⟨r+1+j-v, ?_, ?_, h.2.2⟩ <;> omega
  · rintro ⟨k,hk,hv,hu⟩; omega

theorem yz_occurs (r i j u v : Nat) :
    (i <= u ∧ j <= v ∧ u+v=r+1+i+j) ↔
    ∃ k : Nat, k<=r+1 ∧ u=i+k ∧ v=j+(r+1-k) := by
  constructor
  · intro h; refine ⟨u-i, ?_, ?_, ?_⟩ <;> omega
  · rintro ⟨k,hk,hu,hv⟩; omega

-- Rootless table for the vV, wV, vU generator pairs, respectively.
-- The vV and vU values are r times the signed indicator sums.
def vv (r : Nat) (hit : Nat -> Nat -> Int) : Int :=
  hit (r-1) 1 - hit r 0 - hit r 1 + hit (r+1) 0 - hit (r-1) (r+1) + hit r r

def wv (r : Nat) (hit : Nat -> Nat -> Int) : Int := -hit (r-1) 0 + hit r 0

def vu (r : Nat) (hit : Nat -> Nat -> Int) : Int := hit (r-1) r - hit r (r-1)

-- Edge evaluations need only be checked below the last target degree 2r.
-- For vV this means i+j<=r-1; for wV or vU, i+j<=r-2.
theorem vv_xy (r i j : Nat) (hr:2<=r) (h:i+j<=r-1) : vv r (xy r i j) = 0 := by
  have h1 : xy r i j (r-1) 1 = xy r i j r 1 := by
    unfold xy; split <;> split <;> omega
  have h2 : xy r i j r 0 = xy r i j (r+1) 0 := by
    unfold xy; split <;> split <;> omega
  have h3 : xy r i j (r-1) (r+1) = 0 := by
    unfold xy; split <;> omega
  have h4 : xy r i j r r = 0 := by unfold xy; split <;> omega
  unfold vv; omega

theorem wv_xy (r i j : Nat) (hr:2<=r) (h:i+j+1<=r-1) : wv r (xy r i j) = 0 := by
  have h1 : xy r i j (r-1) 0 = xy r i j r 0 := by
    unfold xy; split <;> split <;> omega
  unfold wv; omega

theorem vu_xy (r i j : Nat) (hr:2<=r) (h:i+j+1<=r-1) : vu r (xy r i j) = 0 := by
  have h1 : xy r i j (r-1) r = 0 := by unfold xy; split <;> omega
  have h2 : xy r i j r (r-1) = 0 := by unfold xy; split <;> omega
  unfold vu; omega

theorem vv_xz (r i j : Nat) (hr:2<=r) (h:i+j<=r-1) : vv r (xz r i j) = 0 := by
  have h1 : xz r i j (r-1) 1 = xz r i j (r-1) (r+1) := by
    unfold xz; split <;> split <;> omega
  have h2 : xz r i j r 0 = 0 := by unfold xz; split <;> omega
  have h3 : xz r i j r 1 = 0 := by unfold xz; split <;> omega
  have h4 : xz r i j (r+1) 0 = 0 := by unfold xz; split <;> omega
  have h5 : xz r i j r r = 0 := by unfold xz; split <;> omega
  unfold vv; omega

theorem wv_xz (r i j : Nat) : wv r (xz r i j) = 0 := by
  have h1 : xz r i j (r-1) 0 = 0 := by unfold xz; split <;> omega
  have h2 : xz r i j r 0 = 0 := by unfold xz; split <;> omega
  unfold wv; omega

theorem vu_xz (r i j : Nat) (hr:2<=r) (h:i+j+1<=r-1) : vu r (xz r i j) = 0 := by
  have h1 : xz r i j (r-1) r = 0 := by unfold xz; split <;> omega
  have h2 : xz r i j r (r-1) = 0 := by unfold xz; split <;> omega
  unfold vu; omega

theorem vv_yz (r i j : Nat) (hr:2<=r) (h:i+j<=r-1) : vv r (yz r i j) = 0 := by
  have h1 : yz r i j (r-1) 1 = 0 := by unfold yz; split <;> omega
  have h2 : yz r i j r 0 = 0 := by unfold yz; split <;> omega
  have h3 : yz r i j r 1 = yz r i j (r+1) 0 := by
    unfold yz; split <;> split <;> omega
  have h4 : yz r i j (r-1) (r+1) = yz r i j r r := by
    unfold yz; split <;> split <;> omega
  unfold vv; omega

theorem wv_yz (r i j : Nat) (hr:2<=r) : wv r (yz r i j) = 0 := by
  have h1 : yz r i j (r-1) 0 = 0 := by unfold yz; split <;> omega
  have h2 : yz r i j r 0 = 0 := by unfold yz; split <;> omega
  unfold wv; omega

theorem vu_yz (r i j : Nat) (hr:2<=r) (h:i+j+1<=r-1) : vu r (yz r i j) = 0 := by
  have h1 : yz r i j (r-1) r = yz r i j r (r-1) := by
    unfold yz; split <;> split <;> omega
  unfold vu; omega

-- Child relation evaluations, on literal rootless monomials. The root
-- x-power is determined by the common target degree, and multiplication
-- by x is automatic; these identities are stronger than modulo rb.
def point (i j u v : Nat) : Int := if i=u ∧ j=v then 1 else 0

def cvv (r i j : Nat) : Int := vv r (point i j)
def cwv (r i j : Nat) : Int := wv r (point i j)
def cvu (r i j : Nat) : Int := vu r (point i j)

theorem Xv_relation (r i j : Nat) (hr:2<=r) :
    cvv r (i+r+1) j = cwv r (i+r) j := by
  have h1 : point (i+r+1) j (r-1) 1 = 0 := by unfold point; split <;> omega
  have h2 : point (i+r+1) j r 0 = 0 := by unfold point; split <;> omega
  have h3 : point (i+r+1) j r 1 = 0 := by unfold point; split <;> omega
  have h4 : point (i+r+1) j (r-1) (r+1) = 0 := by unfold point; split <;> omega
  have h5 : point (i+r+1) j r r = 0 := by unfold point; split <;> omega
  have h6 : point (i+r) j (r-1) 0 = 0 := by unfold point; split <;> omega
  have h7 : point (i+r+1) j (r+1) 0 = point (i+r) j r 0 := by
    unfold point; split <;> split <;> omega
  unfold cvv cwv vv wv; omega

theorem Xu_relation (r i j : Nat) (hr:2<=r) : cvu r (i+r+1) j = 0 := by
  have h1 : point (i+r+1) j (r-1) r = 0 := by unfold point; split <;> omega
  have h2 : point (i+r+1) j r (r-1) = 0 := by unfold point; split <;> omega
  unfold cvu vu; omega

theorem Xw_cap (r i j : Nat) (hr:2<=r) : cwv r (i+r+1) j = 0 := by
  have h1 : point (i+r+1) j (r-1) 0 = 0 := by unfold point; split <;> omega
  have h2 : point (i+r+1) j r 0 = 0 := by unfold point; split <;> omega
  unfold cwv wv; omega

theorem Lv_relation (r i j : Nat) (hr:2<=r) :
    cvu r i (j+1) + cvv r i (j+2) = 0 := by
  have h1 : point i (j+2) (r-1) 1 = 0 := by unfold point; split <;> omega
  have h2 : point i (j+2) r 0 = 0 := by unfold point; split <;> omega
  have h3 : point i (j+2) r 1 = 0 := by unfold point; split <;> omega
  have h4 : point i (j+2) (r+1) 0 = 0 := by unfold point; split <;> omega
  have h5 : point i (j+1) (r-1) r = point i (j+2) (r-1) (r+1) := by
    unfold point; split <;> split <;> omega
  have h6 : point i (j+1) r (r-1) = point i (j+2) r r := by
    unfold point; split <;> split <;> omega
  unfold cvu cvv vv vu; omega

theorem Lw_relation (r i j : Nat) : cwv r i (j+2) = 0 := by
  have h1 : point i (j+2) (r-1) 0 = 0 := by unfold point; split <;> omega
  have h2 : point i (j+2) r 0 = 0 := by unfold point; split <;> omega
  unfold cwv wv; omega

theorem U_top_only (r i j : Nat) (hr:2<=r) (h:cvu r i j ≠ 0) : i+j+1=2*r := by
  unfold cvu vu point at h
  split at h <;> split at h <;> omega

theorem U_scalar (r : Nat) (b : Int) (i j : Nat) :
    b * ((r:Int) * cvu r i j) = ((r:Int)*b) * cvu r i j := by ac_rfl

theorem section_image (r : Nat) (hr:2<=r) : cwv r (r-1) 0 = -1 := by
  unfold cwv wv point; split <;> split <;> omega

-- Seed seam: at degree 2r, every edge-column of the form indicated is
-- a full coordinate-line sum. This proves unique occurrence, uniformly.
theorem seed_xy_line (r x y z : Nat) (hr:2<=r) (hx:x<=r+1)
    (hy:y<=r) (hz:z<r) (hd:x+y+z=2*r) :
    ∃ k : Nat, k<=r+1 ∧ x=(r-1-z)+k ∧ y=r+1-k := by
  refine ⟨x-(r-1-z), ?_, ?_, ?_⟩ <;> omega

theorem seed_xz_line (r x y z : Nat) (hr:2<=r) (hx:x<=r+1)
    (hy:y<r) (hz:z<=r) (hd:x+y+z=2*r) :
    ∃ k : Nat, k<=r+1 ∧ x=(r-1-y)+k ∧ z=r+1-k := by
  refine ⟨x-(r-1-y), ?_, ?_, ?_⟩ <;> omega

theorem seed_yz_line (r x y z : Nat) (hr:2<=r) (hx:x<r)
    (hy:y<=r) (hz:z<=r) (hd:x+y+z=2*r) :
    ∃ k : Nat, k<=r+1 ∧ y=(r-1-x)+k ∧ z=r+1-k := by
  refine ⟨y-(r-1-x), ?_, ?_, ?_⟩ <;> omega

theorem seed_line_unique (a k l u : Nat) (h1:u=a+k) (h2:u=a+l) : k=l := by omega

-- The coefficient of x^(r+1) G_(r-1) + r x^r G_r is precisely the
-- weighted sum of the above lines; weights (r-y),(r-z),-x.
theorem seed_seam_coeff (r x y z : Nat) (hr:2<=r) (hx:x<=r+1)
    (hy:y<=r) (hz:z<=r) (hd:x+y+z=2*r) :
    (if x=r+1 then (r:Int)+1 else if x=r then (r:Int) else 0) =
      (if y<r then (r:Int)-(y:Int) else 0) +
      (if z<r then (r:Int)-(z:Int) else 0) -
      (if x<r then (x:Int) else 0) := by
  split <;> split <;> split <;> split <;> omega

-- The section relation after the bV top-cap z^2=0: the surviving
-- seven polynomial columns expand into these eight arbitrary row
-- coefficients. This identity is independent of r and b.
theorem section_core (r : Int) (a b c d e f g h : Int) :
    r*c = r*((a+b+c)-(a+d)) + (e+f+g) - g - (h+f) + (h-r*b) - (e-r*d) := by
  simp only [Int.mul_sub,Int.mul_add]
  omega

-- To lift the capped section identity, b z^2 V = b(z U+z^2 V)-z bU.
theorem cap_lift (b u v : Int) : b*v = b*(u+v)-b*u := by
  simp only [Int.mul_add]; omega

-- Recurrences in arbitrary r=m-2, for the explicit ordinary graphs.
def shift (r k : Nat) := 4*r+k*(6*r-2)
def torsionDegree (r k : Nat) := shift r k+r
def order (r k : Nat) := r^(k+1)

theorem step (r k : Nat) (hr:2<=r) :
    shift r (k+1)=shift r k+(6*r-2) ∧ order r (k+1)=r*order r k := by
  simp only [shift,order,Nat.add_mul,Nat.one_mul,Nat.pow_succ]
  constructor <;> ac_rfl

#print axioms xy_occurs
#print axioms xy_unique
#print axioms xz_occurs
#print axioms yz_occurs
#print axioms vv_xy
#print axioms wv_xy
#print axioms vu_xy
#print axioms vv_xz
#print axioms wv_xz
#print axioms vu_xz
#print axioms vv_yz
#print axioms wv_yz
#print axioms vu_yz
#print axioms Xv_relation
#print axioms Xu_relation
#print axioms Xw_cap
#print axioms Lv_relation
#print axioms Lw_relation
#print axioms U_top_only
#print axioms U_scalar
#print axioms section_image
#print axioms seed_xy_line
#print axioms seed_xz_line
#print axioms seed_yz_line
#print axioms seed_line_unique
#print axioms seed_seam_coeff
#print axioms section_core
#print axioms cap_lift
#print axioms step
end Agent30.CactusAllMAmplifier
