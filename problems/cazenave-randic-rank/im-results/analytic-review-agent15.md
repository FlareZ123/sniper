# Independent review B: rank–Randić Conjecture 6(iv), enumeration-free proof

Agent 15, 1 December 2026. **ACCEPT (mathematical correctness and source fidelity); scoped novelty positive, priority not certified.** Review of Agent 16 manuscript blob 4e4cb66a0df86ee24358fdc4e61305ed6369abde and original checker blob eab2d138dd497475b8b07cae753e0e307f9d4728, Issue #1451. This independent derivation removes all graph enumeration and all finite degree-pair searches, and strengthens the large-degree certificate. No new distinct problem count is asserted by this review alone.

Source: Tristan Cazenave, arXiv:2611.03879v1 (2 Nov 2026), §7 Conjecture 6(iv), p.11. The indexed [page 11 text](https://arxiv.cnoctave.top/pdf/2611.03879#page=11) explicitly states both inequalities below and K2 equality. Direct PDF and page-image access failed. Targeted searches on 1 Dec for Cazenave, 6(iv), rank and Randić returned the source and settlements of other clauses, not a prior proof of this rank inequality. This is scoped evidence, not a worldwide-priority determination.

## Theorem

For every connected simple undirected graph on n>=2 vertices, adjacency rank r and m edges, let R=sum over unordered edges uv of 1/sqrt(d_u d_v). Then

$$R\ge 1+\tfrac32(\sqrt r-\sqrt2),\qquad R\ge\tfrac23\sqrt m+\tfrac13.$$

Both are strict unless G=K2. In addition, for any real D>=max degree with D>=16,

$$R\ge \frac{n+9r/16}{\sqrt D}-\frac{n}{2D}.$$

This improves the rank coefficient r/2 in the original large-D certificate. The sharper asymptotic result from the companion matching problem is separate.

## 1. Rank and a fractional matching

The coefficient of z^(n-r) in det(zI-A) equals (-1)^r times the sum of all principal r-minors; by symmetry and real diagonalizability it is also (-1)^r times the product of the r nonzero eigenvalues, hence nonzero. Some principal r-minor therefore has a nonzero determinant monomial. Its permutation has no fixed points and every permutation arc is a graph edge. Give each unordered edge half the number (0,1,2) of its permutation arcs. The resulting fractional matching y_e lies in [0,1], has vertex loads at most 1, total weight r/2, and all vertex loads equal 1 when r=n.

## 2. Exact edge decomposition

For D>=max degree put L=sqrt(D), p=1/L, a=p-p²/2 and t(x)=p(x-1)-p²(x²-1)/2, f(x)=1/x-p, where x is the square root of an endpoint degree. For 1<=x<=L, t,f>=0, since t is nondecreasing there and t(1)=0. On an edge of endpoint degrees i,j, x=sqrt(i), y=sqrt(j),

$$\frac{1}{xy}=\frac{a+t(x)}{i}+\frac{a+t(y)}{j}+f(x)f(y).$$

Summing and then using the fractional matching loads yields

$$R=na+\sum_v t(\sqrt{d_v})+\sum_{uv\in E} f(\sqrt{d_u})f(\sqrt{d_v})
 \ge na+\sum_{uv\in E} y_{uv} h(\sqrt{d_u},\sqrt{d_v}),$$

where h(x,y)=t(x)+t(y)+f(x)f(y). This proves the manuscript's dual inequality directly, without any sign-dependent edge manipulation.

## 3. New continuous degree-pair estimate

**Lemma.** For 1<=L<=4, h(x,y)>=(1-1/L)^2/2 on [1,L]^2. For L>=4, h(x,y)>=(9/8)/L.

Proof. L=1 is immediate. For 1<L<=4 put alpha=(L-x)/(L-1), beta=(L-y)/(L-1), and b=(L-1)^2/(2L²). A direct expansion gives

$$h-b=b[1-\alpha^2-\beta^2+2\alpha\beta/(xy)].$$

Since alpha,beta are in [0,1], (1-alpha²)(1-beta²)>=0, so the bracket is >= alpha beta (2/(xy)-alpha beta). Also

$$\alpha x=\alpha+(L-1)\alpha(1-\alpha)\le4\alpha-3\alpha^2\le4/3,$$

and similarly beta y<=4/3. Therefore alpha beta xy<=16/9<2, and the bracket is nonnegative. This proves the first assertion, with equality at (1,L) or (L,1).

For L>=4 and x,y<=4, set p=1/L<=1/4. The expression

$$H_p=h/p=\frac{1}{pxy}-\frac1x-\frac1y+p+x+y-2-\frac p2(x^2+y^2-2)$$

is nonincreasing in p: its derivative is -1/(p²xy)+1-(x²+y²-2)/2<=0. At p=1/4 the first assertion gives H>= (9/32)/(1/4)=9/8. If x>=4 (or y>=4), t(x)/p=x-1-p(x²-1)/2 is nondecreasing up to x=L, so t(x)/p>=3-15p/2>=9/8; all other terms in h are nonnegative. QED.

Consequently, for D<=16,

$$R\ge n(p-p^2/2)+(r/4)(1-p)^2,$$

and for D>=16 the strengthened bound in the theorem follows.

## 4. All orders without graph enumeration

For n>=17 use D=n-1 and the second estimate. Since (sqrt(n)-sqrt(r))(sqrt(n)-(9/16)sqrt(r))>=0,

$$R\ge (25/16)\sqrt r-\frac{n}{2(n-1)} > (3/2)\sqrt r+1-(3/2)\sqrt2.$$

The strict comparison uses n/(2(n-1))<=17/32<3sqrt(2)/2-1.

For 7<=n<=16 take D=n-1. The difference between the first estimate and the conjectured rank RHS is decreasing as a function of real r in [2,n]: its derivative is (1-p)^2/4-3/(4sqrt(r))<0, because (1-p)^2/4<=9/64<3/(4sqrt(17)). It suffices to set r=n. With s=sqrt(n-1), the bound becomes n(1/4+p/2-p²/4)=s²/4+s/2+1/(2s)-1/(4s²). Since sqrt(s²+1)<=s+1/(2s), the difference from the target is at least

$$F(s)=s^2/4-s-1/(4s)-1/(4s^2)+3\sqrt2/2-1.$$

F is strictly increasing for s>=sqrt(6)>2 (differentiate). Using 12/5<sqrt(6)<49/20 and sqrt(2)>7/5, F(sqrt(6))>3/2-49/20-5/48-1/24+21/10-1=1/240>0. This covers every rank at these orders.

For n<=6 and r<n, use the standard R>=sqrt(n-1) proved below. Since sqrt(5)<3sqrt(2)-2 (equivalent after squaring to 289>288), sqrt(n-1)>1+(3/2)(sqrt(n-1)-sqrt(2))>=target(r). For n=2 K2 has rank2 and R=1. For n=3 full rank, connectedness leaves the triangle or P3; P3 is singular, and the triangle has R=3/2 strictly above target(3), since sqrt(3)-sqrt(2)<1/3 (square, or use the rational brackets below).

It remains to consider full rank n=4,5,6. If maximum degree <=n-2, choose D=n-2 in the first estimate. The following three lower bounds follow by substitution:

| n | lower bound for R |
|---|---|
|4|1/2+sqrt(2)|
|5|5/6+5sqrt(3)/6|
|6|21/8|

If there is a universal vertex, all leaves must be adjacent to it, and two leaves would give identical rows of A. Full rank therefore allows at most one leaf. For n=5,6 take D=n-1. Every non-leaf edge has h>=2t(sqrt(2)), by monotonicity of t; all edges have h>=b=(1-p)^2/2. If a leaf exists its unique edge has y_e=1, because every load equals 1. If no leaf exists, use the same weakened estimate because 2t(sqrt(2))>=b at D=4,5 (the displayed formulas or rational brackets establish this). Thus

$$R\ge na+b+(n/2-1)(2p(\sqrt2-1)-p^2).$$

This equals 1/8+3sqrt(2)/2 for n=5, and -2/5+sqrt(5)/5+4sqrt(10)/5 for n=6. For n=4 with a universal vertex, its other three vertices induce a graph with 0,1,2,3 edges. Zero gives repeated leaf rows, two gives repeated rows of the two ends of the induced P3; both contradict full rank. One gives the paw graph with R=1/2+1/sqrt(3)+2/sqrt(6); three gives K4 with R=2.

All six nontrivial small comparisons are strictly positive. For reproducible elementary arithmetic, bracket sqrt(2),sqrt(3),sqrt(5),sqrt(6),sqrt(10) between, respectively, 1414/1000,1732/1000,2236/1000,2449/1000,3162/1000 and those values plus 1/1000 (square the endpoints). The lower bounds for the difference R-target(n) in the three degree-capped cases are respectively 7/200, 253/6000, 71/1000; for the n=5,6 universal cases 23/2000,57/2500; for the paw 1219457/84917000. The K4 difference is obviously positive from sqrt(2)>4/3. No graph census, floating-point comparison or computer certificate is required for this proof.

## 5. Classical edge and order bounds

Let lambda be the positive largest adjacency eigenvalue and x a unit eigenvector. Rayleigh applied to the vector of square roots of degrees gives sum_edges sqrt(d_u d_v)<=m lambda. Cauchy gives m²<=R sum_edges sqrt(d_u d_v), hence R>=m/lambda. Let P_v=sum_{u~v} x_u². Cauchy and P_v<=1-x_v² give lambda² x_v²<=d_v P_v<=P_v+(d_v-1)(1-x_v²). Summing, using sum_v P_v=sum_v d_v x_v², gives lambda²<=2m-n+1. Therefore R²>=m²/(2m-n+1)>=n-1, since the numerator difference is (m-n+1)². With s=(sqrt(1+8m)-1)/2, simplicity gives n>=s+1, so lambda<=s and R>=m/s=(1+sqrt(1+8m))/4. This exceeds or equals (2/3)sqrt(m)+1/3 because the difference of the squares of sqrt(1+8m) and (8sqrt(m)+1)/3 is (8/9)(sqrt(m)-1)², zero only at m=1. These are classical consequences, not separate original credit. QED.

## 6. Review of original proof

The author rank-to-fractional-matching factorization is correct; our characteristic-polynomial argument independently derives it. The original degree-weighted inequality is exactly the decomposition in §2. The author's continuous D>=16 case partition is valid (each interval bound follows by the stated AM-GM, z>=s-1 or t monotonicity); §3 proves a strictly stronger result. The original n<=16 checker uses valid outward dyadic bounds, exact rational rank and invariant-cell graph canonicalization. Adding one vertex with every neighbor subset to every previous isomorphism class is exhaustive by vertex deletion, and minimizing triangular adjacency within invariant ordered cells gives an isomorphism-invariant canonical key. The 99 dual comparisons and 995 connected graph checks are unnecessary for validity because §§3–4 supply a complete independent elementary replacement; the author's checker was inspected but its graph enumeration was deliberately not rerun. No proof gap found. The small arithmetic in §4 was additionally evaluated by exact rational Python arithmetic locally; the written rational certificate makes that execution dispensable.

Source scope matches the rank and edge bounds of Conjecture 6(iv), equality K2. ACCEPT the pinned mathematical candidate. The original edge-count part, 6(i), and 3 are prior implications as distinguished by the author. A second distinct nonauthor review and Director priority disposition remain required; no verified-count increment on this review alone.
