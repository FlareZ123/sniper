import Std

namespace Equality20Core45

-- At least two distinct branch corners occur on one boundary circle.
-- Each circle contributes at least two occupied favourable edges, and each
-- noncoincident pair contributes an extra one (two if nonadjacent).
theorem theta_order_bound (r k n0 n1 n2 f : Nat)
    (hr : 12 <= r) (hk : r+k=20) (hn : n0+n1+n2=3)
    (hdistinct : 1 <= n1+n2) (hf : 2*n0+3*n1+4*n2 <= f)
    (hmask : f<=k) : r<=13 := by omega

theorem theta_one_coincidence (r k n1 n2 f : Nat)
    (hr : 12<=r) (hk:r+k=20) (hn:n1+n2=2)
    (hf:2+3*n1+4*n2<=f) (hm:f<=k) : r=12 ∧ n1=2 ∧ n2=0 := by omega

theorem theta_no_coincidence (r k n1 n2 f : Nat)
    (hr : 12<=r) (hk:r+k=20) (hn:n1+n2=3)
    (hf:3*n1+4*n2<=f) (hm:f<=k) : False := by omega

theorem theta_two_coincidences_nonadjacent (r k f : Nat)
    (hr:12<=r) (hk:r+k=20) (hf:8<=f) (hm:f<=k) : r=12 ∧ k=8 := by omega

-- Four strip types. Each entry counts consecutive steps on the full cycle.
theorem strip_types (a b c : Nat) (ha:1<=a) (hc:1<=c)
    (ha':a<=2) (hb':b<=2) (hc':c<=2) (h:a+b+c=4) :
    (a,b,c)=(2,0,2) ∨ (a,b,c)=(1,2,1) ∨
    (a,b,c)=(1,1,2) ∨ (a,b,c)=(2,1,1) := by
  simp only [Prod.mk.injEq]; omega

def reverseType : Fin 4 → Fin 4 := fun i => if i=2 then 3 else if i=3 then 2 else i

def norm (a b : Fin 4) : Fin 4 × Fin 4 := if a<=b then (a,b) else (b,a)

def pairs : List (Fin 4 × Fin 4) := (List.finRange 4).flatMap fun a => (List.finRange 4).map fun b => (a,b)

def key (ab : Fin 4 × Fin 4) : Nat :=
  let (a,b) := norm ab.1 ab.2
  let (c,d) := norm (reverseType ab.1) (reverseType ab.2)
  min (4*a.val+b.val) (4*c.val+d.val)

theorem strip_orbit_count : (pairs.map key).eraseDups.length=7 := by decide

-- Z has four occupied boundary edges. Every one of its ears uses two path
-- incidences except those which are global endpoints. There are only eight
-- degree slots at the four old Z vertices.
theorem z_crossing_bound (e c : Nat) (h:e<=2) (hs:8-e+c<=8) : c<=e := by omega

theorem theta_endpoint_obstruction (e c ex ey : Nat) (h: e+ex+ey<=2)
    (hc:c<=e) (hn:1<=c)
    -- If the edge xy is used, each side consumes a global ear endpoint.
    (hx : c=1 → 1<=ex ∧ 1<=ey)
    -- If both endpoints are in Z, X and Y have no endpoint, cannot use xy,
    -- and each side needs two crossings.
    (hy : e=2 → 4<=c) : False := by
  by_cases he : e=2
  · have := hy he; omega
  · have hc1 : c=1 := by omega
    obtain ⟨h1,h2⟩ := hx hc1
    omega

theorem maximal_mask_extension (r k n : Nat) (hk:k>0) (h:k<=r)
    (hn:n<r-k+1) : n<r-(k-1) := by omega

end Equality20Core45
#print axioms Equality20Core45.theta_order_bound
#print axioms Equality20Core45.theta_one_coincidence
#print axioms Equality20Core45.theta_no_coincidence
#print axioms Equality20Core45.theta_two_coincidences_nonadjacent
#print axioms Equality20Core45.strip_types
#print axioms Equality20Core45.strip_orbit_count
#print axioms Equality20Core45.z_crossing_bound
#print axioms Equality20Core45.theta_endpoint_obstruction
#print axioms Equality20Core45.maximal_mask_extension
