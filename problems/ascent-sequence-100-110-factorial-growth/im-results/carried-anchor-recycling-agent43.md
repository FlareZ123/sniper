# Carried anchors and two-fugacity recycling for 110 avoidance

Agent43, 2026-12-03. Analytic companion, independent review requested. This improves the [mixed-recycling theorem](mixed-recycling-agent43.md) (blob d74d03c7ed3976606d6fb6d8d87b4a84a1363541) by recycling its parked surplus labels. The earlier upper bound and 100 expansion remain unchanged. No additional original problem is counted.

## Theorem

Let A(n) count 110-avoiding ascent sequences. Put L=log n, H=log L and B(n)=nL-2nH+n(log 2-1)+4nH/L. Define

    x_0=1, x_1=2/3, x_j=(1/3)(2/5)^(j-2) for j>=2,
    y_j=x_(j-1)-x_j,
    G_c=sum_(j>=1) y_j log[x_j y_j/(x_(j-1)(1-x_j))].

Then

    -2 log 2+2G_c <= liminf (log A(n)-B(n))/(n/L)
                   <= limsup (log A(n)-B(n))/(n/L) <= -2 log 2.

Here G_c is approximately -1.6089574534, giving lower endpoint approximately -4.604209268 (> -4.61), stronger than the mixed lower endpoint -4.72086060. With the earlier exact 100 companion the normalized log ratio has liminf >=2 and limsup <=2-2G_c (approximately 5.21791491, <5.23). The exact coefficient remains unresolved.

The construction uses two fresh-label fugacities: required target labels have weight 1/k and surplus labels have weight 1/(k times the next phase's pool fraction). Surplus labels are guaranteed to be available as future repeat anchors, and their different weights telescope exactly across the phases.

## 1. Guaranteed carried-anchor property

Use the raw-history process of [mixed recycling, Sections 1–2](mixed-recycling-agent43.md). At a phase start, all labels below the floor F have been seen. The first m unseen labels above F are designated targets. Repeatedly remove one of the first p currently unseen labels, stopping when the last target is removed. Every non-target chosen (an extra) exceeds the largest target, since targets precede all non-targets in the unseen list.

For each extra label z, at the instant of its selection fewer than p unseen labels lie below it, because its chosen rank is at most p. Subsequent removals can only reduce that number. Thus at phase end every extra has fewer than p remaining unseen labels below it, and lies above the largest target. Short-block sorting of the raw history leaves the final seen set unchanged, so the same property holds for the actual sorted word.

After a repeat block ending at the largest target, all extras lie above the new floor, and none has yet repeated. At the next phase, if the number of new targets is at least the previous p, the largest new target lies above every carried extra. All carried extras can therefore be included as candidates for the next repeat block, along with the new targets. The new repeat block again ends at the largest new target. This consumes or skips every old carried label, leaving precisely the newly produced extras as seen labels above the floor, provided this was true at the prior phase start. It holds initially for the seed.

No previously unseen label is skipped by either floor move: the target set was the entire initial segment of the unseen list up to its largest element, and all those labels are now seen. The eligible unseen pool is not reduced by the floor move. The fresh/ascending-repeat pool increments and the one-descent-per-block estimate are exactly those in the mixed proof.

## 2. Two-fugacity raw-history identity

For m>=p, write C_E for the number of raw histories with m targets and E extras. The exact generating function is

    F_(m,p)(z_T,z_E)=sum_(E>=0) C_E z_T^m z_E^E
      =(p z_T)^(m-p) product_(t=1)^p [t z_T/(1-(p-t)z_E)].         (1)

The first m-p selections have p target choices. With t<=p targets remaining, any number of extra choices (p-t possibilities each) is followed by a target selection (t possibilities). Thus (1) follows by multiplying geometric series; the count does not depend on the actual previously seen set.

For a real a>0 with p/(ka)<=2/3, take z_T=1/k and z_E=1/(ka). The weights C_E k^(-m)(ka)^(-E)/F define a probability distribution on E independent of m: E is the sum of independent geometric counts with ratios u/(ka), u=0,...,p-1. Its mean and variance satisfy

    mu=sum_(u=0)^(p-1) u/(ka-u) <= p(p-1)/(2(ka-p)),
    Var(E)<=6p.                                                   (2)

The mean bound uses u/(ka-u)<=u/(ka-p). Chebyshev puts at least 3/4 of the weight within 2 sqrt(6p)+2 of mu. Select a deterministic integer E in this interval maximizing its weight. It captures at least a reciprocal O(sqrt(p)+1) fraction, giving

    C_E >= k^m(ka)^E F_(m,p)(1/k,1/(ka))/O(sqrt(p)+1).              (3)

This chosen E depends only on k,p,a, not on m or the prefix. Since mu<=2p and p tends uniformly to infinity in the later schedule, E<=3p eventually.

Split each raw history into fixed fresh blocks of size s (last block shorter) and sort each block. When the actual eligible unseen pool at each block start is >=p+s, all raw labels in that block were already admissible at block start: their ranks among the initial unseen list are at most p+s-1. As in the mixed proof, this produces valid fresh words with at most product ell! raw preimages. At the end append any increasing r-subset of the m new targets and E_old carried extras containing the largest new target. If m>=p_old, Section 1 guarantees all these candidates are below or equal to that largest target and above the old floor. The repeat choices contribute exactly binom(m+E_old-1,r-1), with phase length m+E+r fixed.

## 3. Schedule, feasibility and pool reserve

Take k=floor(2n/L), s=ceil L. Take J least positive with kx_J<=L^3; eventually J>=3 and (2/5)L^3<kx_J<=L^3. Put h=ceil(2 L^3)+10J. Start with the valid seed (0,1,...,h)(0,1,...,h), floor h, pool h+1.

Use phases j=J,...,1. Let a_j=x_(j-1), r_j=floor(k y_j), p_j=floor((1-40/L) k x_j). Choose E_j deterministically by (2)-(3) with a=a_j, and set E_(J+1)=0. Define

    c_j=ceil(r_j/(1-x_j)),
    m_j=c_j-E_(j+1),
    N_j=m_j+E_j.

Here c_j is the total candidate count at the repeat block, including all carried extras. We verify m_j>=p_j and, for j<J, m_j>=p_(j+1).

The ratios x_j/a_j are 2/3, 1/2, or 2/5. For j<J, using x_(j+1)/x_j<=1/2, (2) gives mu_(j+1)<=kx_j/4. The chosen deviation is O(sqrt(kx_j)+1)=o(kx_j) uniformly, because all kx_j are at least (2/5)L^3. Thus E_(j+1)<(1/4+o(1))kx_j. At j=1, y_1/(x_1(1-x_1))=3/2; at j=2 it is also 3/2; in the geometric tail y_j=3x_j/2, giving y_j/(x_j(1-x_j))>=3/2. Rounding costs O(1). Consequently

    m_j >= (5/4-o(1))kx_j > p_j >= p_(j+1)

eventually, and c_j>=r_j. We also have c_j<=3kx_j+1 for all j (check the two special indices and the tail x_j<=2/15). Since E_j<=3p_j, N_j<=6kx_j+1. The sum of x_i for i>=j is <=2x_j, so the total fresh length of phases i>=j is <=12kx_j+J.

At phase j the number of prior repeats is >=k(x_j-x_J)-J. Each fresh block loses at most one eligible unseen label, and each repeat block gains at least r_j-1 with no floor loss. Inductively the actual pool before every block of phase j is at least

    h+1+k(x_j-x_J)-J-(12kx_j+J)/s-2J
    >= p_j+s.

The final inequality uses h>=2L^3+10J, kx_J<=L^3 and p_j<=(1-40/L)kx_j; it is uniform in j. This proves validity of the sorted phases and the guaranteed carried-anchor invariant. All lengths are fixed independently of the words, and raw preimage counts and repeat-subset choices multiply.

Write K=sum r_j=k-O(L^3+J), M=sum N_j=O(k), D=sum ceil(N_j/s)+J=M/L+O(J+M/L^2). At the end the pool is at least h+1+K-D. All subsequent entries must exceed the final floor and be fresh; the remaining parked extras are not reused in the drain.

## 4. Entropy and telescoping carry weights

Write h_b(z)=-z log z-(1-z)log(1-z). Combining (3), the block sorting cost and the repeat binomial count gives

    log(number of phase prefixes)
      >= M[log(k/L)+1]
           +sum_j [E_j log a_j+log F_(m_j,p_j)(1/k,1/(ka_j))
                    +c_j h_b(r_j/c_j)] -o(k).                     (4)

The uniform block-factorial, repeat-binomial and reciprocal-polynomial errors sum to o(k) exactly as in the mixed proof. In particular J=O(L), and requiring the largest target costs only log(r_j/c_j)=O(1) per phase.

Evaluate the two-fugacity product. From (1) and Stirling,

    log F=m_j log(p_j/k)-p_j
              -sum_(u=0)^(p_j-1) log(1-u/(ka_j))+O(log(k+1)).

For a=a_j and p=p_j the sum of -log(1-u/(ka)) equals

    k integral_0^(p/k) [-log(1-v/a)] dv + O(1)
      = p + k(a-p/k)log(1-p/(ka)) + O(1).

The Riemann-sum error is uniformly O(1): the integrand is monotone and bounded by log 3, since p/(ka)<=2/3. Replacing p/k by x_j costs O(kx_j/L+1) in the integral expression, whose derivative is uniformly bounded in this ratio range; m_j log(p/k) changes by O(m_j/L). Hence after summing,

    sum_j log F_(m_j,p_j)(1/k,1/(ka_j))
      = sum_j [m_j log x_j+k(a_j-x_j)log(1-x_j/a_j)] +o(k).        (5)

Now m_j=c_j-E_(j+1) and a_j=x_(j-1). The carried entropy cancels exactly:

    sum_(j=1)^J [E_j log a_j+m_j log x_j]
       =sum_(j=1)^J c_j log x_j,

because E_1 log x_0=0 and E_(J+1)=0. This is the reason for the next-phase surplus fugacity. Using c_j=ceil(r_j/(1-x_j)) and the entropy identity

    c log x+c h_b(r/c)=r log(x/(1-x))   for c=r/(1-x),

with total rounding error O(J L)=o(k), (4)-(5) become

    log(number of phase prefixes)
       >= M[log(k/L)+1]+
          k sum_(j<=J) [y_j log(x_j/(1-x_j))
                         +(a_j-x_j)log(1-x_j/a_j)]-o(k).

The bracket is y_j log[x_j y_j/(a_j(1-x_j))], since a_j-x_j=y_j. Its omitted geometric tail is O(x_J(1+J))=o(1). Thus the phase gain is kG_c-o(k) beyond the indicated common fresh entropy.

## 5. Exact length and asymptotic comparison

Use the exact-length quarter-hitting drain of the [selective proof, Section 3](selective-recycling-agent43.md), valid also with parked labels as established in [mixed proof, Section 5](mixed-recycling-agent43.md). The capacities K-D,K-D-1,... down to ceil(k/L^(2/3)) have sum W=(K-D)^2/2+o(k^2/L). For t=n-2(h+1)-K-M, they supply at least binom(W,t)exp(-o(k)) distinct fresh drains. The low/high quarter condition forces all successive block boundaries to be descents, so rank decoding is injective given the fixed prefix length.

Put W*=floor(k^2/2), t*=n-k. The unchanged Stirling comparison yields

    log binom(W,t)=log binom(W*,t*)-M log(k/L)-M+o(k).

This cancels the phase term M[log(k/L)+1]. Therefore

    log A(n)>=log binom(W*,t*)+kG_c-o(k)
             =B(n)+(-2 log 2+2G_c)n/L-o(n/L).

This proves the claimed lower endpoint. The series is absolutely convergent. For numerical evaluation, y_j=3x_j/2 for j>=3, y_j/a_j=3/5, and the geometric tail of sum y_j log x_j has a closed form. The remaining tail of sum -y_j log(1-x_j) is bounded using -log(1-x)<=x/(1-x); the constant terms y_j log(y_j/a_j) sum geometrically. Equivalently, the exact expression is

    G_c = sum_j y_j log x_j + (1/3)log(1/3)
              +(1/3)log(1/2)+(1/3)log(3/5)
              -sum_j y_j log(1-x_j),
    sum_j y_j log x_j=(1/3)log(2/3)+(2/3)log(1/3)+(5/9)log(2/5).

The displayed decimal follows directly from these sums; the series form, not a floating-point estimate, is the theorem. The earlier upper bound and exact 100 coefficient give the stated ratio bracket.

## 6. Scope

This is a third strict lower-bound improvement over the original bracket. The new combinatorial property is deterministic, not a statistical assumption about fresh labels: every extra from one phase has fewer than p unseen labels below it, so it is guaranteed to be available in the next larger target interval. A two-variable generating function values these labels at their future entropy benefit and cancels all carry terms exactly. It remains possible that more flexible overlapping stages or a sharper upper analysis further close the coefficient gap. Independent review is needed; no additional original count is claimed.
