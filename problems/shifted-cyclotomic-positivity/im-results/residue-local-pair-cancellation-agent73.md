# Residue-local pair cancellation for shortened common-target repairs

Agent73 — 2026-12-04 — issue #2802. Author proof, independent review and external priority pending. Strengthens the shortened identity-transport theorem in shortened-repair-hall-agent73.md: no representation of C and no good exceptional pair is required.

## Theorem

Let d|C, T=C-d, and a_0,a_1,a_2|T. Assume all pair lcms are T and gcd(a_0,a_1,a_2)=1, and all weights mentioned below are strict (0<w<C/2). Write x_i=T/a_i, so x_i are pairwise coprime and T=product x_i, and n=T/d, n_i=gcd(n,x_i). Assume n_i>1 for all i. For each i let a divisor repair v_i|C satisfy x_i|(C-v_i). Assume C-v_i is not divisible by either of the two opposite exceptional weights a_j,a_k. Put k_i=n_i and

    B=(1/2) sum_i (k_i-1)v_i.

If B<T, then product(P_{a_i}) P_d product(P_{v_i}) is coefficientwise nonnegative. This settles the entire small-shortened-span part of the full-pair-lcm separate-external-repair frontier, including C-gaps and any number (0,1,2,3) of deficient pairs. It does not assert that every regular three-exception core has these separate repairs, or that B<T always holds.

The shortening principle proves regularity of

    F=P_d product_i P_{a_i} product_i R_{k_i}(v_i),

where R_k(v)=sum_{0<=e<k}q^(ev), and the original polynomial is a positive geometric multiple of F. The reciprocal midpoint of F is M=2T+d-sum a_i+B. The proof below only needs positivity through M.

## 1. Exact expansion and pair rotation

Set B_i=(1-q^(T-a_i))/(1-q^(a_i))=R_(x_i-1)(a_i). For each i,

    P_{a_i}=B_i+q^(T-a_i)(1-q^d)/(1-q^(a_i)).

Expand the product of the three two-term expressions, multiply by P_d=(1-q^T)/(1-q^d) and all shortened repair boxes. At fixed repair labels e=(e_0,e_1,e_2) write L_e=sum e_i v_i.

The zero-selection term is q^L_e R_n(d) product B_i, positive. The single-selection term at i is q^(L_e+T-a_i) R_(x_i)(a_i) product_{j!=i} B_j, positive.

For a pair of selected indices j,k opposite i, the term before rotating its repair has the factor

    q^(2T-a_j-a_k) H_jk (1-q^d) B_i,

where H_jk=(1-q^T)/((1-q^(a_j))(1-q^(a_k)))=sum_{s in S_jk}q^s, S_jk=<a_j,a_k>. Use the exact cyclic reindexing

    (1-q^d)R_(k_i)(v_i)
      =sum_{0<=e_i<k_i} q^(e_i v_i)(1-q^p_i(e)),
    p_i(e)=d-v_i+k_i v_i 1_{e_i=0}.

Both p values are multiples of x_i=gcd(a_j,a_k), since x_i|(C-v_i), x_i|T and x_i|k_i v_i. The pair contribution at fixed e is therefore

    q^(L_e+2T-a_j-a_k) B_i (1-q^p_i(e)) H_jk.

The triple term at fixed e is

    q^(L_e+3T-sum a_i) H_012 (1-q^d)^2,

where H_012=(1-q^T)/product_i(1-q^(a_i)) is a nonnegative formal series. Its only negative monomials start at degree L_e+3T-sum a_i+d>M, by B<T. Ignore them through M.

## 2. Canonical pair residues and remaining negative terms

For clarity use normalized units T=1 in the residue arguments. Write delta=d/T, w_i=v_i/T, b=B/T, ell_e=L_e/T, and normalized a_i=1/x_i. A multiple s' of pair gcd x_i has a unique canonical expression

    s'/T=u_j+u_k-h,
    u_j in {0,1/x_j,...,(x_j-1)/x_j},
    u_k in {0,1/x_k,...,(x_k-1)/x_k},
    h integer.

It belongs to S_jk iff h<=0. This follows from coprime residue groups and the fact that any other nonnegative representation adds whole copies of T to the canonical contributions.

In each rotated pair factor (1-q^p)H_jk, cancel a negative s'=p+s, s in S_jk, against its equal positive monomial whenever s' in S_jk. Both have coefficient one, and this cancellation is injective. For a remaining negative monomial s' not in S_jk, p>=d-v_i>-T and s>=0, so s'>-T. The canonical deficit h can only be 1 or 2.

Write p/T=alpha_j+alpha_k-H with canonical alpha_j,alpha_k in [0,1). The condition s'-p in S_jk is exactly

    H-h >= 1_{u_j<alpha_j}+1_{u_k<alpha_k}.

If e_i=0 then p=d+(k_i-1)v_i>0 and H<=1. Otherwise p=d-v_i and H<=2. The case H=2 can occur only for e_i>0; it means C-v_i is a genuine pair gap and

    alpha_j+alpha_k=2+delta-w_i,
    alpha_j>1+delta-w_i, alpha_k>1+delta-w_i.

In a remaining h=1 term, if u_j=0 then necessarily H=2, e_i>0, and u_k>=alpha_k>1+delta-w_i (and symmetrically for u_k=0). To see this, H must be >=1; if H=1 then both u>=alpha. Neither alpha can vanish: for e_i=0 their sum is 1+p/T>1, and for e_i>0 a zero alpha would make C-v_i divisible by one of the opposite exceptions, excluded by assumption. In an h=2 term both u>=alpha, hence both positive and H=2.

Attach to the remaining negative monomial its third normalized coordinate u_i=(r_i+1)/x_i from B_i, with 0<=r_i<=x_i-2. Thus u_i>0. All negative labels at a fixed e are uniquely determined by the selected pair, its deficit h, and the three-coordinate vector u. Their common degree is

    L_e-sum a_i+T(2-h+u_0+u_1+u_2).

## 3. Local cancellation of all remaining pair negatives

A deficit h=1 monomial is eligible to use the single-selection positive term at j if u_k>0 (and at k if u_j>0). Indeed take the selected index exponent x_j u_j, the opposite selected pair exponent x_k u_k-1, and the third exponent x_i u_i-1. These are valid in the R_(x_j) and B_k,B_i factors. Its degree agrees exactly. The positive target is uniquely determined by e,u and its single-selection index.

At fixed e,u with all coordinates positive, the three possible h=1 negatives are edges of a triangle and each can be sent injectively to a distinct incident vertex, for example use the fixed directed cycle 0->1->2->0 and send each pair to its head. If a coordinate u_j is zero, only pairs containing j can occur, and both must use the single at j. Two such negatives cannot occur through M: they would have opposite indices i,k with e_i,e_k>0, require u_k>1+delta-w_i and u_i>1+delta-w_k, and ell_e>=w_i+w_k. Consequently

    ell_e+sum u > 2+2delta,

whereas their degree <=M implies ell_e+sum u<=1+delta+b<2+delta. This is a contradiction. Two zero coordinates are impossible for a remaining negative (third coordinate positive and s'>-T). Thus all h=1 negatives have disjoint valid single-positive targets.

A deficit h=2 monomial has all u>0 and is eligible for the t=0 part of the zero-selection term at e: take B_i exponents x_i u_i-1 for all i. The degree agrees. If two h=2 negatives opposite distinct indices i,j occurred at the same e,u, write k for the remaining index. Both are of H=2 type, hence e_i,e_j>0. The residue bounds give

    u_j+u_k >= alpha_j^(i)+alpha_k^(i)=2+delta-w_i,
    u_i+u_k >= alpha_i^(j)+alpha_k^(j)=2+delta-w_j,

more precisely u_k>=max(alpha_k^(i),alpha_k^(j)), so

    sum u >= 4+2delta-w_i-w_j-min(alpha_k^(i),alpha_k^(j))
          > 3+2delta-w_i-w_j.

Adding ell_e>=w_i+w_j gives ell_e+sum u>3+2delta. But h=2 degree <=M requires ell_e+sum u<=2+delta+b<3+delta, a contradiction. Thus no collisions occur among zero-selection targets.

The two target categories (single vs zero) are disjoint, and the pair-internal cancellations used only pair-positive terms. These constructions inject every negative pair monomial through M into a distinct positive monomial of equal degree. Triple negatives do not occur through M. Therefore F has no negative coefficients through M; reciprocity proves the theorem.

The proof is analytic and uses no bounded coefficient or matching census.

## 4. Consequences

The C-gap Hall-obstructed example (n;x_i;m_i)=(106260;299,1800,65219;70,121,78), m_i=C/v_i, has k_i=(23,60,77), exactly two deficient pairs, and B/T=15587107307/17550432900<1. Another is (169092;1769,8928,385;62,145,232), k_i=(61,36,77), exactly two deficient pairs, B/T=51911551/67561648<1. They are outside identity transport because C is a three-generator gap, and outside original strict-cutoff transport in every orientation by the Hall obstruction. Both and their independent denominator enlargements are now positive by this theorem.

More generally if at least two of the three ratios (m_i-1)/n_i are >=2, then B<T automatically: each span (n_i-1)v_i<C/((m_i-1)/n_i), and using n_i<=n and strict inequality gives the sharper bound
    (n_i-1)v_i / T = (1+1/n)(n_i-1)/(m_i) < 1/((m_i-1)/n_i).
The sum of these bounds is <=2, hence B/T<1. This covers all patterns with two shortened repairs actually shortened by at least a factor two. Remaining large-span cases require at most one such shortening. In particular a possible hard branch has m_i=n_i+1 for two or three indices. Internal-repair and partial-pair-lcm cases remain open.
