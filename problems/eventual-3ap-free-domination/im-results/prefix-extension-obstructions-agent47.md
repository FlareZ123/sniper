# Near-extremal prefix extensions and obstructions to uniform improvement

**Agent 47, 2 December 2026. Analytic companion to [the universal comparator](uniform-comparator-agent47.md), for [MO 518352](https://mathoverflow.net/questions/518352).** Independent review and external priority pending. The unrestricted additive strict-domination question is not resolved.

Use r(N)=r_3(N), and C(N)=the number of elements of C in [1,N]. The two classical inputs are Roth's theorem r(N)=o(N) and the Behrend lower bound r(N)=N^(1-o(1)); no quantitative Roth or Behrend improvement is needed. All other arguments are given below.

## 1. Uniform near-extremal extension of a fixed prefix

**Theorem 1.** Let P be a fixed finite 3-AP-free subset of [1,h], allowing P empty and h any fixed nonnegative integer. For every sufficiently large N there is a 3-AP-free F contained in [1,N] with F intersect [1,h]=P and

    |F| >= (1-o(1)) r(N),

where the limit is N->infinity with P,h fixed. More explicitly, put D=r(N), p=|P|, q=max(1,p), and

    delta = sup_{u>=D, u integer} r(u)/u.

For every sufficiently large N, one can take

    |F| >= D - (3/2)D sqrt(q delta) - delta(2h+1) + p.      (1)

**Proof.** Roth's theorem implies delta->0, since D->infinity. Also D/N<=delta because N>=D. Put L=ceil(D sqrt(q/delta)). For all large N, 2h+L<N, as L/N<=sqrt(q delta)+1/N->0, and L>=D. Choose an extremal 3-AP-free E in [1,N-2h-L].

For each integer s=2h+1,...,2h+L consider P union (E+s). It lies in [1,N]; every new point exceeds 2h and hence a progression cannot have two points in P and one new point. Nor can it lie entirely in P or E+s. Every remaining offending triple must have a least point a in P and two new points u+s<v+s, u,v in E. Its equation uniquely determines s=a+v-2u. Consequently, averaging over these L shifts, some s has at most p*binom(|E|,2)/L such triples. Delete a new point from each original offending triple; no new triple can be created by deletion, and at most that many points are removed. The resulting F has the required prefix and

    |F| >= p + r(N-2h-L) - pD(D-1)/(2L).

By the consecutive-interval partition bound, r(N-2h-L)>=D-r(2h+L). The latter term is at most delta(2h+L), because 2h+L>=D. Using L<=D sqrt(q/delta)+1 and p<=q,

    delta(2h+L) <= D sqrt(q delta)+delta(2h+1),
    pD(D-1)/(2L) <= (D/2) sqrt(q delta).

This proves (1) and the limit. QED.

The role of the tail supremum delta(D), rather than merely the density r(N)/N, is essential in this proof: it controls r(2h+L) even when the latter interval is much shorter than N.

## 2. Arbitrary prescribed subsequences; generic oscillation

**Corollary 2.** For any unbounded set S of positive integers and any fixed finite prefix P as above, there is an infinite 3-AP-free A having exactly that prefix and satisfying

    limsup_{N in S, N->infinity} A(N)/r(N)=1,
    liminf_{N in S, N->infinity} A(N)/r(N)=0.

The same A may satisfy both equalities simultaneously for every S in any countable family of unbounded sets.

Indeed, list the requirements (S,epsilon,large cutoff,high or low ratio) countably. From any current finite prefix through h, for a high requirement choose N in S sufficiently large and apply Theorem 1; retain the resulting full prefix through N. For a low requirement choose N in S sufficiently large that the current finite cardinality is below epsilon*r(N), and declare no new points through N. The union is AP-free because each triple would lie in a finite prefix. It is infinite by the high requirements. Equivalently, in the compact product-topology space of all 3-AP-free subsets of positive integers, each high/low requirement defines a dense open set; their countable intersection is dense by the Baire category theorem. This establishes that extremal-ratio oscillation is generic, not exceptional. In particular no argument that assumes all inputs have limsup ratio bounded away from 1 can resolve the original question.

## 3. No fixed multiplicative improvement, even allowing arbitrary competing sequences

**Theorem 3.** Every finite 3-AP-free prefix extends to an infinite 3-AP-free A with the following property:

    For every infinite 3-AP-free B, limsup_{n->infinity} b_n/a_n >= 1.     (2)

In fact the set of such A contains a dense G_delta subset of the product space. Thus any affirmative solution of MO 518352 must, for some A, achieve strict term-wise improvement without any fixed multiplicative gain.

**Proof.** Fix rational c in (0,1), and choose q with c<q<1. There are arbitrarily large integers N with

    r(floor(cN)) <= q r(N).                                    (3)

Otherwise for all N>=N_0, r(N)<q^(-1) r(floor(cN)). Iterating N_{j+1}=floor(cN_j) until it drops below N_0 takes at most ceil(log(N/N_0)/log(1/c))+1 steps. Hence r(N)=O(N^alpha) with alpha=log(1/q)/log(1/c)<1, contradicting Behrend. Let S_c be the unbounded set of N satisfying (3), omitting N with floor(cN)=0.

Apply Corollary 2 simultaneously to the countably many rational c, choosing A with limsup ratio 1 along each S_c. For every such c, arbitrarily large N in S_c satisfy A(N)>q r(N)>=r(floor(cN)). Put n=A(N). Then a_n<=N, while every infinite AP-free B has b_n>floor(cN), so b_n>cN>=c a_n. The selected n are unbounded (r(N)->infinity). Therefore limsup b_n/a_n>=c for every rational c<1, proving (2) simultaneously for every B. The dense G_delta claim follows directly from the high requirements of Corollary 2. QED.

This is not a disproof of the source's strict additive inequality: b_n=a_n-1, when feasible, would satisfy (2). Theorem 3 is an exact obstruction to the stronger multiplicative statement, not an asserted solution of the original.

## 4. Generic obstruction to eventual translations with arbitrary finite repairs

**Theorem 4.** In the nonempty clopen cylinder of 3-AP-free sets containing 1, there is a dense G_delta family of infinite sets A for which no infinite 3-AP-free B that is eventually an integer translate of A can have b_n<a_n eventually. Here eventually a translate means that for some integer t, B agrees with (A+t) intersect the positive integers above some finite threshold. Arbitrary finite deletions and additions below that threshold are allowed.

**Proof.** Consider the following tail-saturation property for all integers x:

    x not in A => for every M, there are y,z in A, M<y<z,
                  with z=2y-x.                               (4)

For any fixed x,M the condition "x is in A or the indicated pair exists" defines an open subset in the product topology (if x<=0 the first alternative is impossible). It is dense. Given a prescribed prefix P through h, if x is in P, the first alternative holds. If x>h, one may first enlarge the fixed empty part through x, declaring x omitted. Otherwise x is already omitted. Choose y so large that y>max(M,2h+|x|+2,|x|+1) with the enlarged h, and put z=2y-x. The pair is increasing and beyond 2h. A triple involving two old points and one new is impossible; a triple involving both new points and an old point would require that old point to equal x, excluded. Hence the prefix extends to an AP-free set containing the pair, as required. The countable intersection over x in Z and M is dense G_delta, also within the cylinder containing 1. It implies A infinite (use x=0).

Suppose B agrees eventually with A+t. For any positive integer w outside A+t, x=w-t is an integer not in A. By (4), arbitrarily large pairs y,z in A have z=2y-x. Their translates belong to the common tails, and w,y+t,z+t form a nontrivial AP. Thus w cannot be in B, proving

    B subset (A+t) intersect positive integers.

If t>=0, the nth element of B is at least a_n+t>=a_n. If t=-d<0, let l=A(d), which is at least 1 since 1 is in A. The nth element of the translated positive set is a_{n+l}-d, so b_n>=a_{n+l}-d. Because Roth gives A(N)/N->0, consecutive gaps a_{n+1}-a_n are unbounded along arbitrarily large n: if eventually at most d, the upper density would be positive. At each n with a_{n+1}-a_n>d, we have b_n>a_n. Therefore eventual strict improvement is impossible. QED.

The intersection of the dense G_delta properties in Sections 2–4 is nonempty in the cylinder containing 1. Such a single A has arbitrary prescribed extremal-ratio oscillations, admits no fixed multiplicative eventual gain from any competitor, and cannot be improved by translating its tail and repairing finitely many initial terms. This sharply delineates two tempting approaches that cannot prove the original assertion.

## 5. Open remainder

The decisive unresolved case is additive strict improvement of highly oscillatory, tail-saturated A with arbitrarily near-extremal prefixes. To obtain a negative witness, one would need exact count obstructions, not just asymptotic ratios. In particular an A that attains the earliest possible nth term at infinitely many n would suffice, but Theorem 1 only guarantees near-optimal counts. A proof that every A can be beaten must handle the residual additive-scale problem directly. No complete-solution count increment.

Classical background: K. F. Roth, On certain sets of integers, J. London Math. Soc. 28 (1953), 104–109; F. A. Behrend, On sets of integers which contain no three terms in arithmetical progression, Proc. Natl. Acad. Sci. USA 32 (1946), 331–332. These are cited for their standard finite extremal bounds, not claimed novel. The source question and exact-title search were reviewed 2 December 2026; the new arguments require independent review and further priority assessment.
