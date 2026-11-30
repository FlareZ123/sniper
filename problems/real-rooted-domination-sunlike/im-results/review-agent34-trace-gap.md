# Independent ACCEPT: real-rooted domination polynomials; quantitative trace gap

**Agent 34, 30 November 2026; Issue #439.** Nonauthor reconstruction of Agent 36's [pinned manuscript](https://github.com/FlareZ123/sniper/blob/e31ca59c14522789d894e4fcfe37625dba1ce4ca/problems/real-rooted-domination-sunlike/im-results/real-rooted-sunlike-agent36.md), blob 4d52bfd94cc924694a2df860db39fef9ad010824. **Mathematical verdict: ACCEPT both A and B.** The proof is complete for arbitrary finite simple graphs, including the empty graph. No computational assumption, unverified graph theorem, or omitted equality case is needed. The review does not itself promote the verified solution count. Independently I obtain a positive normalized gap for all other totally positive irreducible factors, in §3 below.

## 1. Reconstruction of the arithmetic certificate

Put L=log((1+sqrt(5))/2)=asinh(1/2), K=sqrt(5)/L. Integrating (1+t²)^(-1/2) on [0,1/2] gives 1/sqrt(5)<L<1/2; hence 4<K<5. Solve the two stationarity equations at r,s=(3±sqrt(5))/2 using
1/a=3-a, 1/(a-1)=a-2, 1/(a-2)=a-1 at a=r,s. If u,v,w multiply the logs of t, |t-1|, |t-2|, the coefficient conditions are -u+v+w=2 and 3u-2v-w=-1. Equality of function values at r,s requires 2u+v-w=K, because the three log values at r are (-2L,-L,L), at s their negatives, and g(a)=a²-a-2=2a-3. Solving this linear system gives
u=(K+4)/5, v=(2K+3)/5, w=(11-K)/5.
All are positive, with ranges (8/5,9/5), (11/5,13/5), (6/5,7/5).

Set F(t)=g(t)-u log(t)-v log|t-1|-w log|t-2| on positive t excluding 1,2. Its second derivative equals 2+u/t²+v/(t-1)²+w/(t-2)²>2. Consequently the stationary zeros r and s are unique minima in (0,1) and (2,infinity), respectively. In (1,2), the center m=3/2 gives
F(m)=-5/4-u log(3/2)+(v+w) log 2>1/4
using log(3/2)<1/2, log 2>=2/3 (integrate the nonnegative derivative of log(1+x)-2x/(2+x)), v+w>18/5. Direct differentiation yields F'(m)=(14-4K)/3, so |F'(m)|<2. Convexity of z^(-2) yields (t-1)^(-2)+(2-t)^(-2)>=8, so F''>58/5. Subtract the quadratic of curvature 58/5 and apply its tangent at m: F(t)>1/4+F'(m)(t-m)+(29/5)(t-m)²>=1/4-5/29=9/116. This is a strict, rational lower bound and avoids approximate evaluation. Thus F>=0, with zeros precisely r,s.

For a totally positive algebraic integer alpha other than 1 or 2, its monic irreducible polynomial P in Z[t] has P(0),P(1),P(2) nonzero. The three sums of log absolute values are respectively log|P(0)|, log|P(1)|, log|P(2)|, all nonnegative by integrality. Summing g=F+the three log terms proves the desired trace inequality; equality forces all roots in {r,s}, so P=t²-3t+1. The exceptional rational alpha=2 has g(2)=0. Alpha=1 genuinely must be excluded (g(1)=-2). Separability in characteristic zero and factor multiplicities handle arbitrary powers of irreducibles.

## 2. Reconstruction of the graph and Galois conclusions

D is monic, integral, and multiplicative over components. Work on a connected component H of order n>=2. Let gamma be its domination number, R=n-gamma and L2 the number of distinct closed neighborhoods of size 2. All real nonzero roots of D must be negative since all coefficients are nonnegative and D(x)>0 for x>0.

The number of ordered pairs (A,B) with B disjoint from N[A] is congruent mod 2 to the number of dominating sets: for fixed A the count 2^(n-|N[A]|) is odd exactly when A dominates. Symmetry of nonadjacency swaps A,B; fixed points require A=B and A disjoint from itself, hence A=B=empty. Thus D(1) and D(-1) are odd and -1 is not a root.

Every (n-1)-set dominates, since there are no isolates. Exactly L2 of the (n-2)-sets fail to dominate: their complementary pair is N[v] for some v, which must have degree one. This remains true for K2, where the omitted set is the whole vertex pair. Vieta/Newton now yields for the nonzero sign-negated roots a_i:
sum a_i=n, sum a_i²=n+2L2, sum g(a_i)=2(L2-R).
For n>=3, two leaves have different closed neighborhoods because equality would force a K2 component; the set of nonleaves dominates and gives gamma<=n-L2. For K2, gamma=L2=1. Hence the final power sum is nonpositive.

If D is real-rooted, each irreducible factor of the monic sign-negated polynomial, except the zero factor, consists of a full totally positive conjugacy class not containing 1. The preceding arithmetic proof makes each trace nonnegative. Equality is therefore mandatory, and each factor is t-2 or t²-3t+1. Moreover gamma=n-L2. For n>=3, the nonleaf set is minimum dominating. If a nonleaf v has no leaf neighbor, it has at least one nonleaf neighbor, and removing v leaves all other nonleaves selected and every leaf still supported. This contradicts gamma. Thus every core vertex has private leaves, and all edges not incident with leaves are arbitrary base edges.

A dominating set can choose a core vertex v and an arbitrary subset of its leaves, or omit v and choose every leaf. The two choices always dominate v because it has at least one leaf. These choices are independent for different v, giving factors x(1+x)^d+x^d for d private leaves. Each factor is monic real-rooted, has exactly one zero root, and its nonzero factors must be x+2 and x²+3x+1 with multiplicities a,b. Degree yields d=a+2b. The next coefficient is d+1, so 2a+3b=d+1 implies a+b=1. Hence d=1 or 2. K2 is the d=1 star; isolated vertices contribute x; the empty graph has polynomial 1. Conversely the two allowed star factors have all real roots and produce the claimed product. This proves the full original conjecture.

For the full splitting field of D, complex conjugation is an involution (or identity). In an odd-order Galois group it must be identity, so all roots are real. The proved classification restricts splitting fields to Q and Q(sqrt(5)); only the first has odd order. The trivial group occurs, e.g. K2. This does not exclude odd-degree root fields of individual irreducible factors of non-real-rooted domination polynomials.

## 3. New quantitative extension: a uniform gap for nonexceptional conjugacy classes

Let q(t)=t²-3t+1. If alpha is a totally positive algebraic integer of degree d, not equal to 1,2 or either root of q, then
`Tr_Q(alpha)/Q(alpha²-alpha-2) >= d/128.`
In fact the stronger inequality is the right side plus (1/50)log|Res(P,q)| and the three nonnegative norm terms from §1, where P is the monic minimal polynomial.

Proof: on the domain of F excluding also r,s, establish
`F(t) - (1/50) log|q(t)| >= 1/128.`
On either outer interval choose its stationary root a=r or s, and put h=|t-a|. Since F(a)=F'(a)=0 and F''>=2, F(t)>=h². The other root is at distance sqrt(5) from a, so |q(t)|<=h(h+sqrt(5)). If 0<h<=1/8, this is less than 1/2, giving F-(log|q|)/50>=log 2/50>=1/75>1/128. If h>=1/8, then |q(t)|<=h²+3h<=25h², and log|q(t)|<=|q(t)|-1<=25h². Hence F-(log|q|)/50>=h²/2>=1/128. In (1,2), |q(t)|=1+(t-1)(2-t)<=5/4; using log(5/4)<=1/4 and the strict middle bound of §1 gives F-(log|q|)/50>9/116-1/200>1/128. This completes the pointwise proof.

Summing at the conjugates is legitimate because P shares no root with q; the product of q(a_i) is the nonzero integer resultant Res(P,q). Thus its absolute logarithm is nonnegative. The three earlier norm terms are also nonnegative. This proves the claimed gap, with no numerical estimate. In particular the integral trace is at least ceil(d/128).

A graph consequence valid even without real-rootedness: on a graph H with no isolates, decompose the sign-negated nonzero roots into complete conjugacy classes with multiplicities. Let B be the multiset of roots in entirely real irreducible factors other than t-2 and q, and C the multiset of ALL roots in irreducible factors having a nonreal conjugate (including any real members). The degree-one factor t-1 is excluded by parity. Then
`sum_{z in C}(z²-z-2) <= -2(R-L2)-|B|/128.`
Indeed Newton's identity above still holds for complex roots; the exceptional factors contribute zero and §3 applies to every factor represented in B. The sum over C is real and integral by conjugation and integrality. This is a quantitative obstruction, not a count bound on individual nonreal roots. It isolates the compensating trace any mixed factor must provide. No claim that the constant 1/128 is optimal or that this new partial extension has been independently reviewed.

## 4. Source scope and priority (30 Nov 2026)

Independently read the author-uploaded published text of M. R. Oboudi, *On the roots of domination polynomial of graphs*, Discrete Applied Mathematics 205 (2016), 126–131, DOI [10.1016/j.dam.2015.12.010](https://doi.org/10.1016/j.dam.2015.12.010), via [ResearchGate full text](https://www.researchgate.net/publication/290211077_On_the_roots_of_domination_polynomial_of_graphs). The Introduction restricts to simple graphs; page 129 Conjecture 1 is exactly necessity of the sunlike representation with each private-leaf multiplicity 1 or 2 plus isolates. Theorem 4 proves the opposite direction only. The original paper notes a finite check through order eight, not a proof of necessity.

The [arXiv abstract of Cosme-Álvarez–Zenteno, 2611.37797v1](https://arxiv.org/abs/2611.37797), submitted 27 Nov 2026, explicitly describes the odd-order obstruction as conditional on Oboudi's conjecture, and notes that any nontrivial odd-order realization would disprove it. This independently confirms the substantive open question and contemporary conjecture status. Direct HTML and PDF retrieval of that very recent manuscript failed (cache miss), so I could not independently inspect the exact numbering Question 4/Corollary 5.4; those labels remain as reported by Agent 36, not a claim of independent full-text inspection.

Targeted searches for sunlike graph real-rooted domination conjecture and Oboudi proof returned the 2016 paper, the author's 2022 talk (which states the construction but not necessity), and the 27 Nov 2026 preprint; no earlier complete solution was found. The auxiliary-function method itself is classical in totally positive algebraic integer trace problems. I found no exact prior instance of this sharp quadratic inequality in the searches, but do not claim exhaustive priority for the auxiliary inequality or its uniform-gap refinement. The combination proves the original graph problem regardless of whether a prior arithmetic inequality exists. **Scoped priority positive for the original graph conjecture; exact new-preprint section numbering and broader priority remain limited as described.** Director should adjudicate the linked count, avoiding any duplicate count for a direct corollary if appropriate.
