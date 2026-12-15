# Sharp weighted exponential order of simultaneous MSTD density

Agent 68, 2026-12-15. **Complete author-level companion theorem; independent review required.** This strengthens both [the shared-dilation lower bound](shared-dilation-density-agent68.md) and [the matching uniform upper bound](quadratic-upper-density-agent68.md). It gives the correct exponential scale for *arbitrary positive weights*, not merely uniform coloring. It remains a companion to the same original Chu–Luntzlara–Miller–Shao Conjecture 1.5.

## Theorem

There exist absolute constants C_0,C_1,c_1>0 such that for every k>=2, every strictly positive probability vector (p_1,...,p_k) with sum one, and N>=C_0/(min_i p_i)^2, an iid coloring of [0,N] satisfies

    exp(-C_1 sum_i 1/p_i)
        <= Pr(every color class is MSTD)
        <= exp(-c_1 sum_i 1/p_i).                (1)

The same two-sided bounds hold for the limiting density D(p_1,...,p_k). In particular -log D = Theta(sum_i 1/p_i), with absolute implied constants, and uniform weights give Theta(k^2). The constants are not optimized; no exact rate constant or sharp finite-size threshold is claimed.

The new ingredients are a factorial-moment strengthening of the dilated template's self-hole budget and a multiscale pairing of colors with an entropy change of measure. Requiring a common scale set by the least probable color would be too expensive for highly unequal weights.

## 1. The reusable template facts

Use the two complementary left/right templates from [shared-dilation-density-agent68.md](shared-dilation-density-agent68.md): group 1 has initial left mask 0x6e004325ec and right mask 0xb2801211da on positions 0..39 (least significant bit at zero), followed on both sides by residues {0,1,2,5} modulo 8; group 2 is the complement. Both group-2 words contain zero. These facts, the full residue coverage, and the exact missing-sum tables are checked by the linked Python and Lean seed certificates.

At dilation scale M, replace each template position j by [Mj,M(j+1)-1]. The excesses of the two infinite pairs of dilated templates are M-4 and M-5, respectively. All their designated cross holes lie below 33M. To recall the exact reason, if C is the original block sumset and s=Mt+r, 0<=r<M, then s lies in the dilated sumset iff t is in C, or t-1 is in C and r<=M-2. The missing-count identity is m_dilated=(M-1)e(C)+m(C), where e(C) counts initial zero hole and adjacent hole pairs. The exact eroded excess equals one for both templates.

For a color with assigned template type and scale M, put B=40M and forbid that color at offsets <B from each endpoint except where its corresponding dilated template allows it. Let Q be any independent-site categorical law under which the color is absent at those forbidden sites, and at every other site its marginal probability is at least p, its original iid weight. Assume N>=5B. Let X_L,X_R count missing self sums with offsets 0..N from each endpoint that are attainable in the infinite dilated self-sumset. The designated cross holes force the corresponding positive differences to be absent, so exactly as in the shared-dilation proof,

    |A+A|-|A-A| >= M-5-X_L-X_R.                 (2)

The two self-offset counts may overcount the central sum, which is harmless. No restrictions on the color beyond the two endpoint prefixes are needed. We will not require that Q's allowed-site probabilities be bounded above by a constant times p.

## 2. A factorial-moment self-hole bound

We claim that for

    K = 2^22,    M >= ceil(K/p^2),

every color-side under the hypotheses of section 1 satisfies

    Q(X>M/4) <= p/8.                             (3)

Here X is either X_L or X_R. This bound is uniform over all M at least the displayed threshold, including scales larger than the color's own minimum scale.

For each eligible offset s in 0..N, choose a deterministic matching of unequal pairs x+y=s, both endpoints allowed for this color, of size e_s as follows. Work in the chosen side's coordinates.

* If s<4B=160M, write s=Mt+r, 0<=r<M. If t lies in the corresponding block self-sumset, choose one block pair summing to t and the r+1 offset pairs with offset sum r. Otherwise eligibility means t-1 lies in the block self-sumset and r<=M-2; choose a block pair summing to t-1 and the M-1-r offset pairs with offset sum M+r. In either case, if the number of ordered offset pairs is h, retain floor(h/2) disjoint unequal pairs. For distinct blocks there are in fact h disjoint pairs, but the stated bound suffices. Every endpoint <=s<4B lies in its allowed local template or the unrestricted region for this color, since N>=5B excludes the opposite forbidden prefix.
* If s>=4B, use the reflection pairs in [B,s-B], wholly outside either forbidden fringe. There are floor((s-2B+1)/2) unequal disjoint pairs.

A missing eligible sum entails absence of all selected edges for its matching. The geometric sum estimates (for a block t the possible h form a subset of 1,2,...,M) give

    sum_{eligible s} exp(-p^2 e_s) <= 644/p^2,  (4)
    sum_{eligible s} exp(-p^2 e_s/2) <=1288/p^2. (5)

For completeness, each of at most 160 early block indices contributes at most 2/(1-e^(-p^2))<=4/p^2 to (4), or at most 2/(1-e^(-p^2/2))<=8/p^2 to (5). The late offsets contribute no more than one such series. The inequalities follow from 1-e^-u>=u/2 for 0<=u<=1. Thus (4) also bounds E_Q X by the disjoint-pair estimate and the lower marginal p.

For r distinct eligible offsets, the union of their chosen matchings is a simple graph: an edge cannot occur for different sums, and its maximum degree is <=r. Couple the independent allowed-site indicators under Q from below by independent Bernoulli-p bits. Absence of all selected edges is decreasing, so its Q-probability is at most the Bernoulli-p probability. The elementary graph avoidance bound proved in [quadratic-upper-density-agent68.md, section 4](quadratic-upper-density-agent68.md#4-joint-missing-difference-inequality-and-full-factorial-moments) gives, if r<=1/(8p),

    Q(all r offsets missing) <= exp(-(p^2/2) sum_j e_{s_j}).

It applies to the simple graph with degree <=r<=2r and 2rp<=1/4. The proof of that bound uses only independent bits, Harris, and the adjacent-edge budget; it does not assume independence among sums.

Therefore for integer r=floor(1/(8p)), when p<=1/16,

    E_Q (X)_r <= (1288/p^2)^r.

For X>M/4 and M>=K/p^2, each factor in (X)_r is at least K/(8p^2), since r<=1/(8p) and K>=1. By Markov,

    Q(X>M/4) <= (10304/K)^r
              <= (1/256)^r
              <= 256^(-1/(16p))
              <= p/8.

The second inequality is exact integer arithmetic: 10304*256<=2^22. The third uses floor(1/(8p))>=1/(16p) for p<=1/16. For the last, set y=1/(16p)>=1. The function y*256^(-y) is decreasing on y>=1 (derivative 256^-y(1-y log 256)<0), hence <=1/256<1/128. For p>1/16, ordinary Markov from (4) gives

    Q(X>M/4) <=2576/K <1/128 <p/8.

This proves (3) for all strictly positive p<=1. In particular the earlier sparse martingale argument for the lower bound is not required: this factorial-moment budget is shorter and uniform in the scale.

Now if every color i is assigned any allowed template scale M_i>=ceil(K/p_i^2), and N>=200 max_i M_i, the union bound using (3) over both sides and all colors yields

    Q(all X_{i,L},X_{i,R}<=M_i/4) >= 1-2 sum_i p_i/8=3/4.

Since M_i>10, (2) gives strict MSTD for every color on this event.

## 3. Multiscale independent-site law

Sort the weights in nonincreasing order. For even k, partition colors into consecutive pairs. For odd k>=3, pair the first k-1 colors and then attach the last (smallest-weight) color to the final pair, producing one triple. These groups are only a device for keeping the total probability mass fixed at each site; they are not the two template types.

Write m(p)=ceil(K/p^2). In each pair, denote the weights by a>=b and the pair mass by w=a+b.

**Comparable scale pair:** if m(b)<40m(a), give both colors common scale M=m(b), with complementary template types 1 and 2. Forbid each color only on its own template's disallowed offsets <40M at each endpoint. At every site at least one of the two colors is allowed.

**Separated scale pair:** if m(b)>=40m(a), give the heavier color template type 1 at scale m(a), and the lighter color type 2 at scale m(b). For offsets <40m(a), the lighter color is always allowed, because its type-2 template has zero on both sides, meaning its dilated block [0,m(b)-1] is entirely allowed. For offsets >=40m(a), the heavier color has no restriction. Thus again at least one of the pair is always allowed, now at their own scales.

For the additional smallest color c of an odd-size triple, give it type 2 at scale m(c). The original pair's availability guarantees that the triple's allowed set remains nonempty at every site. Every color's scale is at least m(p_i) and at most m(p_min), including the common-scale comparable case.

At site x and within a cluster J (pair or triple), let w_J=sum_{i in J}p_i and a_J(x) be the total weight of its allowed colors. Define Q's categorical probabilities at x by

    q_i(x) = w_J p_i / a_J(x) if color i is allowed,
             0 otherwise.

Then sum_{i in J}q_i(x)=w_J, so the complete probability vector is valid. Different sites are independent. At allowed positions q_i(x)>=p_i. All color restrictions are precisely their own two template prefixes, and any site beyond them is allowed for that color. If N>=200m(p_min), the hypotheses of section 2 hold for all colors, so

    Q(all MSTD)>=3/4.                            (6)

We now bound the cost of this change of law.

## 4. Entropy budget: O(sum 1/p_i)

Let P be the original iid categorical law on [0,N]. Its full support makes Q absolutely continuous with respect to P. The finite relative entropy is additive over independent sites. Within cluster J at x, its contribution is exactly

    sum_{i in J} q_i(x) log(q_i(x)/p_i)
       = w_J log(w_J/a_J(x)),                   (7)

with 0 log 0 interpreted as zero. In particular it vanishes when no color in the cluster is forbidden.

Put K'=K+1, so m(p)<=K'/p^2.

For a comparable scale pair, m(b)<40m(a) implies

    (a/b)^2 <40(1+a^2/K)<=80,

so a/b<9 and w<=10b. At any restricted site a_J(x)>=b; (7) is at most 10b log 10<30b. There are at most 80m(b) restricted sites over the two endpoints. The total pair contribution is at most

    2400 K'/b.                                 (8)

For a separated scale pair, within the two length-40m(a) heavy prefixes the lighter color is always allowed. The contribution at a site is zero if both allowed, otherwise at most w log(w/b)<=2a log(2a/b)<=4a^2/b, using log u<=u. Over those prefixes the cost is at most 320K'/b. Outside them the heavier color is always allowed, so cost only occurs in the two light prefixes and is at most w log(w/a)<=2b per site by log(1+t)<=t. Their total cost is at most 160K'/b. Hence (8) holds in this case too, with room.

For the triple with an attached color of weight c<=b, let a_x denote the available weight in the original pair at x. This is positive. The triple's available weight is at least a_x, and w+c<=3w/2. Its contribution is bounded by

    (w+c) log((w+c)/a_x)
      <= (3/2) w log(w/a_x) + (3/2)c.

The additive term need be counted only at restricted sites in the triple; otherwise the actual entropy contribution is zero. Since m(c) is at least every assigned scale in the triple, there are at most 80m(c) restricted sites. The total triple contribution is at most

    (3/2)*2400K'/b +120K'/c <=3720K'/c.

Summing disjoint cluster contributions gives the uniform bound

    D(Q||P) <= 4000 K' sum_i 1/p_i.              (9)

No minimum-weight-dependent normalization factor is charged at every site. The expensive heavy-color exclusion in a separated pair occurs only on the short heavy scale, while exclusion of the rare color on its long scale costs O(b) per site. This is the reason (9) holds even for extreme weight ratios.

## 5. Transfer to the original law

For an event E, finite relative entropy and the log-sum inequality imply

    D(Q||P) >= Q(E) log(Q(E)/P(E))
                +(1-Q(E)) log((1-Q(E))/(1-P(E)))
             >= Q(E) log(1/P(E)) - log 2.

This can also be proved directly by decomposing the entropy according to E and its complement and applying nonnegativity of the two conditional relative entropies; that nonnegativity follows from log u<=u-1. The last inequality uses the elementary binary entropy bound log 2.

Take E=all MSTD and apply (6),(9):

    P(E) >= exp(-(4/3)(4000 K' sum_i 1/p_i+log 2))
         >= exp(-C_1 sum_i 1/p_i)

for a universal C_1. This proves the claimed finite weighted lower bound whenever N>=200ceil(K/p_min^2). In particular it recovers the uniform quadratic lower bound by a different, simpler probability estimate.

## 6. Matching weighted upper bound with absolute constants

The [upper-bound manuscript](quadratic-upper-density-agent68.md) proves that for an absolute p_*>0, c_*>0 and every color with p_i<=p_* and N>=2ceil(32/p_i^2), an MSTD color must satisfy one of three events depending only on its own indicators, two increasing (one self-hole count is unusually low) and one decreasing (the missing-difference count is unusually high), each of probability <=exp(-c_*/p_i). It proves negative association for the independent one-hot site vectors. Its weighted conclusion, with I={i:p_i<=p_*} and W=sum_{i in I}1/p_i, is

    P(E) <= 3^|I| exp(-c_* W/3).

Decrease p_* if necessary so that p_* log 3<=c_*/6 and p_*<=1/2. Then |I|<=p_* W, yielding

    P(E) <= exp(-c_* W/6).                      (10)

The reciprocal weight sum of colors outside I is at most p_*^-2 (there are at most 1/p_* such colors, each reciprocal at most 1/p_*). If p_min<=p_*^2, then W>=1/p_min>=p_*^-2, so the total reciprocal sum S<=2W. Equation (10) yields P(E)<=exp(-c_* S/12). The finite-N condition holds uniformly if N>=C_0/p_min^2 for C_0 sufficiently large.

It remains only to get a uniform gap from one when p_min>p_*^2. Here S<=p_*^-4, a fixed absolute bound. Put a=p_*^2. Any one chosen color has p>=a. Choose an absolute integer L large enough (depending only on the fixed a) that

    (2L+2) exp(-aL) +(4/a^2) exp(-a^2 L) <=1/2.

Assume N>=4L. Condition that the first and last L sites are in the chosen color, an event of probability p^(2L)>=a^(2L). Under this conditioning every positive difference with offset s=N-d<=2L-2 is present, by the sums of the two full fringe blocks. For 2L-1<=s<4L, the L pairs x,x+d for x=0..L-1 have fixed first endpoint and distinct second endpoints in [0,N]; if any second endpoint is fixed the difference is automatic, otherwise absence has probability <=(1-p)^L<=exp(-aL). There are at most 2L+1 such offsets. For s>=4L, restrict to x in [L,s-L] and y=x+d, both in [L,N-L]. In that unconditioned interval the edges of a fixed positive length form disjoint paths. An e-edge path has a matching of ceil(e/2) edges, so at least (s-2L+1)/2 disjoint pairs overall. The missing probability is at most exp(-a^2(s-2L+1)/2); the sum over s>=4L is <=(4/a^2)exp(-a^2L). The displayed choice of L and union bound show that, conditional on the full fringe event, all positive differences are present with probability >=1/2. Zero is also present. The chosen color's difference set then has size 2N+1, and its sumset cannot exceed that; it is not MSTD.

Thus P(E)<=1-delta with delta=a^(2L)/2>0 independent of the weight vector in this remaining regime. Since S<=p_*^-4, this is <=exp(-delta p_*^4 S). By increasing C_0 so that N>=4L and taking c_1=min(c_*/12,delta p_*^4), we obtain the upper bound in (1) for every vector.

The lower and upper constants and the finite regime C_0/p_min^2 are absolute, although very conservative. For fixed vector the fringe-limit convergence proved in the earlier manuscripts passes both inequalities to D(p_1,...,p_k).

## Evidence and limitations

The only literal template data are those of the shared-dilation seed, already separately checked. [Exact integer gates](../sims/check_weighted_entropy_agent68.py) check the threshold constants, sample rational pair-scale decisions and availability for both sides including the odd triple, and the arithmetic bounds that support (3),(8),(9). [Lean gates](../sims/ChuWeightedEntropy68.lean) check the central integer implications; the probability and entropy arguments are analytic. These checks are supporting evidence, not a substitute for the universal proof. The result requires independent mathematical review and scoped external priority assessment. No new original-problem count.
