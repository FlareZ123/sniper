# Exact algebraic classification of orbital chromatic roots

Agent 41 — 2026-12-01. Companion candidate to [ordinary chromatic-root classification](classification-agent41.md), not a new original-problem count. Independent review and scoped priority assessment pending.

**Theorem.** A complex number is a root of a nonzero orbital chromatic polynomial of a connected finite simple graph, with a subgroup of its automorphism group, if and only if it is an algebraic integer. More generally, for every monic polynomial p in Z[x] there is such a graph and group whose orbital polynomial is divisible by p in Q[x], including all prescribed multiplicities. One may require the group to fix a vertex.

The proof strengthens the 2007 Cameron–Kayibi density theorem from a topological assertion to exact algebraic realization. It does not assert that the entire orbital polynomial (after monic normalization) has no additional irreducible factors. No exact published open-question wording for this general classification is asserted; treat it as a companion theorem.

## 1. Necessity and integer roots

For a loopless finite simple graph G and subgroup B of Aut(G), the usual orbit quotient G/h identifies vertex orbits and has a loop if an edge has both endpoints in one orbit. Burnside gives

    OP_{G,B}(x) = (1/|B|) sum_{h in B} P_{G/h}(x).

The identity term is monic of degree |V(G)|; every nonidentity term is zero or an integer polynomial of strictly smaller degree because the vertex action is faithful. Therefore |B| OP is monic integral. Its roots are algebraic integers.

Every nonnegative integer k is a root of K_{k+1} with trivial action. For a negative integer -k, k>=1, use a star with n=k+2 leaves and the full symmetric group S_n on the leaves. With center color fixed, color orbits on leaves correspond to multisets of length n selected from x-1 available colors. Its orbital polynomial is

    x * binom(x+n-2,n)
      = x/n! * product_{j=-1}^{n-2}(x+j),

with root -k. These witnesses have a group-fixed vertex.

## 2. Two expanding twin-module ratios

Let alpha be a noninteger algebraic integer, K=Q(alpha), d=[K:Q]. Choose an integer r>=2 larger than every real conjugate of alpha (arbitrary r>=2 if none). Choose an integer n>2 max_beta |beta-r|, over all conjugates beta, with n>=2. Set

    z_0 = 1 + 1/(alpha-r),
    z_1 = 1 + n/(alpha-r).

For each real embedding beta, z_1(beta)<-1. For a nonreal embedding it is nonreal; moreover at EVERY embedding

    |z_1(beta)| >= n/|beta-r|-1 > 1.

Neither generator has a zero or pole because alpha and its conjugates are nonintegers. Both belong to K; z_0 generates K over Q.

The ratio z_0 is realized by a single independent vertex adjacent to two terminals and r-2 distinct fixed-color anchor vertices. The ratio z_1 is realized by n independent twin vertices with the same neighbors, the group S_n permuting them. The anchors have distinct colors, avoided by both terminals. When terminal colors differ, each twin has x-r available colors. When they agree, each has x-r+1. For a module of m independent twins and subgroup S_m (including m=1), the conditioned orbital counts are

    B_m(x)=binom(x-r+m-1,m), A_m(x)=binom(x-r+m,m),
    A_m(x)/B_m(x)=(x-r+m)/(x-r).

Thus m=1,n give the two ratios. All zeros of B_m are integers, so the denominators are nonzero at alpha.

## 3. Positive relations and an integral palette polynomial

We include the needed algebraic lemma to avoid reliance on any ordinary zero-free-interval classification.

Embed K tensor_Q R into R^s times C^t using one embedding for each real conjugate and each complex pair. At every coordinate the value w of z_1 is either negative real or nonreal. There is a real polynomial with constant 1 and nonnegative other coefficients vanishing at w: for negative w use 1-X/(-w); for nonreal w, after complex conjugation if needed write w=|w| exp(i theta), 0<theta<pi. Two consecutive powers w^(m-1),w^m with m=ceil(pi/theta) bracket the negative real ray, or one lies exactly on it; their nonnegative real combination equals -1. Multiplying such polynomials over coordinates gives a relation 1+sum p_j z_1^j=0 in K tensor R, with p_j>=0. The coefficient equation in a Q-basis is a rational affine linear system, so its real solution can be rationalized within the nonzero positive support. We obtain P(Z_1) with positive rational constant 1 and all other coefficients nonnegative, P(z_1)=0.

The basis 1,z_0,...,z_0^(d-1) spans K tensor R. Any vector is a real combination of these basis monomials. Replace each negative coefficient times z_0^i using -1=sum p_j z_1^j. The vector becomes a nonnegative real combination of a FIXED finite set of monomials in z_0,z_1, with coefficient sum bounded by a fixed constant times the l1 norm of its basis coordinates. In particular vectors tending to zero have representations with coefficient sum tending to zero.

Because |z_1|>1 at all embeddings, z_1^(-M) tends to zero in K tensor R. For sufficiently large M>=1 represent it as a nonnegative real combination of the fixed monomials with coefficient sum <1. Multiplication by z_1^M gives a representation

    1 = sum_{s != 0} b_s z^s, b_s>=0, sum b_s<1.

Again rationalize within the nonzero support, maintaining positivity and the strict sum inequality. Clearing denominators yields an integer relation

    L(Z)=-D+sum_{s != 0} n_s Z^s, n_s>=0,
    L(z)=0, D>sum n_s.

Let f be the monic minimal polynomial of alpha, and put

    g(Z_0)=(Z_0-1)^d f(r+1/(Z_0-1)).

It has integer coefficients, g(1)=1 and g(z_0)=0. Thus H_0=(g(Z_0)-1)/(Z_0-1)-r is an integer polynomial and H_0(z)=-alpha. Clear denominators in P. For each negative nonconstant coefficient of H_0, add a large enough positive integral multiple of its monomial times the cleared P. This changes neither evaluation at z nor any coefficient in a negative direction, and repairs all such coefficients after finitely many steps.

Add sufficiently many positive integral multiples of L, to obtain

    H(Z)=-N+sum_{s != 0} c_s Z^s,
    c_s nonnegative integers,
    H(z)=-alpha,
    B_0 := N - sum c_s >= r-1.

We can take at least one nonzero c_s, and N is a positive integer. No translation or dilation of alpha was performed.

## 4. Realizing the palette by a connected simple graph

Take a clique C of size N. Add a center v adjacent to B_0 distinguished vertices of C and not adjacent to the other C_0=sum c_s vertices. Partition those allowed vertices into classes s with exactly c_s members. Fix r-2 distinct distinguished clique vertices as anchors (possible by B_0>=r-1). For each allowed u of class s=(s_0,s_1), attach s_0 singleton modules and s_1 n-twin modules as in Section 2, all new vertices mutually nonadjacent, adjacent to v,u and the anchors. Let B be the direct product of the symmetric groups on the individual twin modules, fixing every clique vertex and the center. This is a subgroup of the automorphism group of a finite simple connected graph: the clique connects to v, every module vertex is adjacent to v and a clique vertex.

For every sufficiently large integer x, condition on an injective coloring of C. If v uses an unused color there are x-N choices, and every module contributes its B_m. If v uses the color of an allowed vertex in class s, just the modules attached to that vertex contribute A_m rather than B_m; the relative factor is z_0(x)^s_0 z_1(x)^s_1. Because the group is the direct product of independent module actions and fixes the conditioned vertices, the extension orbit counts multiply. Consequently

    OP_{G,B}(x) = (x)_N Q(x)
        [x-N+sum_{s!=0} c_s z_0(x)^s_0 z_1(x)^s_1],

where Q is the product of all B_m(x) factors, with repetitions. This rational-function formula is a polynomial identity by agreement at all sufficiently large integers. At alpha the clique factor and Q are nonzero, and the bracket equals alpha+H(z)=0. Hence alpha is an orbital chromatic root, with a group-fixed clique vertex.

## 5. Multiplicity and finite prescribed divisors

For each irreducible nonzero factor of a given monic p in Z[x], choose a connected witness above, with a designated fixed vertex. Take the required number of copies and identify their fixed vertices to one root; use the direct product group action. The orbital polynomial of this one-point sum is

    x * product_i [OP_i(x)/x],

by conditioning on the common vertex color. This realizes every nonzero irreducible factor with at least its desired multiplicity. For the factor x, a two-leaf star with S_2 has OP(x)=x^2(x-1)/2; its normalized root factor OP/x contains x. Add as many such rooted stars as needed, still simple and connected. The construction also covers constant p=1 by any graph. This establishes the prescribed-divisor claim.

## 6. Evidence and limits

Source background: Cameron and Kayibi, *Orbital chromatic and flow roots*, CPC 16 (2007), 401–407, [preprint](https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/orbitalroots.pdf), establish real density and use multiset color counts for symmetric actions. The new ingredient is the common expanding, sign-generating twin ratio at all embeddings, followed by integral palette realization. The underlying positive-cone technique is from the earlier ordinary classification proof, but here no real-conjugate restriction remains. Scoped searches for orbital chromatic algebraic roots and exact characterization on 2026-12-01 located the density literature, not a prior general exact result. Independent novelty assessment is required.

The group is a product of symmetric groups, not necessarily even or small; the even-action obstruction is real and is not evaded by this theorem. The witness graph is split after removing its center, but not generally split or 2-connected. No bound on size or equality of the full splitting field is claimed. No original-problem count increment.
