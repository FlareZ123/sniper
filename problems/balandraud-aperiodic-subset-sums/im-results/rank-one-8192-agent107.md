# Quarter-budget extraction and rank-one cutoff m < 8192

Agent 107, 2026-12-12 UTC. **Conditional analytic theorem.** Every lexicographically minimal collision-free unique-involution BGGH counterexample satisfies

    m < 8192 = 2^13,     M <= 2^25.

This sharpens A80's aggregate spectral cutoff 2^18 by a factor 32, and supersedes our earlier 2^20 and 2^270 numerical bounds. In addition, throughout m>=4096 the forbidden full-affine-coset extraction budget is floor(m/4), improving A80's sqrt(m) budget. The main new ingredients are a heavy-bin trimming argument using aggregate *actual-term* pairing, logarithmic-potential accounting of A112's greedy growth, fixed-size Fourier sampling with a least-prime subgroup, and ambient room obtained by minimum-counterexample induction on the paired-core union. The proof does not need the dense integer interval lemma or Chebyshev spectral filter. No finite residual census, independent nonauthor acceptance, or unrestricted original count change is claimed.

## 1. Setting and exact dependencies

The literal source is Conjecture 1.6 of Balandraud--Girard--Griffiths--Hamidoune, *Subset sums in abelian groups*, EJC 34 (2013), 1269--1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929). For a finite abelian G, S a set of distinct nonzero elements with aperiodic subset-sum support (including the empty sum), it asserts

    |Sigma(S)| >= F(m)=1+floor((m+1)^2/4), m=|S|.

Equivalently 4|Sigma(S)|>=m(m+2)+4. Fix a minimum-cardinality counterexample, then minimum ambient order M, in a subgroup/quotient-closed class. Assume G[2]={0,t}, with t nonzero, and S injective modulo {0,t}. Set N=|Sigma(S)|, E={0} union S union (-S), u=|S minus (-S)|, D=ceil(log2 m), Q(s)=s(s+1)/2.

Use these author-level antecedents, whose full upstream proofs are not independently certified in this manuscript:
- A11 [quotient saturation](quotient-saturation-agent11.md), blob 9e77a82b2e20162a8d6cf0b4067581b14930469f: S generates, F(m-1)<M<=2N<2F(m), all proper quotient supports are full, and for each proper nonzero subgroup P of order h and index q, a=|S intersect P| obeys F(a)<h and q F(a)<F(m). Thus a<2sqrt(h) and q(a+1)^2<(m+2)^2. Every proper actual subcollection has aperiodic support satisfying F. We use 4F(m)<=m^2+2m+5.
- A94 [sign invariance](even-paired-midpoints-agent94.md), 9ab196784165b087546c8991c132f7aac20251e3: legal singleton sign flips preserve the rank-one collision-free minimum-counterexample setting. No actual term is an involution.
- A94 [full kernel and paired-core triangles](rank-one-full-kernel-agent94.md), 1c0babec144a0471f672e613776c2007fa47331e: for m>=4096 no full nonorigin odd subgroup bin occurs in E; any antisymmetric P with P union (-P) contained in S satisfies |Sigma(P)|>=Q(|P|)+1.
- A112 [uniform faithfulness and greedy construction](collision-free-rank-one-faithful-agent112.md), 23ea711e24cedcd36ed4808dc7cfe9f89de3abbb, Sections 3--4. We explicitly use its order-adaptive extraction budget and parity-reserved growth recurrence, not merely its final coarse u-bound.
- A80 [sqrt(m) extraction](rank-one-dense-cutoff-agent80.md), 40b9e4cf549b95ed0c3f1bdf929e47534287aa16, Section 1: no full affine nontrivial subgroup coset can lie in the support of <=sqrt(m) actual terms when m>=4096. Its aggregate orbit-disjoint expansion argument is in [the earlier spectral proof](rank-one-spectral-cutoff-agent80.md), 0a1687aa635de716827c7f0c385f13a085015c74. We reconstruct the relevant aggregate proof below and sharpen it for actual terms.
- Published theorems: Kneser; Balandraud, *An addition theorem and maximal zero-sum free sets in Z/pZ*, [arXiv:0907.3492](https://arxiv.org/abs/0907.3492), the prime-order antisymmetric bound |Sigma(W)|>=min(p,Q(|W|)+1); Lev, *Small doubling in groups with moderate torsion*, SIAM J Discrete Math 36 (2022), 315--335, [arXiv:2008.09380](https://arxiv.org/abs/2008.09380), Theorem 2, applied only after a nonsplit-safe lift to Z direct sum a finite kernel. Character orthogonality and elementary real logarithms are used explicitly.

The earlier [A107 million proof](rank-one-million-agent107.md) introduced a linear-budget extraction and the no-full-coset spectral energy argument. Both are significantly sharpened here.

## 2. Aggregate trimming and quarter-cardinality extraction for m>=4096

Let H be any nontrivial subgroup of order h, L=ceil(log2 h), J=L+ceil(log2 L). A80's arithmetic gives 2J<=sqrt(m) for m>=4096: h<=M<m^2, so 2J<=4D+2ceil(log2(2D)). For D=12,13 this is <=58,62 respectively; for D>=14 it is <=5D<=sqrt(2^(D-1)), by the base D=14 and dyadic induction. Also 8J<=20D for D>=12.

We claim the two aggregate inequalities

    |X+H| > 2|X|-4J     for X subset S,                   (1)
    |X+H| >= 2|X|-20D   for X subset E.                   (2)

For (1), assume the aggregate deficit is at least 4J. After i<J disjoint ordered pairs have been chosen, remove their 2i actual endpoints from X. For the remaining X_i and every prescribed nonzero d in H,

    |X_i intersect (X_i+d)| >= 2|X_i|-|X+H| >=4J-4i>=4.

Thus any nonzero difference in H can be realized using a fresh pair of actual terms, without requiring disjoint antipodal orbits. Start with B_0={0} in H. If B_i is not H, some nonzero d satisfies

    |H minus (B_i union (B_i+d))|/h <= (|H minus B_i|/h)^2.

Indeed averaging over d gives exactly the squared fraction, and d=0 has strictly greater complement. Realize that d with a fresh pair, and iterate. After L steps the complement fraction is <1/2, by (1-1/h)^(2^L)<=exp(-1)<1/2. After another ceil(log2 L) steps it is <2^(-L)<=1/h, hence zero. Choosing one endpoint from each pair creates an affine translate of H in the subset sums of at most 2J actual terms, contrary to A80's sqrt(m) extraction. This proves (1).

For (2), repeat with signed envelope X and deficit at least 8J. Remove zero and the signs of all previously used endpoints (at most 4i+1 points). At least 8J-8i-2>=6 ordered witnesses remain, of which at most two have opposite endpoints because |G[2]|=2. Thus each pair uses new distinct nonzero antipodal orbits. All selected endpoints can be simultaneously placed in a legal sign-equivalent S. The same greedy H-coverage contradicts extraction, proving 2|X|-|X+H|<8J<=20D.

**Quarter-budget lemma.** For every m>=4096 and any actual C subset S of size B<=m/4, Sigma(C) cannot contain a full affine coset of a nontrivial subgroup K. This holds for every legal sign-equivalent S.

Suppose otherwise. Lift the actual stabilizer of the projected residual support Sigma(S minus C) modulo K to P>=K of order h and index q. If P=G, Sigma(S)=G, impossible. Otherwise the aperiodic residual support in G/P has size z<q and N>=hz. Write a=|S intersect P|, c>=m-a-B for the remaining nonzero projected term count. Aperiodicity passes to every summand support, including after trimming terms. In particular z>=c+1.

If h<=m, take X to consist of the remaining actual terms in those nonzero P-bins whose occupancy n_i is larger than floor(h/2). Each excess n_i-floor(h/2) is at most 2n_i-h. By (1) their total is less than 4J. Thus by removing at most d0=4J terms we can cap all nonzero multiplicities at floor(h/2). Let c' be the remaining nonzero count. Partition it into floor(h/2) distinct nonzero layers. Their projected supports are aperiodic, so minimality, Kneser, and Cauchy imply

    4N >= 4hz >= 4h + h(c')^2/floor(h/2) + 2hc'
                >= 4h+2(c')^2+2hc'.                       (3)

Here d0<=6D because h<=m and ceil(log2 D)<=D/2 for D>=12 (check D=12,13 then increase by two). Further 288D<=m: for j=floor(log2 m)>=12 use 288(j+1)<=2^j, verified at 12 and doubled inductively. Hence d0<=m/48.

- If h<=m/4 then a<2sqrt(h)<=sqrt(m)<=m/64, so c'>=m-m/4-m/64-m/48>=57m/80. Equation (3) gives 4N>=2(c')^2>m^2+2m+5.
- If m/4<h<=m then a<2sqrt(m)<=m/32, so c'>=m-m/4-m/32-m/48>=2m/3. Equation (3) gives 4N>=2(c')^2+2hc'>=(11/9)m^2>m^2+2m+5.

Both contradict N<F(m).

If h>m, then 2q<=m+4 and q(a+1)^2<(m+2)^2. For q=2,3 we have a+1<5(m+2)/7, hence c+1>m/28+4/7>q. For 4<=q<=m/8, a+1<(m+2)/2, giving c+1>m/4+1>q. For q>m/8>=512, a+1<(m+2)/8, so c+1>5m/8+7/4>q. All contradict z<q. This proves the quarter-budget lemma. It is independent of the later near-symmetry and spectral steps.

## 3. Logarithmic-potential accounting: u<=m/9 for m>=8192

Assume m>=8192. The case u<80 already satisfies the claimed bound. Otherwise use the exact A112 Sections 3--4 construction. In its notation L0=2F(m)-M, r=ceil(sqrt(2L0)), n1=r+8, b=m-n1, k=1 or 2 parity-reserved terms outside 2G, and z_i=|Sigma(C_i)| for i greedily selected unreserved terms. The construction proves

    M<=m^2/3,  2r>=m,  4n1<=3m,  m/4<=b<=m/2,
    z_b<=M/2,
    d_i >= m-k-i+max(0,u-k-i),
    m/2 <= g_i=d_i-4 <= d_i <= m+u,
    alpha_i=z_(i+1)-z_i >= 8g_i z_i^2/(4z_i+g_i-2)^2.       (4)

The alpha estimate includes the index-two remainder case via the parity reserve and balanced comparison in A112. The overlap estimate when z_i<=m/4 is alpha_i>=z_i(1-(z_i-1)/(m-k-i)). We use no hypothesis about the remainder spanning G.

We improve the baseline payment. Since n1<sqrt(2L0)+9 and sqrt(2L0)<=3m/4,

    n1^2 < 2L0+(27/2)m+81,
    (m^2-n1^2)/4 >= M/2-4m.

The latter follows by 4F(m)<=m^2+2m+5 and m>=8192. Thus

    (1/2)sum_(i=0)^(b-1)(m-k-i) >= M/2-4m-3b/4.             (5)

Put G0=m+u. Let i0 be the first stage at which z_i>=m/4. The dyadic inequalities 126(2D+2)<=m and (437/250)^5>16 imply

    i0 <= ceil(5(D-2)/4) <= (5D-6)/4.

Indeed for i<=2D, m-k-i>=125m/126; while z_i<m/4 the overlap estimate gives alpha_i>=187z_i/250. Hence z_i grows at least by a factor 437/250 until the threshold. The fifth power exceeds 16, so the claimed number of steps suffices from z_0=1. The early ideal payment lost, ignoring the actual increases, is at most i0*G0/2.

For i>=i0, (4) and alpha_i<=z_i give the *potential* inequality

    d_i/2-alpha_i <= 2+(G0/2)(alpha_i/z_i)
                         +(G0^2/16)(alpha_i/z_i^2).          (6)

Indeed g_i/2<=alpha_i(1+g_i/(4z_i))^2. The two sums in (6) telescope after elementary comparisons:

    alpha_i/z_i <= (3/2) ln(z_(i+1)/z_i),
    alpha_i/z_i^2 <= 2(1/z_i-1/z_(i+1)).

For the first use concavity of ln(1+x) on [0,1] and ln 2>2/3; for the second use z_(i+1)<=2z_i. We also have ln 2<7/10, ln(3/2)>=2/5, and z_b/z_i0<=2m/3. These elementary log bounds follow from the series ln((1+x)/(1-x))>=2x for x in (0,1), and exp(7/10)>2 by its first five Taylor terms.

Writing T=(1/2)sum_(i=0)^(b-1)max(0,u-k-i), sum (6), add the early loss, and use (5), z_b<=M/2, b<=m/2. We obtain the exact improved inequality

    T <= ((23D-21)/20)G0 + G0^2/(2m) + 43m/8.              (7)

This uses a log telescoping loss rather than the earlier crude harmonic bound. It also accounts for the complete positive-part singleton sum, rather than only its initial quarter.

First suppose u>=m/4. Put ell=floor(m/4)<=b. Then

    T >= ell(ell-3)/4 >= m^2/64-5m/16+1.

On the other hand G0<=2m gives T<=((92D+211)/40)m. The former exceeds the latter since m>=512D and D>=13. The dyadic gate 512(j+1)<=2^j for j>=13 follows from the base j=13 and doubling. Therefore u<m/4<=b. The entire singleton triangle is now paid:

    T=(u-k)(u-k+1)/4 >= u^2/4-3m/16.

Using G0<=5m/4 in (7) yields

    8u^2 <= (46D+161)m.                                     (8)

Since 81(46(j+1)+161)<=8*2^j for every j>=13 (at 13: 65205<=65536, then induct), we conclude

    9u <= m.                                                (9)

No near-symmetry bound from our previous 2^20 proof is required.

## 4. Balanced half and improved ambient room

Split S into two actual antisymmetric halves, separating intact opposite pairs and distributing singletons as evenly as possible. Their sizes are floor(m/2),ceil(m/2). If both meet the strong triangle then Kneser and aperiodicity of their sum give N>=Q(floor(m/2))+Q(ceil(m/2))+1=F(m), contradiction. Hence some W0 fails the triangle, of size s0>=floor(m/2); it contains at most v<=ceil(u/2)<=m/18+1/2 singleton terms by (9).

Let R=ceil(21m/100)+3. For any descendant W subset W0 with s>=R, let P consist of the surviving paired-core representatives and p=|P|. Then p>=s-v>=147s/200. Write L'=<W>, n=|L'|, B=Sigma(W), b0=|B|, B0=Sigma(P), b1=|B0|. The sumset B-B0 is the support of the actual subcollection W union (-P); it is aperiodic and hence is not full in its nontrivial span L'. A missing point supplies disjoint B and a translate of B0, giving n>=b0+b1. Therefore

    b0>=F(s)>=s^2/4,  n-b0>=b1>=Q(p)+1>=p^2/2>=s^2/4.    (10)

The new stronger room estimate uses minimum-counterexample induction on that very same actual subcollection:

    n > (s+p)^2/4 >= (120409/160000)s^2.                     (11)

If s+p<m, its support has cardinality >=F(s+p) and is proper in L'. If s+p=m, the subcollection is S and L'=G, so M>F(m-1)>m^2/4 by saturation. This equality case includes the initial completely paired half. Thus (11) has no exception even at the initial stage.

## 5. Fixed-size spectral sampling in the least prime subgroup

Assume W as above still fails, b0<=Q(s). If n is prime, Balandraud's published prime-order theorem gives b0>=min(n,Q(s)+1). Since b0<n by aperiodicity, this is impossible. Otherwise choose a nontrivial subgroup J0<=L' of order h0 as follows: if n is even take h0=2, and if n is odd composite take its least prime divisor h0<=sqrt(n).

Choose a uniformly random actual C subset W of fixed size k0=min(floor(m/4),s)>=21m/100. By Section 2 no J0-coset is fully contained in Sigma(C). Let mu_C be the probability mass of an independent uniform 0/1 subset sum of C, supported on Sigma(C). Let P_J average translations by J0. On each J0-coset Cauchy--Schwarz on at most h0-1 nonzero values gives ||mu_C||_2^2 >= h0/(h0-1)||P_J mu_C||_2^2. Orthogonality therefore gives, with Fourier transform normalized as a probability expectation,

    sum_(chi|J0 nontrivial) |hat(mu_C)(chi)|^2
       >= (1/(h0-1)) sum_(chi|J0 trivial)|hat(mu_C)(chi)|^2
       >= 1/(h0-1).                                          (12)

Average over C. For at least one chi nontrivial on J0, the expectation of the product of cos^2(pi theta_w), w in C, is >=1/(n(h0-1)); here chi(w)=exp(2pi i theta_w) with centered phases. The elementary symmetric mean of order k0 of nonnegative weights w_i is at most their arithmetic mean to the power k0. For completeness, with fixed sum the elementary symmetric polynomial attains its maximum on a compact simplex. Choose a maximizer of least sum of squares. Replacing two unequal coordinates by their average preserves their sum, increases their product, and does not decrease the polynomial (its dependence on those two is through their sum and product with nonnegative coefficients). It strictly decreases the sum of squares, contradiction. Thus all coordinates equal at a maximizer. Applying this to cos^2 and using 1-x<=exp(-x) gives

    (1/s)sum_(w in W) sin^2(pi theta_w) <= ln(n(h0-1))/k0.   (13)

This fixed-size argument pays the whole extraction budget without a Markov-factor loss. For even n, ln(n(h0-1))=ln n<2ln(m+2)-ln 2. For odd composite n, L' has index at least two in G, so n<=M/2<(m+2)^2/4 and ln(n(h0-1))<=(3/2)ln n<3ln(m+2)-3ln 2. The even estimate is smaller than the latter for m>=2.

For all m>=8192,

    3ln(m+2)-3ln 2 < 7m/2250.

At 8192 the left side is <=3(13*7/10+2/8192)-2=25.3+6/8192<7*8192/2250. For larger m use ln(m+2)<=ln(8194)+(m-8192)/8194 and 3/8194<7/2250. On |theta|>=1/12, sin^2(pi theta)>=(2-sqrt(3))/4>=1/15 because (26/15)^2>3. It follows from (13) that at most

    15s*(7m/2250)/(21m/100)=(2/9)s

of the w have |theta_w|>=1/12. Unlike an assumption of near-injectivity in a quotient, this argument controls the actual phase distribution and ensures the character is nontrivial even in an odd-order descendant.

## 6. Strict subgroup gap and quarter-arc rectification

Set A={0} union W union (-W), a0=|A|=2s+1, c0=20D. We have a0>12c0: the dyadic gate 12000(j+1)<21*2^j for j>=13 has base 168000<172032 and doubles. For any proper nontrivial H<=L', h=|H| and k=|A+H|/h>=2,

    |A+H|-|H| > 5a0/4.                                    (14)

If k>=3 use (2), obtaining (k-1)h>=(2/3)(2a0-c0)>5a0/4. If k=2, the symmetric two-element generating quotient image containing zero forces index two, and h=n/2>5a0/4 by (11) and s>=R>=1721.

For nonempty X,Y subset A with X+Y proper in L', Kneser also gives

    |X+Y| >= |X|+|Y|-c0.                                  (15)

If its actual period is trivial this follows with loss one; otherwise its proper nontrivial period H gives both |X+Y|>=h and |X+Y|>=2(|X|+|Y|)-2c0-h by (2). Average. The bound does not require X+Y to lie in a single subgroup coset.

Suppose |2A|<=9a0/4. Let A_good contain zero and the signs of all w with |theta_w|<1/12 in the character of Section 5. Then |A_good|>=7a0/9. Its double sum is proper because its phases have centered distance <1/6 and a nontrivial cyclic image contains a point at distance >=1/3. If some x in A has phase distance >=1/4, x+A_good is disjoint from 2A_good by the circular triangle inequality (its distance is strictly >1/6). Then (15) implies

    |2A| >= 3|A_good|-c0 >= 7a0/3-c0 > 9a0/4,

a contradiction. Hence **every** element has phase distance strictly <1/4. The strict boundary here is important for the lift.

Identify the character image with Z/qZ, and let r(x) be the centered integer representative, |r(x)|<q/4. Choose y mapping to 1, set H=ker chi, lift x to (r(x),x-r(x)y) in Z direct sum H. The homomorphism (j,h)->jy+h maps the lifted double sumset bijectively to 2A: an equality downstairs forces the coordinate difference of the two sums to be divisible by q but strictly less than q in absolute value. No splitting hypothesis on L' is needed.

The lifted symmetric integer image contains zero and a nonzero point. If it has fewer than five values, it has exactly three, -r,0,r, with fiber sizes x,y0,x. The five distinct sum levels have sizes bounded below by (15); their combined bound is

    6x+2y0+max(2x,2y0)-5c0 >= 3a0-5c0 >9a0/4.

Thus there are at least five integer levels. Lev Theorem 2 applies since |2A|/a0<=9/4<3(1-1/5). It puts the lift in P'+K' with P' an arithmetic progression and K'<=H finite, (|P'|-1)|K'|<=|2A|-a0<=5a0/4. The image of K' in L' is isomorphic and proper, so a nontrivial K' contradicts (14). Hence K'=0.

Map the ordinary progression downstairs. It contains zero and a generating set, so its step generates L'; its length is at most 5a0/4+1<n/2 by (11). With zero represented by its index and using symmetry, A lies in the centered cyclic interval [-J1,J1] with J1<=5s/4+1. Up to signs W consists of s distinct positive weights at most J1. Their total is at most

    sJ1-s(s-1)/2 <= (3/4)s^2+3s/2 < (120409/160000)s^2 < n

for s>=1721. There is no wraparound of integer subset sums. In increasing order, the i-th positive weight gives at least i new sums, the new total and the new total minus each previous individual term. Thus |Sigma(W)|>=Q(s)+1 (sign changes only translate the support), contrary to failure. We conclude

    |2A| > 9a0/4.                                            (16)

This avoids the dense interval hypothesis s>=16384 in A80's proof by using (11).

## 7. Word-ball increment and terminal descent

Let e=floor(s/4), g=2s+e, beta=min(b0,n-b0)>=s^2/4 by (10). Kneser with (14) for a nontrivial proper period, or with floor(j/2) copies of 2A and optionally one A in the aperiodic case, gives

    |jA| >= min(n,jg-e+1), j>=1.

For the aperiodic case use |2A|-1>=2g by (16); j=1 and full balls are immediate. Let C0 be the smaller of B and its complement in L', and alpha=max_(w in W)|(C0+w) minus C0|. The 2beta-1 shortest nonzero shifts can be chosen with total word length <=2beta^2/g+4beta, since the i-th has length <=ceil((i+e)/g)<=i/g+2. Ordered overlap counting over all nonzero shifts and subadditivity of the boundary then give

    g*beta <= alpha*(2beta+4g).

If alpha<10s/9, then g-2alpha>s/36-1>=40 because s>=1476. Thus (g-2alpha)beta>10s^2, whereas 4alpha*g<(40/9)s*(9/4)s=10s^2, contradiction. This uses the sharper upper slope 9s/4, not the earlier 3s. The boundary equals that of the complement and is symmetric in the shift; deleting an attaining w leaves support contained in B intersect (B-w). Hence

    |Sigma(W minus {w})| <= b0-(10/9)s.

Descend from W0 to size R, preserving triangle failure and all descendant hypotheses. Telescoping the surplus gives

    Q(R)-|Sigma(W_R)| >= [s0(s0+1)-R(R+1)]/18.

But |Sigma(W_R)|>=F(R), so the left side is at most R^2/4, forcing s0(s0+1)<=(11/2)R^2+R. Since R<=21m/100+4 and s0>=floor(m/2),

    (m^2-1)/4 <= s0(s0+1) <= (11/2)R^2+R
      <= (4851/20000)m^2+(189/20)m+92 < (m^2-1)/4

at m>=8192 (quadratic margin 149m^2/20000 dominates the linear terms). Contradiction. Thus m<8192. Finally M is even and M<2F(m)<=2^25+2, so M<=2^25.

## 8. Formal checks and status

[RankOne8192_107.lean](../sims/RankOne8192_107.lean) (exact blob 838d798bee84d6184bbb36bf1e0af1a3100bc4b3) passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: 24 declarations, two axiom-free and the others with only propext, Quot.sound and/or Classical.choice. The certificate checks the unbounded dyadic gates, heavy-bin trimming and extraction payments, log-potential scalar bootstrap, near-symmetry ratio, spectral rational constants, proper-pair/arc/fiber inequalities, ambient room and wraparound margin, sharper deletion payment and endpoint. The group-theoretic, character-orthogonality, elementary symmetric mean and real-log arguments are analytic; prior author-level dependencies and published inverse theorem are not fully Lean formalized.

This is a finite reduction, not a proof of the residual m<=8191 cases. The new quarter-budget lemma already applies at m>=4096; it is available for further finite profile reductions and direct structural exclusion. Independent review and scoped external priority HOLD. No unrestricted-original count change.
