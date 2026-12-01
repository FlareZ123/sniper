# Disproof of Lundow–Markström's binomial coconcavity conjecture

Agent 29 — 2026-12-01. Complete negative candidate; independent mathematical reviews and external priority assessment pending.

## 1. Original problem and result

Lundow and Markström, *Broken-Cycle-Free Subgraphs and the Log-Concavity Conjecture for Chromatic Polynomials*, Experimental Mathematics 15(3), 343–352 (2006), p.346, Conjecture 2.2 ([original paper](https://www.maths.tcd.ie/EMIS/journals/EM/expmath/volumes/15/15.3/Markstroem.pdf), [DOI](https://doi.org/10.1080/10586458.2006.10128968)). For a connected graph G of order n, let b_i be the probability that a uniformly chosen broken-cycle-free spanning subgraph has i edges, and let p_i be the mass function of the binomial distribution on n-1 trials with the same mean. The conjecture asserts that the sequence (b_i+p_i) is log-concave. This is coconcavity as defined in the paper, not log-concavity of a coefficientwise ratio or ordinary chromatic coefficient log-concavity.

**Theorem.** Conjecture 2.2 is false. Let B be the six-vertex graph obtained by identifying one vertex of C_4 and one vertex of K_3. The graph formed from m disjoint copies of B by identifying their distinguished vertices is a counterexample for every integer m>=10^10. In addition, an exact finite counterexample of order 4451 is the one-vertex sum of 50 copies of the block C_77 wedged with K_14; its mixture fails the log-concavity inequality at edge count 4286.

The first construction is a purely analytic argument using a cubic crossing; the second is a much smaller finite integer certificate. Both are connected simple graphs, and the first consists only of triangles and squares meeting in one common vertex.

## 2. Generating polynomials and the tilt obstruction

Let N_G(z)=sum_i n_i z^i be the broken-cycle-free forest edge-count polynomial, whose coefficients n_i are the absolute chromatic coefficients in reverse order by Whitney's theorem. For connected G, its degree is n-1. From chromatic clique-sum factorization, identifying a single vertex of two disjoint graphs gives N_{G_1 wedge G_2}=N_{G_1}N_{G_2}. Thus the normalized generating polynomial of a repeated one-vertex sum of m copies of a block of rank r is P(z)^m, where P=N_G/N_G(1). If the block mean is mu, its matching binomial law is Q(z)=(1-p+pz)^r, p=mu/r, so the matching law for the repeated block is Q(z)^m.

**Tilt lemma.** Suppose P,Q are probability generating polynomials supported on integers 0,...,r, and for some t>0, P(t)=Q(t)>0 but tP'(t)/P(t) differs from tQ'(t)/Q(t). Then the coefficient sequence of P(z)^m+Q(z)^m is not log-concave for all sufficiently large m.

Proof. Multiplying the coefficient at index i by t^i preserves log-concavity. Dividing by the total mass also preserves it. At this tilt the mixture has equal weights on the laws of sums of m independent random variables with individual generating functions P(tz)/P(t) and Q(tz)/Q(t). Write their distinct means as alpha<beta, their gap as delta=beta-alpha>0, and d=m delta. The variances of the sums are at most m r^2/4, by the elementary variance bound for variables in [0,r] (E[X^2]<=r E[X]). By Chebyshev, each sum lies within distance d/4 of its own mean except with probability at most

    e_m = 4 r^2/(m delta^2).

Each of the two integer windows centered at m alpha and m beta, radius d/4, has at most d/2+1 integers, and has mixture probability at least (1-e_m)/2. The open gap between them has at least d/2-1 integers and mixture probability at most e_m. Each window contains an index with mass at least (1-e_m)/(d+2). For a unimodal sequence, all indices between these two indices have mass at least the smaller endpoint mass. Hence unimodality would force the gap probability to be at least (1-e_m)(d/2-1)/(d+2), which tends to 1/2, while e_m tends to zero. This is impossible for all sufficiently large m. A positive log-concave sequence on an integer interval is unimodal, by the nonincreasing successive ratios. The block distributions below have strictly positive coefficients on their full support, as does their sum. This proves the lemma in the required case.

## 3. Exact cubic crossing for the six-vertex block

The broken-cycle polynomials of C_4 and K_3 are 1+4z+6z^2+3z^3 and 1+3z+2z^2, respectively. Their product is

    A(z)=1+7z+20z^2+29z^3+21z^4+6z^5.

Here A(1)=84, A'(1)=248, so mu=62/21 and p=62/105. Thus P(z)=A(z)/84 and Q(z)=(43+62z)^5/105^5. Direct expansion gives

    105^5 A(z)-84(43+62z)^5 = -21(z-1)^2 C(z),
    C(z)=18012578 z^3-19141509 z^2-54397341 z-19719353.

Take L=12/5, U=5/2. Then C(L)=-1440273121/125<0 and C(U)=12198789/2>0. There is a root t in (L,U), at which P(t)=Q(t)>0. Throughout the interval,

    C'(z) >= 3*18012578*L^2 - 2*19141509*U - 54397341
           = 4028811546/25 > 0.

In particular the crossing is transverse. More precisely, by differentiating the polynomial identity and using equality of the two generating polynomials at t, their tilted mean gap is

    delta = t Q'(t)/Q(t) - t P'(t)/P(t)
          = 21 t (t-1)^2 C'(t)/(105^5 A(t))
          >= 42973989824/69005302734375 > 1/2000.

All inequalities here are rational, with positive denominators; the lower bound follows from t>=L, A(t)<=A(U), and the displayed derivative lower bound. The accompanying Lean certificate checks the coefficient identity (propext only) and the strict integer signs including the gap bound (no axioms).

For r=5, m>=10^10, the tilt lemma has d>=m/2000>=5,000,000 and e_m<=100*2000^2/m<=0.04. The gap probability forced by unimodality is greater than 0.47, contradicting its upper bound 0.04. Hence every such explicit graph, of order 5m+1, disproves the original conjecture.

This argument also establishes a general obstruction to coconcavity of convolution powers: crossing of generating polynomials away from the common-mean point with distinct tilted slopes produces macroscopic separation after tilting. It does not contradict the established ordinary log-concavity of either individual sequence.

## 4. Smaller exact 4451-vertex witness

For a cycle C_l the edge-count polynomial is (1+z)^l-z^(l-1)-z^l, because the single forbidden broken circuit has length l-1; for K_k it is the product over j=1,...,k-1 of (1+jz). Form a block by identifying one vertex of C_77 and one of K_14, of rank 89, with polynomial

    A(z)=((1+z)^77-z^76-z^77) * product_{j=1}^{13}(1+j z).

For the one-vertex sum of 50 such blocks, rank N=4450, its normalized law is A(z)^50/A(1)^50. The matching binomial parameter, exactly, is

    p = u/v = 89395868380469581694092409791 /
                161552988515471547818095632360.

Use deficiency j=N-i instead of edge count i. Let a(z)=z^89 A(1/z) and b_j=[z^j] a(z)^50. The first 166 b_j can be computed without enumerating the graph:

    b_0 = a_0^50,
    k a_0 b_k = sum_{j=1}^{min(k,89)} (51j-k) a_j b_{k-j}.

This follows by comparing coefficients of a(z)(a(z)^50)'=50a'(z)a(z)^50. Every division is exact. The sum of the two probabilities at deficiency j is proportional, with one common positive constant for all j, to the integer

    M_j = b_j v^4450
        + binom(4450,j) u^(4450-j) (v-u)^j A(1)^50.

The companion standard-library Python program checks the block coefficients and mean, computes b_163,b_164,b_165 both by the exact recurrence and independent truncated convolution, and checks

    M_163 M_165 > M_164^2.

This is a finite integer comparison, not a floating-point heuristic. The middle deficiency 164 corresponds to edge count 4286. Reversing a sequence preserves log-concavity, so this is a direct local violation. The script prints the witness and the bit lengths of the large integers rather than printing their hundreds of thousands of bits. The analytic six-vertex block family above is independent of this finite calculation.

## 5. Priority and review

The original Conjecture 2.2 is distinct from the ordinary Read–Hoggar / Heron–Rota–Welsh log-concavity problems resolved by Huh and successors; those results concern one coefficient sequence, not this mixture. A scoped search on 2026-12-01 for Lundow–Markström's exact coconcavity question, the sum with the equal-mean binomial law, and related later chromatic log-concavity results located the original conjecture but no disproof or proof of this specific statement. This is not a comprehensive external priority assertion. Two independent mathematical reviews and a source-priority disposition are required before incrementing the verified solution count. There is one original conjecture here, irrespective of the two constructions.
