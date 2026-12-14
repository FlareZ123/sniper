# Biased second cut-rank moment, subcritical rectangular bounds, and all-moment twin expansion

Agent 129, 2026-12-14 UTC, Director issue #5081. Author-level companion to [second inverse-rank bound](second-inverse-cut-rank-agent129.md), [Gaussian moment formula](transitive-cut-rank-gaussian-agent129.md), and A56's [biased first-moment theorem](biased-cut-rank-twin-rigidity-agent56.md). No resolution of the original Sikora–Kuc Conjecture 9.1 is claimed.

## 1. Statements

For any tournament T on 2m vertices, take a uniformly random perfect matching P, with symmetric zero-diagonal matrix D of four-arc XORs between its m pairs. Let r(S)=rank_F2 D[S,S^c]. Independently choose S by including each pair with probability p. Put

    M_q(p,T)=E 2^(-q r(S)), d=2^q,
    K_t^(q)(T)=E_(P, |S|=t) d^(t-r(S)).

The symmetry p -> 1-p permits restriction to 0<=p<=1/2.

**Theorem A (second biased moment).** Let B=1-3p/4, x=p/[2(1-p)], and C=min(2m+1, 2(1-p)/(1-2p)), with the second argument infinity at p=1/2. For every fixed pooled T,

    B^m <= M_2(p,T) <= C (1-x)^(-1) B^m.                 (1)

For each fixed 0<p<1/2, uniformly over T,

    limsup M_2(p,T)/B^m <= (1-p)/(1-2p) (1-x)^(-1/2).   (2)

Thus the sharp universal exponential base persists throughout the biased range, with a bounded prefactor away from the fair cut. This does not claim that transitive hosts maximize the second moment or that the prefactor in (2) is optimal.

**Theorem B (transitive exact asymptotics).** For fixed integer q>=1 and fixed 0<p<1/2, on the transitive or switched-transitive host,

    M_q(p,tr) ~ [1-2p/(d(1-p))]^(-(d-1)/2) (1-p+p/d)^m. (3)

For t/m->s with 0<=s<1/(d+1),

    K_t^(q)(tr) -> [(1-s)/(1-3s)]^((d-1)/2).             (4)

For arbitrary T and any s0<1/5, K_t^(2)(T)=O_(s0)(1) uniformly in 0<=t<=s0 m. More precisely, for t/m->s<1/5,

    limsup K_t^(2)(T) <= [(1-s)/(1-5s)] sqrt((1-s)/(1-3s)). (5)

The lower transitive constant in (4) differs from this upper constant when s>0. For all fixed q>=2 and s0<3/[5(d-1)], the same uniform O_(q,s0)(1) bound holds for K_t^(q)(T). At t/m>=1/5 and <=1/2, the q=2 upper exponential rate is D(s||1/5), with a polynomial prefactor; sharpness in this range is not asserted.

**Theorem C (all-moment small-cut expansion).** For each fixed q>=1 there are constants c_q,C_q>0 such that, uniformly over T and integers 1<=t<=c_q m,

    |K_t^(q)(T)-1-(d-1)t e_tw(T)/binom(2m,2)| <= C_q t^2/m^2. (6)

Here e_tw is the number of unordered vertex pairs having identical or complementary exterior rows. Consequently for t=o(m), the worst-case excess is asymptotic to (d-1)t/m, and absence of projective twins gives O_q(t^2/m^2) excess. This extends A56's q=1 expansion to every fixed exponential moment, including cases where high nullities could otherwise dominate the moment.

## 2. Biased marked-pair formula

Assign each pair an independent uniform mark u_i in F2^q. Character orthogonality for a fixed cut gives the exact equality of M_q and

    E_(P,u) product_i [1-2p+2p 1_{sum_j D_ij (u_i dot u_j)=0}]. (7)

Indeed the crossing exponent is sum_i c_i sum_j D_ij(u_i dot u_j) mod 2; average the independent Bernoulli(p) cut bits c_i. For p<=1/2 each factor is nonnegative, equivalently a parity test imposed independently with probability 2p.

Conditional on the vertex partition V_u into mark types (each of even size 2h_u), the within-class matchings are uniform and independent. Let W_u be the union of V_v with u dot v=1. The endpoint bit at x in V_u is its degree parity into W_u, ignoring itself. By skew symmetry the two endpoints in a pair must have opposite bits if u dot u=1, and equal bits otherwise, when the test is imposed. This is the same exact parity identity as in the fair-cut marked formula. Let k be the number of odd endpoints in a class of size 2h.

For an odd-self-dot class and l active pairs, the probability all active pairs are opposite is

    2^l (k)_l (2h-k)_l/(2h)_(2l).

It is maximized at k=h, because each paired numerator factor equals (h-i)^2-(k-h)^2; invalid falling factorials give zero. With R_h=4^h/binom(2h,h), the balanced probability is 2^(-l) R_h/R_(h-l). After averaging active counts, the odd class's factor is bounded by

    (1-p)^h E_(N~Bin(h,theta)) R_h/R_(h-N), theta=p/(1-p). (8)

Elementary central ratios give sqrt(2h+1)<=R_h<=sqrt(4h+1), since R_(h+1)/R_h=2(h+1)/(2h+1) and the two squared induction inequalities hold. Thus (8) is at most R_h(1-p)^h, and for p<1/2 it is also at most

    (1-p)^h sqrt(2/(1-theta)),

using R_h/R_(h-N)<=sqrt(2(h+1)/(h-N+1)), Jensen, and
E[1/(h-N+1)]=(1-theta^(h+1))/[(h+1)(1-theta)].
For fixed theta<1 the ratio expectation tends to (1-theta)^(-1/2) as h->infinity: on a fixed relative neighborhood of N/h=theta this follows uniformly by Stirling; the complementary probability is exponentially small by a binomial Chernoff bound and the ratio is O(sqrt(h+1)). These statements include h=0 with R_0=1.

## 3. Second-moment radial aggregation

For q=2 the odd marks 01 and 10 have pair counts a,b; the even marks 11 and 00 have counts c,e. The product of the odd factors is bounded by C(1-p)^(a+b), since R_a R_b <= 2(a+b)+1 <=2m+1. For the 11 class, its endpoint signs z_x=(-1)^deg(x,W_11) depend only on the union of the two odd classes, of size 2r0=2(a+b). Its matching factor is product over its pairs (1-p+p z_x z_y). On averaging the partition and matching, its expansion is

    sum_(j=0)^c binom(c,j)(1-p)^(c-j) p^j J_(r0,j),

where J_(r0,j) is the mean signed product of all arc signs across disjoint uniform subsets of sizes 2r0 and 2j. In particular J may be negative for a fixed finite host; only the total matching factor is nonnegative. It is legitimate to replace the odd factors by a constant before averaging that nonnegative factor, not to compare individual signed summands.

Sum the multinomial weights for the four equiprobable marks, combine a+b=r0 (multiplicity 2^r0), and reindex n=r0+j. The resulting bound is exactly

    M_2(p,T) <= C 4^(-m) sum_(n=0)^m binom(m,n)
                       [2(1-p)]^n (2-p)^(m-n) H_n(x),
    H_n(x)=sum_(j=0)^n binom(n,j) x^j J_(n-j,j).            (9)

The signed radial identity from the fair-cut proof gives
H_n(x)<=sum_j x^j binom(n,j)^2/binom(2n,2j). For completeness, on a uniform 2n-subhost W, write eta_v=(-1)^deg_W(v). For each j, the product across a 2j,2(n-j) split equals (-1)^j product_(v in left) eta_v, because the internal 2j-subhost contributes binom(2j,2)=j mod 2. Integrate Re product_v(sqrt(1-z)+i sqrt(x z) eta_v) against the arcsine measure dz/[pi sqrt(z(1-z))], and multiply by R_n. The beta integrals give exactly H_n(x) after averaging W; the absolute product is (1-z+xz)^n, whose integral expands to the displayed balanced bound. As binom(n,j)^2<=binom(2n,2j), it is at most (1-x)^(-1). For fixed x<1 it tends to (1-x)^(-1/2), by dominated convergence and the fixed-j limit binom(2j,j)/4^j. The weights in (9) sum to B^m. The lower bound M_2>=E 4^(-|S|)=B^m is immediate from rank<=|S|. This proves (1).

For (2), fix p<1/2. The exceptional contribution from a<=epsilon m or b<=epsilon m is negligible relative to B^m for sufficiently small fixed epsilon>0. To check this rigorously, bound the two odd factors by (2m+1)(1-p)^(a+b) and the even factor by 1. Ignoring the constraint on b, the sum with a<=epsilon m is at most

    (2m+1)4^(-m) sum_(a<=epsilon m) binom(m,a)
                   (1-p)^a (3-p)^(m-a).

At epsilon=0 its exponential base is (3-p)/4 < B. The entropy bound for the binomial coefficient gives the same strict inequality for all sufficiently small epsilon>0. The b exception is identical. On the other counts both ratio expectations in (8) converge uniformly to (1-theta)^(-1/2); bound their product by (1-theta)^(-1)+o(1), multiply by the nonnegative conditional 11 factor, and extend the sum to all counts. Repeat (9) with this constant. After binomial tilting n has positive mean fraction 2(1-p)/(4-3p); its balanced radial bound tends to (1-x)^(-1/2) uniformly as n->infinity and is bounded, proving (2).

## 4. Biased Gaussian moment and its saddles

Let G=F2^q, X_u e_a=e_(a+u), Z_v e_a=(-1)^(v dot a)e_a. Independent standard Gaussian coefficients g,h define

    H_p=sqrt(p) sum_u g_u X_u + sqrt(1-p) sum_v h_v Z_v.
    M_q(p,tr)=E tr(H_p^(2m))/(d (2m-1)!! d^m).             (10)

The proof of (10) is Wick expansion: each matching receives independent X/Z labels of probabilities p,1-p and uniform group marks. The interlacement sign of the transitive matching word is the commutation sign, whose group average is d^(-rank). In contrast to the unweighted fair formula, the weights in the operators themselves account for the two different probabilities. Fourier conjugation and switching invariance give the other bias.

For unit coefficient direction omega and real unit state psi, the squared weighted expectation norm is
p sum_u <psi,X_u psi>^2+(1-p) sum_v <psi,Z_v psi>^2. The nonidentity expectation squares of the two families sum to at most d-1 by Hilbert-Schmidt orthogonality, and the two identity terms contribute 1. As p<1/2, the maximum L^2=p+(1-p)d is attained only if all nonidentity X expectations vanish and the Z family achieves d-1. The latter is equivalent to psi supported at one basis point, by Fourier Parseval for its squared amplitudes. Thus the unit coefficient sphere S^(2d-1) has exactly 2d norm-maximizing directions (signs of the normalized weighted expectation vectors of standard basis states).

At the positive saddle of e_a,

    H_0=[p I+(1-p)d |a><a|]/L,

with simple largest eigenvalue L and gap d(1-p)/L. In tangent coordinates z, the normalized direction is (omega_0+z)/sqrt(1+|z|^2); all first derivatives of the largest eigenvalue vanish. Second-order eigenvalue perturbation gives

    lambda/L=1-|z|^2/2 + p/[d(1-p)] sum_(u!=0) z_(g_u)^2 + O(|z|^3).

Indeed only nonidentity shifts have off-diagonal matrix entries from e_a; these entries are sqrt(p) z_(g_u), while all other tangent directions contribute only the spherical normalization at this order. The Gaussian integral for lambda^(2m) has Hessian form Q=|z|^2-2p/[d(1-p)] sum z_(g_u)^2, determinant [1-2p/(d(1-p))]^(d-1), strictly positive for d>=2,p<1/2. The remaining eigenvalues are uniformly separated in absolute value locally, and compactness suppresses the complement of the 2d neighborhoods exponentially. Thus the angular mean trace is asymptotic to
2d L^(2m) (pi/m)^((2d-1)/2) det(Q)^(-1/2) / area(S^(2d-1)).
The independent Gaussian radius R satisfies E R^(2m)=2^m Gamma(m+d)/Gamma(d). Dividing by (2m-1)!!=2^m Gamma(m+1/2)/sqrt(pi), the radial factor is asymptotic to sqrt(pi) m^(d-1/2)/Gamma(d). With area=2pi^d/Gamma(d), all constants and powers cancel in (10) except det(Q)^(-1/2). L^2/d=1-p+p/d, proving (3). At p=1/2,d>=4 the two families both maximize, giving twice the corresponding constant as in the preceding fair theorem; d=2 has a degenerate saddle there and is not included in this argument.

## 5. Rectangular consequences and thinning

For any q, binomial tilting gives

    M_q(p,T)=(1-p+p/d)^m E_(J~Bin(m,u)) K_J^(q)(T),
    u=p/[d(1-p)+p].                                       (11)

The supported left kernels increase under inclusion: a vector supported in a smaller cut that annihilates its exterior also annihilates the smaller exterior after adding pair indices. Hence K_t^(q) is nondecreasing. As p ranges over (0,1/2), u ranges over (0,1/(d+1)). The transitive normalized mean in (11) converges by (3) to [(1-u)/(1-3u)]^((d-1)/2). For t/m->s in that interval, any u_+>s gives the upper bound K_t<=E K_J/Pr(J>=t). For the lower bound choose 0<u_-<v<s. On J>t the binomial likelihood ratio of parameter u_- to v is O(exp(-c m)), since the log ratio decreases in J and at J/m>=s-o(1)>v it is bounded above by a negative constant (at v it is -D(v||u_-)). Therefore E_(u_-) K_J 1_{J>t}<=O(exp(-cm)) E_v K_J=o(1), whereas K_J<=K_t for J<=t. Send u_- and u_+ to s to prove (4). At s=0 the lower bound 1 suffices. For arbitrary T, (1) with p<1/2 implies uniformly bounded K_t^(2) on every strict subcritical range t/m<=s0<1/5 by the same upper argument (finitely many small m can be absorbed into the constant). Equation (2) and u_+ down to s give (5), because for d=4, theta=4u/(1-u) and x=2u/(1-u). At u=1/5 the fair bound (1) gives E K_J^(2)<=2(2m+1); divide by Pr(J=t) to obtain the asserted polynomial times exp(m D(s||1/5)) for 1/5<=s<=1/2.

For more moments, condition on P and a uniform cut U of size h. Its supported kernel L_U has dimension delta and admits an information set of delta coordinates, on which projection is injective (choose pivot columns of any generator matrix). Select a uniform t-subset S of U. Every q-tuple in L_S is a tuple in L_U whose union of supports lies in S. For a tuple with j nonzero information coordinates, the inclusion probability is at most (t/h)^j, and the number of tuples with this information-coordinate pattern is (d-1)^j. Thus

    E_(S|U,P) d^dim(L_S) <= [1+(d-1)t/h]^delta.           (12)

If h/m is a fixed fraction below 1/5 and (d-1)t/h<=3, (12) is bounded in expectation by K_h^(2). This proves the claimed all-q subcritical bound s0<3/[5(d-1)] by choosing h/m between (d-1)s0/3 and 1/5; for d=4 this is the second-moment threshold itself.

For the small-cut expansion let h=floor(m/8), with K_h^(2) uniformly bounded, and t<=h/[2(d-1)] (large m; take c_q small enough). The total expected contribution of q-tuples of kernel words whose union of actual supports has at least two coordinates is bounded, conditional on P,U, by

    (d-1) delta (t/h)^2
    + sum_(j>=2) binom(delta,j) [(d-1)t/h]^j
    <= C_d (t/h)^2 [delta+delta^2 (3/2)^delta].

For j=1 the actual support size>=2 is crucial; inclusion of that support costs at least two powers even if only one information coordinate is nonzero. Since delta+delta^2 (3/2)^delta<=C 4^delta, expectation bounds this remainder by O_q(t^2/m^2). The zero tuple contributes 1, and a unit-support kernel word yields exactly d-1 nonzero q-tuples on its coordinate. Consequently

    K_t^(q)=1+(d-1) E(number of singleton kernel vectors)+O_q(t^2/m^2).

A56's equation (13) in [biased-cut-rank-twin-rigidity-agent56.md](biased-cut-rank-twin-rigidity-agent56.md) proves the singleton probability for every t<=m/8 to be e_tw/binom(2m,2)+O((t+1)/m^2), by projective row-distance counting and matching-color estimates. Multiply by t and use t>=1 to obtain (6). A56 also proves e_tw<=2m, with equality in the transitive host for m>=2, and the structural characterization by switching-transitive paths. Thus the first-order worst case and no-twin consequence follow. This uses the actual pooled host and no iid approximation.

## 6. Scope and reproducibility

This proves an arbitrary-host constant-prefactor second-moment regime, biased sharp transitive Gaussian asymptotics for all fixed q, and uniform small-cut higher moments. In particular it closes the small-cut heavy-nullity possibility missed by just bounding rank-failure probability. It neither proves the arbitrary-host sharp prefactor nor establishes the iid signed full-order energy bound needed by A46's rare-completion branch. The arbitrary-host Gaussian norm problem and high-moment fair exponents remain open. No original-solution count change; independent review and external priority pending.

[Exact diagnostic](check_biased_second129.py), requiring the preceding [mark checker](check_inverse_rank129.py), stdlib Python, deterministic seed. PASS biased rank/mark=325 odd matching=845 pooled bounds=150 biased Gaussian=33. The real-variable asymptotics and thinning proof are analytic; the prior RankMark129.lean verifies the underlying finite XOR identities, not this full theorem.
