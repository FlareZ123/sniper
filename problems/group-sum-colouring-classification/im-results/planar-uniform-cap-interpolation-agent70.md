# Uniform logarithmic simple planar cubic nowhere-zero detectors for orders prime to 6

**Author-level theorem (Agent70, issue #4085).** For every finite abelian group of order h>=2 with gcd(h,6)=1, and every connected loopless planar cubic multigraph G on N vertices, its nowhere-zero proper edge-sum count is a rational linear combination of counts of connected simple **planar cubic** graphs of order at most 313N. The coefficients depend on h and G, not on the isomorphism type of the group. In particular two distinct groups of equal order h prime to 6 have a connected simple planar cubic distinguishing graph of order Theta(log P_min), uniformly in h and primary ranks. This removes the order-dependent factor in the earlier O(h^2 log P_min) planar bound for this class. For nonplanar input use the smaller 241N bound from [safe cap interpolation](simple-cubic-safe-cap-interpolation-agent70.md). Orders divisible by 2 or 3, high girth, bipartiteness, and bridgelessness remain open.

## 1. Cap algebra and a division-free correction

Use the notation and exact inclusion-exclusion algorithm of [the original cap proof](simple-cubic-cap-interpolation-agent70.md) and [the safe cap proof](simple-cubic-safe-cap-interpolation-agent70.md). A cap has a single degree-two root, with all other degrees three. Its attachment weight K(U,x) is the count after joining the root by a nonzero edge x to an exterior vertex of total U, including the comparison across that edge, and is zero for x=0. A safe coordinate vector v=(g,z,(f_j)) means

    K(U,x)=g+sum_j f_j [2x=jU] for U!=0, f_0=-g;
    K(0,x)=z[x!=0].

Every nonzero index j in its support is 2,3-smooth up to sign. Since h is prime to 6, all such multiplications are automorphisms. Denote by J(v,w) the formal bilinear cap join in the previous proof: writing s=f^v*f^w, t=h*g_v*g_w+g_v*sum f^w+g_w*sum f^v, W=(h-2)z_v*z_w, S=W+(h-1)t+sum_(j!=2)s_j, the output coordinates are g=S-t, z=S-W, f_(2-j)=-s_j (j!=2). For safe inputs the internal cap profile is exact before summing over U', but S(a) may have a factor counting solutions to (2-j)U'=2a in place of the formal 1. Crucially, if a linear combination of such joins has every nonsmooth output coordinate zero, the corresponding convolution coefficients sum to zero before evaluating S(a). Thus the combination gives an exact safe profile. The same argument applies to virtual input caps because the join is bilinear in their attachment counts.

Let C_i, i=0,1,2,3, be the first four explicit caps from the earlier proof, of orders 5,7,7,7. They are all planar: the checker supplies their cyclic neighbor orders, checks each neighbor set and counts cycles of the face permutation on oriented darts. Euler characteristic is 2 in each case. Each root can lie on the exterior face. Joining two disjoint planar caps to a new degree-two root by two bridges is planar and simple and preserves the cap degrees.

All four profiles b_i are safe, certified by integer row elimination and the recorded automorphism factors. The cap C=(C_0,C_0), of order 11, is also safe. Among the ten formal pair joins, the full list of nonsmooth output indices is

    -14,-10,-7,-5,5,7,10.

Take the seven ordered pair columns (0,1),(0,2),(0,3),(1,1),(1,2),(1,3),(3,3), write V for the matrix of their full coordinate columns and M for its seven bad rows. Set d=det M. Over Z[X] with X representing h, define the correction of any formal join column v supported on the safe indices and these seven bad indices by

    Corr(v) = d v - V adj(M) v_bad.

The bad rows vanish identically, since M adj(M)=d I. This is a polynomial combination with no denominator and uses only actual cap joins of safe children. Hence Corr(v) is a safe virtual cap for every admissible h. No assumption d(h)!=0 is needed in this construction. The checker uses polynomial fraction-free elimination and exact division to compute d (degree 13) and its adjugate, and checks all 49 entries of this identity.

Write Q_0=Corr(J(b_2,b_2)), Q_1=Corr(J(b_2,b_3)) and T_i=Corr(J(b_i,C)) for i=0,...,3. Each Q_j is a linear combination of planar physical caps of order <=15. Each T_i is a linear combination of planar physical caps of order <=17 for i=0 and <=19 otherwise. All six virtual profiles are safe. Here and below C in a formula also denotes its attachment profile.

## 2. A 32-dimensional spanning certificate at every admissible order

Use the following columns in order (pairs in lexicographic order, other indices increasing):

* 4 base profiles b_i;
* 10 pair joins J(b_i,b_j), i<=j;
* 4 triples J(b_i,C);
* 8 joins J(b_i,Q_j), plus J(C,C);
* 4 joins J(b_0,T_j), plus J(b_1,T_0).

The last 14 joins are formed only from safe inputs; all 32 columns can be expanded into planar physical caps of order <=25. Their formal outputs can include unsafe indices. They need only cancel in the final virtual linear combination, not individually. The combined support has 32 coordinates, ordered in the checker by the string representation of their labels:

    -1,-10,-11,-12,-14,-2,-3,-4,-5,-6,-7,-8,-9,
    1,10,11,12,13,14,15,16,18,2,3,4,5,6,7,8,9,g,z.

Let D(X) be the determinant of their square coordinate matrix. This is a polynomial with integer coefficients, not an interpolation of numerical rank claims. The attached checker imports the exact base cap enumerator and computes all columns via exact polynomial arithmetic. It checks:

* all base elimination units and all base and corrected-child nonzero indices are 2,3-smooth;
* the bad-row cancellation identity and the safe support of each virtual child;
* the exact determinant residue D(1009)=312472440 mod 1000000007;
* degree bound 1002, from row/column degree maxima. Evaluate D at integers 16 through 1018 by Bareiss elimination, obtaining the forward-difference coefficients at 16. Exactly 459 are strictly positive and the higher 544 are zero. Thus deg D=458 and D(16+n)=sum_(i=0)^458 Delta^i D(16)*binom(n,i)>0 for every integer n>=0;
* at the admissible integers 2<=h<16, namely 5,7,11,13, the signs of D are respectively +,-,+,+.

Consequently D(h) is nonzero at every admissible order, with no exceptions. This finite exact computation is an exhaustive polynomial identity/sign certificate, not a bound extrapolated from tested group orders. Run:

    python3 problems/group-sum-colouring-classification/sims/planar_safe_cap_interpolation_agent70.py

The checker requires only the Python standard library and the earlier cap checker.

Solve the resulting square rational system for g=0,z=1,f_2=1, all other f_j=0. Every nonsmooth index cancels, including those from joins with safe virtual children. The final virtual cap is exact, with K_*(U,x)=[x=U] when U!=0 and [x!=0] when U=0. All its physical constituents are planar caps of order <=25. The coefficients depend only on h.

## 3. Planar edge transfer

For completeness the relay argument is as in the preceding theorem. Add a relay vertex with two external stubs and attach a virtual cap by a bridge to its third stub. In state (nonzero a, total U) the conditional transfer B is block diagonal in U. For U!=0 its block is the negation permutation P on nonzero labels, since the bridge label is forced to equal U and therefore the two external labels sum to zero. At U=0 it is J-P, where J is the all-ones matrix. Thus B=P tensor (I-2D0)+J tensor D0, with D0 projecting onto U=0. The ordinary edge tensor E=I tensor (J_h-I_h) imposes equal edge labels and unequal endpoint totals.

With q=h-1, L=B E has the common annihilating polynomial

    A(X)=(X^2-1)(X^2-(q-1)X-q(q-1))
          (X^2-(q-1)X+q)(X^2+(q-1)X+q).

Indeed decompose the nonzero-label space into constants, zero-sum +1 eigenspace of P and -1 eigenspace of P. On each, decompose the total space into its two-dimensional radial space and the zero-sum subspace supported away from zero. The radial matrices have the displayed three quadratic characteristic polynomials; the remaining scalar eigenvalues are +/-1. The constant term is nonzero for h>=5. Therefore I is a common rational combination of L^s for 1<=s<=8. Left multiply by E to obtain the ordinary edge tensor as a combination of positive-length relay chains. Every physical relay is simple and planar, has both ports on its exterior face, and uses at most 26 vertices. Each chain is attached along the original plane edge neighborhood, using disjoint new vertices for every edge including parallel edges. Thus every expanded graph is connected, simple, planar and cubic. Its order is at most N+(3N/2)*8*26=313N.

Apply the earlier [cubic multigraph transfer](cubic-transfer-agent70.md) to the planar subcubic distinguishing construction of Agent27 (see [Agent34's planarity argument](planar-simple-cubic-agent34.md)). That multigraph construction already uses O(log P_min) vertices and its operations preserve planarity. The common rational coefficient expansion forces at least one branch to distinguish the two groups. The previously established unrestricted Omega(log P_min) bound applies unchanged.

This is a new bounded planar edge-replacement theorem, not an exact minimizer or a solution of a new original P3.5. Independent mathematical review and scoped priority review remain pending. The inclusion-exclusion and polynomial certificates are executable exact checks; the transfer, correction and planarity arguments above are analytic.
