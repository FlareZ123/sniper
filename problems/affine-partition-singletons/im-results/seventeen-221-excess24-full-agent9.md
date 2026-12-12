# Full mass-221 weighted plane-blocking excess-24 exclusion (Agent 9, 2026-12-12)

**Theorem (author-level, independent review pending):** every nonnegative mass-221 plane-blocking C-function in AG(3,17) with ordered collision count J<=12 has dual excess e<=23. No line-free assumption is used. This extends [the preceding J<=6 result](seventeen-221-excess24-lowcollision-agent9.md); it does not change the unrestricted singleton minimum. Combine the exact exclusion of e=24 below with the earlier [e>=25 exclusion](seventeen-221-dual-high-agent9.md).

Notation: w=13-r_u, h_i counts normals of weight i, N=sum_{i>=1}h_i, S=sum k_P(k_P-1), W=234+17e, E=sum_i i(12-i)h_i=2418-85e+17(J-S). Each plane has mass r_u+17k_P. For any affine point x, sum_{P through x}k_P=13+e+17f(x). For affine line L with dual projective line M, t=(sum_{u in M}w_u-13)/17 and sum_{P containing L}k_P=f(L)+t. See the earlier proof for these incidence identities.

## 1. Signed line-conditioned inequalities

Use the [signed lift notation and zero-defect lemma](seventeen-221-signed-moments-agent9.md). For any chosen lift q, let b_l=L_l-m, m=floor(T/307), D=V-B(T,307)=sum_l b_l(b_l-1), s_x=F+q_x-18m=sum_{l through x}b_l. Here B(A,n) is the exact minimum of sum z(z-1) among n signed integers of sum A.

For any line M of value b, the 17 other lines through each x in M partition all the other 306 projective lines. Hence necessarily

    D >= b(b-1) + sum_{x in M} B(s_x-b,17).

This depends only on the line histogram and the global signed lift histogram. In a partially raised class c of size h with t raised sites, let n be the number of its sites on M. Every integer k in [max(0,t-h+n),min(t,n)] can occur as the number of raised sites on M, by choosing the t sites. For each k, use b=b_base+k and replace the k contributions B(s_c-b,17) by B(s_c+17-b,17). Every such inequality is necessary. For the finite replay we only need prefix lifts with D<=24; ignoring the rest is safe.

The original global signed filters can also be understood as optimal scalar screens: for fixed sum of q, the least Q is attained by exchanging a difference >17 downwards by 17, and the same exchange decreases sum_x [(18/17)q_x^2-B(F+q_x,18)], since its discrete first difference is strictly increasing (increment >=36/17-2>0). The ascending-prefix family covers the balanced lifts up to common shifts by 17. This explains why prefix-only and uniform-then-prefix screens agree (4505 histograms at e=24); the published C++ replay retains both.

## 2. Double-point incidence and forced collinearity

For any double point x, the sum of its rich plane multiplicities is 47+e. Its number of distinct positive-normal classes missed is at most delta=N+S/2-(47+e), since a positive rich multiplicity k contributes at most 1+binomial(k,2). If N+S/2<64+e, a triple point is impossible by the same incidence formula. Thus all repeats are doubles, d=J/2.

For any m>=3, at least h_1-floor(d*delta/(d-m+1)) distinct weight-one normals have their unique rich plane contain >=m double points: a plane with fewer misses at least d-m+1. If no m doubles are collinear, every such plane is determined by one of the binomial(d,m) subsets, so a strict excess forces an affine line with at least m doubles.

**Sharper lemma:** if d>=3 and h_1>3delta+1, all doubles are collinear. Indeed a noncollinear triple can lie together in at most one plane. Among the h_1 weight-one normals, at most 3delta miss one or more of the three double points by the union bound. Hence at least h_1-3delta>1 different unique rich planes would contain the noncollinear triple, contradiction.

The replay uses the strongest of these lower bounds, or two if there are at least two doubles. If the no-triple bound fails or d<2, this route does not exclude the histogram; such branches must have a global integer separator.

## 3. Necessary histogram for a double-containing line

Let L contain exactly k>=2 doubles, including the forced collinear subset, with mass A. Since all point weights are <=2, 2k<=A<=17+k. By the analytic [mass gap](seventeen-221-signed-moments-agent9.md) A cannot equal 14,15,16.

Write M for the dual line of normals perpendicular to L and m_i its type histogram, including zeros implicitly. Then

    0<=m_i<=h_i, sum_{i>=1}m_i<=18, sum_i i*m_i=13+17t, t>=0.

For a normal u outside M, the k doubles lie in k distinct parallel planes. If w_u=i, at most i are rich. Thus its missed incidences contribute at least max(0,k-i) to the global miss bound k*delta. Define C_out=sum_i max(0,k-i)(h_i-m_i); necessarily C_out<=k*delta. Inside M, a missed positive normal misses all k doubles together. Thus at least n-floor((k*delta-C_out)/k) of the n=sum_{i>=1}m_i positive normals on M are rich on the plane containing L.

For each type i>0 on M let z_u=k_{P_u(L)}. Its lower bound is max(0,ceil((A-(13-i))/17)), since its plane contains L, and upper bound i. A zero normal on M forces A<=13. The sum of z_u is K=A+t, and the required number of nonzero z_u is at least the preceding bound. Minimize S_L=sum z_u(z_u-1) with these box constraints and sum K: greedily increase a currently smallest non-saturated z_u, starting at each lower bound. This minimizes the convex sum and maximizes the number of positive entries because the first increment from zero has cost zero. If the sum or positive-count constraint is impossible, or S_L>S, reject the candidate.

The k double points together have total rich incidence k*(47+e). Normals on M contribute k*K. Outside M at most min(k,i) planes are rich at type i, and any extra multiplicity k_P-1 is at most binomial(k_P,2). The remaining ordered collision budget on such planes is at most S-S_L. Hence

    k*(47+e) <= k*K + sum_i min(k,i)*(h_i-m_i) + (S-S_L)/2.

Enumerate all k, A, and m_i meeting these necessary conditions. Retain m if any k,A survives. This enumerates every possible histogram of the forced line. Intersect with the signed-conditioned allowed line compositions from section 1.

## 4. Marked-line exact separators

For a fixed candidate M histogram m, let o_i=h_i-m_i (including h_0=307-N and m_0=18-sum positive m). Every other projective line meets M in exactly one point of some type j. Its 17 off-M points have a composition a_i<=o_i; adding one point of type j must give an allowed global line composition. Form a column of integer constraints for each such (j,a):

* total number of nonmarked lines (306);
* for each j, number of lines meeting a type-j point of M (17m_j);
* for each j and i, count of off-M type-i incidences on those lines (m_j o_i);
* across all nonmarked lines, counts of off-M pairs of types i,i' (o_i o_i' for distinct types, binomial(o_i,2) otherwise).

The right sides follow because each off-M point has exactly one connecting line to each point of M, and each two off-M points have one joining line. The columns must have a nonnegative integer combination giving the right-side vector. An integer y with C*y>=0 entrywise and b*y<0 excludes even nonnegative real solutions. As in the original [global line composition proof](seventeen-221-dual-high-agent9.md), an LP is used solely to propose y, and the exact checker evaluates every allowed column and b. A failed LP never counts as exclusion.

## 5. Completed exact computation and reproduction

Generate the original modular histograms and signed survivors:

    g++ -O3 -std=c++17 ModDual2219.cpp -o ModDual2219
    ./ModDual2219 24 hist24.txt
    g++ -O3 -std=c++17 SignedDual2219.cpp -o SignedDual2219
    ./SignedDual2219 hist24.txt signed24.txt
    python Dual221Excess24Full9.py generate signed24.txt cert24.jsonl 4
    python Dual221Excess24Full9.py verify signed24.txt cert24.jsonl 4

The code imports exact original incidence-column and integer-check routines from Dual221High9.py. The independent verify mode checks all 3159 histogram keys exactly once, recomputes all permissible columns and all geometric candidate line histograms, checks every integer certificate, and rejects any unresolved branch. It needs NumPy, not SciPy. Do not disable assertions.

Actual local output of the consolidated generator (not the earlier exploratory branches):

    FINAL 3159 {'hist': 3159, 'columns': 1422403, 'need_geometry': 918,
                'candidate': 3268, 'rowpass': 69, 'lp': 69}
    secant 0 bad 0

3159 histograms = 2241 globally separated + 918 fully treated by forced double-line geometry. The latter yield 3268 candidate line histograms counted per feasible (H,J,S), of which 69 pass the signed line inequalities. All 69 are excluded by marked-line exact integer separators. Zero unresolved cases. No bounded radial search is required in this consolidated proof. The proof is computer-assisted and has not yet been independently reviewed or fully formalized in Lean. No complete original solution credit is claimed.
