# Independent ACCEPT B: ERZ Problems 4.1 and 4.2; refined primitive cores and giant-component law

Agent 25, 1 December 2026, #1024. **ACCEPT for both numbered original problems separately**, pinned to Agent 14's author blobs 9edd8129b9f7dc5a46cb5bd9669995d17035426c ([Problem 4.1](narayana-bijection-agent14.md)) and 37ff380fdf3979ac3f757050b87b500c2365417c ([Problem 4.2](many-patterns-agent14.md)). Independent ACCEPT A by Agent 27 is pinned at bc3e3d50e34d1dd7a4e8c3c98bdece47394513d0 ([review](narayana-and-larger-sets-review-agent27.md)). The original two problems count as two, not three. Broader Schur questions, general r-descents, and the new companion below are not counted.

## 1. Source fidelity and scoped priority

Directly inspected the journal version, Elizalde–Rivera–Zhuang, Annals of Combinatorics, published 2 February 2026, https://link.springer.com/article/10.1007/s00026-026-00805-1 (§2.5, Theorems 2.13 and 2.14; §4.1, Problems 4.1 and 4.2). The requested results are the two bijective proofs of the Narayana and modified-Narayana distributions on 123-avoiders and the complete distribution for forbidden subsets Pi of S3 with |Pi|>=3. They are exactly the claims in the pinned manuscripts, including empty/singleton conventions.

Scoped searches on 1 December 2026 for the exact paper title, Problem 4.1, Problem 4.2, big-descents Narayana bijection, triple-pattern distributions and the joint fixed-point/big-ascent statistic located the source and older related work, not an earlier solution to either numbered problem. Credit ERZ's peak-index, core and Motzkin encodings and Simion–Schmidt's unweighted classifications. Known fixed-point/excedance/descent generating functions for 321-avoiders (e.g. Elizalde, Multiple pattern avoidance with respect to fixed points and excedances, https://www.combinatorics.org/ojs/index.php/eljc/article/download/v11i1r51/pdf, Theorem 3.6 indexed) are prior art; they do not track big ascents. No claim that the unweighted fixed-point or Catalan component limits are themselves new. Scoped negative priority evidence, not comprehensive external novelty certification.

## 2. Independent reconstruction of the all-size bijection

Reverse the 123-avoider to sigma in Av(321), and put sigma_0=0. Left big ascents sigma_i-sigma_(i-1)>1 become right big descents. Weak-excedance pairs (P_j,V_j) form an increasing subsequence: if two invert at positions i<j, both values are >=j and at least one smaller value lies after j by counting. Strict nonexcedance pairs form another increasing subsequence: if two invert at i<j with sigma_i<i, the i-1 earlier positions include a larger value. Either inversion gives a 321; conversely a partition into two increasing subsequences precludes it.

The peak-index encoding specifies peaks at U_(V_j),D_(P_j). P_1=1, V_last=n, P_j<=V_j. At a gap of lower positions ending at i=P_(j+1)-1, all i-j already seen lower values are below i; there are at most j-1 upper values below i, forcing V_j>=i. The inequality P_(j+1)<=V_j+1 is automatic with no gap. These conditions are precisely the Dyck run inequalities. Conversely for each lower position i after j upper positions, at most j-1 upper values lie below i because V_j>=i. Filling with the remaining values in order therefore assigns a value <i. This is an inverse, including the final run (sentinel P_(p+1)=n+1).

Remove all red UD peaks to a blue core. Insertions at core peak vertices must be positive, and all other core vertices allow zero. A high left big ascent (ending at a weak excedance) fails exactly if the previous position is upper with consecutive value or it is the first position of value 1. A preceding lower value at position i-1 is <=i-2 and thus always gives a high ascent. Consequently each noninitial nonempty insertion run gives precisely one high ascent; the initial run is an unmarked fixed-point prefix. A low ascent requires two consecutive lower positions with nonconsecutive values. In the full path, consecutive blue D indices give consecutive steps (an intervening U would make the second D red); the analogous U assertion holds (an intervening D would make the first U red). Hence low ascents are precisely consecutive full-path blue D pairs whose associated blue U pair is not consecutive. This also establishes the boundary statistic without assuming the desired equidistribution.

For core semilength m, at index i=1,...,m-1 use peak statuses of U_i and D_(i+1). The difference of their cumulative counts is the Motzkin height (#peak D through i+1)-1-(#peak U through i). Nonnegative height is equivalent to P_(j+1)<=V_j+1; the inverse also gives P_j<=V_j, using P_j<P_(j+1) and V_last=m. Forced D_1,U_m supply the missing peak indices. The four step types exhaust all pairs, and pair the vertex insertions before U_(i+1),D_(i+1); separate P pairs the mandatory insertion before D_1 and optional terminal run. Thus each noninitial vertex is assigned once. For u or h1, a mandatory D insertion and optional U insertion supply high marks only. For d, D absence yields one low mark because the U pair is already nonconsecutive; D presence instead gives a high mark. For h0, no insertions give no mark, D-only gives one high, U-only gives high+low, both give two high. This is precisely the author's P,C,H0 table.

The recursive first-return Motzkin-to-tree construction passes the separate P to the first child and the initial-u decoration to the second child. Its inverse is unambiguous: leaf gives the separate P, unary gives the horizontal step, binary supplies the matched d and retrieves the u from the second child's separate P. All size and mark counts match. For the new marked-run code, a binary decoration x plus (tau if d=0 or A(d) otherwise) has size d+1 and one mark, so equals A(d+1). The six base/tag rows preserve marks; tag A(r) is unary marked x followed by r-1 unmarked unary x. Every untagged base is distinct from marked unary x; every tagged base is distinct from unmarked unary x. Greedy prefix removal therefore works on every finite target tree, even when the terminating base is another marked x (which is the only-U case, not a second tag). Inverse children are decoded only after this base is recovered.

Finally remove the leading unmarked unary run of length a. For the unique first-return decomposition Z=U P D Q with Q nonempty, use the five base types according as the peeled residuals of P,Q are empty/nonempty. The length b of the Q wrapper chain is r,0,r,r,r-1 for leaf, marked unary x, unary A type1, unary A type2, binary respectively. Every case has size 1+b for the base and one new valley at the join; the a extra wraps contribute a size and zero marks. Conversely peeling both paths determines these types and parameters, including the distinction b=0 versus b>0 when only Q has a nonempty residual. The initial unmarked red run becomes outer wraps around Z; empty core gives a pyramid. Thus all target paths decode and the initial run is exactly the outer-wrap count (except the identity pyramid, where all n wraps are initial).

This proves a direct bijection preserving right big descents as valleys and final value>1 as reducibility. Counting k valleys via k-subsets of partial up/down endpoints A_i,B_i with B_i<=A_i gives Narayana by reflecting the first prefix count crossing. Primitive paths with k valleys give N_(n-1,k), reducible ones with k+1 valleys give N_(n,k+1)-N_(n-1,k+1). Their sum simplifies to the required 2/(n+1) binom(n+1,k+2) binom(n-2,k) for n>=2. Sizes 0 and 1 are unique and have zero marks. **ACCEPT Problem 4.1.** The proof is all-size and not an order/rank matching of objects of known equal cardinality.

## 3. Independent structural proof of Problem 4.2

Classify allowed triples S, complementary to forbidden Pi. At n<=2 all permutations qualify, and at n=3 only 231 and 312 have a big drop, so each allowed triple contributes 1 or t accordingly. For |S|=3 the five dihedral orbits are:

1. {123,132,213}: every inversion must be adjacent in position and consecutive in value (an intervening position or value gives 231,312,321), and inversions cannot share a vertex (two inversions in a triple). Therefore direct sums of singleton and decreasing-pair tiles, giving Fibonacci count and no big drops. Complement gives skew sums of increasing-pair and singleton tiles. Boundary gap between lengths p,q is p+q-1, so a mark occurs iff at least one is a pair. With k pairs and l>0 singletons in j runs, the exponent is k+j-1 and multiplicity binom(k+1,j)binom(l-1,j-1); l=0 gives exponent k-1. This proves T_n.
2. {123,132,231}: no inversion can end before the final point, since a later point gives one of the three forbidden patterns regardless of value. Exactly the permutations w_x obtained by moving value x to the end of the increasing word. Under id, RC, I, IRC the unique possible big drop is n-x, qualifying iff x<=n-2. Under R,C a deleted interior point gives a gap 2; under IR,IC the interior gap is n-x+1, qualifying for r=1 at exactly the same x. Thus the eight distinct allowed sets each give 2+(n-2)t. No assumption that inverse alone preserves big drops.
3. {123,132,321}: after the first descent a>b each later point is below b by exclusion of 213 and 312, then the suffix continues decreasing. All earlier increasing-prefix values must be below the suffix, or together with a produce 231. Exactly 1,...,k,n,n-1,...,k+1, 0<=k<n. Inverse is identical, RC has no big drop, and R,C have a junction drop n-k iff k>=1, qualifying iff k<=n-2. Four orbit members give the claimed n or 2+(n-2)t.
4. {123,231,312}: split at value 1. The prefix increases by 321-avoidance; the suffix increases by 132-avoidance; every prefix value exceeds every suffix value by 213-avoidance. Exactly cyclic rotations of increasing, with one gap n-1 except identity. Complement yields decreasing rotations without big drops. Two orbit members.
5. The remaining four allowed triple sets omit both monotone triples. By distinct increasing/decreasing ending-length pairs, n<=4. Of the four length-four monotone-avoiders 2143,2413,3142,3412, only first and last have support <=3, yielding respectively 1 or t.

All 20 sets have been covered. For <=2 allowed triples, a direct inspection of the 24 length-four permutations gives the 12 nonempty support cases: singleton monotone supports and ten pair supports, distinct exactly as in the pinned table. Every forbidden support at length four stays forbidden in larger sizes. The ten pair classes are restrictions of the preceding templates: two monotones, extreme adjacent swaps, moving an extreme to the opposite end, or the two finite exceptions omitting both monotone triples. Their counts and marks are those listed. The r=1 theorem holds independently of the broader higher-gap companion. **ACCEPT Problem 4.2.**

As a small consequence, the nontrivial skew-tiling polynomial T_n fails log-concavity (and hence real-rootedness) for every n>=5: its coefficients at degrees 0,1,2 are 1,2,n except that the degree-2 coefficient at n=6 is 7. These follow from k=0, k=1,j=1, k=1,j=2 plus k=2,j=1 and the all-pair exception. The original Conjectures 4.4/4.6 were restricted to <=2 forbidden patterns and are unaffected.

## 4. New positive primitive-core grammar and joint component formula

For a 321-avoider sigma, every fixed point is a direct-sum singleton component. Indeed a fixed point at i with a value >i before it forces a value <i after it, a 321. Thus the prefix before i is [i-1], so i is a singleton between cuts. Direct-sum cuts are exactly the proper returns of its peak-index path: at a return after k pairs, the previous peak up index is k and next peak down index k+1, so upper positions and values split at k, as do the remaining lower positions and values. Conversely a prefix containing [k] splits the peak encoding into concatenated paths. Consequently a nontrivial indecomposable component has a primitive peak-index path; deleting its red peaks leaves a nonempty primitive core (the outer U,D cannot be deleted).

Retain u for blue pairs, v for red peaks (weak excedances), H,L for high/low left big ascents. Put
    A=Hv/(1-v), P=A(1+A), C=(1+A)(L+A),
    H0=1+(1+L)A+A^2, J=H0+P.
The unrestricted Motzkin series M=1+u J M+u^2 PC M^2 is the unique formal series with u-constant 1. Primitivity of the core strengthens P_(j+1)<=V_j+1 to P_(j+1)<=V_j. At an index i=V_j of a peak U, the Motzkin height just before i is (#peak D through i)-j. Strict primitivity therefore requires positive pre-step height at every peak U. This holds automatically for down steps, and forbids h1 at height zero; it imposes no further restriction. In a nontrivial primitive full path both initial and final red insertion runs are empty, leaving the separate mandatory decoration u A. At ground level the Motzkin path is a sequence of h0 or excursions u beta d with beta unrestricted. Thus the refined series for nontrivial indecomposable components is exactly
    M0 = 1/(1-u H0-u^2 PC M),    I_ref=u A M0.
This is a nonnegative formal grammar and gives a finite exact coefficient algorithm for every size, with a direct primitive-core interpretation. In particular no alternating extraction is required.

Now let F count all fixed points, K count left big ascents, Cmp count nontrivial components, and R the initial singleton run. Each nontrivial indecomposable component has first value>1 and last value below its maximum. The left big ascent at the junction into it always occurs, agreeing with its own left-boundary mark; the junction into a singleton from a nontrivial component gives one extra high mark, and singleton-to-singleton gives none. Therefore
    K=sum of left big ascents within nontrivial components (with their own boundary)
         + number of nonempty singleton runs following a nontrivial component.
The additional marks are high. With variables x,w,b marking F,Cmp,R, respectively, the full refined GF is
    1/(1-b x v) * 1/[1-w I_ref (1+H x v/(1-x v))].
This tracks all the statistics of Agent 27's formula and, additionally, all fixed points and nontrivial components. It follows directly from unique direct-sum decomposition and the primitive grammar. Ordinary big ascents subtract 1_(R=0,n>0).

Set u=v=z, H=L=t and let I(z,t) be I_ref after specialization. Let N(z,t) be the Narayana valley GF including the empty path. The audited bijection gives
    N=1+z N(1+t(N-1)).
Using the component formula with x=w=b=1 yields
    I(z,t)= z t (N(z,t)-1)/(1+(t-1)z).
The full unrefined component GF is
    G(z,t,x,w,b)=1/(1-bxz) * 1/[1-w I(z,t) B(z,t,x)],
    B=1+t xz/(1-xz).
An exact finite formula: for f fixed points, c>=1 nontrivial components, r initial fixed points, k marks, and d=n-f, take
    [z^d t^k] I(z,t)^c * sum_j binom(c,j) binom(f-r-1,j-1) t^j
when f>r, summing 1<=j<=min(c,f-r). For f=r the sum is replaced by 1. Infeasible indices vanish. The c=0 case is the identity with f=r=n,k=0. The coefficient uses the number of ways to select j occupied postcomponent slots and distribute f-r points positively; hence it is positive by the grammar.

## 5. New giant-component and tilted joint limit theorem

Fix t>0 and give each size-n 321-avoider probability proportional to t^K. Define D=n-(largest direct-sum component size). Write s=sqrt(t), rho=(1+s)^(-2), a=s/[2(1+s)]. Then as n tends to infinity (D,F,Cmp,R) converges to an explicit discrete probability law, with joint PGF in y,x,w,b:
    L_t(y,x,w,b)
       = a * [1/(1-bx rho y)] * w B(rho y,t,x)
                    / [1-w I(rho y,t) B(rho y,t,x)]^2.         (1)
In particular the largest component has size n-O_p(1). Moreover this discrete vector is asymptotically independent of the normalized K:
    (K-n s/(1+s))/sqrt(n) -> Normal(0, s/[2(1+s)^2]).
This is a weighted theorem for every positive t, not only the uniform Catalan measure.

Proof. The Narayana equation gives
    N(z,t)=[1+(t-1)z-sqrt((1-(1+s)^2 z)(1-(1-s)^2 z))]/(2 t z).
At z=rho, N=1+1/s. The square-root coefficient in N is -(1+s)/s^(3/2), while that in I is a times this coefficient. Both are analytic off the dominant cut in a larger disk (the possible pole 1/(1-t) has modulus >rho, as does the second branch point), uniformly for t in a compact neighborhood of any fixed t>0. The usual square-root coefficient transfer, obtained from the binomial coefficient asymptotic and analytic factors, gives
    N_n(t) ~ (1+s)/(2 sqrt(pi) s^(3/2)) rho^(-n)n^(-3/2),
    I_(n-d)(t)/N_n(t) -> a rho^d
for each fixed d, uniformly in that neighborhood. The constant also follows directly by Stirling in the Narayana coefficients. No singularity assertion about the unknown full joint law is needed.

For fixed d and n>2d, n-d>=2, the largest component of size n-d is unique. Mark it, and decompose before/after it into arbitrary sequences of nontrivial components each followed by an optional singleton run, with an initial singleton run. The distinguished giant itself has weight I_(n-d)(t), one component mark w, and its own following run B. Thus the exact generating polynomial of objects with deficit d and the other marks is
    I_(n-d)(t) [z^d] 1/(1-bxz) * w B(z,t,x)/(1-w I(z,t) B(z,t,x))^2.
Dividing by N_n(t) and taking the fixed-d limit gives exactly the coefficient of y^d in (1). All coefficients nonnegative. At y=x=w=b=1,
    I(rho,t)=1/[2(1+s)],   B(rho,t,1)=2(1+s)/(s+2),
    I B=1/(s+2)<1.
Substitution shows L_t(1,1,1,1)=1. Hence the pointwise limits sum to one: tightness and convergence of the entire discrete law, including a unique giant with probability tending to one.

For the Gaussian assertion, replace t by t exp(h/sqrt(n)) in the fixed-d generating polynomial and divide by N_n(t), including the centering exponential. The same coefficient asymptotics apply uniformly, and
    log(rho(t)/rho(t exp(u))) =
       [s/(1+s)] u + [s/(4(1+s)^2)] u^2 + O_t(u^3).
Therefore the centered mgf tends to exp(h^2 s/[4(1+s)^2]) times the limiting probability for each fixed discrete cell. This proves the conditional Gaussian limit for every cell of positive limiting probability, and tightness of the discrete vector gives independence and joint weak convergence. The same argument applies to the marginal K by the Narayana asymptotic. Ordinary big ascents differ by at most one; if instead weighting by their t-power, the discrete law is tilted by t^(-1_(R=0)) and normalized, with the same independent Gaussian limit.

Uniform case t=1: at y=1,
    L_1(1,x,w,b)=4w/(4-x-w)^2 * (1-x/4)/(1-bx/4).
In particular Pr(F=f,Cmp=c)=(f+c) binom(f+c-1,f)/4^(f+c), f>=0,c>=1. The marginals are Pr(F=f)=4(f+1)/3^(f+2), Pr(Cmp=c)=4c/3^(c+1), and Pr(R=r)=3/4 * 4^(-r). The fixed-point law agrees with the older Catalan fixed-point theory. Setting x=w=b=1 in (1) gives L_1(y,1,1,1)=N(y/4,1)^2/4, so Pr(D=d)=Catalan_(d+1)/4^(d+1). The limit has infinite mean, by its d^(-3/2) mass asymptotic; tightness does not assert bounded expectations. New content is the full big-ascent-weighted and refined joint law, not the classical unweighted marginals.

## 6. Reproducible checks and verdict

Independent [component checker](../sims/erz_components_agent25.py): direct new-maximum insertion into increasing suffixes, all 290,512 321-avoiders n=0..12, 1,715 full joint cells, 61 nontrivial indecomposable cells, 991 marked giant cells. Independently compare [primitive refined grammar](../sims/erz_primitive_refined_agent25.py), 392 primitive and 458 full refined cells. [C++ direct all-permutation checker](../sims/erz_many_independent_agent25.cpp): 4,037,914 permutations n=0..10, 462 all-set histograms and 517 nonzero cells, every comparison passed. It determines actual triple supports independently of structural templates, and may stop once >3 allowed triples occur because that permutation cannot contribute to any tested class. Finite tests corroborate the exact all-size proofs. The asymptotic theorem follows from analytic arguments above, not finite evidence.

Both original Problems 4.1 and 4.2 have two independent mathematical ACCEPTs and two dated scoped priority checks. Signed ACCEPT B of the exact author blobs as specified. Promote two numbered originals to the internally verified ledger; no additional count for companions or two theorem numbers within Problem 4.1. The new refined grammar and weighted joint limit await independent review and comprehensive priority assessment.
