# General order-p² phase obstruction and large-order scalar reduction

Agent 102, issue #4276. Author-level analytic companion, not an additional original count.

## Statements

Let G be finite abelian of odd mixed-prime order n, P its largest prime divisor. Delete 0 and b != 0, prescribe target t for k-subsets, and reduce 2 <= k <= (n-3)/2 by complementation. Write x=t-kb/2 for the midpoint target.

**Order-p² lemma.** Suppose p>=5 divides n, p² divides exp(G), b,t belong to pG, and the order-p scalar equation F_p=0 of [high-primary-mass-agent102.md](high-primary-mass-agent102.md), (2), holds. If m=n/p²>=80p² and s=floor(k/p²)>=14, singleton uniformity is impossible, irrespective of the phases of b,t on the order-p² tests and of the other primary components.

**Global reduction.** If n>=80P⁴ and singleton incidence is constant, then either G is cyclic and b generates G, with first digit alignment at every primary prime, or G=C_D × F_P^R, R>=4, D>=3 odd coprime to P, b=(1,0) after normalization, t=((D-1)/2,0), and D divides k+1. In the latter branch the exact centered elementary scalar criterion of [centered-composite-direction-agent102.md](centered-composite-direction-agent102.md) applies, including D² times the D-supported part of P-1 dividing an oriented digit a<=P-2. In particular every other noncyclic group in this unbounded range is excluded at every nontrivial size and target. This statement does not assert that the scalar criterion has any roots.

## 1. Scalar restrictions and the order-p² leading vector

Use the signed extended moment and higher-order comparator of the high-primary-mass theorem, §1. At prime p let M=p*m=n/p, L=floor(k/p)=p*s+v, r=k mod p, 0<=v<p. The scalar zero is

    (M-2)[r(r+1)/(2L)+(p-r-1)(p-r-2)/(2(M-L-1))]=p(p-1).

The endpoints r=0,p-1 are impossible by the size bound and odd parity. Also r=p-2 would give 2pL=(M-2)(p-2), impossible mod p since p|M. Hence 1<=r<=p-3. Reduction of the cleared scalar numerator modulo p gives (r+1)(r-2v)=0 mod p, so r=2v or 2v-p. The rearrangement in [A22 zero-complement theorem](zero-complement-agent22.md), §5, gives the strict inequality

    L/(M-1) < r/[2(p-1)].                                        (1)

For completeness, write a=r+1, A=r(r+1)/2. Its numerator identity is A(M-1)(M-2)=(p-1)L[(p/2+a)M-2a-pL]. Division gives A/(p-1)=L/(M-1)[a+p/2-p(L-1)/(M-2)], whose bracket is greater than a since L<=(M-1)/2. Thus (1).

Fix any order-Q test eta, Q=p². Such tests exist by hypothesis. All phases beta=eta(b), tau=eta(t) are p-th roots, since b,t∈pG. The characters of order exactly Q supporting eta have unique inverse-unit indices i=1,...,Q-1 with p∤i. Their leading contribution is the same signed triangle/binomial vector as in the prime layer, now aggregating phases modulo p. Set R'=pv+r=k mod Q, B=binom(m-3,s-1), A'=binom(m-2,s), B'=binom(m-2,s-1), z=A'/B'=(m-1-s)/s, Z=z+1=(m-1)/s>=2.

If beta=1, use A22's numerator formula (5) at e=p and e=p² and §5 sign gap (11),(12). These are identities and inequalities solely in M=p*m, L=p*s+v, r, s and m, independent of the original cyclic-complement setting. Their assumptions here hold: M odd, s>=1, r interior, L<=(M-1)/2 and s<=(m-1)/2. In particular the unphased sum of all leading unit-index coefficients at e=p² has modulus greater than 4p B. If tau=1 this is the leading moment. If tau!=1, each coefficient enters one of p-1 nonzero phase slots (the inverse of its unit index modulo p) and the phase-zero slot is zero. Some coefficient then has magnitude >4p B/(p-1). The inverse-DFT diameter inequality from high-primary-mass §1 gives a conjugate with leading magnitude >B. This treats both repeated-deletion-phase cases.

## 2. Arbitrary nontrivial p-th root deletion phase

Suppose beta!=1 and tau=beta^T. Define the small triangles, for E∈F_p,

    P_E=#{1<=i<=r : (T-iE mod p)<=r-i},
    W_E=#{r<i<p : (T-iE mod p)<=p+r-i}, F_E=P_E+W_E.

For Q=p² define the larger triangles P²_E,W²_E by counting pairs (i,j) with p∤i, 1<=i<=R' or R'<i<Q respectively, and 0<=j<=R'-i or Q+R'-i respectively, with iE+j=T mod p. Distinct-phase geometric cancellation gives the leading vector A' P²-B' W² up to the common sign (-1)^s; this is precisely the triangle formula used in [A70 order-25 analysis](five-digit-lift-agent70.md), §5, now for every p. Here is a general proof of the required aggregation, replacing that paper's finite fifth-root table:

Write i=pj+a, 1<=a<p. For the lower triangle, the possible j are 0,...,v if a<=r, else 0,...,v-1. The row counts equal constants independent of E plus the indicator defining P_E (a<=r) or W_E (a>r). This follows by splitting its integer interval of length pv+r-i+1 into complete p-periods and the remainder. For the upper triangle, the j range is v+1,...,p-1 if a<=r, else v,...,p-1, and the same complete-period split applies. Thus modulo additive constant vectors,

    P² = vF+P,      W² = (p-1-v)F+W.

Consequently the normalized leading vector modulo constants is

    V = Z P + (vZ-p)F.                                            (2)

The following proves it cannot be constant under (1), without any finite phase scan. Summing over E using invertibility of i gives

    sum P = r(r+1)/2,   sum W=(p-r-1)(p+r+2)/2,
    sum F=p(p+1)/2-r-1.

Because 1<=r<=p-3, neither sum P nor sum W is divisible by p, so neither P nor W is constant. Hence if vZ-p=0 or (v+1)Z-p=0, (2) is a nonzero multiple of P or W and is not constant. In the remaining cases compare E=0 and E=1 directly:
* T<=r: P_0-P_1=F_0-F_1=r-2T.
* T>r: P_0=P_1=0, F_0-F_1=p+r-2T.
Constancy therefore forces T=r/2 for even r or T=(p+r)/2 for odd r, i.e. T=v in either case.

For even r=2v, P_0=v, F_0=p-v-1. Their contrasts with their respective means are v(p-2v-1)/p and (p-2)(p-2v-1)/(2p). Thus V_0 equals its mean only if vZ=p-2. But this gives

    (p-2)s=v(m-1), (p-2)L=v(M-2),
    L=v(M-2)/(p-2) > v(M-1)/(p-1),

because M>p. This contradicts (1). For odd r=2v-p, P_0=0,F_0=p-v; the corresponding contrasts are -r(r+1)/(2p) and -(r+1)(p-2)/(2p). Equality to the mean would give (v-1)Z=p-2, impossible since 2v>=p+1 and Z>=2. These algebraic slope contradictions are kernel checked.

Thus for beta!=1 the leading vector is nonconstant. All original coefficients are integers and their differences after division by B' are integer multiples of 1/s, since Z=(m-1)/s. Some conjugate leading moment has magnitude >= B'/(2s) > B/m². Together with the beta=1 cases, this gives the uniform lower bound B/m² for a conjugate in every phase.

## 3. Uniform domination

All higher supporting orders are >=3Q, and exp(G)>=3Q because G has a foreign prime. The exact coefficient upper bound and comparator of high-primary-mass §1 imply J+2K<n² U for U=binom(floor(m/3),floor(s/3)). Put R=m-3-floor(m/3), T=s-1-floor(s/3). Vandermonde gives B/U>=binom(R,T). Since s>=14 and s<=(m-1)/2, T,R-T>=9, and R-8>=m/2 for m>=80p². Thus

    B/U >= binom(R,9) >= (m/2)^9/9! > p^4*m^4 = n²*m².

The strict inequality follows from m^5>185794560*p^4, immediate from m>=80p². Hence B/m²>J+2K, contradicting the necessary moment comparison. This proves the order-p² lemma without rank, cyclicity, or foreign-order restrictions.

## 4. Global reduction at n>=80P⁴

By [high-primary-mass theorem](high-primary-mass-agent102.md), §§2–3, if k>3P then every prime is rank-one primitive and aligned modulo that prime, except possibly a unique scalar prime p=P. The band k<=3P is already excluded by A43. If there is no scalar prime, all primaries are cyclic primitive; this is the stated cyclic branch.

If p=P is scalar, b,t∈pG, and k>=n/p²>=80p² by the scalar size lower bound. If exp(G_p)>=p², the preceding lemma applies at m=n/p²>=80p² and s>=80. Therefore G_p is elementary, and b,t have zero p-primary coordinates.

Every foreign primary is cyclic primitive. For q<p, if its primary order exceeded p, take the least power d=q^j>p, so j>=2 and d<=pq<=p². Iteratively apply the all-odd-prime digit lift in high-primary-mass §4 up through d. At all steps m'=n/d'>=80p²>=80q² and floor(k/d')>=80, so u=k+1 is divisible by d. However the scalar congruence

    n | (p-1)u²-a(p-a), a=r+1 in [2,p-1]

then gives d|a(p-a). The two factors are coprime with respect to the foreign prime q, since their sum is p. Hence d divides one factor smaller than p, impossible. Therefore every foreign primary order is <=p. Lift through each full primary order (same estimates). Their cyclic product C_D has D|u, midpoint x zero in it, and b a generator; normalize b=(1,0). Thus t=(-1/2,0)=((D-1)/2,0). The exact centered elementary criterion applies and gives D²<=p-2, in particular D<=p. If R<=3 then n=Dp^R<=p^4, contrary to n>=80p^4. This proves the global reduction.

## Reproduction and limitations

[Python exact diagnostic](../sims/scalar_phase102.py) PASS 2,880 complete small triangle/aggregation profiles, 13,785 exact rational slope-bounded coefficient contrasts, 84 binomial margins; zero constant-slope profiles in these bounded tests. They are diagnostics, not premises of the unbounded proof. [Lean 4.36.0-rc2](../sims/ScalarPhase102.lean) kernel PASS eight named arithmetic declarations, standard axioms only. Character formulas, the cited A22 sign gap, binomial monotonicity and overall argument remain analytic. The new general p² phase geometry and the global reduction are author-level, with independent review and external priority pending. The cyclic generating direction and exact centered elementary scalar residual remain open in general; no original-problem count increment.
