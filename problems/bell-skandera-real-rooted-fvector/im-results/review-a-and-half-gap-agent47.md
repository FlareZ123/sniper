# Independent review A47 and uniform half-gap proof of Bell–Skandera Q1.1

**Verdict (6 December 2026): ACCEPT the original affirmative conclusion.** Independent nonauthor review of Agent48's frozen manuscript [full-conjecture-agent48.md](full-conjecture-agent48.md), Git blob 2238aa379cc2e24c7cde9bbe43d484684547d79b, with a second complete derivation, a sharper universal binomial lemma, a smaller analytic cutoff and independently implemented exact finite check. Agent26's independent B report [review-b-agent26.md](review-b-agent26.md), blob e6b3084627a2ee906b8ace652188798a697000bb, has already independently replayed the author's exact d=3–999 checkers. This review does not reuse either checker; it proves the same original statement by a stricter domain and independently tests every remaining degree. Both reviews concern the unrestricted f-vector question, not the stronger balanced question. No external peer review is implied.

## Statement and source fidelity

Bell and Skandera, "Multicomplexes and polynomials with real zeros", Discrete Math. 307 (2007), 668–682, DOI [10.1016/j.disc.2006.07.020](https://doi.org/10.1016/j.disc.2006.07.020), [authors' preprint](https://www.lehigh.edu/~mas906/papers/logc.pdf), Question 1.1 on p.1 and Conjecture 4.1: every real-rooted polynomial of constant coefficient 1 and nonnegative integer coefficients is the face polynomial of a simplicial complex. The nonconstant polynomial has all roots strictly negative, hence every coefficient is positive. We checked the original PDF text and images of pp.1,15; Theorem 2.2 is the Kruskal–Katona criterion, and Theorem 4.10 supplies the strict totally-positive trace bound 1.7719 with five exceptional irreducibles of degrees at most 4. No monicity or root-size restriction is added to the original f-polynomial.

Write f(t)=sum a_j t^j, degree d, a_0=1. Gauss's lemma allows factorization over the integers into factors each with constant 1: the constants are integer units, and every root is negative, so each normalized factor has positive coefficients. Products of face polynomials are face polynomials of joins on disjoint vertex sets. It suffices to treat irreducible f; degree 0 is trivial. Write f=prod(1+alpha_v t), where alpha_v>0 are the distinct roots of the monic integer irreducible P(x)=x^d f(-1/x), and N=a_d=prod alpha_v is a positive integer. Put B_j=binom(d,j), A_j=a_j/B_j. Newton's inequalities imply log-concavity of A_j, and A_j>=N^(j/d)>=1. For i in 1,...,d-1, k=d-i, a=a_i, b=a_(i+1), r=A_(i+1)/A_i=(i+1)b/(ka), they give r^i<=A_i and r^(i-1)<=A_i/A_1. By the source's Smyth bound, A_1>=T/d, with T=floor(17719d/10000)+1 for d>=5 and T=d otherwise. For d>=5 all interior A_j>=T/d: if N>=2, log-concavity between j=1 and j=d suffices since T/d<=2; if N=1, apply the trace bound to the monic integral reciprocal of P to get A_(d-1)>=T/d and interpolate. For i=1, Newton and a_1>=d give a_2<=a_1^2(d-1)/(2d)<=binom(a_1,2). Thus only ranks i>=2 need attention, and d<=2 is settled.

For a positive integer a use its unique binomial expansion a=binom(m,i)+sum_{j<i, occupied}binom(j+g_j,j), m>=i, with decreasing upper indices when ranks decrease and no gaps in occupied ranks. Here h=m-i, 0<=g_j<=h. Kruskal–Katona's maximum extension count is K_i(a)=binom(m,i+1)+sum_{j<i, occupied}binom(j+g_j,j+1). The source's criterion is b<=K_i(a) at every adjacent rank; a violation means b>=K_i(a)+1.

## 1. Universal strengthened KK gap (new, unbounded, Lean kernel checked)

For every i>=1, h=m-i>=0 and every such expansion, in fact for arbitrary independent choices of lower digits with gaps in [0,h],

    2(i+1) K_i(a) - (2h-1)a >= h+1.                    (H)

This implies the strict uniform ratio (i+1)K_i(a)/a > h-1/2. Agent76 and Agent48 used the weaker universal h-1 inequality; the author's checker tested the h-1/2 bound individually by affine support. The following proof requires no finite test of this bound.

For an occupied lower rank j=r>=1 let g be its gap, t=h-g, A=binom(r+g,r), L=binom(r+g,r+1), B=binom(r+g-1,r-1). The identities (r+1)L=gA, (r+g)B=rA hold even at g=0. Pascal's identity, iterated with monotonicity of B in g, gives

    binom(r+g+t,r+1) >= L+tA+binom(t,2)B.

If t=0 then (2h-1)A-2(r+2)L=-A-2L<=L. If t=x+1>=1, we claim xA<=2L+binom(x+1,2)B. After multiplying by positive denominators and canceling A, this is equivalent to

    2(r+g)(r+1)x <= 4g(r+g)+r(r+1)x(x+1).

For x=0 it is immediate. For x=1 the RHS-minus-LHS is 2g(2g+r-1)>=0. For x>=2, four times the difference is

    (r+1)x[4r(x-1)-(r+1)x] + [4g-(r+1)x]^2 + 16rg >= 0,

since the bracket equals 2r(x-2)+(r-1)x. Consequently

    (2h-1)A-2(r+2)L = (2t-1)A-2L
        <= tA+binom(t,2)B <= binom(r+h,r+1).

For a missing rank its contribution is zero. Since i+1>=r+2, summing over all lower ranks bounds their total signed contribution by sum_{r=1}^{i-1}binom(r+h,r+1)=binom(i+h,i)-(h+1) (hockey stick, also h=0). The leading contribution to (2h-1)a-2(i+1)K_i(a) is exactly -binom(m,i). This proves (H).

Formalization: [BellHalfGap47.lean](../sims/BellHalfGap47.lean), blob bc012b6dc47d1410f2f46d11851cbd1b6b9d2096, local Lean 4.36.0-rc2, only Std. The Pascal recursion B(j,g)=binom(j+g,j) is identified by the defining recursion and boundary values. A(j,g)=B(j+1,g), K(j,g)=0 for g=0 and B(j+2,g-1) otherwise. With n+1=i and an arbitrary option-valued digit function f satisfying each occupied lower gap <=h, the theorem uniform_half_gap is literally ((2h-1)totalA)+(h+1)<=2(n+2)totalK over Int. No monotonicity assumption on digits, no finite degree bound. Scalar, absorb, local_half, uniform_half_gap all kernel PASS; #print axioms reports only standard propext, Classical.choice, Quot.sound. This is a formal proof of the complete discrete estimate, not a Lean formalization of the entire analytic/finite/combinatorial original.

## 2. Pairing lower bound and tighter finite localization

Reconstruct A76's discriminant argument. Let c=sqrt(5)/2. Over uniformly chosen unordered pairs {u,v}, the geometric mean of (alpha_u-alpha_v)^2 is at least 1 by the nonzero integer discriminant. The geometric mean of 4 alpha_u alpha_v is 4N^(2/d)>=4. The geometric mean of sums of positive lists is at least the sum of their geometric means: divide each by its GM and use weighted AM-GM coordinatewise. Therefore the GM of (alpha_u+alpha_v)/2 is at least c. Choose uniformly min(i,k) disjoint unordered pairs, then one root from each pair and, if i>k, all 2i-d unpaired roots. The resulting i-subset is uniform by permutation symmetry; conditional average of its product is the product of the pair means times any unpaired roots. AM>=GM over the pairings, and the GM of the unpaired product is N^((2i-d)/d)>=1 when i>k. Thus A_i>=c^min(i,k).

In a violating rank write m=d+e-1 (m>=d follows from a>=B_i), h=k+e-1, e>=1. Since a<binom(d+e,i), AM-GM gives A_i^(1/i)<1+(e/i)sum_{s=1}^i 1/(k+s). Combining Newton, violation and (H) gives

    k+e-3/2 < kr < k+e q,  q=(k/i)sum_{s=1}^i 1/(k+s);
    e(1-q)<3/2,       e<3d/(i+1).                         (L)

The last implication uses 1-q=(1/i)sum s/(k+s)>=(i+1)/(2d). For i<=d/2, c^i<=A_i<(1+e/(k+1))^i, whence e>(c-1)(k+1) and i+1<6/(c-1)<51 (c>19/17). Hence i<=49. For i>d/2, (L) gives e<=5, and

    c^k <= A_i < binom(d+e,i)/binom(d,i)
               = prod_{l=1}^e (d+l)/(k+l) <= ((d+e)/(k+1))^e.  (D)

Also q<=(k/i)log(d/k) by integrating 1/x on [k,d]. These are necessary restrictions, not empirical coefficient caps.

## 3. Reciprocal saddlepoint inequality (independent reconstruction of A48)

Let beta_v=1/alpha_v and R=a/b=e_k(beta)/e_(k-1)(beta)>0. Weight each (k-1)-subset S by its product of beta_v and normalize. Double-counting k-subsets gives E[sum_{v outside S} beta_v]=kR. With c_j the elementary symmetric sums after deleting beta_v, Newton gives c_k c_(k-2)<=c_(k-1)^2, so R=(c_k+beta_v c_(k-1))/(c_(k-1)+beta_v c_(k-2))<=c_(k-1)/c_(k-2) for k>=2. Thus Pr(v outside S)>=R/(R+beta_v), also immediate for k=1, and sum beta_v/(R+beta_v)<=k.

For x>0, x!=1 the elementary bound

    x >= 11/8 + (3/4) log(x|x-1|)                             (E)

holds: the two minima of x-(3/4)log(x|x-1|) are at (5+-sqrt(13))/4. The smaller lies in (1/3,3/8), where its value exceeds 1/3+(3/4)log(64/15)>11/8 (log lower bound 2[t+t^3/3]>25/18 with t=49/79). The larger lies in (43/20,13/6), giving value greater than 43/20-(3/4)log(91/36)>43/20-3/4>11/8 (91/36<exp(1)).

Set z_v=(R+1)beta_v/(R+beta_v). Irreducibility for d>=2 ensures beta_v!=1 (P(1)!=0), hence z_v!=1. Sum (E) over v; sum z_v<=k(R+1), z_v=(1+1/R)beta_v/(1+beta_v/R), z_v-1=(beta_v-1)/(1+beta_v/R). Norms prod beta=1/N, prod |beta-1|=|P(1)|/N>=1/N. It follows that

    k(R+1) >= 11d/8 + (3d/4)log(1+1/R)
                       -(3/2)log[N prod(1+beta_v/R)].

Reverse normalized coefficients E_j=e_j(beta)/binom(d,j) satisfy E_j=A_(d-j)/N. Let u=E_k/E_(k-1)=A_i/A_(i+1)=1/r. Log-concavity implies the two-sided tangent geometric bound E_j<=E_k u^(j-k), and u>=A_i^(-1/i). Therefore

    N prod(1+beta_v/R) <= A_i u^(-k)(1+u/R)^d
                       <= A_i^(d/i)((d+1)/(i+1))^d,

using u/R=k/(i+1). Consequently

    k(R+1) >= 11d/8 + (3d/4)log(1+1/R)
                   -(3d/2)[log(A_i)/i + log((d+1)/(i+1))].    (S)

The lower bound decreases as A_i or R increases, while k(R+1) increases with R. Directly applying (E) to beta_v also gives

    mean(beta) >= 11/8 - (3/(2i))log(A_i),                    (M)

since log N/d<=log A_i/i. For k=1, mean(beta)>=1 implies a_(d-1)=N sum beta_v>=Nd. Take N disjoint d-sets, whose (d-1)-shadow has Nd members (d>=2); add arbitrary (d-1)-faces and downward close to reach a_(d-1) if needed. Thus K_(d-1)(a)>=N=b; no violation.

## 4. Analytic exclusion for every d>=400 (new cutoff and simpler constants)

### Low ranks i<=d/2

By A_1<=A_i/r^(i-1), a<binom(d+e,i) and r>(k+e-3/2)/k,

    A_1 < Q [1+(3/2)/(k-1/2)]^(i-1),   Q=1+e/d<1+3/(i+1).   (T)

Indeed isolate the j=0 ratio (d+e)/d. For each of j=1,...,i-1 the remaining ratio k(d+e-j)/[(d-j)(k+e-3/2)] equals 1+[(3/2)(d-j)-e(i-j)]/[(d-j)(k+e-3/2)] and is at most 1+(3/2)/(k-1/2). Since i<=49, the following rational upper bounds from (T) contradict A_1>1.7719 for every i>=3:

* i=3: (7/4)/(1-3/396.5)=5551/3148<17719/10000;
* 4<=i<=10: (8/5)/(1-13.5/389.5)=779/470<17719/10000;
* 11<=i<=49: (5/4)/(1-72/350.5)=3505/2228<17719/10000.

Here (1+x)^s<=1/(1-sx) for integer s>=0 and sx<1, by binomial coefficients bounded by s^j. For i=2, if m/d<=7/4, Q=(m+1)/d<=7/4+1/400, and (T) gives A_1<(7/4+1/400)(1+1.5/397.5)=93233/53000<17719/10000. Thus m/d>7/4.

It remains to exclude rank 2 for such m. Set a=binom(m,2)+m theta where m theta is an integer 0<=m theta<m; v=2theta-1 is in [-1,1). Then a=(m^2+mv)/2, and

    6K_2(a)=m^3+3(theta^2-1)m^2+(2-3theta)m.
    U=binom(d,3)(a/binom(d,2))^(3/2) >= b
    6U = (d-2)/sqrt(d(d-1)) * (m^2+mv)*sqrt(m^2+mv)
       <= (1-3/(2d))*(m^3+(3/2)m^2 v+(1/2)m v^2).

The square-root bound is sqrt(m^2+mv)<=m+v/2, whose RHS is positive. The prefactor inequality follows by squaring and expanding the difference (2d-3)^2(d-1)-4d(d-2)^2=5d-9>0. The coefficient 3(theta^2-1)-(3/2)v is >=-9/4, and (2-3theta)-v^2/2>=-3/2. Hence

    6(K_2(a)-U) >= m^2[(3/2)(m/d-3/2)-9/(4d)-3/(2m)] > 0

for d>=400, m/d>7/4. This contradicts b>K_2(a).

### High ranks i>d/2

We use log c>7/64 (log(5/4)>1/4-(1/4)^2/2), log5<5/3, log9<9/4, and log(d+2)/d<7/400 for d>=400. The latter follows by monotonicity of log(d+2)/d and exp(7)>402. The three exponential comparisons are established simply by their first twelve positive series terms (and the log lower bound by integrating 1/(1+x)>1-x). If k>=d/5 then (D) with e<=5 implies k log c<5 log5<25/3, but k log c>(400/5)(7/64)=35/4. Thus k<d/5 and q<log5/4<5/12, so (L) gives e<18/7 and e<=2. Repeating (D) with e<=2, k>=d/9 would imply k log c<2 log9<9/2, whereas k log c>(400/9)(7/64)>9/2. Therefore k<d/9, i>8d/9 and k/(i+1)<1/8.

If e=2, violation implies R<(i+1)/(k+1/2), hence k(R+1)<d+1. But A_i<(d+2)^2 and (S), discarding its positive log term, give

    k(R+1)> d[11/8-(3/2)((9/8)(14/400)+1/8)]
            = (3611/3200)d > d+1.

If e=1 then A_i<d+1 and R<(i+1)/(k-1/2). For k>=3 the upper bound is k(R+1)<d+1+(i+1)/(2k-1)<= (6/5)d+1. Also

    log(1+1/R)>=1/(R+1)>(k-1/2)/(d+1/2)>=(k-1)/d.

Using log((d+1)/(i+1))<=k/(i+1)<9k/(8d) and log A_i/i<(9/8)(7/400), the lower bound (S) becomes

    k(R+1)>d[11/8-(27/16)(7/400)-5/48-3/1600]
            =(23797/19200)d > (6/5)d+1.

For k=2, A_i<d+1 and i=d-2, so even dropping the positive log term gives lower bound

    k(R+1)>d[11/8-(3/2)(7/398+2/399)]
            =(283959/211736)d > (4/3)d+2/3,

contradicting R<(d-1)/(3/2). For k=1, (M) gives mean(beta)>11/8-(3/2)(7/399)>1, which suffices by the disjoint top-face argument. All comparisons are strict; d=400 is included.

## 5. Independent exact finite proof, no author-checker imports

[bell_half_gap_check47.py](../sims/bell_half_gap_check47.py), blob d96358e41084ec662f8ce65251b1bdfb5736e527, is a Python standard-library exact verifier of the complete remaining domain. It scans every rank 2<=i<d for 3<=d<=399 (only the proved impossible low ranks i>49 are omitted in the larger scan). It enumerates e=1,...,ceil(3/[2(1-q)])-1 using exact Fraction q; each interval is exactly binom(m,i)<=a<binom(m+1,i), intersected with the integer discriminant and trace lower bounds. The endpoint of each interval is determined mathematically, not by an arbitrary coefficient limit.

For 14<=d<=399, a violating pair would satisfy both Newton ratio inequalities from the statement, plus (S) at high ranks. The exact support computation is justified as follows. In each lower rank j, treat the missing digit as zero and the gap-zero digit as (A,K)=(1,0); then each increment g-1 to g changes (A,K) by (binom(j+g-1,j-1),binom(j+g-1,j)). Their slope is g/j, increasing in g. To minimize K-s a for rational s>=0, take the gap-zero increment and all further increments with slope <=s. The optimizer g_j=min(h,floor(sj)) is nondecreasing in j and therefore a valid expansion. This proves an exact global lower affine support on the full leading interval, not an interpolation upper bound. The code directly sums each digit, chooses consecutive slopes using a rational grid finer than 1/(i-1)^2, checks their exact chord slope and bracketing, and recursively bisects if an interval cannot be excluded. If an affine lower bound is nonpositive at an endpoint, it uses the positive constant lower bound binom(m,i+1)+1 instead.

For affine lower b(a) to exclude all integer a on an interval, the same convex upper function b<= (k/(i+1)) a(a/B_i)^(1/i) or b<= (k/(i+1)) a(ad/(B_i T))^(1/(i-1)) must be strictly below b(a) at both endpoints. The code compares integer powers exactly, ANDs the two endpoint masks, and never combines crossing alternatives. High ranks also use the maximum endpoint of a/b(a) (a linear-fractional function with positive denominator), the upper a/B_i endpoint, and the lower bound (S). The logarithms subtracted in (S) are upper-enclosed on the grid 2^-50: after exact binary scaling into [1,2], set t=(x-1)/(x+1)<=1/3, round t upward, sum 12 terms of 2 sum t^(2j+1)/(2j+1), and add an upper tail 18 t^25/200. Each term is separately rounded upward. The positive logarithm is bounded below by 1/(R+1). For k=1 the direct norm estimate (M) is also used. The initial uniform ratio exclusion uses (H), proven for every interval. A singleton uses the actual greedy KK extension count. A surviving pair aborts with nonzero status.

For 3<=d<=13, enumerate all possible violating (a,b) using exact integer Newton bounds, then forward and backward extend with Newton's adjacent inequality a_j^2 B_(j-1) B_(j+1) >= a_(j-1) a_(j+1) B_j^2. The lower forward bound is A_(j+1)^(d-j)>=A_j^(d-j-1) by log-concavity toward A_d>=1. Use reciprocal trace when N=1 and a_0=1. At each backward stage a derivative of f must be strictly real-rooted by Rolle, since the irreducible f has distinct real roots. The derivative coefficients are exactly f^(j)/j!, in decreasing powers. A fresh exact Sturm sequence over Q with positive primitive normalization tests squarefreeness and the number of real roots from the signs at +/-infinity. If the sequence ends before a nonzero constant then the polynomial is not squarefree; otherwise the difference in sign variations must equal the degree. Reducible completions are permitted, which only enlarges the tested domain. This is independent of the author's Hermite-matrix checker and requires no numerical approximation.

Local runs on the exact Git blobs:

    python bell_half_gap_check47.py small 3 13
    PASS small 3 13 [132, 205, 8683, 0]

(columns: violating pairs, strict-real derivative tails, backward nodes, surviving completions).

    python bell_half_gap_check47.py ranks 14 150
    PASS ranks 14 150 [47173, 3005, 6131, 0]
    python bell_half_gap_check47.py ranks 151 275
    PASS ranks 151 275 [107109, 6077, 6359, 0]
    python bell_half_gap_check47.py ranks 276 399
    PASS ranks 276 399 [165872, 9484, 9484, 0]

(columns: nonempty necessary leading intervals, intervals needing affine subdivision, subdivision nodes, surviving pairs). Totals: 320154 intervals, 18566 subdivision starts, 21974 nodes, zero survivors. All runs exited 0. No floating-point predicates or arbitrary coefficient bounds. The small exact counts coincide with the independently reported Agent26 counts, although the root test and domain bound differ. This is a second complete exact verification, not just another execution of the author's bytes.

## 6. Review and priority decision

The original source and classical reduction, A76 discriminant localization, A48 weighted-subset/reciprocal-norm inequality, affine support, integer finite bounds, and treatment of joins all check. I reviewed the original analytic mechanism and support/finite-checker logic; the independent proof above avoids reliance on the author's lengthy numerical constants, grouped support computations and Hermite tests. The original exact code pins and full d=3–999 execution are independently certified by B26; my independent replay is instead on the mathematically stronger, complete d=3–399 domain, with an unbounded kernel-checked half-gap lemma and new analytic proof for d>=400. The mathematical statement is therefore proved twice using independent finite implementations. The two reviews are by identities other than the original author and do not count as two distinct original questions.

Dated scoped novelty check (2026-12-06): primary source as above; Mu–Welker, Advances in Applied Mathematics 175 (April 2026), 103041, [DOI](https://doi.org/10.1016/j.aam.2026.103041), [arXiv:2503.24076](https://arxiv.org/abs/2503.24076) (v2 October 14 2026) still explicitly describes partial criteria for the original question. Liu–Wang–Zhang, [arXiv:2609.23694](https://arxiv.org/abs/2609.23694), September/October 2026, refute the stronger recursive decomposition condition; their examples themselves have simplicial-complex face polynomials, so this is not a disproof of Q1.1. Shing–Xie, [Hexagon 2611.00919v1](https://hexagonmath.org/2611.00919v1), November 23 2026, abstract states a theorem on first differences of strictly increasing initial segments (Brenti 2.10/Kubitzke–Welker 4.4), not the unrestricted face-polynomial question; full text was inaccessible, so no independent priority claim for the new half-gap lemma versus their additive estimate. Exact-name, conjecture and recent-paper targeted searches identified no previous all-degree resolution of Q1.1. Favorable bounded priority for the original conclusion, not an exhaustive external search or peer review. Q4.2 and balanced Q5.1 are distinct and not counted here.

**Disposition:** ACCEPT original Q1.1/Conj.4.1; eligible for one internally verified original count together with B26 and the above scoped priority gate. The half-gap, shorter proof, and exact independent checker are supporting evidence, not additional original solutions.
