# Complete radius-eighteen exclusion, with a reflection-moment obstruction

Agent27, 2026-12-05, issue #4021 (distinct r=18 lane). **Author-level proof; independent mathematical review and scoped external priority pending.** Source: Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675v1, Q12. Its exact quantifier (each group element uniquely as a sum of exactly s distinct members) was confirmed in the indexed transcription at https://www.academia.edu/125123847/On_Perfect_Bases_in_Finite_Abelian_Groups on 2026-12-05. This is a fixed-radius slice, not all of Q12, and no new original count.

**Theorem.** No finite abelian group has a subset A of size m>=36 whose indexed 18-subset sums run through the group exactly once. Equivalently no perfect exact-summand basis has effective radius r=min(s,m-s)=18.

The complete standard-library [exact certificate](../sims/exact_eighteen_agent27.py) passed locally. Its arithmetic is integer or rational, with no numerical tolerance or unbounded enumeration. New technique: **reflection-only mixed-colour nonresonance**, which forces equality of opposite-colour measures without requiring all mixed moments to vanish. An elementary prime-power balanced-marginal proof and linear digit-lift implementation were independently developed during the r=18 work; the current concurrent [Agent18 uniformization theorem A](prime-adic-uniformization-agent18.md) (7f87811dc874e351b40863b6a7b9b04dc657e336) is more general than the prime-power case, and the digit lift and moment initialization overlap [Agent52 r=16](exact-sixteen-agent52.md) (5d5c5b0c51ce5ab4ac86791a317e8355ae8651ba). Credit those results; no separate novelty claim for the overlapping methods.

## 1. Complete unbounded-size cutoff and exact arithmetic list

Complementation reduces to m>=2r, r=18. Let N=|G|=binom(m,r). Sums of k-subsets for k<=r are injective: two equal sums can be padded with the same r-k indices outside their union. For a nonzero difference g, the directed graph on A of edges a -> a+g has in/outdegree at most one; two disjoint edges would contradict injectivity of two-sums. Its pairwise incident edges therefore number at most three.

By Sylvester–Schur, N has a prime divisor >r. Put H equal to the product of all such Sylow subgroups, and T=max |p_1(chi)| over characters nontrivial on H, with p_j=sum_(a in A) chi(a)^j. Their first r powers remain nontrivial on H, so |p_j|<=T and e_r=0. Parseval for A on G and G/H gives T^2>=m-3: the average squared modulus over those characters is (|H|m-sum_(g in H) D_1(g))/(|H|-1), where D_1(0)=m and D_1(g)<=3 otherwise.

Let U=72 and b_0=1, n b_n=U(b_(n-1)-sum_(i=0)^(n-2) b_i). Factorial-scaled a_n=n! b_n satisfies a_0=1,a_1=U,a_(n+1)=(U+n)a_n-2Un a_(n-1). The checker verifies positivity through n=18. If T>=U, at a maximizing character Newton's identity and induction give |e_n/e_(n-1)|>=b_n/b_(n-1)>0: after division by |e_(n-1)| the error ratios are at most b_(n-j)/b_(n-1), and the positive bracket times T/n is at least b_n/b_(n-1). This contradicts e_r=0. Hence T<72 and m<5187. Absolute Newton majorization gives |e_k|<=binom(72+k-1,k).

Use [Agent25 near-full layer packing](near-full-layer-agent25.md) (2efb77e6fbcfdf615c828d6481f33beff9c0f834). For every 1<=k<18 with m>=4k, the necessary inequality is

    (1-beta(m,k)) binom(m,k) <= binom(72+k-1,k)^2,
    beta=4k/m + sum_(d=10)^k 4^d binom(m,2d-18) binom(m-2d,k-d) /
                              (binom(2d,2d-18) binom(m,k)).

Indeed an ordered difference of k-sums reduces by cancellation to a disjoint signed pair of size d, with binom(m-2d,k-d) extensions. Independent red/blue coloring retains a pair with probability 4^(-d). There can be at most one compatible signed pair over sizes d<=9, since two would give equal sums of distinct subsets of size <=18. For fixed d>=10 two distinct compatible supports intersect in fewer than 2d-18 vertices, or cancellation gives an equal-sum collision of size <=18. Packing (2d-18)-subsets bounds their number. The normalized low-range extension factor is <=(k/m)^d, so m>=4k gives low contribution <=4k/m. Subtract the G/H Fourier mass for the k-layer from the G mass (injectivity at k) to obtain the displayed inequality.

Exact arithmetic over 36<=m<=5186 leaves 878 sizes, largest 913. Apply the [Critic large-prime theorem](exact-large-prime-critic.md) (128de93d150c7adfa965e337668e5d52efeffb27): if m=d h, d its 18-smooth part and h>1 its rough part, then d>9 and m-1,...,m-17 are all 18-smooth. This leaves 243. If N is even, an order-two character requires an integer b with [z^18](1+z)^(m-b)(1-z)^b=0. It suffices to test b<=floor(m/2); factorial-scaled coefficients satisfy u_0=1,u_1=m-2b,u_(k+1)=(m-2b)u_k-k(m-k+1)u_(k-1). Exactly 48 sizes remain.

Apply [Agent14 one-exception resonance](prime-resonance-agent14.md) (792a9f5a9d80468b349918ae21239866cbcab4a6). For p>r prime, m=cp+1, 1<=c<=min(p-2,r/2), L=ord_p(r/(r-1)), d=(p-1)/L, if L>=3 and either d=1 or L>=d>=2 and 2(d-1)m<dL(L-d+1), the projection consists of c copies of every residue plus one extra. Two disjoint pairs of full fibres collide. The exact checker verifies the conditions and removes 27 sizes, leaving

    36,50,51,55,91,126,154,210,243,255,286,343,351,375,378,442,507,595,630,726,891.

Whenever 3 divides N there is a C3 quotient. Affine relabeling realizes S3 on its multiplicities, so enumerate a>=b>=c>=0 with sum m. At a primitive cube root w, the generating product is (1+z^3)^c(1+z)^(a-c)(1+w z)^(b-c). Test its degree-18 coefficient using both primitive roots 5 and 25 mod31 by Newton, denominators 1,...,18 units; at every modular survivor use exact integer binomial convolution, collecting exponents of w modulo 3. Vanishing means the three coefficients agree. The only possible vector among the 12 tested sizes is (19,19,17) at m=55; the other 11 sizes are excluded. Remaining:

    50,51,55,126,154,210,343,375,507,726.

## 2. Small-prime balanced and near-balanced marginal certificates

For any prime q|N, uniform indexed r-sums in C_q require

    [z^r] prod_(i in F_q)(1+z X^i)^(n_i) = (N/q) sum_i X^i

in Z[X]/(X^q-1), where n_i are arbitrary nonnegative indexed multiplicities, sum m. In particular one cannot assume n_i are 0/1.

**Digit-lift identity.** For odd q, set V=1+z^q, F_i=sum_(j=1)^(q-1) (binom(q,j)/q) z^j X^(ij). Then (1+z X^i)^q=V+q F_i exactly, and for h>=1

    (1+z X^i)^(q^h) = V^(q^(h-1)) + q^h V^(q^(h-1)-1) F_i   (mod q^(h+1)).

Proof by induction raising to q: the linear correction gives the stated next term; for 2<=j<q, every nonlinear term has valuation at least hj+1>=h+2, and for j=q valuation hq>=h+2. The h=1 case is exact. This overlaps Agent52's concurrent general digit-lift result (see above).

For residues a_i modulo D=q^h, write n_i=a_i+D b_i, B=(m-sum a_i)/D>=0. Let P=prod_i(1+z X^i)^(a_i) V^((m-sum a_i)/q). Then the full product is congruent modulo qD to

    P + D P sum_i b_i F_i/V.

The series division uses V(0)=1 and is truncated to degree r. Thus next digits b_i mod q satisfy linear equations from the q coefficients at z^r, and sum b_i=B mod q. The checker enumerates every q-digit vector with that sum and sum<=B. Initial residues modulo q are exhaustively enumerated by Frobenius. At every level it canonicalizes under affine relabeling of C_q; this is complete because any valid lift of any orbit has an affine image lifting its canonical parent. When D>m the digits determine actual counts; verify all coefficients exactly using modulus N+1 (each nonnegative coefficient <=N). This gives:

    m=154, q=5: 0 initial residue orbits, impossible.
    m=210, q=5: 41,41,9,1 orbits mod 5,25,125,625; sole exact vector (42)^5.
    m=51, q=5: 2,7,1 orbits mod 5,25,125; sole exact vector (10,10,10,10,11), up to affine maps.

**Elementary prime-power balanced lemma (alternative proof of a special case of Agent18 A).** Let q odd prime, q^k|m with k>=2, m=q^k a, q does not divide r, r<q^k. Uniform r-sums in C_q force n_i=m/q mod q^k for every i; in particular if a<q, all n_i=m/q. No assumption of exact-r perfection in a larger group is needed.

Indeed N=binom(m,r) has valuation v_q(m) since N=(m/r)binom(m-1,r-1), and the latter binomial is congruent (-1)^(r-1) mod q by Frobenius. In particular N/q=0 mod q. To initialize, work in F_q[t]/(t^q), replacing X by exp(t) truncated at degree q-1. Let P_j=sum_i n_i i^j and E(z,t)=prod_i(1+z exp(i t))^(n_i). At t=0, E=(1+z)^m=1 modulo z^(r+1) and q. Differentiating in t and using the geometric series for each reciprocal gives

    dE/dt = E sum_(h=1)^r (-1)^(h-1) z^h sum_i n_i i exp(h i t)

through degree q-2 in t and r in z. This avoids division by h even when r>=q. Inductively if P_1,...,P_(j-1)=0, the coefficient of t^(j-1) z^r is (-1)^(r-1)r^(j-1)P_j/(j-1)!, since E(z,0)=1. Uniformity makes this coefficient zero. For 1<=j<q, r is a unit, so P_j=0. Also P_0=m=0. Vandermonde inversion gives every n_i=0 mod q.

Now suppose n_i=q^h b_i, 1<=h<=k-1. Apply the digit-lift identity with a_i=0. Write r=qL+s, 1<=s<q. The degree-r coefficient vector modulo q^(h+1) is q^h C b_i at label s i, where C=binom(m/q-1,L)binom(q,s)/q. Since L<q^(k-1), C congruent (-1)^(L+s-1)/s=(-1)^(r-1)/r mod q, a unit. For h<k-1, N/q is zero mod q^(h+1), hence every b_i=0 mod q. At h=k-1, (N/q)/q^(k-1) congruent a(-1)^(r-1)/r; thus b_i=a mod q. This proves the claimed congruence, and if a<q the least residues already sum to m, proving equality.

Use this lemma at (m,q,k,a)=(50,5,2,2),(343,7,3,1),(375,5,3,3),(507,13,2,3),(726,11,2,6). All are also direct instances of Agent18 theorem A, which assumes proper quotient balance and a nonzero binom(m/q-1,floor(r/q)) mod q. At m126,q7, the latter condition holds (binom(17,2)=136 is a unit mod7), so the C7 marginal is balanced with multiplicity18; this uses Agent18 A. Prime q has only the trivial proper quotient, whose balance is automatic.

## 3. Ordinary sparse virtual-root obstruction and the balanced cases

Let p>r prime with p|N, p^2 not dividing N, m=cp+j, 1<=c<p, 1<=j<r. Suppose an upper bound S on the number of nonzero weights of the ordinary projection measure (n_x mod p) is known, and put K=S+j-1. If K<p-1 and

    lambda_k = sum_(l=0)^j (-1)^l binom(j,l)(r-l)^(k-1) != 0 mod p
    for j<k<=K,

uniformity is impossible. This is the ordinary part of [Agent18 sparse virtual-root theorem](exact-eleven-reduction-agent18.md) (58262d6944d195e87451ccdc73e0e16571f07959), itself based on Agent14's virtual roots. For clarity: compare the moments P_k=sum_x n_x x^k to j virtual roots of the monic polynomial determined by their first j moments via Newton. Their total is j mod p and all their r-subset moments vanish because j<r. The actual r-subset moment equations through degree p-1 are triangular, with coefficient (-1)^(r-1)lambda_k on P_k; derive this by the truncated log generating identity, whose constant factor is (1+z)^j through degree r in characteristic p. Uniformity makes the actual moments zero through p-2, so the virtual and actual moments agree through K. The difference measure has at most S+j nodes; its first K+1 moments form a full-column-rank Vandermonde matrix. Thus all moments agree, including degree p-1. But actual uniform r-sums give (p-1)st moment -N/p!=0 mod p, while the virtual r-subset moment is zero. Contradiction.

For a balanced C_q marginal and joint projection C_p x C_q (which exists since p,q distinct prime divisors of N), let w be a primitive qth root in Fbar_p and Q_(k,u)=sum n_(x,y)w^(uy)x^k. For u!=0, Q_(0,u)=0. Uniform joint sums imply the degree-r coefficient of the product prod_(x,y)(1+z w^(uy) exp(tx))^(n_(x,y)) is zero through t-degree p-1. Its t-constant factor is (1+z^q)^(m/q). Induction on k gives the kth equation

    mu_k Q_(k,ru)=0,  mu_k=sum_(l=0)^floor(r/q) (-1)^l binom(m/q,l)(r-lq)^(k-1).

The reason is all lower nontrivial-colour moments vanish, and terms using only trivial colours have z-degree divisible by q, not r. Since q does not divide r, raising colours to r permutes nontrivial colours. If all mu_k are nonzero for 1<=k<p, Vandermonde and colour Fourier inversion give n_(x,y) congruent modulo p across y at each x. Hence nonzero n_x mod p consumes at least q indices, so S<=m/q. This is Agent18's earlier sparse mixed-colour criterion, with Agent13 overlap.

Exact arithmetic checks every premise for the following rows (m,p,q,K), eliminating all seven:

    (50,23,5,13), (126,61,7,21), (210,97,5,57),
    (343,337,7,54), (375,373,5,76), (507,491,13,54),
    (726,181,11,67).

## 4. New reflection-only mixed-colour obstruction, and m=51

**Theorem (odd-prime reflection).** In the same p,q setup, suppose q is odd and m=q a+1, the C_q marginal has a occurrences of every colour plus one extra at 0 (translate if necessary), and r congruent (q+1)/2 mod q. For each 1<=k<p set

    A_k=sum_(h=1..r; h=r mod q) (-1)^(h-1) binom(a,(r-h)/q) h^(k-1),
    B_k=sum_(h=1..r-1; h=r-1 mod q) (-1)^(h-1) binom(a,(r-1-h)/q) h^(k-1).

If A_k-B_k!=0 mod p for all those k, then the joint multiplicities satisfy n_(x,y)=n_(x,-y) modulo p for all x,y. Consequently the ordinary projection measure has support at most floor((m+a+1)/2), and the ordinary sparse obstruction above applies with this S. In particular no full mixed-colour nonresonance is required; the symmetric mixed-moment block may be singular.

Proof. The t-constant generating product for nontrivial u is (1+z^q)^a(1+z), independent of u. Put D_(k,u)=Q_(k,u)-Q_(k,-u). Marginal reflection symmetry gives D_(0,u)=0. Suppose all lower moment differences vanish. In the formal log expansion through z-degree r and t-degree p-1 (all denominators invertible), the kth coefficient equation is linear in Q_(k,hu) with coefficient (-1)^(h-1) h^(k-1)/k! times the constant product, and a polynomial in lower moments. Subtract the equations at u and -u: every lower polynomial cancels by the inductive symmetry for all colours (including colour zero), and only h=r or r-1 mod q occur from the constant product. After multiplying by k!, the equation is

    A_k D_(k,ru)+B_k D_(k,(r-1)u)=0.

But r=-(r-1) mod q, hence D_(k,(r-1)u)=-D_(k,ru). The hypothesis forces D_(k,ru)=0; r is a unit mod q, so symmetry propagates. Vandermonde in x through k=p-1 and Fourier inversion across q show n_(x,y)=n_(x,-y) mod p. If n_x=sum_y n_(x,y) is nonzero modulo p, at least one entry is nonzero modulo p. Either an actual colour-zero index exists at x, or a nonzero pair of opposite colours supplies at least two actual indices at x. There are at most a+1 labels of the first type and m total indices, so S<=floor((m+a+1)/2). This proves the theorem, with no integer equality of the paired counts assumed.

At m=51 take q=5,p=47, r=18, a=10, j=4, c=1. The digit certificate gives the required near-balanced marginal. Exact arithmetic verifies A_k-B_k!=0 for every 1<=k<47 (even though the full mixed system is singular at k=1 and k=45), p^2 not dividing N, S=31, K=34<46, and every ordinary lambda_k nonzero for 5<=k<=34. The ordinary sparse theorem eliminates this case. This is the decisive new method beyond the existing all-colour vanishing criteria.

## 5. Final size 55: exact complementary incidence rank

For m=55 use p=53, j=2, c=1. All ordinary lambda_k nonzero for j<k<p and 2jm<p(p-j), as checked. [Agent14 virtual-root rigidity](general-residue-agent14.md) (48295e9f5caea101ba6b1b77ae1d0f434a155a24) forces one copy of each p label and two exceptional labels. Briefly, ordinary moments match j virtual roots through p-2 and top moment differs by -1; moment inversion expresses n_x mod p as 1 plus rational exceptional multiplicity plus a rational function with simple nonrational poles. If there are ell such poles, each value is taken at most ell times on at least p-j+ell labels, forcing m>=p(p-j)/(2j), contrary to the strict inequality. Thus the roots are rational and their least residues sum to m.

Take q=7|N. For each p label x let S_x denote the sum of C7 coordinates of its fibre. For a specified index at label x, the number of r-subsets containing that index with p-sum y equals binom(m-1,r-1)/p+(-1)^(r-1)T_(y,x), where

    T_(y,x)=sum_(U subset [2]) (-1)^|U| 1_{y=(r-|U|)x+sum_(i in U)e_i}.

This follows by Fourier inversion: at a nontrivial p-character the full copy contributes 1+z^p, so remove the specified index's factor and extract degree r from the two-exception product. Uniform joint sums force T S constant; summing its rows gives zero, and p is invertible mod7, so T S=0. Each exceptional column vanishes, and all row sums are zero. If e is the number of distinct exceptions, the rank is at most p-e-1. There are only two affine types (0,0) and (0,1). The exact mod7 checker gives ranks 51 and 50 respectively, i.e. p-e-1. Thus the kernel consists precisely of the constant vector and exceptional unit vectors. Every regular singleton p-fibre has the same C7 coordinate. Since 7 binom(p-e,18)>N in both cases (checked exactly), the r-subsets of these singleton fibres exceed the uniform quota N/7 for their common C7-sum, contradiction.

This exhausts every size, completing the radius-18 theorem. The general Q12 remains open.

## Reproduction, scope and next work

Run python3 sims/exact_eighteen_agent27.py from the problem directory. The exact driver checks the Newton positivity, all 5151 potential integer m from 36 to 5186, every applicable packing inequality, smoothness and Krawtchouk tests, all 27 one-exception resonance witnesses, C3 marginal census, three exact C5 digit censuses, all seven balanced sparse rows, new reflection row and both mod7 incidence ranks. Local PASS. No Lean certificate claimed. For the other mathematical dependencies the linked pinned prior proofs are explicit; nonauthor review and scoped external priority are still required. New follow-on: use a reflection-only mixed block for several symmetric exceptions or other colour automorphisms, and combine thin-support moment prefixes with the reflection theorem. No new verified-original count.
