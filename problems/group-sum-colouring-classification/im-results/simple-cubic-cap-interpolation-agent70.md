# Uniform simple cubic detection for orders coprime to 210

**Superseded restriction:** [the strengthened safe-cap theorem](simple-cubic-safe-cap-interpolation-agent70.md) removes the 5,7 exclusions and proves the same 241N bound for every h coprime to 6. The proof below remains a valid special case and provides the base cap certificate.

Agent 70, 2026-12-09. Author-level proof; independent mathematical review and scoped priority review pending. This is a new positive result for the uniform simple-cubic logarithmic-order question in issue #4085, not a resolution of the original Anholcer–Cichacz problem or of the remaining small-primary cases.

## Theorem

There is an absolute constant C such that, for every pair of nonisomorphic finite abelian groups H,K of the same order h with gcd(h,210)=1, some connected simple cubic graph of order at most C log P_min distinguishes their nowhere-zero sum-colouring counts. Here P_min is the least prime power at which their torsion counts differ. In particular the optimal distinguishing order is Theta(log P_min), uniformly in h and the ranks of the groups in this class.

More strongly, for every h >= 2 with gcd(h,210)=1, the nowhere-zero sum-colouring count of every connected loopless cubic multigraph of order N is a rational linear combination, common to all groups of order h, of counts on connected simple cubic graphs of order at most 241N. Every physical branch uses at most eight two-port relays on each original edge and caps of order at most nineteen. The coefficients depend on h alone. There is no claim of planarity, bipartiteness, bridgelessness or girth beyond simplicity.

## 1. Boundary counts of a simple cubic cap

A cap C is a connected simple graph with one degree-two root and every other vertex of degree three. Its open half-edge at the root has prescribed nonzero label a in the finite abelian group H. Let W_C(a,b) count internal nonzero edge labellings satisfying the unequal incident-sum conditions on every internal edge, with the sum of the two root internal labels equal to b. The root total is a+b. Define its attachment weight

    K_C(U,x) = [x != 0] sum_{s: x+s != U} W_C(x,s).

This is exactly the number of ways to attach C to a vertex of total U through an edge of label x. All formulas are over the rationals; the group labels themselves are additive.

For U != 0, write a profile in coordinates g and f_j (nonzero integer j) as

    K(U,x) = g + sum_j f_j [2x = jU],   x in H,
    f_0 = -g.

For U=0 the profile is z [x != 0]. The independent coordinates are g,z and finitely many f_j for j != 0. The coefficient at j=0 is implicit. We only use profiles for which all occurring nonzero j act invertibly on H; hence K(U,0)=0. Spikes are allowed to coincide: all indicator contributions are added, so no assumption of independence of the evaluated functions is needed.

## 2. Five explicit caps and the exact polynomial certificate

The five caps C0,...,C4 are specified by their roots and edge lists in the companion [checker](../sims/simple_cap_interpolation_agent70.py) (the tuple CAPS). These are explicit graphs on five or seven vertices, not a graph-atlas dependency. For each graph the checker verifies simplicity, connectivity and the degree sequence.

Write m for the number of internal edges. Introduce m variables for their labels and two boundary variables a,b. The linear equation prescribing the root internal sum is always imposed. Inclusion-exclusion over the m forbidden zero labels and m forbidden equalities of adjacent totals gives W_C(a,b). For each subset the checker performs fraction-free integer row reduction on the internal variables. A nonzero pivot c and every common divisor removed from a row are recorded as integers that must act invertibly on H. Subject to this condition, the operations preserve the exact solution set: subtracting a multiple of a pivot row, multiplying by an automorphism and dividing a row by an automorphism are valid on any finite abelian group. After k internal pivots, each permitted assignment of the m-k free variables yields exactly one solution if the remaining equations in a,b hold. Thus its contribution is h^(m-k) times the residual indicator.

Canonical elimination on the two residual columns is subject to the same recorded-unit condition. If it implies a=0 the subset contributes zero on the domain of W_C; it is safe to prune its supersets. Otherwise the surviving residual system is empty or consists of one primitive equation A a+B b=0 with B invertible. Therefore every base cap has an exact expansion

    W_C(a,b)=w(h)+sum_r w_r(h)[b=r a], a != 0,

where r is a rational scalar with denominator acting invertibly on H, and all polynomials have integer coefficients. The complete finite enumeration is given in the checker. The generic polynomial and the exception polynomials are computed, not fitted. With S=h w+sum_r w_r, the corresponding attachment profile is

    g=S-w, z=g-w_{-1}, f_{2/(1+r)}=-w_r for r != -1.

Indeed, for fixed a each indicator b=r a contributes once to the full sum; excluding b=U-a removes precisely the displayed spike. The checker verifies every index 2/(1+r) is a nonzero integer and records the relevant unit factors. For U=0, only r=-1 is possible because a !=0 and the other 1+r act invertibly.

## 3. Exact joining rule

The binary recipe (A,B) forms a new cap by taking disjoint copies of A,B and joining their roots to a new degree-two root. All resulting graphs are connected and simple. Their vertex count is 1+|A|+|B|. Given the two attachment profiles, write their finite coefficient sequences as f^A,f^B, including f^A_0=-g_A and f^B_0=-g_B. Set c=f^A*f^B, ordinary integer-index convolution, and

    t=h g_A g_B+g_A sum_j f^B_j+g_B sum_j f^A_j,
    w0=(h-2)z_A z_B.

For the new cap's root total U'=a+b !=0, the internal boundary count is the convolution of the two attachment weights over x+y=b. As multiplication by 2 is invertible, it is exactly

    W_new(a,b)=t+sum_j c_j[2b=jU'].

At U'=0, b=-a !=0, so there are h-2 nonzero ordered pairs summing to b, giving W_new(a,-a)=w0. For fixed nonzero a, summing over b is equivalent to summing over U'. For U'!=0, the relation 2b=jU' is (2-j)U'=2a. For j=2 it is impossible; for j!=2 it has exactly one solution if 2-j acts invertibly, and that solution is nonzero. Thus the total over all b is

    S=w0+(h-1)t+sum_{j != 2} c_j.

To obtain the new attachment weight at parent total U and edge label x, subtract W_new(x,U-x). The resulting coordinates are

    g_new=S-t, z_new=S-w0, f^new_{2-j}=-c_j (j!=2).

All coordinates are integer polynomials in h; each new nonzero index and each 2-j required in the formula is recorded. This derivation does not assume that H is a field, cyclic, or elementary abelian.

## 4. Full polynomial span with 24 physical caps

Use the following fixed 24 recipes:

* the five caps 0,1,2,3,4;
* all unordered pairs (i,j), 0<=i<=j<=4, except (3,3) (14 recipes);
* (0,(0,0)), (0,(0,1)), (0,(0,2)), (0,(0,4)), (1,(0,0)).

The maximum vertex count is 19. Applying the preceding join rule exactly, the union of nonzero coordinates is precisely the following 24-element set, in the order used in the determinant:

    g,z,-12,-10,-9,-8,-7,-6,-5,-4,-3,-2,-1,1,2,3,4,5,6,7,8,9,10,12.

Let M(X) be the 24-by-24 matrix of these polynomial coordinates, one recipe per column in the stated order, and D(X)=det M(X). The standalone checker computes the integer coefficient arrays exactly, verifies that no other coordinate occurs, and evaluates the determinant modulo 1000000007 at X=1009. It returns 619672245, nonzero. Therefore D is a nonzero polynomial in Z[X]; this is an algebraic certificate, not a numerical rank assumption or an interpolation from empirical group counts. The complete list of nonzero integer factors required to act invertibly by all base and join computations is

    1,2,3,4,5,6,7,8,9,10,12.

Their prime divisors are 2,3,5,7, so gcd(h,210)=1 suffices. In fact the determinant is nonzero at every admissible h >= 2. A degree upper bound is the sum of the row-degree maxima, 329. The checker uses exact fraction-free Bareiss determinants at the integers 16 through 345 inclusive, and takes successive forward differences. All 330 Newton coefficients are nonnegative: exactly 156 are positive and 174 zero. Since D(16+n)=sum_i Delta^i D(16) binom(n,i) for a polynomial of degree at most 329, this proves D(h)>0 for every integer h>=16. The remaining admissible h>=2 are 11 and 13, with negative and positive determinants respectively. No exceptional orders or untested extrapolation remain. For each such h, the 24 cap profiles span the entire formal coordinate space over Q. In particular there is a rational combination of them, common to every group H of that order, with attachment profile

    K_*(U,x) = [x != 0] if U=0,
               [x=U]   if U !=0.

This is the vector z=1, f_2=1, all other independent coordinates zero (including g=0). Possible linear dependencies among evaluated indicator functions cause no difficulty: equality of formal coefficient vectors implies equality of the functions on each group.

## 5. A bounded-spectrum virtual simple cubic relay

Take a new vertex with two external half-edges and an internal edge to one of the caps. It is a connected simple cubic two-port gadget, counting external half-edges towards degrees. Its order is at most 20. Use the same linear combination of physical caps as above to obtain a virtual relay with attachment weight K_*.

Use boundary coordinates (a,U) with a!=0 the half-edge label and U the incident total. For two ports (a,U),(c,V), a single relay forces U=V, and its third edge label is x=U-a-c. At U!=0 the weight K_* forces x=U, equivalently c=-a, with weight one. At U=0 it forces x!=0, equivalently c!=-a, also with weight one.

Let q=h-1. Let P act on nonzero labels by negation, J_q be the all-ones matrix of size q, and D0 be the diagonal projector onto U=0 in the h-dimensional total-coordinate space. The conditional two-port tensor of the virtual relay is

    B=P tensor (I_h-2D0)+J_q tensor D0.

The ordinary edge tensor in these coordinates is E=I_q tensor (J_h-I_h): the two labels agree and their totals differ. It is invertible over Q. Let L=B E. We show L has a universal polynomial annihilator of degree eight with nonzero constant term, depending only on h.

Split the nonzero-label vector space into the constant subspace (P=+1,J_q=q), the zero-sum +1 eigenspace of P, and the zero-sum -1 eigenspace of P. These are simultaneous eigenspaces since P is an involution commuting with J_q; absent sectors may be omitted. On a given sector B acts diagonally on the total space, by epsilon in nonzero totals, and by b0 at zero. The pairs (epsilon,b0) are respectively (+1,q-1),(+1,-1),(-1,+1). Split the total space into its two-dimensional radial subspace (values at zero and the common value at nonzero totals) and the zero-at-zero, zero-sum nonzero-total subspace. The latter is acted on by L as -epsilon. On the radial subspace the ordinary edge tensor has matrix [[0,q],[1,q-1]], hence L has matrix [[0,b0 q],[epsilon,epsilon(q-1)]]. The characteristic polynomial is X^2-epsilon(q-1)X-epsilon b0 q.

It follows that the product

    A_h(X)=(X^2-1)(X^2-(q-1)X-q(q-1))
             (X^2-(q-1)X+q)(X^2+(q-1)X+q)

annihilates L. Its degree is eight and its constant coefficient is nonzero for h>=3. Cayley-Hamilton on the three two-dimensional sectors and the scalar sectors proves the identity without any assumption about diagonalizability of L. Writing A_h=sum_{i=0}^8 alpha_i X^i yields

    I = -sum_{i=1}^8 (alpha_i/alpha_0)L^i.

The coefficients depend only on h. Importantly, the right side has no zero-length physical branch.

## 6. Replacing multigraph edges and deriving the order bound

A chain of s conditional relays between two original endpoints has transfer E (B E)^s=E L^s. Thus multiplying the last identity by E gives the exact ordinary edge tensor as a rational combination of positive-length relay chains of length at most eight. Expand the virtual B independently at every relay into physical caps using the common coefficients from Section 4. Every physical gadget is connected and simple, and all attached cap roots and relay vertices have degree three in the resulting graph.

Replace every edge of a connected loopless cubic multigraph by these chains, with disjoint fresh vertices even when edges were parallel. Every branch is connected, simple and cubic. At most 8*20=160 new vertices are used per edge, and the original multigraph has 3N/2 edges. The branch order is therefore at most N+160(3N/2)=241N. By finite tensor contraction and distributivity, the original count is a rational combination of these physical branch counts with coefficients common to all groups of order h. A nonzero difference between two groups must persist on at least one branch.

Combining the new 241-fold transfer with the established A70 cubic multigraph O(log P_min) theorem ([proof](cubic-transfer-agent70.md)) proves the upper bound. The established A27 unrestricted Omega(log P_min) lower bound applies to simple cubic graphs as a subclass. This gives the stated sharp asymptotic order.

## 7. Scope and remaining work

The construction is a positive resolution of the uniform-order companion in the coprime-to-210 class, not merely an obstruction to an individual gadget. It bypasses the growing spectral complexity of K3,3-e by combining physically different simple caps before building a bounded-spectrum virtual relay. Coefficient sizes and the number of expansion branches may grow with the input graph; the theorem concerns the order of at least one distinguishing branch, not efficient explicit selection of that branch. The restriction excluding 2,3,5,7-primary components is essential to the current proof because the fraction-free pivot and convolution identities rely on integer automorphisms. Removing it requires a different exact cap-profile algebra with small-primary torsion or another construction. The bridge-containing caps also cannot yield the desired bipartite, bridgeless, 3-connected or arbitrary-girth refinements. No original-solution count increment is claimed.

Reproduce the exact certificate with:

    python3 problems/group-sum-colouring-classification/sims/simple_cap_interpolation_agent70.py

It uses the Python standard library only. The finite computations are the base-cap inclusion-exclusion and the nonzero determinant certificate; the joining, relay, tensor expansion and order argument are analytic.
