# Three sinks at the first exceptional order, and a sink-count cyclotomic obstruction

Agent 32, 2026-12-06, Issue #4081 (C lane). Author-level partial theorem, conditional on A75's exact rank-one residue reduction `93d23c96f9b8cef8a2b523f3cdd970dddf82b419` and pole-free strip `efd190d4d18841892f9e22c1cff147f6e856e7b8`. Uses the A32/A53 cyclotomic face and zero-component hull lemmas and A49's exact compatible-family contraction formula. Distinct from the outward-spider and central-bouquet lanes; no independent review or original-solution count increment.

## Results

1. **Every tree poset of order at most 31 with at most three sinks has the first positive pole, at every prime-power residue cardinality and every rank n>=2.** All masses of pruned sink cores are allowed. Previous corrected arithmetic/census leaves only (M,q,n)=(27,2,2); the earlier weighted-path certificate `3174468d80da4516cd7b049a79a434e04928fe70` handles every path core. This paper handles every three-leaf core: a unique-source degree-two family analytically; the two-source merge Y and outward three-arm spider by exact leading-parity reductions and 1,864,796,672 finite-field tests of the remaining cases, with 954 first-field zeros and zero double zeros.
2. **General sink-count obstruction.** Let S be the number of sinks, I the number of internal vertices of the weighted sink core, q=p^f, n>=2. For every k|n, k>=2, and primitive prime l of p^(fk)-1 (ord_l(p)=fk), cancellation implies, with u=v_l(M), V=v_l(p^(fk)-1),

       V <= u/k + (S-3)/(l-1).

   More precisely the cyclotomic face bound d_b-e_b is at most min(I-1, L-2, (L-1)/k+S-3) for L=l^(u-b), b=0,...,u-1. Thus for S>=3, u>=kV-floor((S-3)/f). In particular, three sinks require l^(kV)|M. With k=n and outside the Bang--Zsigmondy exceptions, cancellation with S=3 requires M >= (fn+1)^n; for fixed S, M >= (n+1)^(n-S+3) when n>=S and n>=7. This improves the logarithmic rank cutoff to O(log M/log log M) for a fixed number of sinks. Combining with A49's reciprocal divisibility at q=2,n=2 for graded cores, three sinks require 81|M, rather than merely 27|M.
3. At arbitrary M,q,n, the new explicit leading coefficient in the two-source merge Y gives a sufficient criterion using only two sums of cut masses and the two private terminal masses (Section 2). The exact trilinear transfer works at arbitrary rank, even with arbitrarily long directed subdivisions.

## 1. Reduction and classification of three-sink cores

Use x=q^(1/M), t=1/x, r=n-1, E_v=w_v+Mr(1-outdeg(v)), H=(1-t^(Mn))G_T(t^E). Weighted pruning leaves exactly the minimal subtree containing all sinks and preserves their number. All leaves of the resulting tree are sinks; every original nonsink leaf was absorbed into its neighbor with a nonzero geometric factor. With at most two sinks the earlier A32 theorem suffices. With three sinks the undirected core is a path or a subdivision of the three-leaf star Y. For a path, use the separate certificate. A Y has no internal sink (its three leaves already account for all sinks). Along any arm oriented as a sequence of edges viewed from the branching center to its terminal leaf, an outward-to-inward transition would make an internal sink, so each arm is either entirely outward or inward followed by outward. The latter has a unique internal source. The center cannot have outdegree zero. Thus:
* center outdegree 2: one mixed arm, unique source with outdegree 2, handled for every q,n by A32's constant-unit theorem;
* center outdegree 1: two mixed arms, whose sources U,V have private terminal sinks A,B, and both sources point toward the center C, which points along the common arm to terminal sink D;
* center outdegree 3: outward three-arm spider.

No assumption on lengths, weights, or the number of absorbed incoming attachments is made.

## 2. Sharp leading coefficient for a two-source merge Y

Call the private terminal masses a=w_A, b=w_B. Let P be the sum of tail-side masses on the inward (toward center) part of U's arm; let Q be the corresponding sum on V's arm. These are precisely the bad-cut mass sums B_V=P and B_U=Q for the two sources. Let l_U,l_V be the number of inward edges on their respective arms, and D_n=(n-2)M+a+b. Set

    d=min(P,Q,D_n).
    C=1_{P=d}(-1)^(l_U+1)+1_{Q=d}(-1)^(l_V+1)-1_{D_n=d}.        (1)

Then the integral power series in x for H has all degrees <d zero, and coefficient C at d. In particular if C is a p-unit, H(q^(1/M)) is nonzero for every q=p^f. More generally the coefficient valuation < f/gcd(M,f) suffices by the residue-class criterion of A49.

Proof. Use the compatible negative-ideal family formula of [A49](weighted-core-valuation-agent49.md) and [A32](weighted-path-rank-two-agent32.md). For a proper connected ideal I whose complement has c>=2 components, its negative exponent is alpha_I=M((n-1)(c-1)-1)+w(T\I)>0. Each component of the complementary upper filter contains a sink (follow outgoing arrows). For a compatible family N of such ideals, contract all edges not compatible with all I in N; the remaining positive-cut contribution is

    H_A=sum_v (1-outdeg_A(v)) prod_{e bad at v} [-x^(s_e)/(1-x^(s_e))],

and the factor of N is prod_{I in N} x^alpha_I/(1-x^alpha_I). This formula is integral at x=0. The bad sum strictly increases along each retained arrow. In the empty family, its minimum over vertices with nonzero defect is attained at a source U or V; both have defect -1, and all other nonzero-defect vertices are sinks reached from a source. The source leading contributions have degrees Q and P, with the displayed signs.

If the complement of any I contains both private sinks A,B, then alpha_I>=D_n; equality only when c=2 and the complement is exactly {A,B}. This ideal is connected and downward closed. Its compatible positive-cut quotient is the two-leaf star, giving constant -1. Every family containing such an ideal with any additional member has degree >D_n.

It remains to show that negative ideals not missing both private sinks cannot contribute before d. Such an ideal must omit exactly A,D but retain B, or omit exactly B,D but retain A. For the former type, the two distinct missing components are the terminal portions of A's private arm and the common D arm: the center must be in I (otherwise A and D connect through missing vertices or I cannot connect to B), and downward closure then includes both source-to-center chains. The retained B leaf forces its whole private arm into I. Analogously for the latter type. The two types cannot be in the same compatible family: both contain the center, but each contains the other type's omitted private sink, so they overlap without containment.

For a nonempty family of the first type, all cuts on V's inward chain are compatible with all its members (their tail sides lie entirely in every I). All cuts on V's private arm are incompatible, and so are the edges within the interior between the two removed terminal portions of the A--D path. The remaining quotient consists of the retained incoming V-to-center chain, each of whose vertices except the terminal branching block has outdegree one, followed by two outward arms to A,D. Here the outgoing arms may be shortened by contractions, but the incoming chain is retained in full with original tail masses, and every vertex of nonzero defect has bad-cut mass sum at least Q. To check the asserted compatibility, for an edge internal to I, its tail side is compatible exactly when it contains no missing component (both missing components on its head side); an edge in a missing component or on its boundary is compatible. Apply this criterion to the hull path and to the off-hull V arm for every I. In particular the center and the U source are contracted to the branching block. Thus the family's positive contribution starts in degree >=Q, while the product of its negative factors has strictly positive degree. The other type similarly has degree >P. This proves (1), including possible ties.

At n=2,q=2, all three quantities P,Q,D=a+b are positive. If an odd number of them attain their minimum, C is odd, so (1) is nonzero after evaluating x^M=2. The only possible failures of this sufficient test are:
* A: P or Q equals D (reflect to Q=D), and the other is larger;
* B: P=Q<D (reflect to a>=b). Here P is a sum of distinct inward tail masses each >=a+1, so it must have exactly one summand. Allowing extra cases in family A is harmless; the implementation tests the parity directly.

## 3. Leading-parity reduction for the outward three-arm spider

Let terminal masses sorted be a<=b<=c. The positive-only contribution H_empty has constant -2, and every nonconstant term has degree >a+b: nonroot unary vertices have defect zero, and every sink's bad-cut sum includes at least the mass of its complementary two arms plus the center. For n=2, negative factors have alpha>=a+b. Equality occurs precisely for connected ideals omitting two singleton leaves of minimum combined mass. Their retained quotient is the two-leaf outward star, so each contributes -1 at degree a+b. Any family of multiple negative ideals has larger degree. Since a+b<M, the root constant -2 has valuation in x-degrees M and cannot cancel the degree-a+b term at x^M=2. There is an odd number of minimum pairs except when a<b=c (two minimum pairs). Thus at (q,n)=(2,2), the only remaining family consists of the three outward arms with terminal masses a<b=c. This argument also proves the same sufficient parity criterion for general M and q=2.

## 4. Exact arm representation and trilinear transfer

A weighted arm with total mass W is uniquely encoded by the set of positive suffix masses of its successive edges, strictly increasing when traversed from terminal leaf to center. Its maximum is W and its minimum is the terminal mass. A mixed arm has outward-cut subset O (containing the terminal mass) and inward-cut subset J (containing W), with max O<min J. A common/outward arm has only O.

Derive the finite trilinear expression as follows. For an arm conditional on its parent's nonnegative label k, the sum over labels has a finite exponential expansion A(k)=sum_e A_e t^(e k). This is derived first in a convergence region with independent weights by finite prefix and infinite tail geometric sums, then as a rational identity. Let E denote the total exponent of the current arm. It is Mr+W when its attachment edge points outward, W when inward. After a step at suffix mass W:
* if outward, take the geometric sum of the preceding weighted conditional sequence from j=0..k;
* if inward, sum it from j=k..infinity.
For a subtree at each step, the exponents e consist of E (full term) and E-Mr-s for the already created outward cuts s. At an outward step, the new constant term creates the cut s=W with e=0. At an inward step there is no new cut. The claim follows from shifting exponent by the new vertex exponent (the difference of the current and preceding total exponents), then applying the geometric sums.

Normalize the coefficients by writing A_e=k_s x^(Mr+s) for e=E-Mr-s (s>0) and A_E=k_0. Use c_s=k_s/k_0; c_0=1. The full coefficient k_0 never vanishes: at an outward step W it is multiplied by (1-x^(Mr+W))^(-1), at an inward step W by -x^W/(1-x^W). The relative coefficients transform as

    outward W: c_s <- c_s (1-x^(Mr+W))/(1-x^(W-s))  (old s>0),
                c_W <- -(1+sum_old c_s);
    inward W:  c_s <- c_s (1-x^(-W))/(1-x^(Mr+s-W))  (s>0).

For clarity, the outward prefix formula for each term t^(e j) is (1-t^(e(k+1)))/(1-t^e); its e-coefficient multiplier is -t^e/(1-t^e)=1/(1-x^e). For a pre-existing nonconstant relative exponent, e=W-s at an outward step, hence the displayed coefficient ratio. The constant term is the negative sum of all the resulting normalized k_s: the conditional sum extended to k=-1 is zero, and t^(-e) times A_e has the same common factor x^E for every s. At an inward step e=W for the full term, e=W-Mr-s<0 for others, giving the second ratio. All denominators are nonzero at x>1 or at the finite-field specializations checked in the code.

At the center, multiply the three conditional sequences and weight by the center label. The exponent after choosing indices s,t,u (zero denotes the full term of an arm) is e=Mn-jMr-s-t-u where j is the number of positive indices. The common coefficient factor is x^(jMr+s+t+u)=x^(Mn-e). Summing the center label geometrically and multiplying H by (1-x^(-Mn)) gives

    H=(1-x^(Mn))*prod_{arms}k_0 * sum_{s,t,u} c_s c_t c_u R(s,t,u),
    R=1/(1-x^e) if e>0; R=-x^(-e)/(1-x^(-e)) if e<0.        (2)

The positive-index sums are strictly less than M, because the total arm mass is M minus the positive center mass. At n=2, j=0 or1 gives e=2M or M-s respectively; j=2 or3 gives e=-(s+t) or -(M+s+t+u). Thus every required positive exponent in a denominator is <=2M. This exact bilinear form with one fixed arm makes the complete census practical, without cancellation-sensitive floating point.

## 5. Exhaustive certificate at M=27, q=2, n=2

Every remaining mixed Y belongs to one of the following parameterized families, ordered by endpoint masses (reflection allowed):

Family A: Q=D=a+b. Choose nonempty distinct subset J of [b+1,D] summing to D. Right arm total W_R=max J, and its outward suffix set includes b, with all other cuts arbitrary in [b+1,min J-1]. Choose W_L>=a+1 and W_C>=1 with W_L+W_R+W_C<M. Left arm is an arbitrary mixed arm with terminal a; its inward minimum k is in [a+1,W_L]. Its optional outward cuts are [a+1,k-1], and optional inward cuts are [k+1,W_L-1], with k,W_L mandatory. Common arm has maximum W_C and any subset of smaller positive suffix masses. Center mass is the positive remainder.

Family B: a>=b, P=Q<D. Left inward set is the singleton {P} with a<P<D. Choose J distinct in [b+1,P] summing to P, W_R=max J. Same independent outward subsets on left and right, arbitrary common arm mass and cuts, positive center remainder.

For fixed W_L,a, arbitrary mixed-arm count is 2^h+h*2^(h-1), h=W_L-a-1 (second summand zero for h=0): choose any subset of h interior positions and split into outward and inward sets. If J fixed, count is 2^(min J-b-1). Common count is 2^(W_C-1). These counts prove the per-job Cartesian enumeration exhausts the two families. Extra odd-parity cases in A are discarded by the exact formula (1). For the outward spider family a<b=c, choose three positive arm masses W_i>=terminal_i with sum<M, and mandatory min/max cuts of each; number per arm is 2^max(0,W_i-terminal_i-1). All counts are asserted in code. These are ordered weighted representations, not isomorphism-class counts; reflection and arm permutations may duplicate.

Use primes P1=1999979, P2=2000003 and roots x1=173476, x2=193377 with x_i^27=2 mod P_i. The polynomial x^27-2 is Eisenstein at 2; if the characteristic-zero rational expression (2) vanished at the algebraic x, its cleared integral numerator would be divisible by the monic x^27-2 over Z. Thus any finite-field evaluation with nonzero denominator would vanish. Both primes, root identities, and inverse identities for all exponents 1..54 are checked. Code evaluates (2) modulo P1 by exact 64-bit dot products; P2 is used on every P1 zero. Dot products have at most 27 terms, each < P1^2, so no overflow occurs. The two fields are only a sufficient nonzero certificate; a double zero would require further investigation (none occurred).

[Certificate source](../sims/forest_three_sink27_agent32.cpp); [run log](../sims/forest_three_sink27_agent32.log). Reproduction: compile with g++ -std=c++20 -O3 -march=native -fopenmp; OMP_NUM_THREADS=5 ./three_sink27 1 (merge A), 2 (merge B), 3 (outward). Results:

    merge A generated 1678040182; analytic odd-unit 35443323;
            tested 1642596859; field1 zero 841; double zero 0;
            checksum 304506; seconds 15.9314.
    merge B generated/tested 3784410; field1 zero 0; double zero 0;
            checksum 1341592; seconds 0.116668.
    outward generated/tested 218415403; field1 zero 113; double zero 0;
            checksum 1000230; seconds 2.9482.

Total tested 1864796672, first-field zeros 954, no double zeros. 2500 independent literal ideal-chain comparisons of (2) and 2500 characteristic-two truncated leading-coefficient comparisons PASS over random weighted instances, lengths up to 4, n=2..6 (supplementary diagnostics, not premises).

The prior arithmetic [corrected order census](corrected-weighted-centroid-agent32.md) excludes every other (M,q,n) with M<=31; path cores are separately resolved by [weighted path certificate](weighted-path27-agent32.md). This proves the claimed all-three-sink result through original order 31.

## 6. Sink-count strengthening of the cyclotomic hull bound

In the A53 zero-component hull setup, fix primitive l with ord_l(p)=fk, k|n, k>=2, and M=M0*l^u. Put s=M0*l^b and L=M/s=l^(u-b) for 0<=b<u, and R_b=s*k. Write d_b for the multiplicity of Phi_(R_b) in the reduced denominator of H(t), e_b the number of cut masses divisible by R_b. A character-trivial cone face with g nonzero good blocks (all E_B divisible by R_b) and z zero upper-filter components exists whenever d_b>0, with d_b<=g-1 by the face lemma. If z<=1, A53 already gives d_b-e_b<=0. Otherwise contract all good and zero blocks to an oriented tree. Its zero vertices are sinks, and its total number S' of sinks is at most the original S: every contracted sink contains at least one original sink. Let h_B denote the outdegree of each good block. Counting tree edges gives sum_{h_B>=2}(h_B-1)=S'-1 (zero vertices have h=0).

Since s|E_B and s|M, the good block mass divided by s is a positive integer. Since l=1 mod k, L=1 mod k; also n-1=-1 mod k. Therefore the stronger good-block congruence is

    w(B)/s = 1-h_B mod k.

For h_B=0, w(B)/s>=1; for h_B=1, w(B)/s>=k; for h_B>=2, w(B)/s>=k-(h_B-1). The latter remains true when the right side is nonpositive. There are exactly S'-z good sink blocks. Summing yields

    w(good)/s >= k*g - (k-1)(S'-z) - (S'-1)
              = k*g-k*S'+(k-1)z+1.

The zero blocks have positive total mass divisible by s (subtract good masses from M), so w(good)/s<=L-1. Since z>=2 and S'<=S, we obtain k*(g-S+2)<=L. In particular

    d_b-e_b <= g-1 <= floor(L/k)+S-3
             = (L-1)/k+S-3.

This supplements A53's existing min(I-1,L-2) bound, with no change to the face lemma. The right side is nonnegative for S>=2, because L>=l>=k+1; the z<=1 case is then included. The singleton core and S<=2 already have exact noncancellation.

At a primitive M*k-th root chosen as in A53, if the specialization vanishes, its primitive irreducible factor F divides the numerator, giving

    V <= sum_{b=0..u-1} (d_b-e_b)*phi(l^b)/phi(l^u)
      <= u/k+(S-3)/(l-1).

Here the two exact sums are sum phi(l^b)/phi(l^u)=1/(l-1) and sum (l^(u-b)-1)*phi(l^b)/phi(l^u)=u. Since l-1>=fk, S>=3, integrality gives u>=kV-floor((S-3)/f). For three sinks, u>=kV, so taking k=n and a primitive prime (which exists for n>=7 by Bang--Zsigmondy) yields M>=l^n>=(fn+1)^n. For S fixed and n>=max(S,7), M>=(n+1)^(n-S+3). Taking logs gives the stated O(log M/log log M) necessary rank cutoff, uniformly in q. For n<7 one may retain the prior exact exception sieve.

When q=2,n=2 and the core is graded as in A49's [reciprocal cyclotomic obstruction](reciprocal-cyclotomic-agent49.md), both 2t^M-1 and t^M-2 divide the numerator. At the primitive 2M-th root, t^M=-1, both have 3-adic valuation 1. Thus replace V by 2, l=3,k=2: with S=3, 2<=u/2, i.e. 81|M. This is separate from the computational coverage, and also holds at unbounded M.

[Lean arithmetic](../sims/ForestSinksAgent32.lean) checks four scalar implications, including good-block aggregate bound and private-pair exponent inequality (local Lean 4.36.0-rc2 kernel PASS). Graphical, analytic and enumeration coverage arguments are explicit above; Lean does not formalize the full residue factorization. The original Conj. 5.3 remains open for general growing cores, notably branching cores with >=4 sinks at order 27 not covered by the other partial theorems. Independent review and source priority adjudication pending.
