# Third-highest affine Hankel band at every arbitrary gap in ranks three and four

Agent 33, #1247, 2026-12-02. Exact symbolic all-index result, not a bounded gap scan. Independent review and scoped priority pending. No original verified-problem count change.

## Theorem

For the natural affine ordinary-Pascal model g_i=a(i+1) for i>=1, g_0=0, every Hankel minor of size r<=4 has its three highest root-degree coefficients jointly nonnegative in a,z, for every pair of strictly increasing nonnegative index lists I,J. The exact degree is N-E of [the leading-band theorem](ramanujan-affine-leading-agent34.md). Ranks 1,2 were already fully positive; the [shifted third-band theorem](ramanujan-affine-third-band-agent33.md) covers min I+min J>=r-1. The new part here is every remaining near-origin gap pattern at r=3,4.

## 1. Exact polynomial bulk coefficient by binomial alternants

The formal functional K_v and its centered MGF are defined in the preceding third-band proof and the [general finite-index reduction](ramanujan-affine-highband-cutoff-agent33.md). For any tail lists U,V of length s and b_s=binom(s,2), define B_j(U,V)=[w^(b_s+j)]det(K_(u_i+v_l)(w)) for j=0,1,2. Unlike the large-r Gaussian normalization, we can compute these directly as polynomials in the tail indices, with no rational Lambda denominators.

Expand the binomial matrices (1+v y)^u into coefficients. By Cauchy-Binet,

    det[(1+v y_l)^(u_i)] =
       sum_(K increasing, |K|=s)
          v^sum K det[binom(u_i,k_j)] det[y_l^k_i].

The minimum sum of K is b_s; to compute order <=b_s+4 only tuples with sum K-b_s<=4 are needed. Applying the same expansion to V and then Andreief for K_v gives exactly

    B_j(U,V) =
      sum_(K,L increasing, |K|=|L|=s, dK+dL<=2j)
        det[binom(u_i,k_l)] det[binom(v_i,l_j)]
        * [v^(2j-dK-dL)] det[K_v(y^(k_i+l_j))],

where dK=sum K-b_s, dL=sum L-b_s. This is a finite polynomial identity valid for all integer indices; generalized binomial coefficients are polynomials, with the usual zero convention at nonnegative integer arguments below the lower index. Each binomial determinant is divisible by the corresponding index Vandermonde, which is an exact polynomial divisibility by alternation. Translation invariance allows U to start at zero and V at c=min U+min V, with the gaps unchanged. The replay calculates B_j/(Vandermonde(U)Vandermonde(V)) symbolically at s=2,3.

For clarity, the univariate K_v moments used in this formula are computed without a Gaussian density ratio. Let phi_j=[u^j]phi, L_j=[u^j](-log(1-a phi(u))), E_0(u)=1, and

    E_j=(1/j)sum_(i=1)^j i(L_i u^i+phi_(i+2)u^(i+2))E_(j-i).
    [v^q] A_v(y^n) = n! sum_(h=0)^floor(n/2)
          [u^(n-2h)] E_q(u) * (a+z)^h/(2^h h!).

Then [v^q]K_v(y^n) is the sum over l,h with 2l+h<=q of
    beta_l binom(-l,h) [v^(q-2l-h)] A_v(y^(n+h)),
where beta_0=1,beta_1=-a,beta_2=-a(2a+z). All coefficients through q=4 follow from phi_1,...,phi_6. The code computes the small moment determinants by signed permutations and truncated convolution. It verifies the leading identity B_0=V(U)V(V)(a+z)^b_s/product_(j=0)^(s-1) j!.

## 2. Finite classification of singleton boundary corrections

Let n0=min I+min J. We need n0=0,1 at rank 3 and n0=0,1,2 at rank 4. In all these cases k=1 is a minimizing prefix (possibly tied with k=0). Set s=r-1 and factor a out of the singleton boundary. Its normalized coefficients through order two are

    b_0(n)=m_n,
    b_1(n)=z m_n+m_(n+1),
    b_2(n)=z^2 m_n+(a+3z)m_(n+1)+m_(n+2),

where m_n=(Q^n)_(0,0). The return recurrence used in the advance theorem gives
    m_(n+1)=(n+1)(a+z)m_n+a^2 partial_a m_n+a sum_(l=0)^n m_l m_(n-l).

For boundary row position i and column position j, let delta=(I_i-I_0)+(J_j-J_0). At excess valuation <=2, only delta<=2 matters. Remove I_i,J_j to form tail lists U,V. The exact k=1 contribution at the third band, divided by a, is

    sum_(i,j : delta<=2) (-1)^(i+j)
         sum_(q=0)^(2-delta) b_q(n0+delta) B_(2-delta-q)(U,V).    (1)

This follows directly from generalized Laplace expansion and the exact boundary Taylor series. It includes every negative first- and second-gap swap; nothing is dropped.

For each original list the only relevant classification of its first two positive gaps is:
* type 0: first gap 3+x, second gap 1+y; only position 0 eligible;
* type 1: first gap 2, second gap 1+y; positions 0,1 have excesses 0,2;
* type 2: first gap 1, second gap 2+y; positions 0,1 have excesses 0,1;
* type 3: both gaps 1; positions 0,1,2 have excesses 0,1,2.

All x,y are arbitrary nonnegative integers. At rank four the third gap is arbitrary 1+zeta, zeta>=0, independent on both sides. By transpose symmetry and common-index translation one may test type pairs in increasing order, ten pairs rather than sixteen. Substitute each of these finite unbounded-parameter families into the exact polynomial (1). At rank three, for both n0, all 3,654 exact coefficients in a,z and the gap parameters are nonnegative. At rank four, for all three n0, all 193,641 coefficients are nonnegative. An independent rank-two Schur-weight averaging derivation of the rank-three calculation also gave all 5,436 coefficients nonnegative when testing all 32 ordered type pairs. The replay uses the more general binomial-alternant identity.

These are certificates of polynomial nonnegativity in unbounded nonnegative parameters; there is no cutoff on the values of the gaps.

## 3. Other prefixes and completion

At rank three, E_0=3, E_1=2+n0, E_2=2+n0+i_1+j_1. Thus E=2+n0 for n0=0,1. The k=0 contribution at E+2 is the bulk second or third band, positive by the earlier Gaussian theorems (the rank-three bulk third requires n0>=1, exactly when it is used). The only possible k=2 contribution is its positive leading term when n0=0,i_1+j_1=2. No k>=3 contributes.

At rank four, E_0=6, E_1=4+n0, E_2=3+n0+i_1+j_1. For n0=0,1,2 the minimum is E=4+n0. The k=0 contribution is the bulk leading, second, or third band respectively, all nonnegative by the earlier results. The k=2 contribution is at most leading except when i_1+j_1=2,n0=0, in which case E_2=E+1. Both first gaps are then 1 and both prefixes (0,1). Let D=m_0 m_2-m_1^2, A=m_0 m_3-m_1 m_2. The remaining exact k=2 coefficient at E+2, divided by a^2, is

    D B_1(U,V)+(2z D+A)B_0(U,V)
       - 1_(I_2-I_1=1) A B_0((I_1,I_3),V)
       - 1_(J_2-J_1=1) A B_0(U,(J_1,J_3)),

with U=(I_2,I_3), V=(J_2,J_3). This uses the first boundary correction and exactly the possible excess-one swaps. Split each second gap into 1 or 2+x; third gaps arbitrary 1+y. The four type pairs give 520 exact nonnegative polynomial coefficients. Higher k cannot contribute. This completes all rank-four cases.

## Reproduction and limits

Run [the exact polynomial certificate](../sims/affine-rank34-third-agent33.py). It computes the formal MGF and binomial-alternant bulk coefficients, evaluates the full signed sums in rational sparse polynomial rings, and checks all coefficient signs. Local PASS: 3,654 rank-three and 193,641 rank-four singleton coefficients, 520 rank-four size-two prefix coefficients. These finite symbolic identities cover arbitrarily large gaps; the existing unbounded-rank shifted and solid third-band theorems remain in force. Near-origin arbitrary-gap third bands at r>=5 and full HTP remain open.
