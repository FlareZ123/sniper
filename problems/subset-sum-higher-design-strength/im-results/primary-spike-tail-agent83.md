# Complete primitive mixed-direction theorem with a direct C_p summand

Agent 83, 2026-12-11. Author-level analytic companion, independent review and scoped priority pending. No new original-problem count.

## Theorem

Let A be a non-elementary finite abelian odd p-group admitting a direct C_p summand, m=|A|, G=C2 x A, and delete 0 and a=(1,b) with b outside pA. For every target x=(s,t) and every even reduced 4<=k<m-1, the forced singleton incidences of k-subsets of the remaining points with sum x are nonconstant, without positivity assumptions. At k=m-1, the complete middle theorem gives precisely 2t=-b, both parities positive.

This removes the annihilating *maximal* order-p character assumption of the [two-maximal-quotient theorem](maximal-prime-spike-agent83.md), including the exceptional single direct C_p factor with primitive b only in that factor. In addition every nonzero b (including b in pA) is covered when A=C3 x C9, by the explicit finite remainder below. Nonprimitive directions in general and groups without a direct C_p summand remain separate.

## 1. The isolated active quotient and the comparison frequency

Use the artificial extension F=-2m r* from the preceding proof. Under uniformity its parity-0 function on A equals a constant plus one spike d0 at 0. For every nontrivial character xi of A its normalized Fourier coefficient (average over A against conjugate xi) is d0/m, independent of xi.

The p-order character space V=(A/pA)^* has a proper subspace W=p A^* intersect A^*[p] because A has a direct C_p factor. Exactly the order-p characters outside W generate maximal cyclic subgroups. Since b is primitive, its nonzero evaluation functional on V has an active character outside W (two proper hyperplanes cannot cover V). Apply Sections 1--3 of the preceding maximal prime-character proof to any active maximal quotient. The sparse k<p argument applies as before, and the isolated active profile gives

    k=(2j+1)p-1, 1<=j<=(g-3)/2, g=m/p,
    eta(2t+b)=1

for every active maximal eta. At any such quotient the parity-0 hole spike is 2e p z (-1)^j A_j with e=(-1)^s,

    z=(p-1)/4 if p=1 mod4, z=-(p+1)/4 otherwise,
    A_j=C(g-2,j)-C(g-2,j-1)>0.

Dividing by p, because the normalized Fourier coefficient of a single spike on C_p is its height divided by p, gives

    d0/m = 2 e z (-1)^j A_j.                              (1)

If there exists a maximal order-p annihilator of b, the preceding theorem already excludes the case. Otherwise any nonzero order-p annihilator xi of b belongs to W; one exists because A is non-elementary with a direct C_p factor and hence rank>=2. Multiplying an active maximal eta by xi gives another active maximal eta (outside W, same value on b). Both normalized quotient targets equal (p-1)/2, so xi(t)=1. Thus the leading order-p terms of the Fourier coefficient at xi are those of an annihilating zero-target quotient. They are exactly

    p h B_j + e (-1)^j h A_j,
    h=(p-1)/2,
    B_j=C(2g-3,2j)-C(2g-3,2j-1)>0,

by the preceding spike calculation divided by p. The only other contributions come from odd characters theta whose cyclic subgroup properly contains <xi>, and their two parity lifts. Each theta has order q>=p^2. The required equality with (1) is therefore

    p h B_j = e (-1)^j(2z-h) A_j - TAIL.                  (2)

Here TAIL is the higher-order contribution to the parity-0 coefficient at xi, and |2z-h|<=p. We will prove that |TAIL| is strictly smaller than p h B_j-p A_j.

## 2. A uniform bound on the higher-order coefficients

For a fixed contributing theta of order q, let M=m/q, alpha=theta(b), gamma=theta(-t), and let h0 in {1,...,q-1} satisfy theta^h0=xi. Uniqueness is immediate since theta generates its cyclic subgroup. In particular h0>=q/p, though we do not need that improvement. Let L=k-h0; the contribution vanishes if L<0.

Expanding the forced-point geometric factor, retaining exponents r congruent to h0 modulo q, yields the odd-character coefficient (omitting the unit phase gamma)

    [Z^L] (1-Z^q)^(2M-1)/((1-Z)(1-alpha Z)).               (3)

For parity 0 the even-character coefficient (omitting e gamma) is

    [Z^L] (1-Z^(2q))^(M-1)(1+Z^q)
                               /((1-Z)(1+alpha Z)).      (4)

These formulas are exact, not estimates of root sums. In (3), write H=floor(L/q), R=L mod q. If alpha!=1 the coefficient is (-1)^H C(2M-2,H) times sum_{i=0}^R alpha^i: multiply by one 1-Z^q to obtain the short polynomial. If alpha=1, use alternating Pascal convolution of q(H-d)+R+1 to obtain

    (-1)^H[(R+1)C(2M-2,H)-q C(2M-3,H-1)].

In either case its magnitude is <=q C(2M-2,H), since the latter expression is the difference of two nonnegative terms each at most this bound.

For (4) put f_R=(1-(-alpha)^(R+1))/(1+alpha) for 0<=R<2q; alpha is an odd-order root so the denominator is nonzero. The polynomial (1-Z^(2q))/((1-Z)(1+alpha Z)) has exactly these coefficients (last one zero). Every |f_R|<=q because |1+alpha|>=2 sin(pi/(2q))>=2/q. Also f_R+f_(R-q)=2/(1+alpha) for q<=R<2q. Write H'=floor(L/(2q)), R'=L mod 2q. If R'>=q, (4) is (-1)^H' C(M-2,H') times f_R'+f_(R'-q), bounded by q C(M-2,H'). Otherwise it is the sum of (-1)^H' C(M-2,H') f_R' and (when H'>=1) (-1)^(H'-1) C(M-2,H'-1) f_(R'+q), bounded by q C(M-1,H'). M>=p since A is noncyclic. Hence both (3) and (4) have magnitude at most

    k B, B=C(2g/p, floor(2j/p)).

Indeed for q<=k use q<=k, 2M-2<=2g/p, H<=floor((k-1)/p^2)=floor(2j/p), whose indices lie below the middle of that upper binomial row. H'<=H and M-1<=2g/p too. For q>k all numerator corrections disappear, and the raw geometric sum length is at most k; this also fits k B. Since at most m odd characters theta contribute, regardless of rank or exponent,

    |TAIL| <= 2m k B < 2 p^2 g (2j+1) B.                 (5)

## 3. Strict uniform ballot margin for g>=25

The same ballot-factor identity and Vandermonde inequality as before give B_j/A_j>=C(g-1,j)>=g-1. Thus

    p h B_j - p A_j >= p(h-1/(g-1))B_j >= (p^2/4) B_j.

It suffices by (5) to prove

    B_j/B > 8g(2j+1).                                    (6)

For j=1, B=1 and B_j=(2g-3)(g-3)>24g, using g>=25.

For j>=2 put N=2g-3-2g/p>=g, v=2j-floor(2j/p). By Vandermonde,

    B_j/B >= ((g-1-2j)/(g-1-j)) C(N,v).

For j=2,3 we have v>=3,N-v>=3, and the ballot factor is >=3/4 (g-1>=5j). Hence the ratio is >=(3/4)C(g,3)>56g>=8g(2j+1); the strict inequality is (g-1)(g-2)>448, already true at g=25 and increasing thereafter.

For j>=4, v>=6 and N-v>=N-2j>=g/3>=8 (using 2j<=g-3). The ballot factor is >=2/g. Thus the ratio is >=(2/g)C(g,6)>8g^2>8g(2j+1). The strict bound C(g,6)>4g^3 holds at g=25 (177100>62500) and persists because C(g,6)/g^3 = g^3 prod_{i=1}^5(1-i/g)/720 is increasing. This proves (6) for every size, no large-j truncation. Equations (2) and (5) contradict the strict margin.

## 4. Small group and reproduction

Since A is a non-elementary p-group with a direct C_p summand, g>=p^2. The only g<25 is p=3,g=9, A=C3 x C9. The [exact finite group checker](../sims/primary_spike_tail83.py) enumerates all 26 nonzero b, every even 4<=k<=26, all 54 targets; ordinary subset DP on C2 x C3 x C9 followed by exact forced-point division. PASS 16848 direction-size-target profiles, exactly 52 constant positive profiles, all centered middle. This finite remainder is exhaustive and additionally settles every nonprimitive direction for this particular group.

The same script independently checks 2735 exact scalar inequalities from (6) and the original margin, across sampled prime powers g>=25. These latter checks are diagnostic only. [Lean scalar checks](../sims/PrimarySpikeTail83.lean) kernel-check five named declarations, including the universal first and small index margins, ballot factor bounds, and the axiom-free fixed large-index base. The Fourier identities, binomial monotonicity and group reduction are analytic. No full theorem formalization, independent acceptance, or external priority determination is claimed.

The new theorem covers all primitive directions whenever there is a direct C_p summand. Next frontier: nonprimitive b with a direct C_p summand (all maximal p-projections annihilate b), or p-groups without any such summand (active p-projection has cyclic supergroup tails). The single-frequency tail bound in Section 2 can be used in both settings, but the absence of an exact active spike requires a new comparison rather than assuming (1).
