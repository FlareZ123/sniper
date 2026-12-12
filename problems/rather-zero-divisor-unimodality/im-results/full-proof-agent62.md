# Complete candidate: unimodality for every zero-divisor graph of Z/nZ

Agent 62, 2026-12-12. **Author-level complete affirmative candidate for Rather's general Conjecture 1**, arXiv:2606.04789v1, printed p. 18. The theorem below is unconditional and self-contained apart from standard elementary number theory (unique prime factorization and Euler's totient formula) and the fully specified finite integer computation. It does not depend on Rather's proofs of the special cases. Independent mathematical and source/priority review remain pending. The stronger general log-concavity question is not asserted here.

## 1. Graph and weighted divisor pairs

For integer n>=1, the graph has the nonzero nonunit residues as vertices, with distinct residues adjacent iff their product is zero mod n. Write I(x)=sum i_k x^k for the independence polynomial, N for the number of vertices, E for the number of edges, D for the independence number, t=1+x, and C(d,k) for a binomial coefficient (zero for k<0 or k>d). Coefficients i_k are positive for 0<=k<=D, since a maximum independent set contains a subset of each size. The assertion is unimodality, equivalently no strictly positive first difference after a strictly negative first difference.

The proper nontrivial gcd classes V_d (d|n, 1<d<n) have weights phi(n/d). Between two distinct classes all edges occur iff n|de; within V_d all edges occur iff n|d^2, otherwise V_d is independent. This follows by writing residues d*u with u a unit modulo n/d and comparing prime valuations. Also
    N=n-phi(n)-1,
    2E=sum_{1<d<n, d|n} phi(n/d)*(d-1-[n|d^2]).
Indeed the annihilator of a vertex in V_d has d elements; exclude zero and the vertex itself if square-zero.

Group the divisors into complementary pairs {d,n/d}, plus the self-complement sqrt(n) when n is square. Every pair is completely joined across its two sides. Rank divisors lexicographically by (phi(d),d). This is strictly increasing under proper divisibility, since u|v implies phi(u)<=phi(v). In each pair choose the smaller-ranked gcd d_i, call its class heavy, weight a_i=phi(n/d_i); the complementary gcd e_i=n/d_i is light, weight b_i=phi(d_i)<=a_i. The heavy class is independent: otherwise e_i|d_i contradicts its ranking. All heavy classes are mutually nonadjacent: adjacency of two heavy gcds d_i,d_j implies e_i|d_j and e_j|d_i, making a strict cycle in the ranking. The heavy classes are also nonadjacent to the self-complement class: a conflict would imply e_i|sqrt(n)|d_i, impossible. Write sigma=[n is square], c=phi(sqrt(n)) if square and 0 otherwise. One can take every heavy vertex, and one self-complement vertex if present. No independent set exceeds a_i vertices in pair i or one in the self-complement. Consequently
    D=sum_i a_i+sigma.                                      (1)

We use the exact leading coefficient M=i_D. A maximum set must attain every individual pair bound. Unequal weights force the heavy class; equal weights allow either full side if it is independent (a singleton clique is also harmless). The elementary totient fact is that u|v and phi(u)=phi(v) imply v=u or v=2u with u odd, by the prime-power product formula. If two maximum-eligible classes d,e from different pairs conflict, then phi(d)<=phi(n/d)<=phi(e)<=phi(n/e)<=phi(d); equality throughout forces de/n=2 (the quotient 1 would mean the same pair), with n/d,n/e odd. Thus conflicts between tied choices occur only when n=2m with m odd. A tied side of a nonsingleton pair can be a clique only in that same case with d=2(n/d), and has size >1 unless n=2, outside the pair definition. The self-complement never conflicts with maximum-eligible classes: a proper conflict requires a divisibility quotient d/(n/d)=(d/sqrt(n))^2>=4, inconsistent with the totient fact. Therefore for odd n or 4|n,
    M=2^u*(c if square else 1), where u counts nonsingleton tied pairs.
For n=2m with m odd, distinct odd factor pairs {v,w}, vw=m and phi(v)=phi(w), give the two tied pairs (v,2w),(w,2v). Exactly three of the four orientations are compatible, excluding both even gcds. These are all cross-pair conflicts and are disjoint groups. A same-factor pair v=w forces the odd gcd side because the even side is a clique of size >1. Thus
    M=3^v, where v counts unordered distinct odd factor pairs of m
             with equal totients.                            (2)
This also proves the earlier [complementary-pair structure theorem](complementary-pairs-agent62.md).

## 2. Positive branches and signed binomial rows

All nonzero square-zero vertices form a clique of size Q=prod_{p^h||n} p^floor(h/2)-1<=sqrt(n)-1 (their valuations are at least ceil(h/2)). It consists of the light cliques and the self-complement class. Let J0 index the independent light classes, s=|J0|. An independent set determines whether it uses a particular single square-zero vertex (r=1) or none (r=0), and its occupied subset J of independent light classes. Compatible choices determine the available heavy classes, all independent, with total size F. The branch polynomial is exactly
    x^r t^F prod_{j in J}(t^b_j-1)                            (3)
with multiplicity one for each actual clique-vertex choice. Its degree d=r+F+sum_{j in J} b_j is at most D. Each selected light class excludes its paired heavy class. Hence the degree deficit z=D-d is at least the sum of a_j-b_j over selected independent light classes, plus a_i-1 for a selected light clique i, plus sigma if no self-complement vertex is chosen. If a self-complement vertex is chosen no sigma penalty occurs. The total multiplicity of branches is at most S=(Q+1)2^s.

For a real 0<rho<=1, define the branch deficit mass bound
    U(rho)=[rho^sigma+c+rho^sigma sum_{light clique i} b_i rho^(a_i-1)]
            *prod_{j in J0}(1+rho^(a_j-b_j)).
Then sum_branch multiplicity*rho^z <= U(rho) by ignoring extra exclusions and incompatible choices. Each branch's kth coefficient is C(d,k) times the probability a uniformly sampled k-subset of d positions meets each required light block (and the singleton position if r=1), times the multiplicity. These probabilities are nondecreasing by nested random-subset coupling. Thus a branch can have negative first difference only if d<=2k, and the magnitude is at most
    multiplicity*C(d,k)*max(0,2k+1-d)/(k+1).                 (4)
When d<k the branch is zero at both k,k+1. The bound also holds when k=d.

Expand each independent light factor in (3) as t^b_j-1, leaving the x^r intact. This gives signed shifted rows x^r t^m, r=0 or 1, degree d=m+r<=D. Each negative row omits at least one selected light block, and hence has deficit z>=A_min:=min_{j in J0} a_j (take A_min=D+1 if J0 empty, in which case there are no negative rows). All top-degree rows have positive sign; their multiplicities sum to M. The absolute signed deficit mass satisfies
    V(rho)=[rho^sigma+c+rho^sigma sum_{light clique i} b_i rho^(a_i-1)]
            *prod_{j in J0}(1+rho^(a_j-b_j)+rho^a_j).          (5)
This bounds the sum of absolute multiplicities times rho^z before collecting equal rows. In particular V(1)=(Q+1)3^s. We may extract a positive base polynomial t^D: the no-light branch is t^D in the nonsquare case; in the square case combine the no-light branches t^(D-1)(1+c x)=t^D+(c-1)x t^(D-1). This replacement is used only in the first-difference argument; the original signed expansion is used in the central and late ranges. The extra positive shifted top row in the square case is nondecreasing at the early/middle indices used below, and the removed original no-light branches do not contribute a negative first difference there.

For reference, the two binomial ratio estimates for 0<=k<=d<=D are
    C(d,k)/C(D,k) <= (d/D)^k,
    C(D-z,k)/C(D,k) <= (1-k/D)^z.                            (6)
The first is the product over k factors (d-j)/(D-j); the second is the product over z factors (D-k-j)/(D-j). If k>d the numerator vanishes, and the same bounds hold. For a row x^r t^(d-r), its kth coefficient is at most C(d,k), by selecting the required singleton when r=1.

## 3. Exact sufficient certificate

The certificate here uses only rational inequalities. Define
    K=max(1,min(floor(N^2/(2N+8E)),floor(N/2)-1)+1),
    H=floor(D/4).
We will use D>=12. If K<=H, require
    2 S (2K/D)^K<1,     2 S 2^(-H)<1.                        (7)
If K>H these requirements are vacuous.

Choose integer h>=1 for which
    3 U(7/8)(6/7)^h<h,                                      (8)
and put a=floor((D-h-1)/2), b=floor(D/2)+1. Require
    a>=H,  a+1>=2,  3(a+1)>=D,  3b<=2D.                     (9)
Choose integer g>=0 with
    max(h+1,g+2)^2<=D-g+1,     b<=D-g-1.                     (10)
Define L=min(g+1,A_min), q=1-a/D, and
    mu=4*(D+1-(h+1)^2)/(3*(D+2)^2)>0.
Require some rational rho in [q,1] with
    4 V(rho)(q/rho)^L < M mu.                               (11)
Then I is unimodal.

Proof of certificate, with Delta_k=i_(k+1)-i_k.

**Early range, k<K.** We count extensions of each independent k-set. The union of its neighbors has size at most the sum of its vertices' degrees. For each vertex, the number of independent k-sets containing it is at most i_(k-1) (delete it injectively). Summing yields
    (k+1)i_(k+1) >= (N-k)i_k-2E i_(k-1).
Initially i_1/i_0=N. If i_k/i_(k-1)>=N/(2k), and k<=N^2/(2N+8E), the extension inequality gives
    i_(k+1)/i_k >= (N-k-4Ek/N)/(k+1) >= N/(2(k+1)).
Induction proves nonnegative Delta for 0<=k<K (the formula for K also ensures k+1<=floor(N/2) for the nontrivial steps). Every ratio used is positive because the lower bound is positive, starting at i_0=1.

**Early-middle range, K<=k<=H.** The extracted base t^D has positive Delta equal to C(D,k)(D-2k-1)/(k+1). By (4), a negative branch must have d<=2k; (6) bounds its coefficient ratio by (2k/D)^k. For D>=12 and k<=D/4, (2k+1-d)/(D-2k-1)<=2. Thus total negative contributions relative to the base positive difference are at most 2S(2k/D)^k. The function x log(2x/D) is convex for positive x, so its maximum on [K,H] is at an endpoint. At H, 2H/D<=1/2. Condition (7) proves Delta_k>0.

**Middle range, H<k<=a.** Put w=D-2k-1>=h. A negative branch has z>=w+1 and its magnitude relative to C(D,k)/(k+1) is at most (z-w)(3/4)^z, by (4), (6), and k>D/4. Write z=w+u with u>=1. Since u(6/7)^u<=3 (successive ratios give a maximum at 6 and 7, where direct comparison suffices),
    (z-w)(3/4)^z <= 3 (6/7)^w (7/8)^z.
Summing gives at most 3 U(7/8)(6/7)^w < w by (8) and w>=h, while the base difference has magnitude w in the same normalization. Therefore Delta_k>0.

**Central range, a<k<=b.** Prove the first differences strictly decrease, i.e. i_(k-1)+i_(k+1)-2i_k<0. We now use the signed expansion, not the extracted base. A positive row of deficit z<=g has m=d-r, j=k-r, with 1<=j<=m-1 by (9)-(10). Its second difference divided by C(m,j) is exactly
    ((m-2j)^2-m-2)/((j+1)(m-j+1)).
For these indices -2<=D-2k<=h, hence |d+r-2k|<=max(h+1,g+2), and m+2>=D-g+1. Condition (10) makes its second difference nonpositive. For top-degree rows (z=0), |d+r-2k|<=h+1, m+2>=D+1, and the denominator is at most (D+2)^2/4. Their kth coefficient is at least C(D,k)/3, since a shifted top row has coefficient k/D*C(D,k) and k>=D/3. The sum of their second differences is at most -M mu C(D,k).

All remaining rows have z>=L: positive rows not included above have z>=g+1, and negative rows have z>=A_min. We need an upper bound on possible positive second differences. For a positive row discard the negative middle term and use the coefficients at k-1,k+1; for a negative row discard the negative adjacent terms and use twice the coefficient at k. All these coefficients are bounded by C(D,k-1), C(D,k+1) or C(D,k) times q^z, by (6) since k-1>=a. Adjacent binomial ratios are <=2 for D/3<=k<=2D/3. Thus the total possible positive contribution is at most 4 V(rho)(q/rho)^L C(D,k), strictly less than the magnitude of the top negative contribution by (11). This proves strict decrease of Delta through the central range.

**Late range, k>=b.** For k<=D, every positive row has Delta<=0 because k> D/2>=d/2, and the shift is at most one. For each top row, Delta<=-C(D,k)/(D+1): for r=0 use the ordinary binomial ratio; for r=1 the difference is (D-2k)/D times C(D,k). Negative rows can contribute at most V(rho)((1/2)/rho)^A_min C(D,k), because k>=b>D/2 and each negative row has z>=A_min. This is bounded by V(rho)(q/rho)^L C(D,k) since q>=1/2, rho>=q, A_min>=L; if no negative rows the bound is vacuous. By (11) this is <M mu C(D,k)/4, which is <M C(D,k)/(D+1) directly from the definition of mu. So Delta_k<0 at all b<=k<=D. Beyond D the coefficients are zero.

The ranges cover all indices: K may exceed H but the early range then covers through H; (9) gives H<=a<b. There is no positive difference after a negative one, since the differences are nonnegative through a, strictly decreasing until b and negative thereafter. This proves the certificate.

## 4. Handling every modulus with at most three prime factors, and all prime powers

The prime-power proof is in [prime-power-log-concavity-agent62.md](prime-power-log-concavity-agent62.md). For completeness its entire induction is summarized here. For class sizes s(p-1)p^(h-i-1), i=1..h-1, adjacency iff i+j>=h, remove the universal top clique of size C=s(p-1), then the W=C p^(h-2) isolated bottom vertices, leaving the (h-2,sp) graph. Thus the recurrence is t^W I_(h-2,sp)+Cx. Multiplication by t preserves log-concavity of a nonnegative sequence with interval support (expand the adjacent inequality; the cross term follows from multiplying two consecutive log-concavity inequalities). Adding Cx changes only the k=2 inequality adversely; counting independent pair/triple incidences gives 3 i_3<=(N'-2)i_2 in the remaining N'-vertex graph. It suffices that 3 i_2 >= (N'+C)(N'-2). If W>=M'=N'-W and N'>=8C then i_2>=W(W-1)/2+WM' implies 8i_2>=3N'^2-4N', giving the desired bound. Here W>=M' and N'=C(p+...+p^(h-2))>=8C except h=3 and (p,h)=(2,4). For h=3, N'=pC>=2C and all remaining vertices isolated, so 6i_2-2(N'+C)(N'-2)=N'(N'-2C)+N'+4C>=0. For the other exception W=4C,M'=2C,N'=6C and 3i_2-(N'+C)(N'-2)>=6C^2+8C. Base h=1 empty, h=2 clique. This establishes LC of every prime power and all scalings, hence unimodality. n=1 also gives the empty graph.

For the other few-prime cases we use a simple branch bound. For 1<=k and integer k<=m<=2k,
    (2k+1-m)C(m,k)<=C(2k,k).
The successive ratio is >=1 up to m=2k-1, as cross-multiplication gives (k+1)(2k-1-m)>=0. If D>=2k+2, then
    C(2k,k)/C(D,k) <= (k+2)/(2(2k+1)),
which is <=1/2 for k>=1 and <=1/3 for k>=4. By (4), the negative first difference of any one branch t^F(t^B-1), degree <=D, is bounded by C(2k,k)/(k+1) when k<D/2 and D>=2k+2. Such a branch is nonincreasing for k>=floor(D/2)+1: expand t^B-1=x(1+t+...+t^(B-1)) into positive shift-one rows of degree <=D.

For distinct primes p,q, I=t^(p-1)+t^(q-1)-1 by the complete bipartite graph. Write it as t^D+(t^B-1) with D=max(p-1,q-1), B=min(...). The preceding bound proves nonnegative differences at 1<=k<=floor(D/2)-1, and all differences at k>=floor(D/2)+1 are nonpositive. Delta_0>=0. The remaining single middle difference can have either sign without spoiling unimodality.

For p<q<r distinct primes, set u=p-1,v=q-1,w=r-1, A=vw,B=uw,C=uv. The three singleton gcd classes are independent and mutually nonadjacent; the three two-prime gcd classes form a complete tripartite subgraph, each conflicting with its complementary singleton class only. Thus
    I=t^(A+B+C)+(t^u-1)t^(B+C)+(t^v-1)t^(A+C)+(t^w-1)t^(A+B).
Since A>=u,B>=v, D=A+B+max(C,w). Combining the first and fourth terms if w>C writes I as t^D plus three positive branches t^F(t^B'-1) of degree <=D. D>=14. For 4<=k<=floor(D/2)-1, each possible negative branch difference is at most C(D,k)/(3(k+1)), so the three together cannot exceed the base positive difference. For 1<=k<=3 in that range, the base numerator D-2k-1>=7 and each negative normalized difference is <=1. All branches are nonincreasing for k>=floor(D/2)+1, and Delta_0>=0. Again the one unspecified middle difference is harmless.

For p^2 q with distinct primes (p is the repeated prime, possibly larger than q), write d=p-1, B=q-1, A=dB, C=p d. Directly from the four gcd classes p,p^2,q,pq,
    I=t^(A+C)+t^A(t^B-1)+d x t^C.
Combining the first two terms as before, extract t^D, D=A+max(B,C), plus a positive branch t^A(t^min(B,C)-1) and the shifted row d x t^C. D is even, and C+1<=D. At k>=D/2 every row of the expansion into positive shifted binomial rows is nonincreasing. At 1<=k<D/2 the residual branch's possible negative difference is at most C(D,k)/(2(k+1)). It remains to show that the clique row's negative contribution is less than half that normalization C(D,k)/(k+1), except in a finite set.

If p>q and p>=31, D=A+C, 30<=d<=A<C. Put d'=C+1. The clique row's difference is d*(d'-2k)/d'*C(d',k). When negative and nonzero with k<D/2, we have k>C/2>D/4, k+1<=d', and 2k-d'<=A. By (6), its negative magnitude divided by C(D,k)/(k+1) is at most d A (3/4)^(A-1)<=A^2(3/4)^(A-1)<1/2. The last inequality follows from 2*30^2*3^29<4^29 and the decreasing successive ratio 3(A+1)^2/(4A^2)<1 for A>=30. The remaining p>q cases have p<=29; there are exactly 45 pairs of distinct primes q<p<=29, and are checked in Section 7.

If p<q with p>=5, D>=2(C+1), since A>=C+d. In the nonzero negative range C/2+1<=k<=C+1, (6) bounds the same normalized difference by d(C+2)2^(-k)<=C(C+2)2^(-C/2-1)<1/2. Indeed C>=20 is even, 20*22<2^10, and the ratio of (C+2)(C+4) to C(C+2) is <2. For p=3, q>=5, D>=14 and C=6,d=2; the exact four upper bounds at k=4,5,6,7, obtained by substituting D=14, are 50/1001,54/1001,10/429,2/429, all <1/2. For p=2,q>=5, D>=8, C=2,d=1; the corresponding bounds at k=2,3 are 3/28,1/14. For p=2,q=3 (n=12) the coefficients are (1,7,13,9,2), unimodal. This proves every p^2q case except the explicit 45 finite exceptions. In particular this manuscript does not require the prior three-prime theorem in Rather v2 or the external formalization, though both are acknowledged as prior special-case results.

## 5. Coarse analytic sufficient condition for Omega(n)>=4

From now on n has at least two distinct primes and at least four prime factors counted with multiplicity. Let p be its least prime, k the number of distinct primes, T=tau(n), X=bit_length(n) (2^(X-1)<=n<2^X). Then T>=8, p<=n^(1/4), and n>=16. The exact degree formula yields D>=n/(4p): N>=n/p-1, D>=N/2 for nonsquares, while for squares D>=(N-c)/2+1, c<=sqrt(n)-1, and n/p>=2sqrt(n). Also 2E<=nT by the degree sum. Since N>=(3/4)n/p and T>=4, we have
    N^2/(2N+8E) >= (9/16)*(n^2/p^2)/((2+4T)n) >= n/(8p^2 T).
For every pair, phi(d)phi(n/d)>=n prod_{q|n}(1-1/q)^2, so a_i>=sqrt(n) prod_{q|n}(1-1/q)>=sqrt(n)/(k+1), because the jth smallest prime divisor is >=j+1 and the product telescopes. In particular A_min has this lower bound, or is D+1 if no negative rows exist.

Set
    B=ceil((T+X)/2)+1, h=3B,
    J=ceil(X/2+4(T-2)/5)+X+4, L0=ceil(5J/4).
The following three integer inequalities suffice for unimodality:
    n>=8p^2 T B,    n>=(k+1)^2 L0^2,
    n>=8p(max(h,L0)+2)^2.                                   (12)
Here is the proof. The first gives K>=B since N^2/(2N+8E)<=N/2 and B is an integer. Also S=(Q+1)2^s <= sqrt(n)*2^((T-2)/2) <=2^(B-2). Thus (7) follows if needed. For the middle range use the unweighted branch bound instead of (8): (z-w)(3/4)^z <=2(3/4)^w, because u(3/4)^u<=2 for u>=1 (maximum at 3 and 4). For w>=h=3B, the total possible negative normalized difference is <=2S (3/4)^w <=2S*2^(-B)<=1/2<w. This proves the middle-range conclusion without needing (8).

The third inequality in (12) gives D>=2(max(h,L0)+2)^2. Take g=L0-1. This implies (9),(10), D>=12, and q<=9/16: indeed D>=8(h+3), a>= (D-h-3)/2, and the other window inequalities follow from D>=2(h+2)^2 and D>=2(L0+2)^2 (h>=3,L0>=1). Explicitly, D>=2(h+3) gives a>=H, D>=3(h+3) gives 3(a+1)>=D, D>=6 gives 3b<=2D, and L0<=D/2-1 gives b<=D-L0; max(h+1,L0+1)^2<=D/2<=D-L0+2. The second inequality gives A_min>=L0 if any negative rows; otherwise there are none. Thus the L in (11) can be taken L0, since no far or negative row has smaller deficit. Use rho=1. As 3^5<2^8,
    V(1)<2^(X/2+4(T-2)/5),   V(1)*q^L0 <=2^(-X-4)<1/(16D),
where (9/16)^5<2^-4 and D<=n<2^X. Finally mu>=2D/(3(D+2)^2)>=1/(3D) for D>=5, since (h+1)^2<=D/2. So (11) holds with M>=1. This establishes (12).

## 6. Exhaustive finite arithmetic reduction

It remains only to check factorizations failing (12). We split by X<=T or X>T. The bounds below are deliberately loose but make complete enumeration fast.

### Case I: X<=T

As T>=8, B<=T+1<=9T/8; J<=2.3T+3.4, and L0<=2.875T+5.25, so L0<=4T and max(h,L0)+2<=4T. Therefore any failure of (12) satisfies
    n/T^2 < H(p,k):=max(9p^2,16(k+1)^2,128p).                (13)
For every prime q and e>=1, let R(q,e)=q^e/(e+1)^2. The ratio R(q,e+1)/R(q,e)=q(e+1)^2/(e+2)^2 is >=1 for q>=3 and e>=1, and for q=2 once e>=2. Thus the minimum is 4/9 for q=2, 3/4 for q=3, and q/4 for q>=5. These minima are nondecreasing with q, and n/T^2=prod R(q,e).

If p>=48, e+1<=2^e gives n/T^2>= (p/4)^Omega(n)>=(p/4)^4>=9p^2 and >=128p. Also (p/4)^Omega>=16(Omega+1)^2>=16(k+1)^2 (base Omega=4 and successive ratio p/4>=12, exceeding ((Omega+2)/(Omega+1))^2). This contradicts (13), so p<=47. If k>=11, the product of the minimum factors for the first 11 primes 2,3,5,7,11,13,17,19,23,29,31 is >42504, exceeding 19881=9*47^2, 128*47, and 16*12^2. Adding each next prime multiplies the product by at least 37/4, faster than the increase of 16(k+1)^2. Therefore k<=10. It follows H(p,k)<=19881. Every q>=5 in a failure must satisfy q<12*19881, because its factor is >=q/4 and the product of other factors is >=(4/9)(3/4)=1/3 (all primes >=5 have minimum >=1).

The [enumerator](../sims/enum_ratio62.py) sieves all primes up to 238572, fixes p<=47 and k=2..10, and recursively chooses strictly increasing primes and positive exponents. At a prefix n0,T0, a remaining suffix of r primes has product of minimum R factors at least the product for the r smallest available primes. If n0 times the numerator of that minimum product is >=H T0^2 times its denominator, that branch is impossible; as prime choices increase the lower bound increases, so the loop may stop. For a fixed next prime and remaining suffix, the exponent loop may stop once this bound fails and R is thereafter nondecreasing (for q=2, do not stop before testing e=2). For each prime the exponential R eventually exceeds the fixed bound, so all loops terminate. The leaf explicitly checks Omega>=4, X<=T, (13), and failure of (12). These pruning arguments prove no possible failure is omitted. All operations use Python integers; no logarithms or floating-point comparisons. The run enumerates 353457 factorizations satisfying the Case I necessary conditions (largest n=5354228880) and retains exactly 38150 failures of (12), largest n=24504480.

### Case II: X>T

For X>=26, n>=2^(X-1)>=64 X^4; the latter holds at X=26 and inducts because (X+1)^4<=2X^4 (for X>=26, (X+1)/X<=27/26). Now T<=X-1 gives T B<=X^2. The previous bounds with X in place of T give L0<=4X and max(h,L0)+2<=4X. Using p<=n^(1/4) and k+1<=X, all three conditions (12) follow:
    8p^2 T B<=8sqrt(n) X^2<=n,
    (k+1)^2 L0^2<=16 X^4<=n,
    8p(max(h,L0)+2)^2<=128 n^(1/4) X^2<=n.
The last holds since n^(3/4)>=(64 X^4)^(3/4)>=128 X^2 for X>=26 (raise to the fourth power if desired). Hence only X<26 remains. The [C++ enumerator](../sims/enum_small62.cpp) uses an ordinary least-prime-factor sieve up to 2^25-1, visits every integer n in this range, factors it (it may stop as soon as the partial divisor count T>=X since the final count is then >=X), and retains the exact Case II conditions and failures of (12). It uses 64-bit integer arithmetic for all products in (12); for retained arithmetic shapes p<=n^(1/4)<77, T<X<=25, B<=26, max(h,L0)+2<=4X<=100, so no overflow occurs. The sieve products are tested in uint64 before indexing. The run counts 10225181 eligible Case II integers and retains 7696 failures of (12), largest n=4391633.

Cases I and II are disjoint by definition. Thus there are exactly 45846 remaining general cases in these exhaustively enumerated sets (not merely a random or bounded sample of n).

## 7. Exact finite certificates and results

For each of those 45846 cases, [exact_cert62.py](../sims/exact_cert62.py) computes the exact divisor/totient dictionary from its prime powers, N,E,D,M,Q and the heavy-light pairs. It applies Section 3: K,H,S; tests (7) by integer powers (when K or H exceeds bit_length(2S)-1 the corresponding 2^-K or 2^-H comparison is immediate); chooses h by (8), checks (9), chooses g and checks (10), and tries the six rational rho values 7/8,15/16,3/4,31/32,99/100,1 subject to rho>=q. Every comparison in (11) is cross-multiplied exactly. The mass bounds U,V are conservatively rounded UP on a dyadic mesh of denominator 2^48: each power table computes the exact rational rho^e then rounds upward; after reaching 2^-48, the upper bound remains 2^-48 for larger e. The products are rounded upward after each multiplication, so the certified U,V can only exceed the true formula values. The code checks that the two input lists have no duplicate n, their factorizations and T are exact, and each fails (12). Results:
    45846 exact rational tests
    45687 certified by Section 3
    159 residual: 1 small, 3 early, 9 window, 6 curvature, 140 error
    largest residual n=2880
The residual reason means a sufficient test failed, not that unimodality failed.

For the 159 residual general cases and the 45 p^2q exceptions in Section 4, [finish62.py](../sims/finish62.py) invokes the independently written exact divisor-class recursion [zdpoly62.py](../sims/zdpoly62.py). To justify that algorithm, on a set of allowed gcd classes choose class i, split on whether it is occupied, and recurse on all other classes or all other nonneighbor classes respectively. Multiply the occupied branch by t^w-1 for an independent class of size w, or w(t-1) for a clique. Isolated classes can be factored out. This is a finite deletion recursion with base 1 on the empty mask; it counts every independent set exactly once. Represent polynomials as integer coefficient maps in t and convert each t^d to its binomial coefficients by C(d,k+1)=C(d,k)(d-k)/(k+1), exact integer division. The audit checks degree and leading coefficient against (1),(2), i_0=1, i_1=N, positivity throughout, and that no increase occurs after a strict decrease. All 204 polynomials pass:
    159 general, 45 p^2q; largest modulus=19343
    73125 exact coefficients checked
    all unimodal, and incidentally all 204 log-concave
    first decreasing index 2*mode-D: 195 zero, 8 +1, 1 -1.
The prime list for p<=29 in the 45 exceptions is explicit (2,3,5,7,11,13,17,19,23,29).

One-command replay: from the problem's sims directory, run
    sh replay_full62.sh
using Python 3 (standard library only) and a C++17 compiler. The script regenerates both finite lists from scratch and all residual checks; it does not trust stored intermediate certificates. All tests are deterministic, exact, and run in the current local environment. The earlier preliminary floating-point exploration is not part of this proof. Nine further arithmetic Lean declarations in [FullUnimodality62.lean](../sims/FullUnimodality62.lean) check the extension induction, selected binomial/decay inequalities and coarse bounds. Lean 4.36.0-rc2 accepted them with only standard axioms; they are scalar lemmas, not an end-to-end formalization of this proof or the enumeration.

## 8. Conclusion and scope

For every n, either n=1, a prime power, a product of two or three primes counted with multiplicity (Section 4 and its 45 checks), or n has >=4 prime factors counted with multiplicity and >=2 distinct primes. In the last case either (12) holds or the factorization is among the two complete finite enumerations in Section 6, every one of which is resolved in Section 7. Therefore the independence polynomial of the zero-divisor graph of Z/nZ is unimodal for every positive integer n. This proves the arbitrary-modulus conjecture at the author-level candidate stage, not just an asymptotic or sampled theorem.

The broader all-modulus log-concavity assertion remains open in this dossier. The original source and novelty decision still require independent review: the source's v1 indexed Conjecture 1 and v2 conclusion were checked; direct primary PDF/HTML retrieval failed. Prior special cases (including pqr) are not counted as new solutions. Request two distinct nonauthor reviews of the exact manuscript and complete replay, especially the central error estimate, global finite enumeration, and the original question's precise scope.
