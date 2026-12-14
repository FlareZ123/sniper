# Forbidden three-block pattern for short-bad lifted zero sums

Agent 137, 2026-12-14. A prime-uniform structural obstruction for every prime p>=5; not a complete Gate A proof.

Let (a,b) be a basis of F_p^2, u=a+2b, and c1=a, c2=b, c3=a+b. Suppose a short-bad sequence contains three disjoint p-term blocks
B_i = {c_i-u, (p-2 copies of c_i), c_i+u}.
Then a contradiction follows.

Each block has residue sum p*c_i=0. Every residue is nonzero for p>=5, and every proper nonempty submultiset has nonzero sum: a k-subset sum is k*c_i+delta*u, delta in {-1,0,1}; comparing basis coordinates shows it cannot vanish for 1<=k<p. Short-badness therefore forces each whole block's lifted sum to vanish.

For every 1<=k<p, the k-subset-sum set of B_i is exactly {k*c_i-u, k*c_i, k*c_i+u}. These sets are pairwise disjoint across i: c_i-c_j is not parallel to u, with determinants 3, 1, -2 in basis coordinates, all nonzero for p>=5. Thus pairwise cross-block transfer is vacuous for this family.

Write x_i for the common lift of the p-2 center occurrences in B_i, and y_i^+, y_i^- for the endpoint lifts. The centers within each block have equal lifts: the mixed zero-residue p-subset T1 below uses respectively 1, 1, p-3 centers from B1,B2,B3. Each count is between 1 and p-3, while each block has p-2 centers. Swapping a selected center for an unselected center preserves residue sum; short-badness forces both lift sums to vanish, so all center lifts in each block coincide.

Three mixed zero-residue p-subsets are:
T1: plus endpoint + one center from B1; one center from B2; p-3 centers from B3.
T2: two centers from B1; plus endpoint from B2; p-3 centers from B3.
T3: two centers from B1; one center from B2; plus endpoint and p-4 centers from B3.

Their lift equations modulo p^2 are:
y1+ + x1 + x2 + (p-3)x3 = 0
2x1 + y2+ + (p-3)x3 = 0
2x1 + x2 + y3+ + (p-4)x3 = 0.
Subtracting shows y_i+ - x_i = t independent of i. The block sums give y_i- = -(p-1)x_i-t. In particular E1=2x1+x2+(p-3)x3+t=0 mod p^2.

For p>=7, take T4 to be the + endpoint and three centers from B1, the + endpoint and one center from B2, and p-6 centers from B3. Its residue sum is 4a+2b+(p-6)(a+b)+2u=0. Its lift equation is E4=4x1+2x2+(p-6)x3+2t=0. Thus 2E1-E4=p*x3=0 mod p^2.

For p=5, take T4 to be the - endpoint from B1, the - endpoint and two centers from B2, and one center from B3. Its residue sum (a-u)+(b-u)+2b+(a+b)=0. Its lift equation is E4=-4x1-2x2+x3-2t=0 mod 25. Thus 2E1+E4=5*x3=0 mod 25.

In either case p^2 divides p*x3, so p divides x3. But the first coordinate of x3 mod p is the first coordinate of c3=a+b, namely 1. Contradiction.

The final integer linear-combination identities and divisibility cancellation are kernel-checked in ../sims/ThreeBlockObstruction137.lean. This excludes a concrete three-block family while showing why pairwise transfer alone is insufficient; the remaining challenge is to classify broader block triples or exploit the remaining 3p-3 terms.
