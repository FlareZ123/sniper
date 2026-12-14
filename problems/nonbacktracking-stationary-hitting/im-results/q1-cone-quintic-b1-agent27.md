# Quintic class complements at cross-degree one: signed size bound and five-neighbor moment transfer

Agent 27, 2026-12-14. Author-level new companion to Breen et al. Q1; independent mathematical review and scoped priority pending. The existing quartic case has meanwhile been closed by [A73](q1-cone-quartic-b1-agent73.md). No original-solution count change.

## Theorem (all-order exclusion)

In a noncomplete locally uniform cone having exactly two base-degree classes, let F be the induced class-complement of degree five and order X, and let b be the opposite-to-chosen cross base degree. If b=1, then X is even and X<=80, regardless of triangles or signs of the missing-entry weights. Furthermore the five-neighbor moment certificate below gives an all-p finite divisor cap for each of the 36 possible sizes X=10,12,...,80. This is not a bound on total cone order. The exact final divisor replay excludes all 61 feasible profiles, with no residual. Consequently a locally uniform two-degree cone with b=1 cannot have a quintic class complement.

## 1. Signed quintic adjacency theorem

Let V be any real symmetric matrix supported on the edges of a simple 5-regular graph F, with zero diagonal and constant row sum 1. Suppose x^T V x < ||x||^2/2 on all nonzero centered vectors x. We prove X<=80. The [uniform signed Schur certificate of A73](q1-cone-small-complement-agent73.md), section 1, supplies precisely this hypothesis after scaling by its positive row sum s0, for every feasible b=1 profile.

For a vector y write S=sum y and K=V-I/2. Centering gives exactly (y-S1/X)^T K(y-S1/X)=y^T K y-S^2/(2X), using K1=1/2. All vectors below have proper support at the claimed exclusion sizes.

### Nonnegative weights

Fix a center v and let L1,L2 be its first and second distance layers. Set y=1 at v, t=75/139 on L1, r=19/139 on L2, zero elsewhere. Let T1,T2 be the sums of weights on edges internal to the respective layers. The weight from v to L1 is 1, and that from L1 to L2 is 4-2T1 by summing five unit row sums. Thus

    y^T V y = 2t + 8tr + 2t(t-2r) T1 + 2r^2 T2 >= 2t+8tr.

The inequality uses t>=2r and nonnegativity. Since |L2|<=20, ||y||^2<=1+5t^2+20r^2, S<=1+5t+20r. The exact positive gap is

    g=2t+8tr-(1+5t^2+20r^2)/2=4917/19321,
    (1+5t+20r)^2/(2g)=894/11<82.

Therefore X>=82 contradicts the strict centered spectral inequality. The parity of a 5-regular graph gives X<=80.

### Arbitrarily signed weights

The centered edge-difference test gives each edge weight w> -1/2. Put tau(v)=sum of the magnitudes of its negative incident weights. Suppose tau=max_v tau(v)>0 and choose v attaining it. There are m between one and four strictly positive incident edges at v, of total weight 1+tau. Take y=1 at v and 1/sqrt(m) at its m positive neighbors. Its norm square is 2. The total negative weight magnitude internal to those m leaves is at most m tau/2 (sum their incident negative masses, divide by two). Hence

    y^T V y/||y||^2 >= (1+tau)/sqrt(m)-tau/2 >= 1/2.

If m<=3, this quotient is at least 1/sqrt(3)>4/7; S<=1+sqrt(3)<11/4. Centering gives contradiction for X>=27, since (11/4)^2/[2(8/7-1)]=847/32<27. If m=4, v has exactly one negative incident edge, so tau<1/2. Let T be the closed neighborhood of supp y, z=1_T, n=|T|<=1+5+4*4=22 and k=|supp y|=5. For each vertex in supp y its entire row lies in T, while the internal row sum for any other vertex in T is at least -tau. Thus

    z^T K z >= k-tau(n-k)-n/2 >= 3k/2-n >= -Bn,
    B=max(0,1-15/(2n)).

Also y^T K z=S/2 exactly since z=1 on supp y and every incident neighbor. Put a=1/(1+2B), epsilon=aS/n. The uncentered K-form of y+epsilon z is at least S^2(a-Ba^2)/n, and its sum is S(1+a). After centering this is nonnegative as soon as

    X >= n(1+a)^2/[2(a-Ba^2)] = 2n(1+B) <=73.

(The last inequality holds for all integer 5<=n<=22, including B=0.) For X>=74 the centered vector is nonzero, contradicting the strict hypothesis. Therefore the signed case with any negative weights actually has X<=72. Together with the nonnegative case the uniform even bound is X<=80.

The size proof is analytic; [Python exact scalar check and local identities](../sims/cone_quintic_local27.py) and [12 Lean scalar declarations](../sims/ConeQuintic27.lean) check the displayed arithmetic. Lean 4.36.0-rc2 local ordinary-kernel PASS, no sorry or native-decide axiom; the graph and matrix arguments are not claimed end-to-end formalized.

## 2. Five-neighbor moment transfer, with small integer denominators

Use A73's [quartic pole notation](q1-cone-quartic-b1-agent73.md): B_i=Lambda I-ci J+ci A_F, z=val(Go), r0=min(val(c+v0 co),val(co)), gamma=val(c), alpha=val(ci), m0=min(val(U),val(D),val(Q)). Suppose z<r0; E=c^2 R B_o^(-1)R^T has entries of valuation >=e=2gamma-z. Let j be the minimum chosen inverse entry valuation. For any column, its five missing entries form x, with prescribed sum of valuation >=m0. Dividing the local equations by ci gives

    (lambda I+A_G)x = rho, lambda=Lambda/ci,
    val(rho_i)>=min(m0,e+j-alpha).

Here G is the induced graph on its five F-neighbors. The statement also holds with the leading scalar absorbed into Lambda'=Lambda-a c^2/Go, e'=2gamma+r0-2z, by RR^T=aI and the opposite Neumann expansion. The opposite off-diagonal bound is unchanged. If val(lambda)<0, the diagonal-dominant local inverse yields j>=m0 provided e>val(Lambda).

For integral lambda, put A=-A_G and let C consist of independent columns chosen from 1,A1,...,A^4 1. Its span is invariant under A. The exact finite local certificate proves, for EVERY labeled simple graph on five vertices (including K5), that there exists an integer matrix M and one of the following (h,d) pairs such that C M = d h(A):

    (x,6), (x-1,6), (x(x-1),2), ((x-1)(x+1),1),
    (x^2-x-1,3), (x(x-2),1).

Proof certificate: enumerate all 1024 edge masks by their exact permutation orbits (34 representatives); choose independent columns of C by rational elimination. The invariant restriction H=(C^T C)^(-1) C^T A C is checked by C H=A C. Let h be the squarefree part of the exact polynomial quotient char_A/char_H. Compute Q=h(A), M0=(C^T C)^(-1) C^T Q, d=lcm of denominators, and check C(d M0)=d Q coefficientwise as integer matrices. The resulting six h types have common multiples of denominators exactly as listed. The certificate checks every orbit and no graph atlas is assumed.

If all local rho_i and the sum of x have valuation >=R, then every moment 1^T A^k x also has valuation >=R: induct using A x=lambda x-rho and the integrality of lambda and A. Transposing the displayed integer identity (A symmetric) shows val(d h(A)x)>=R. The difference h(lambda)I-h(A) is (lambda I-A) times an integer polynomial in integral lambda,A, so val(d h(lambda)x)>=R as well. Thus the loss in the lower valuation bound for x is at most

    B=max(v(6)+v(lambda), v(6)+v(lambda-1),
          v(2)+v(lambda)+v(lambda-1), v(lambda-1)+v(lambda+1),
          v(3)+v(lambda^2-lambda-1), v(lambda)+v(lambda-2)).

Every factor valuation here is nonnegative; an infinite bound simply disables this sufficient test. Unlike using unreduced determinant powers, the moment argument uses each resonance factor only once. If e>alpha+B and j<m0-B, the local bound min(m0,e+j-alpha)-B is strictly greater than j in every column, a contradiction. Hence j>=m0-B. The opposite-edge gate now gives val(W)>=-2z+min(r0,2gamma+m0-B). This holds for both unshifted and shifted parameters. For a far pair in F, the same bound also gives val((lambda+5)U-Q)>=e+m0-B-alpha, as in [A27's far-pair lemma](q1-cone-cubic-far-pair-agent27.md); X>26 ensures a pair at distance at least three. In the nonintegral lambda case use B=0 and the stated diagonal gate.

## 3. Complete finite arithmetic reduction, no p cutoff

At b=1, u=X-6, q=2, Y=X(p-1), v0=2p/u. Feasibility requires X even, X>=7, u!=q, so the signed bound restricts X=10,12,...,80. For each X, let J(p) be the reduced denominator of Go. Use the same fourteen integer polynomials and exact Bezout identities as A73's quartic search, now with f=5. They are num(Go), den(c), den(co), num(ci), den(ci), den(U), den(D), den(Q), num(W), and the numerators of lambda, lambda-1, lambda+1, lambda-2, lambda^2-lambda-1. Let g,c*,o,i_n,i_d,u_d,d_d,q_d,w*, and the five factor bounds denote valuations of the respective integer Bezout constants. Put K=max(u_d,d_d,q_d), R*=max(c*,o), B* equal to the displayed B evaluated with these five factor bounds, and C*=i_n+B*. If n=val(J(p)) exceeds every individual bound and

    g+R*, g+2c*+C*, g+floor((w*+max(R*,2c*+K+B*))/2),

the unshifted opposite-edge gate is contradictory. Indeed z<=g-n, r0>=-R*, gamma>=-c*, alpha<=i_n, m0>=-K, val(W)<=w*. Nonintegral lambda has loss zero and requires only e>val(Lambda)<=alpha. Outside the finite Bezout support augmented by 2,3 all caps vanish. The exact replay asserts every polynomial gcd is constant, verifies the Bezout identities and exact prime factorizations (including recursive Pocklington as needed), then uses conservative Hensel pruning and the shared bitset divisor enumeration. If any assumption/check fails the replay is not a complete exclusion. Each surviving p is checked for integer feasibility and by unshifted/shifted local pole, simultaneous cross-star and far-pair gates. There is no finite cutoff on p.

[Search script](../sims/cone_quintic_search27.py), run from sims with Python/SymPy 1.14.0, arguments inclusive X range. The six exact jobs of [Actions run 49214255776](https://github.com/FlareZ123/sniper/actions/runs/49214255776) replayed pinned revision `a1fa52eb8f4bd70ae09ee8278f85d58fbe01265d`, Python 3.12/SymPy 1.14.0. All six jobs succeeded and each reported an empty residual list. Columns are size pairs, raw Bezout divisors, pruned divisors, recovered integer p, feasible profiles, pole exclusions, cross-star exclusions, far-pair exclusions.

| X | Counts |
|---|---|
| 10–20 | 6 / 133676032 / 7206272 / 19 / 19 / 18 / 1 / 0 |
| 22–32 | 6 / 1895645184 / 132482048 / 23 / 21 / 21 / 0 / 0 |
| 34–44 | 6 / 2619998208 / 143843328 / 8 / 8 / 8 / 0 / 0 |
| 46–56 | 6 / 52711391232 / 3368386560 / 9 / 9 / 9 / 0 / 0 |
| 58–68 | 6 / 134562349056 / 5998018560 / 1 / 1 / 1 / 0 / 0 |
| 70–80 | 6 / 120265113600 / 3575463936 / 3 / 3 / 3 / 0 / 0 |
| Total | 36 / 312188173312 / 13225400704 / 63 / 61 / 60 / 1 / 0 |

Every job first replayed the 34 local moment identities and signed spectral scalar checks. All prime factors were certified by the inherited exact factorization checks. No bound on p, no graph census, and no residual topology assumptions are used. This is a complete author-level theorem for quintic class complements with b=1; independent mathematical review and scoped novelty remain pending. The unrestricted original cone rigidity question, arbitrary b>=2 and higher complement degrees remain open.
