import Std

namespace GohProgressionSum41

/-- Endpoint good neighborhoods, the lower double-avoiding pool, and its size. -/
theorem lower_pool_cap (m L d l r h b : Int)
    (hL : d + 1 <= L) (hl : l <= L - d) (hr : L + d - 2 <= r)
    (hh : h = m - 1 + l / 2) (hb : b <= h - r) :
    b + 2*d <= m := by omega

/-- In a split pool the midpoint reflection has both colors below h. -/
theorem reflected_upper (p l r k x h : Int)
    (hk : k = (l+r)/2) (hx : p+r+1 <= 2*x)
    (hh : h = (p+l-1)/2) : p+k-x <= h := by omega

/-- The two reflected pool colors are separated by a forbidden interval.
The occupied union has at least ceil(u/2)-1 holes. -/
theorem split_pool_cap (m L d l r u h n b : Int)
    (hL : d+1 <= L) (hl : l <= L-d) (hr : L+d-2 <= r)
    (hu : 2*d-1 <= u) (hh : h = m-1+l/2)
    (hn : n = min (r+1) (L+(u-1)/2))
    (hb : b <= h-n+2-(u+1)/2) : b+3*d <= m+1 := by
  omega

/-- The non-majority branch needs only the basic sumset growth and the
component endpoint bound u>=2d-1. -/
theorem nonmajority_cap (p m b c d s u : Int)
    (hp : p=2*m-1) (hsu : p=s+u) (hc : 2*d<=c)
    (hs : 2*b+c-1<=s) (hu : 2*d-1<=u) :
    b+2*d<=m ∧ 2*b+2*d-1<=s := by omega

/-- The two endpoint intervals of a connected component overlap in at most
one sum. Their distinct good sums force the complement length. This is the
integer cardinality consequence, conditional on the endpoint counts. -/
theorem complement_endpoint_cap (u d n1 n2 inter : Nat)
    (h1 : d<=n1) (h2 : d<=n2) (hi : inter<=1)
    (hu : n1+n2<=u+inter) : 2*d<=u+1 := by omega

/-- In the non-majority equality case the sumset is critical. -/
theorem nonmajority_equality (b c d s : Int)
    (hc : 2*d<=c) (hs : 2*b+c-1<=s)
    (heq : s=2*b+2*d-1) : c=2*d ∧ s=2*b+c-1 := by omega

#print axioms lower_pool_cap
#print axioms reflected_upper
#print axioms split_pool_cap
#print axioms nonmajority_cap
#print axioms complement_endpoint_cap
#print axioms nonmajority_equality
end GohProgressionSum41
