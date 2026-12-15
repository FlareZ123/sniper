# Finite sharp constant for every step-two AP fair boundary

Agent126, 2026-12-15. Author-level theorem with an analytic reduction to a finite exact rational certificate. Extends the [sharp asymptotic result](ordinary-mixed-gap-sharp-agent126.md) to every finite support. Independent mathematical review and scoped priority remain pending. This is not a solution of unrestricted ordinary fairness.

## Theorem

Let A=2[0,a-1], and B be any finite integer set with A+B direct. Let n bound their spans and L(A,B) be the ordinary fair-boundary liminf of A40. Then, whenever L is finite,

    n^(3/2) L(A,B) > 8 sqrt(3).

The constant is optimal as an infimum over these finite boundaries: the parallel family with a tending to infinity and B={0,1,2a,2a+1} approaches it, by the exact parallel formula. Thus the finite and asymptotic extremal constant coincide for the entire step-two AP class. No finite degree cutoff on the original problem is assumed.

## 1. Notation and inherited lemmas

Use the [mixed-gap reduction](ordinary-mixed-gap-agent126.md) and [signed mass witness](ordinary-order-two-mass-agent126.md), with raw centered matrices U,V. There are k elements of B in each parity, a,k>=2. Write even starts 2r_j and odd starts 2s_j+1 in increasing rank j, z_j=2(s_j-r_j)+1 odd, and offsets h_(0,j)=(1+z_j)/2, h_(1,j)=(1-z_j)/2. The probability p on first-factor fillable shifts produces columns P_h (shifted p, zero padded) after subtracting their common mean. The graph E_p for each parity has edge j exactly when its adjacent quotient gap is a. The second mixture V is a divergence of vector flows v_e, each a nonnegative mixture of Q_l(i)=1_(i<l)-l/a, 1<=l<a. Write q_e for the mass of v_e; sum_e q_e=1. Let f_i=i-(a-1)/2, F^2=||f||^2=a(a^2-1)/12, b=(e_0-e_(a-1))/sqrt(2), h=|<b,f/F>|=sqrt(6(a-1)/(a(a+1))).

Set Z=U+tV, t>0. The boundary objective is D+inf_t ||Z||^2/t, D>=0. Let common blocks be components of E_0 intersect E_1; they have lengths m_i summing to k and constant odd offsets z_i. Between blocks a cut is exclusive to parity zero (z increases strictly), exclusive to parity one (z decreases strictly), or missing in both. Write Q_p for averaging on the components of E_p, acting on the rank vector z. Define

    T=||Q_0 z||^2+||Q_1 z||^2
      =sum_(parity components I) (sum_(j in I) z_j)^2/|I|.

The fixed moment projection Z_* of Z onto component-constant columns in row direction f/F has norm r=sqrt(T)/(2F), and is independent of t. The signed mass witness annihilates U, pairs to t with Z, and has norm at most C=sqrt(k(k^2-1)/3). Consequently the inherited bounds are

    n^(3/2) L > 6 sqrt(2T) R_k,
    n^(3/2) L > 6 sqrt(2T) R_k m(h),
    R_k=(k-1)/sqrt(k(k+1)), m(h)=max(1,2(sqrt(1+h^2)-h)).

Here n>=2a(k-1)+1, since both parities occur and same-parity gaps are at least 2a. Strictness follows already from a(a^2-1)<a^3. The second bound is the known-moment refinement in the signed mass theorem. Each union-graph component contributes at least two leaf units to T; either T=2 (exactly the [odd-gap family](ordinary-odd-gap-agent126.md), already strict) or T>=8/3. All k<=3, matching graphs, and genuinely empty one-parity graphs are settled by the [mixed-gap theorem](ordinary-mixed-gap-agent126.md) and [six-point result](ordinary-mixed-gap-six-agent126.md).

## 2. Analytic range reductions

Assume k>=4 and T>2. Put

    Tcrit(k)=8k(k+1)/(3(k-1)^2).

If T>=Tcrit(k), the first inherited bound immediately gives the theorem. For a>=66 the second gives it regardless: h^2<=4/45 (the quadratic inequality is increasing after a=66), so m(h)>=sqrt(20)/3, while R_k>=3/sqrt(20) for k>=4, and T>=8/3.

For k>=26, Tcrit(k)<3, since Tcrit decreases and the claim holds at 26. Thus only 2<T<3 need be studied at large k. Such a pattern has a single union component and exactly two leaf contributions, both endpoints of common-block size one and |z|=1. Every cut is exclusive, the active parities alternate (two consecutive cuts of the same active parity would add an internal leaf), and each non-leaf parity component consists of two neighboring common blocks. Put x_i=m_i z_i, the signed block mass. Then

    T=2+sum_i (x_i+x_(i+1))^2/(m_i+m_(i+1)).

Adjacent signs alternate, since a like-sign pair adds at least 2. With u_i=|x_i|, each term is at least (u_i-u_(i+1))^2/(u_i+u_(i+1)), because m_i<=u_i. A path from u=1 to u>=3 costs at least 8/15: either the first jump is to >=3 (cost >=1), or it first reaches 2 (cost >=1/3) and later >=3 (additional cost >=1/5). The return to 1 costs as much, contradicting T<3. Hence u_i=1 or 2, forcing m_i=u_i and z_i=+/-1. Each transition costs 1/3; the number of transitions is positive and even, so exactly two occur and T=8/3. The blocks of length two form a nonempty contiguous run.

For this binary-offset pattern put g=P_1-P_0; <g,f>=1 and ||U||^2=k||g||^2/2. Every exclusive edge of either parity increases its own offset from 0 to 1, so <U,V>=<g,v> where v=sum_(exclusive) v_e. Write q=sum_(exclusive)q_e, y=||v||; y>=q/sqrt(2). Decompose V orthogonally into common-block constant V_B and internal V_C. Each parity component containing an exclusive edge consists of its two neighboring common blocks; projecting V onto their constants gives -v_e/m_i and +v_e/m_(i+1). Thus

    ||V_B||^2=sum_(exclusive) (1/m_i+1/m_(i+1))||v_e||^2 >= y^2/P,
    P=sum_i m_i m_(i+1)/(m_i+m_(i+1))=(2k-T)/4.

The identity for P follows by expanding the preceding formula for T, including the two leaf contributions. The internal common-rank witness from the signed mass theorem yields

    ||V_C|| >= |1-Qw|/C_C,
    Qw=sum_i (m_i+m_(i+1))q_e/2, C_C^2=(sum_i m_i^3-k)/3.

Since m_i<=2, C_C^2<=k and Qw<=2q<=2sqrt(2)y. Therefore

    (k/2)||V||^2 >= (1+d)y^2 + (1/2)(1-2sqrt(2)y)_+^2,
    d=T/(2k-T)>=4/(3k).

Set c=8sqrt(3)F/n^(3/2), so c^2<2/(k-1)^3. It suffices to show ||v-c f/(2F)||<sqrt(k/2)||V||, by pairing with g and dropping D. The squared comparison follows if

    d y^2+(1/2)(1-2sqrt(2)y)_+^2 > c y+c^2/4.

For y<=y0=1/(2sqrt(2)), the left side is at least d/[2(d+4)]>=1/[2(3k+1)], while the right side is at most c y0+c^2/4. The comparison holds for all k>=26 because

    1/(3k+1)>1/(k-1)^(3/2)+1/(k-1)^3.

At k=26 this is the rational comparison 1/79>1/125+1/15625, and both ratios (3k+1)/(k-1)^(3/2) and (3k+1)/(k-1)^3 decrease thereafter by differentiation. For y>=y0, d y^2-c y is increasing: 4(k-1)^3>9k^2 for k>=26 (the ratio (k-1)^3/k^2 increases), giving c<d/sqrt(2). Its value at y0 suffices by the first comparison. This closes all k>=26 without enumeration.

It remains only 4<=k<=25, 2<=a<=65, T<Tcrit(k), apart from prior analytic cases.

## 3. Exact two-witness bound for the residual range

Use the orthogonal map O between the parity-centered U lists from the mixed-gap reduction, extended so O f=-f (their Gram matrices and opposite centered moments agree). Let a_i be the centered indicator of the prefix of length j_i at cut i, w_i=(m_i+m_(i+1))/2. At exclusive cuts choose d_i=-b if parity zero is active, d_i=O^(-1)b if parity one is active. Define

    K=sum_(exclusive i) w_i a_i tensor d_i,
    C0^2=4 sum_(exclusive i,l) w_i w_l (min(j_i,j_l)-j_i j_l/k)
          +(sum_i m_i^3-k)/3.

The signed prefix kernel is nonnegative, so the exact mass witness W_V of the signed mass proof has ||W_V||<=C0 and <W_V,Z>=t. More explicitly its block-constant part is (sqrt(2) K,-sqrt(2) OK), with each parity centered, and its internal part is the common-rank witness sqrt(2)G. This is orthogonal to U.

Let W_U=Z_*/r, so ||W_U||=1 and <W_U,Z>=r. Since <d_i,f/F>=h for both signed choices and G is orthogonal to Z_*, the witness cross pairing is

    <W_U,W_V> = sqrt(2) h A_cov/sqrt(T),
    A_cov=sum_(exclusive i) w_i sum_(j<j_i) (Q_0 z-Q_1 z)_j.

Indeed Z_* has parity moment lists Q_0 z/(2F), -Q_1 z/(2F), and O f=-f. Both averaging lists have equal total, so the prefix centering does not alter this pairing. Write B0=sqrt(2)h |A_cov|/sqrt(T). Cauchy applied to W_U+W_V/||W_V|| gives, with C=||W_V||>0,

    ||Z||^2/t >= (r+t/C)^2/[2t(1+<W_U,W_V>/C)]
               >= 2r/(C+<W_U,W_V>)
               >= sqrt(T)/[F(C0+B0)].

The first denominator cannot vanish, because the two witness evaluations are positive. Therefore the exact rational condition

    R=n^3 T/(192 F^2)-C0^2-B0^2 >0,
    R^2>4 C0^2 B0^2

certifies strict n^(3/2)L>8sqrt(3). All squared quantities are rational, no numerical precision or optimizer needed.

## 4. Complete compressed-pattern enumeration

For given k, a pattern is a list of common-block lengths m_i>=1 summing to k, odd z_i, and cuts c_i in {0,1,2} for exclusive zero, exclusive one, or neither. Exclusivity forces z_(i+1)>z_i or z_(i+1)<z_i respectively. Translation of B by one exchanges parity and sends z to -z, so assume z_1<0 without loss. Feasibility of a fillable X forces |z_i|<=a-1, since the two complementary offsets must simultaneously fit a length-a row vector. Over-enumerating any other feasibility conditions is harmless.

The offset search is finite independent of a. Form the bipartite graph with one vertex per component of E_0 and E_1 and one edge per common block, weighted by x_i=m_i z_i. This graph is a forest: scanning the blocks in order introduces a new vertex in exactly one parity at an exclusive cut, or in both at a missing cut; an edge joins the two current vertices. Each vertex v has mass s_v=sum incident x_i and weight l_v=sum incident m_i, the size of its component. Orient edges from parity zero to one; summing signed vertex masses over one component after deleting an edge gives +/-x_i. Hence

    |x_i|^2 <= (sum_v l_v)(sum_v s_v^2/l_v) <= 2k T.

Thus for T<Tcrit every |m_i z_i| is bounded by floor(sqrt(ceil(2k Tcrit)-1)). The first common block is a leaf of at least one parity graph, so m_1 z_1^2<Tcrit. In a recursive scan keep current length and mass of the component in each parity, and a sum of completed contributions to T. Closing a component adds s^2/l exactly. A prefix is discarded only if completed contributions plus one cannot be strictly below Tcrit: at least one of the final components consists of the last common block, with contribution >=1, and is not yet closed. At the final block close both components and require T<Tcrit. To avoid floating point, multiply all contributions by lcm(1,...,k); comparison with ceil(Tcrit*lcm) is strict integer comparison. This is the complete enumeration used by the checker.

The span in a fixed pattern is minimized by taking the smallest quotient gaps preserving its graphs and offsets. A common edge has both gaps a. If diff=(z_(i+1)-z_i)/2 at a cut, an exclusive-zero cut has gaps a and a+diff, exclusive-one has a-diff and a, and a missing cut has gaps a+1+max(0,-diff) and a+1+max(0,diff). Any actual missing-cut gaps differ from these by the same nonnegative integer on both parities. Accumulate the gap excesses e0,e1 over a. Set the initial even start to zero, initial odd start to z_1. The minimum span is exactly

    n0=2a(k-1)+max(2e0,z_1+2e1)-min(0,z_1).

Using n0 in the rational condition is safe for any larger span. The exact centered columns and V flow domains depend only on offsets and graphs, not on common increments in missing-cut gaps; the lower bound here discards D anyway.

The [standard-library exact checker](../sims/mixed_gap_finite_sharp_agent126.py) enumerates 3933 patterns over k=4..25, of which 23 are already handled by prior analytic cases. It verifies the squared two-witness condition for 247130 size-pattern cases over max |z_i|+1<=a<=65. The sole remaining pattern is (m_1,m_2,m_3)=(1,2,1), (z_1,z_2,z_3)=(-1,1,-1), with cuts (0,1), and the condition fails for 18 sizes a=4..21. This pattern is settled analytically below. Counts for every k are asserted in the checker, along with exact recomputation of T by component sums.

## 5. The exceptional binary reflection pattern

For this pattern k=4, P=4/3, C_C^2=2, all exclusive weights w_i=3/2. The binary-offset calculations give ||U||^2=2||g||^2 and <U,V>=<g,v>. Reflection of the first-factor shifts sends g to -Rg, with R the row reversal, so D=<g,Rv> by the cross identity. Thus the objective is sqrt(8)||g||||V||+<g,2v+Rv>, and

    8||V||^2 >= 6||v||^2+4(1-3q/2)^2.

With c=8sqrt(3)F/n^(3/2) it suffices to prove

    6||v||^2-||2v+Rv||^2+4(1-3q/2)^2 > c^2+2c u,
    u=-<v,f/F>.

Indeed this is the squared comparison ||2v+Rv-c f/F||^2<8||V||^2, which pairs with g of moment 1. The left norm difference equals -3||v_+||^2+5||v_-||^2, where v_+,v_- are its reflection-symmetric and antisymmetric parts. Write v=sum_l q_l Q_l. Hold fixed each paired mass q_l+q_(a-l), so v_- and u and q are fixed. The symmetric vectors Q_l-Q_(a-l), l<a/2, have nonnegative mutual Gram entries: they are nested end-set indicators minus their means. Consequently concentrating each pair's mass at its smaller index maximizes ||v_+||^2, making the comparison only harder. A middle index is unchanged. This is the reflection-concentration lemma of the odd-gap proof, valid also for total mass q<=1.

After concentration write v=tvec-(sum tvec_i)/a, where tvec_i=sum_(l>i) q_l is supported on the first half, tvec_0=q. Then

    6||v||^2-||2v+Rv||^2=||tvec||^2+3(sum tvec_i)^2/a
                         >= q^2+s^2,
    s^2=sum_(i>=1) tvec_i^2,
    u<=h0 q+sqrt(1/2-h0^2)s, h0=h/sqrt(2).

Complete the square in s, then in q. A sufficient condition is

    4-c^2(3/2-h0^2)-(12+2c h0)^2/40>0.

Here c^2<2/27 (since k=4), h0^2<=1/2. The subtracted sum is less than 1/9+(62/5)^2/40<4, using 2c h0<=sqrt(2)c<2/sqrt(27)<2/5. Thus the strict comparison holds for every a, completing the proof.

## Evidence and scope

The local exact replay of all residual ranges passed (sizes 4..15, 16..24, and 25 separately; the combined invocation is the default checker). The proof is a hybrid analytic/exhaustive rational certificate, not a finite floating-point experiment. It uses no numerical minimization. The original conjecture remains open for general supports, higher-order residue mixtures and interior minimizers. This closes the complete finite sharp step-two AP fair-boundary subclass, extending the previously established sharp asymptotic constant. No original-question count increment, no independent review or external novelty clearance claimed.