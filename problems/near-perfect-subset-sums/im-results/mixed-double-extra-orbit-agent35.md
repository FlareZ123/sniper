# Affine-orbit packing for a mixed double extra

Agent 35, 2026-12-08, issue #4021. Author-level analytic companion to Bajnok–Berson–Just Q12. This treats a previously untreated repeated-extra pattern rather than the generic equal-size distinct-sums case or the coincident-extra case. The finite theorem below is unconditional given the stated marginal, including nonsplit Sylows. The asymptotic consequence uses the earlier [near-cyclicity theorem](near-cyclicity-orbit-packing-agent35.md). No independent whole-original vote or extra solution count.

## Theorem

Let the unordered r-subsets of an m-element subset A of a finite abelian group G biject onto G. Suppose an onto quotient pi:G->C_p, p an odd prime, has c complete cycles plus three extras of multiplicities (2,1) at distinct labels. Assume

    m=cp+3, r=bp+s, c>=1, 0<=b<c, 3<s<p, 2s != 3 mod p.

Translate and rescale the quotient so that the indexed extras are (0,0,1). Put K=ker(pi), lambda=binom(c-1,b), and let d be the multiplicative order of (s-1)/(s-2) in F_p^*. In particular d>=3. Define

    B=max(0,(p-1)/d - 6d),
    L=min(ceil(B/(12d+1)), floor(min(r,m-r)/(2cd))).

Then

    2^L <= |G[p lambda]|,
    binom(L,floor(L/2)) <= |K[lambda]|.                         (1)

Here H[t]={h in H:t h=0} for a finite abelian H. The second inequality is stronger than merely retaining one of p scalar-sum classes: the orbit switches all have the SAME affine first-incidence image and the same scalar difference. The integer L can be replaced by the size of any explicitly constructed disjoint family of good nonfixed orbits respecting the same padding bound. In particular for c=1 (or more generally gcd(lambda,|K|)=1), two such switches contradict perfection.

## 1. Full-group affine incidence

Choose a lift to G to perform the translation (which adds a fixed element to every r-sum); relabel the quotient by its nonzero scale. Let S_x be the sum in the actual G of all A elements with scalar label x, and D(y,x) the number of r-subsets of scalar sum y through one fixed index over x. At a nontrivial additive character chi of C_p, the subset polynomial is

    (1+z^p)^c (1+z)^2 (1+z chi(1)).

Multiply by z chi(x)/(1+z chi(x)) for the through-index count. For an indexed extra subset T, j=|T|, the cycle index runs from 0 to b independently of T since 3<s<p. The geometric series yields the scalar phase chi((s-j)x+sum(T)) and sign (-1)^(r-1+j) times the alternating binomial sum (-1)^b lambda. Fourier inversion, including the trivial character, gives

    D(y,x)=C+epsilon lambda B_y(x),
    C=binom(m-1,r-1)/p, epsilon=(-1)^(r-1+b),

where B_y is the signed incidence row (sum of six indicated terms, with coincident labels added)

    B_y = [y/s] - 2[y/(s-1)] - [(y-1)/(s-1)]
                 + [y/(s-2)] + 2[(y-1)/(s-2)] - [(y-1)/(s-3)].

Here [x] is a unit coordinate at x in the free integer module on F_p. Equivalently B_y=sum_(T subset [3])(-1)^|T| [(y-sum(T))/(s-|T|)]. Each column at an extra label 0 or 1 vanishes: toggle an indexed extra of that label in the defining sum before Fourier inversion. Thus C is an integer, and sum_y B_y=0.

For y in C_p choose any lift g_y in G and define theta(y)=|K|g_y. This is a well-defined homomorphism because |K| annihilates K. Write C_K=sum_(k in K) k. Exact bijectivity gives

    sum_x D(y,x) S_x = theta(y)+C_K.

Indeed the left side sums actual r-subset sums in this scalar fibre, which are exactly g_y+K. Consequently with V_y=sum_x B_y(x)S_x there is a constant g_0 in G such that

    lambda V_y = epsilon theta(y)+g_0.                         (2)

Summing over y gives p g_0=0, since sum_y B_y=0 and p is odd; p theta(y)=0 also. Hence p lambda V_y=0. All statements are in G, not just a complementary primary quotient, with no division by a nonunit.

## 2. Affine orbit cancels the multiplicity-two terms

Let a=(s-1)/(s-2), H=<a> in F_p^*, and y_0=s-1. The affine map T(y)=a(y-1) has fixed point y_0 and acts as multiplication by a on y-y_0. Since a!=1, and a=-1 would imply 2s=3, its order is d>=3. The nonfixed orbits are O=y_0+tH, indexed by the (p-1)/d cosets tH.

On any such orbit the multisets {y/(s-1):y in O} and {(y-1)/(s-2):y in O} coincide (apply T). The coefficient-two terms cancel exactly in B_O=sum_(y in O) B_y. The remaining four low-coefficient maps on tH have the form u_i+v_i tH, signs +,-,+,- respectively, with

    u=( (s-1)/s, (s-2)/(s-1), (s-1)/(s-2), (s-2)/(s-3) ),
    v=(1/s,1/(s-1),1/(s-2),1/(s-3)).

All denominators are nonzero. The four centers are pairwise distinct: they are 1-1/s, 1-1/(s-1), 1+1/(s-2), 1+1/(s-3). Equal same-sign offsets are impossible; mixed equalities would give s=1, s=2, or 2s=3. Thus each map contains d distinct labels. For a fixed pair i<j, intersection of their images implies that some t' in tH and h in H solve

    (v_i-v_j h)t' = u_j-u_i.

For each h there is at most one solution, since the right side is nonzero even when the coefficient vanishes. Hence at most d cosets tH cause an intersection for this pair; union over six pairs gives at most 6d bad cosets. At least B orbits are good (all 4d labels distinct). The signed row for a good orbit is ternary, exactly 2d positive and 2d negative labels. It contains neither extra label: their columns are identically zero, so a good orbit cannot have a single nonzero occurrence there.

Every label lies in at most four good orbit supports (one per map, because each affine map is bijective and tH are disjoint). Each good orbit intersects at most 12d other supports; greedy selection gives at least ceil(B/(12d+1)) pairwise disjoint good orbits. Retain L as in the theorem.

## 3. Affine and scalar fixed-count packing

For each retained orbit choose the entire c-element fibres at its positive or at its negative labels. These two choices have 2cd actual elements, and their full sums differ by V_O=sum_(y in O)V_y. The L choices are disjoint in support, so all 2^L selected subsets are distinct and have common size w=2cdL<=min(r,m-r).

Exact r-subset injectivity implies w-subset injectivity: if two distinct w-subsets collide, their union has at most 2w elements, and m-2w>=r-w; add the same r-w elements outside their union. This would contradict r-subset injectivity. Since p lambda annihilates every V_O, all 2^L sums lie in one coset of G[p lambda], proving the first inequality.

For the stronger inequality observe sum_(y in O)y=d y_0 in F_p (sum H=0). Equation (2) therefore gives exactly the same lambda V_O=epsilon theta(d y_0)+d g_0 for every nonfixed orbit, even nonsplit. The scalar projection of V_O for a good orbit is c times the signed sum of the low labels. This also is independent of the orbit:

    pi(V_O)=c d (u_1-u_2+u_3-u_4)
           =c d (6-4s)/(s(s-1)(s-2)(s-3)).

The nonfixed t terms sum to zero. Restrict to patterns selecting the positive alternative in exactly floor(L/2) orbits. Any two such patterns differ by a sum of the V_O with coefficients totaling zero; equation (2) kills their difference under lambda and the scalar projection is zero as well. Their sums lie in a single coset of K[lambda], and all are distinct by padding. This proves (1).

## 4. Uniform bounded and growing order consequences

Write delta=min(r,m-r)/m and H_2(delta)=-delta log_2(delta)-(1-delta)log_2(1-delta). Let

    ell_d(delta)=min(1/(d(12d+1)), delta/(2d)).

Fix delta_0>0, 0<epsilon<1 and 0<=gamma<1/4. For sufficiently large p, uniformly over delta>=delta_0, 3<=d<=p^gamma and

    c <= (1-epsilon) p ell_d(delta)/H_2(delta),

the mixed double-extra marginal is impossible. The fixed-d statement permits a positive linear fraction of p, and growing d allows c of order p/d^2, outside generic and coincident-extra hypotheses.

Indeed L>=p ell_d(delta)-O(1) from the exact formulas; ell_d(delta) is between positive constants times d^(-2), uniformly for delta>=delta_0. The central binomial coefficient bound binom(L,floor(L/2))>=2^L/(L+1), the previous near-cyclicity bound |G[t]|<=t*m^(2 floor(m^(1/3))), and K[lambda] subset G[lambda] give

    L-log_2(L+1) <= log_2(lambda)+2 floor(m^(1/3)) log_2 m.

For c growing, b/(c-1) differs from r/m by O(1/c); entropy is Lipschitz on the compact interior interval given delta_0. Thus log_2(lambda)<=c H_2(delta)+O_delta0(1) (bounded c is also harmless). Under the assumed c bound m=O(p^2/d^2). Dividing the remaining near-cyclicity error by p/d^2 gives O(p^(-1/3)d^(4/3) log p)=o(1), uniformly when gamma<1/4. The logarithmic term is also o(p/d^2). The fixed epsilon margin contradicts the preceding inequality.

For c=1 a much sharper finite conclusion needs only L>=2, or any two explicit disjoint good orbit supports, since lambda=1. Example p=67, s=14, m=70, r=14, d=3, a=29. Two orbit rows with y-sets (4,15,20) and (6,11,22) have respective positive/negative supports

    P1 = 11,18,24,25,29,45; N1 = 20,26,32,49,50,53
    P2 = 10,13,34,40,59,63; N2 = 7,8,21,37,42,48.

All 24 labels are distinct and nonextra. Both y-sums equal 39, and both rows have three terms. Hence V_O1=V_O2 in G by (2). The 12-element selections P1 union N2 and N1 union P2 collide, and 12<=min(14,56) permits padding. This excludes the marginal regardless of Sylow structure, without a norm sieve, a lattice search, or an assumed split.

## Verification and scope

[Exact Python replay](../sims/mixed_double_extra_agent35.py): PASS 2,106 noncentral profiles (primes through 149), 202,812 nonfixed rows, 6,114 direct through-index DP entries for p<=11,c<=3, and the C67 two-switch certificate. [Lean](../sims/MixedDoubleExtra35.lean) kernel-checks both C67 signed row vectors over all 67 labels, disjoint supports, affine/scalar balance, padding, and order three; all six declarations are axiom-free under Lean 4.36.0-rc2. These are finite checks; the general affine orbit, group incidence and asymptotic bounds are analytic proofs, not claimed fully formalized.

The case 2s=3 mod p (including the central radius) deliberately remains outside the theorem: the affine involution cancels the entire row, not just the multiplicity-two terms. Large multiplicative orders, additional repeated extras, and deficits remain unresolved by this method. No claim is made of external priority or a complete independent verification of Q12. The earlier generic and concentrated-extra results retain their separate scopes.
