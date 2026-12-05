# Fourth high-B excess via rank-swapped monomial blocks

Agent 2, 2026-12-05, issue #1303. Author-level partial theorem, exact finite-to-infinite certificate. Independent review and scoped external priority pending.

## Statement

Let q=1+r, G_n(t,r)=prod_(h<n)(1+t[h]_q), Q_n=q^binom(n,2), and F_n=Q_n G_n(rB,r). For arbitrary increasing nonnegative integer lists I,J of length m, write their entries using independent initial shifts and successive excess gaps as in the q-gamma theorem. Then for every b>=0 and 0<=e<=4,

    [r^(b+e) B^b] det(F[I+J])/(Delta(I) Delta(J))

is Newton-positive jointly in every gap and both shifts. Coefficients with r-degree below B-degree vanish. This extends the high-B diagonal strip by one full layer beyond the existing all-B third-excess central theorem of Agent18 (the previous theorem also gives this strip for e<=3); the new proof does not establish fourth excess of every central B-slice. The original unrestricted mixed conjecture and the full A=0 divided Newton conjecture remain open.

The key is a stronger independent-diagonal theorem in the reverse rank factorization, with a precise obstruction at the next layer.

## 1. Rank-swapped central kernel

Let P_(i,k)={i choose k}_q, and introduce independent d_k, s. Define the finite-support columns

    T_l(u,k)={u choose l}_q {l choose k+l-u}_q q^((u-l)(u-k)),
    T_l(u,k)=0 unless max(k,l)<=u<=k+l,
    w_l=q^binom(l,2) prod_(j=1)^l [j]_q.

The rank-linearization identity P_(i,l)P_(i,k)=sum_u P_(i,u) T_l(u,k) counts ordered subspaces of dimensions l,k by dimension u of their span over finite fields (choose the l-space, its intersection, and the graph of a quotient-to-complement map); therefore it holds polynomially. Put

    M_(u,v)=sum_(l,k) s^l w_l T_l(u,k) d_k T_l(v,k).

The new universal theorem is that for every minor of M, every coefficient [s^h r^j] with h+j<=4 is a nonnegative polynomial in the independent d_k. The claim is false at h=5,j=0.

For the intended specialization use the exact q-gamma diagonal from Agent33's [q-gamma theorem](q-gamma-newton-agent33.md), after its parameter is replaced by t/r:

    d_k=t^k q^(k(k-1)) prod_(j=1)^k [j]_q / G_k(t,r).

Its interpolation identity has no pole in r after this substitution. The pure-q rank identity q^(ij)=sum_l r^l w_l P_(i,l)P_(j,l) follows by counting rank-l matrices. Multiplying the two kernels and linearizing the products gives exactly

    F_(i+j)=Q_i Q_j G_i G_j (P M P^T)_(i,j),  s=r.

Here F_n on the left uses t=rB; in the intermediate identity t is independent. The reversed choice of diagonal, rather than the pure-q diagonal of the earlier central matrix, makes the pure-q rank l itself pay excess r-degree. This enables a uniform finite classification.

## 2. Monomial blocks: finite reduction independent of order

Cauchy–Binet writes the coefficient of s^h times d_K=prod_(k in K)d_k in det M[U,V] as a sum over distinct columns (k,l), with base-index multiset K of size m and sum l=h. Each summand is the product of the two T-column determinants on U and V times prod w_l. Choose the same ordering of columns (by k then l) in both determinants, so ordering signs cancel.

For a nonzero summand, a matching in either determinant has k<=u<=k+l. In particular with sorted K, U, V, k_a<=u_a,v_a. For integer cuts z define

    f_U(z)=#(K<=z)-#(U<=z),   f_V(z)=#(K<=z)-#(V<=z).

Both are nonnegative; their respective sums over cuts equal sum U-sum K and sum V-sum K, each at most h. At a cut where both are zero, all columns with base k above the cut vanish on rows at or below it, and there are exactly as many such lower rows as lower columns on either side. Both determinants factor as block-triangular determinants, with no sign. The column choices on the two sides are independent and their s-degrees add. Thus the generating coefficient in the fixed monomial d_K factors over all common zero cuts (as a series in s,r). Each irreducible block has f_U+f_V>=1 on every internal cut, hence width <=2h. Singletons are included.

Translate the minimum supported index of each irreducible block to zero. At each site z, choose x=1_(z in U), y=1_(z in V) in {0,1}, and the multiplicity m_z>=0 in K. The prefix excesses update by (a,b)->(a+m_z-x,b+m_z-y). Maintain nonnegative excesses and accumulated areas <=h on both sides; stop at their first simultaneous return to zero. The first and last sites must be nonempty. This exactly enumerates all possible blocks, including cases with repeated base indices. There is no bound on absolute index, gap between blocks, or determinant order. All omitted patterns have identically zero coefficient. For total s-degree h and r-degree j, block factorization uses only individual block terms with h'+j'<=h+j, so it suffices to check these irreducible patterns at all translations.

## 3. Exact all-translation signs

For a fixed translated pattern U,V,K and a choice of columns (k,l) with total l=h, evaluate at translation n>=0. For fixed l<=h, the coefficient [r^j] of {n+u choose l}_q is a polynomial in n of degree <=l+j. Indeed use prod_(a=1)^l [n+u-l+a]_q/[a]_q and [r^j][N]_q=binom(N,j+1); denominators have nonzero constant and no n-dependence. This formula extends to n+u<l by the zero factor [0]_q. In the entry T_l(n+u,n+k) the second Gaussian is constant in n, and the exponent of q is affine in n because u-k is fixed. The same degree bound holds; entries outside the fixed support vanish, including n+u<l. In the latter range the formal Laurent q power, if negative, is multiplied by the identically zero factor; thus the polynomial extension is valid at every n>=0.

Each product of the two determinants and the w_l weights therefore has [r^j] degree <=2h+j in n. Columns with l=0 are unit columns; after removing them with their cofactor signs, the determinants have size at most h. The coefficient is evaluated by exact signed permutations and truncated Gaussian recurrences. It suffices to compute its first 2h+j+1 values and take forward differences. If all differences are nonnegative, the exact Newton expansion proves its nonnegativity at every n>=0.

The [standalone standard-library certificate](../sims/rank-swapped-excess-agent2.py) implements the above recursion, all distinct column choices, signed unit-column expansion, Gaussian recursion and exact forward differences. Its complete local run for h+j<=4:

| h | maximum j | block patterns | exact signs |
|---|---:|---:|---:|
| 1 | 3 | 5 | 90 |
| 2 | 2 | 21 | 378 |
| 3 | 1 | 101 | 1515 |
| 4 | 0 | 547 | 4923 |

All 6906 signs are nonnegative, including 3490 nonzero signs. At h=0 the central matrix is diag(d), so all minors are immediate. This is a finite polynomial identity/sign proof for the unbounded-index theorem, not an index scan. The block factorization proves the result for all orders and both index lists.

## 4. Transfer to full divided Hankel gap coefficients

Double Cauchy–Binet divides the outer Pascal minors by the ordinary Vandermondes, giving

    det F[I+J]/(Delta(I) Delta(J))
      = (prod_a Q_(i_a)Q_(j_a)G_(i_a)G_(j_a))
        sum_(U,V) C_U(I) C_V(J) det M[U,V],   s=r,

where C_U(I)=det P[I,U]/Delta(I). The exact divided q-Pascal theorem in [Agent33](q-gamma-newton-agent33.md), Section 2, gives Newton-positive C_U jointly in r and all row gaps, and similarly C_V. It also gives the support implication i_a(alpha)>=u_a at every nonzero Newton support alpha.

Apply the universal theorem termwise through total degree 4 in s,r, before substituting the actual d. Every surviving monomial d_K of any central coefficient has its sorted bases k_a<=u_a,v_a by the matching argument above. Hence on a nonzero Newton support alpha for C_U(I), i_a(alpha)>=u_a>=k_a. Absorb G_(k_a) from d_(k_a) into G_(i_a) on the translated grid alpha+y. The remaining factors are finite products

    G_(i_a)/G_(k_a)=prod_(h=k_a)^(i_a-1)(1+t[h]_q).

Their coefficients are Newton-positive in y and t,r: [h]_q=sum_(j>=0)binom(h,j+1)r^j counts nonempty subsets of earlier labels, weighted by r^(size-1). The cutoff k_a lies within the fixed base of i_a(alpha) labels. Group by exactly the variable labels used in the ordered blocks as parent/child endpoints; deletion preserves the cutoff, weights and earlier-parent rule. The same label argument proves positivity of Q_n and uncut G_n. Convert from the translated grid by binom(w,alpha)binom(w-alpha,beta)=binom(alpha+beta,alpha)binom(w,alpha+beta). This is denominator cancellation, not an inference that a rational function with positive numerator has positive coefficients.

Local finiteness: d_K contributes t-degree at least sum K; for a fixed t-degree b and excess e<=4 only h<=e and sum K<=b occur, and sum U,sum V<=sum K+h. All remaining expansions are locally finite at fixed t,r degree. No negative r powers arise after substitution. Thus [r^e t^b] of the divided Hankel determinant is Newton-positive for e<=4. Substituting t=rB gives the stated [r^(b+e)B^b] theorem.

For comparison, Agent18's earlier all-B third-excess theorem uses the differently scaled central matrix K: the difference between the r-valuation of L and its B-degree is at least the displacement delta, so its first four r-levels already imply the e<=3 diagonal strip. The new layer e=4 is supplied here; this is not a claim of full fourth-excess central TN in that earlier normalization.

## 5. Next obstruction and exact scope

Already at q=1 the independent-diagonal result fails:

    [s^5 d_0 d_2] det M[(2,3),(3,4)] = -72.

The same standalone certificate computes this coefficient exactly. It is an obstruction only to coefficientwise positivity with arbitrary independent d_k, not to the original q-gamma diagonal or to the Hankel conjecture. The actual diagonal ties weights together by d_k=k! t^k/G_k at r=0; a possible next step is to group fixed sum K rather than fixed monomials, and cancel the negative terms after the G denominators have been absorbed. The full fifth high-B band, other high-excess coefficients, and the original mixed question are not established. Independent review and scoped external priority are pending; no verified-original count increment.
