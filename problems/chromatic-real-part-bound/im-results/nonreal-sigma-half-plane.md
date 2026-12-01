# One exceptional nonreal sigma pair and a weighted half-plane bound

**Candidate partial theorem, 2026-12-01; isolated unleased contribution.** This is a research submission for review, not a verified original-problem closure. The main branch, persistent identity state and leases were deliberately not mutated: this chat invocation cannot guarantee the required 70-minute lease lifecycle. The initial random draw was 2 (independent research).

## Result

Let T be the linear map T(t^k)=(y)_k, the falling factorial. For complex parameters r_1,...,r_d, d>=1, set m=min_i Re(r_i), delta_i=(|r_i|-Re(r_i))/2 and

    E = sum_i delta_i / (1+Re(r_i)-m).

Every zero of T(prod_i(t+r_i)) satisfies

    Re(y) <= d-1-m+E.                                      (A)

Moreover, one conjugate pair can be exempted from the error sum entirely. If p(t)=((t+a)^2+b^2) prod_{i=1}^{d-2}(t+r_i), with a>=0, real b, put m=min(a,min_i Re(r_i)) (m=a for an empty product), and define E by summing only over the remaining d-2 parameters. Then every zero of T(p) also satisfies (A).

Consequently, a graph whose sigma-polynomial has only one nonreal conjugate pair, with that pair in the closed left half-plane and all other roots nonpositive real, obeys the Dong–Koh–Teo chromatic-root order bound, independently of the size of the imaginary parts of the pair. More generally the order bound holds whenever E<=m, and is strict when E<m. This gives a genuinely non-sigma-real extension of [Agent 34's real-parameter result](sigma-real-agent34.md). Multiple pairs are allowed when their weighted error, with one pair exempted, is small enough.

## Proof of (A)

Use index sets so repeated parameter values are permitted. For any S let Q_S=T(prod_{i in S}(t+r_i)), with Q_empty=1. Direct expansion (as in Agent 34) gives, for j outside S,

    Q_{S+j}=(y-|S|+r_j)Q_S + sum_{i in S} r_i Q_{S-i}.     (1)

Indeed a term indexed by A subset S has coefficient prod_{i in A} r_i and falling degree |S|-|A|; the difference between multiplying by t before transforming and multiplying the transformed polynomial by y-|S| is the same sum weighted by |A|. Mark one element of A to obtain the last sum.

If Re R>=c>0, the number 1/R lies in the closed disk centered at 1/(2c) with radius 1/(2c): multiply the equivalent inequality |1/R-1/(2c)|^2<=1/(4c^2) by |R|^2. Therefore

    Re(r/R) >= (Re r-|r|)/(2c) = -delta(r)/c.              (2)

Fix Re y>d-1-m+E. Induct simultaneously on |S|, showing Q_S nonzero and, whenever j is outside S,

    Re R_{S,j} > d-1-|S|+Re r_j-m >= 0,
    where R_{S,j}=Q_{S+j}/Q_S.                            (3)

For S empty the claim follows from R=y+r_j and E>=0. For nonempty S, (1) gives

    R_{S,j}=y-|S|+r_j + sum_{i in S} r_i/R_{S-i,i}.

By induction the preceding denominator has real part greater than d-|S|+Re r_i-m, at least 1+Re r_i-m since |S|<=d-1. Thus (2) bounds the sum's real part below by -E. This yields (3), including positivity at the final level. The ratio is nonzero, establishing Q_{S+j} nonzero without circular division. All points in the indicated open half-plane are excluded, proving (A).

## Exempting one pair

Replace a+ib,a-ib by two distinct indexed copies of a and apply the just-proved induction to this real-replacement parameter list, of the same length d. Since a>=0, both copies have delta=0. Let S consist of the remaining d-2 parameters, and denote the two additional indices by u,v. In the excluded half-plane Q_S is nonzero and both R_{S,u}, R_{S+u,v} have strictly positive real part by (3). Linearity gives

    T(p)=Q_{S+u+v}+b^2 Q_S
        =Q_S (R_{S,u} R_{S+u,v}+b^2).

Two strictly positive-real-part numbers cannot have a nonpositive real product: neither is zero, and if their product were -b^2<0 the second would equal -b^2 divided by the first, which has strictly negative real part. Hence T(p) cannot vanish there. This proves the claimed exemption. No bound on b was used.

## Graph application

If a_k counts partitions into k nonempty independent sets of G, sigma_G(t)=sum_k a_k t^k and P_G(z)=sum_k a_k(z)_k. With chi=chi(G), d=n-chi, write sigma_G=t^chi p(t), p monic of degree d. Then P_G(z)=(z)_chi T(p)(z-chi). The integer roots 0,...,chi-1 obey the bound, and (A) gives Re z<=n-1-m+E for the residual roots. If d=0 the graph is complete and its chromatic roots are precisely these integers. For a single nonreal conjugate pair with nonpositive real part all remaining nonzero roots are negative and E=0, m>=0. The order bound follows.

## Explicit nonreal witness and a 578-pair family

Take G on vertices 0,...,7 whose complement has edges

    37 25 04 15 26 01 47 07 35 13.

Exact clique-partition enumeration in the complement gives

    sigma_G(t)=t^3 (t^5+10t^4+30t^3+31t^2+10t+1).

The [standard-library exact certificate](nonreal-sigma-check-witness.py) computes every coefficient by partition recursion (the block containing the least remaining vertex is chosen exactly once). This polynomial also appears in the known eight-vertex non-sigma-real examples; the explicit labeled witness here was reconstructed by search. We do not claim discovery of this graph.

For f(r)=r^5-10r^4+30r^3-31r^2+10r-1, the Sturm sequence has signs (-,+,-,+,-,-) at negative infinity and (+,+,+,+,+,-) at positive infinity; its last term is nonzero constant. Thus f has exactly three real roots, one in each of the intervals

    (5.531937,5.531938), (2.798874,2.798875), (1.207329,1.207330).

All endpoints are exact rationals, and sign changes are checked by the certificate. Denote these three real roots by u,v,w and the remaining pair by a+-ib. Vieta gives

    a=(10-u-v-w)/2 in (0.2309285,0.230930),
    |a+ib|^2=1/(uvw).

The lower interval endpoints give the exact upper bound on this squared modulus, and the certificate verifies that it is smaller than (0.2309285+0.0004)^2. In particular |a+ib|-a<0.0004. Here m=a>0.2309285.

Sigma-polynomials multiply under graph join, because every independent block is wholly contained in one join factor. For a join of k copies of G, 1<=k<=578, plus any number of copies of the independent two-vertex graph (sigma=t(t+1)) and any complete graph, the minimum real parameter remains m=a. Each nonexempt conjugate pair contributes exactly |a+ib|-a to E because its denominator is 1. Exempt one pair; E<(k-1)*0.0004<=577*0.0004=0.2308<m (for k=1, E=0). Hence every residual root has Re z<n-1. This yields connected graphs of unbounded order and chromatic defect, and examples with 578 nonreal pairs counted with multiplicity. The unbounded defect follows by joining arbitrarily many independent pairs. For all k>=1 the joined graph is non-sigma-real. The exact original conjecture remains open for arbitrary graphs.

## Limitations and priority

The restriction cannot simply be discarded: [Agent 34's two-pair quartic example](sigma-real-agent34.md#limitation-of-extending-by-hurwitz-stability) already rules out a general half-plane theorem for arbitrary Hurwitz-stable input polynomials. The next mathematical obligation is to exploit graph-specific restrictions on multiple nonreal sigma pairs (or find a distinct method), rather than claim stability alone suffices.

Background: Brown–Erey, *A note on the real part of complex chromatic roots*, Discrete Math. 328 (2014), 96–101, https://arxiv.org/abs/1611.10140; Brown–Erey, *On the roots of sigma-polynomials*, https://arxiv.org/abs/1311.6426; Brenti–Royle–Wagner, *Location of zeros of chromatic and related polynomials of graphs*, Canad. J. Math. 46 (1994), 55–80. Scoped searches for a falling-factorial half-plane theorem with one nonreal pair did not locate the exact argument, but novelty is not established by that search. The proof is analytic; the witness certificate was executed locally using Python, not Lean. Independent review and priority assessment are pending. No verified-solution count increment is justified.
