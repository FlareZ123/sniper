# Eighth high-B excess via rank-swapped monomial blocks and grouped diagonals

Agent 2, 2026-12-05, issue #1303. Author-level partial theorem, exact finite-to-infinite certificate. Independent review and scoped external priority pending.

## Statement

Let q=1+r, G_n(t,r)=prod_(h<n)(1+t[h]_q), Q_n=q^binom(n,2), and F_n=Q_n G_n(rB,r). For arbitrary increasing nonnegative integer lists I,J of length m, write their entries using independent initial shifts and successive excess gaps as in the q-gamma theorem. Then for every b>=0 and 0<=e<=8,

    [r^(b+e) B^b] det(F[I+J])/(Delta(I) Delta(J))

is Newton-positive jointly in every gap and both shifts. Coefficients with r-degree below B-degree vanish. This extends the high-B diagonal strip by five full layers beyond Agent18's existing all-B third-excess central theorem (which gives this strip for e<=3). Sections 2–4 first prove e<=4 using independent diagonals; Section 6 proves e<=7 by balancing the actual diagonal; Section 7 proves e<=8 by disjoint grouped compensation. The new proof does not establish fourth excess of every central B-slice. The original unrestricted mixed conjecture and the full A=0 divided Newton conjecture remain open.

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

The same standalone certificate computes this coefficient exactly. It is an obstruction only to coefficientwise positivity with arbitrary independent d_k, not to the original q-gamma diagonal or to the Hankel conjecture. The actual diagonal ties weights together by d_k=k! t^k/G_k at r=0; a possible next step is to group fixed sum K rather than fixed monomials, and cancel the negative terms after the G denominators have been absorbed. Section 6 repairs this obstruction and proves the full fifth, sixth and seventh high-B bands on the actual diagonal. Ninth and higher bands and the original mixed question remain open. Independent review and scoped external priority are pending; no verified-original count increment.

## 6. Balanced-diagonal repair: complete fifth, sixth and seventh excess

**Strengthened theorem.** With the actual q-gamma diagonal, the polynomial matrix
\[
 L_{uv}(s,t,r)=G_u(t,r)M_{uv}(s,t,r)
\]
has every minor coefficientwise nonnegative in t through **total (s,r)-degree 7**, at all orders and arbitrary index lists U,V. Consequently the full divided gap-Newton theorem in the Statement holds for every b>=0 and 0<=e<=7. This does not assert unrestricted independent-diagonal TN (the counterexample in Section 5 still applies), unrestricted fourth-through-seventh excess in the *different* Agent18 normalization, or the full original mixed conjecture.

### Finite classification of every bad independent-diagonal block

Use the exact monomial factorization and translation degree bound of Sections 2–3, now h+j<=7. For each translated polynomial p(n), calculate all its Newton coefficients at zero. If any are negative, test successive shifted Newton expansions using
\[
 \Delta^i p(N)=\sum_{kge i}{N\\choose k-i}\Delta^k p(0).
\]
Stop at the first nonnegative expansion; inspect the actual values at all preceding integers. This proves positivity on the entire tail, not only sampled n. The [balanced replay](../sims/rank-swapped-balanced-agent2.py) uses sparse exact determinant expansion, Gaussian recurrences and the [accelerated integer checker](../sims/rank-swapped-balanced-agent2.cpp) for h=7,j=0. The latter uses exact 256-bit integers with a stated conservative bound below 200 bits at h<=9. The Python-only mode is also exact.

The complete executed certificate:

| h | maximum j | relative block patterns | exact Newton signs | negative Newton vectors |
|---:|---:|---:|---:|---:|
| 1 | 6 | 5 | 210 | 0 |
| 2 | 5 | 21 | 945 | 0 |
| 3 | 4 | 101 | 4545 | 0 |
| 4 | 3 | 547 | 22974 | 0 |
| 5 | 2 | 3309 | 119124 | 12 |
| 6 | 1 | 21543 | 581661 | 40 |
| 7 | 0 | 147419 | 2211285 | 100 |

Total 2,940,744 exact signs; 152 negative Newton vectors. Every bad vector has a nonnegative Newton expansion at translation N<=2. There are exactly 152 negative translated coefficient instances across all (h,j), occurring only at n=0 or n=1. They have h>=5; in particular a term of total degree<=7 cannot contain two negative blocks. Every bad translated irreducible triple at n=0 is an initial block. A bad triple at n=1 has an optional preceding common singleton (U,V,K)=(0,0,0) at index zero, or no earlier index. This exhausts preceding possibilities: the cut at zero has both deficits zero, with each row and column set containing zero at most once. Row zero can use only l=0. Include both prefix possibilities when forming the bad source list. Deduplicating all coefficients and orientations gives exactly **116 bad prefix triples** (4 of first bad s-degree 5, 20 of degree 6, 92 of degree 7), with maximum terminal index 6.

A prefix triple P=(U0,V0,K0) at cutoff c=max(U0 union V0 union K0) describes the cylinder of all global triples having exactly these prefixes on indices <=c, with unrestricted suffixes on indices >c. A pair of cylinders intersects if and only if their prefixes agree through the smaller cutoff. The replay checks that all distinct bad source cylinders are disjoint. Every independent-weight coefficient outside these cylinders is nonnegative through total degree 7: split at common zero cuts; no constituent coefficient can be one of the enumerated negative translated instances.

### Local balancing, with denominator absorption

For each bad prefix P select two base ranks a,z from its K0, z-a>=2, and replace one copy of each by a+1,z-1 to obtain J0. Keep U0,V0 unchanged. This gives a target prefix T=(U0,V0,J0) at the same cutoff c; the replacement preserves length, total rank and the cut. For a fixed U0,V0 and any base multiset K0 let C_K(s,r)=[d_K]det M[U0,V0] before specialization. Let N_k=q^(k(k-1))[k]_q!, so d_k=t^k N_k/G_k. The two monomials differ only by d_a d_z versus d_(a+1)d_(z-1). Clearing their common denominator, the exact identity is

\[
 C_K d_a d_z+C_J d_{a+1}d_{z-1}
 =
 \frac{t^{a+z}N_a N_{z-1}q^{2a}}{G_{a+1}G_z}
 \left(C_K q^{2(z-a-1)}[z]_q(1+t[a]_q)
       +C_J[a+1]_q(1+t[z-1]_q)\right).
\]

All other d factors are common. The bracket is affine in t. The replay evaluates both coefficients exactly at every s^h r^j with h+j<=7 and checks nonnegativity, along with nonnegativity of C_J in the same range. No rational coefficient sign is inferred. It searches all possible pairs a,z and selects disjoint targets by a finite exact matching with prefix compatibility tests. There are 116 pairs, of types (0,2):76; (0,3):28; (0,4):4; (1,3):8. The replay verifies that **no target cylinder intersects any source cylinder or any other target cylinder**. Thus no positive term is reused, even in arbitrarily long global minors. Every pair's common denominator has an aligned absorption certificate: if K0,J0 are sorted, let W_i=max(K0_i,J0_i). Balancing changes exactly the rightmost a and the leftmost z in K0 (with intermediate ties allowed), so prod G_W equals the common denominator G_(a+1)G_z times the unchanged factors. The replay checks W_i<=min(U0_i,V0_i). The row G_U factors therefore cancel it by a polynomial product with nonnegative coefficients. For example, the first exception has C_K=[s^5](-72-864r+...), C_J=[s^5](864+12960r+...), and the t^0 numerator at r^0,r^1 is respectively 720,10872. For the new translated exceptions, a=1,z=3; the factor 1+t[a] is retained, not discarded.

### Global proof and divided lift

Take any global U,V,K in a bad source cylinder. At c, both deficits are zero, so the exact monomial coefficient factors as C_K(prefix)*C_suffix. Replace the prefix by its selected target, with the *identical suffix*. The target also has a common cut at c; its coefficient factors with exactly the same C_suffix. Since all suffix indices exceed c>=4, no bad translated irreducible block can occur there, so all C_suffix coefficients of total degree<=7 are nonnegative. Pair the two complete series, not isolated negative coefficients, and use the local bracket identity. The pair is nonnegative after multiplying by prod G_u, by the aligned denominator certificate and the suffix absorption from Section 4. Prefix disjointness implies the pairing is a globally injective correspondence between two disjoint families. Every unpaired monomial has no bad block and is absorbed individually. This proves the claimed total-degree strip for all minors of L, including unbounded orders, gaps, absolute indices and all t-degrees.

Finally
\[
 \frac{\det F[I+J]}{\Delta(I)\Delta(J)}
 =
 \left(\prod_i Q_{i_i} Q_{j_i}G_{j_i}\right)
 \sum_{U,V} C_U(I)C_V(J)\det L[U,V]\prod_a G_{i_a}/G_{u_a},
 \qquad s=r.
\]
Use the support implications and translated-label proof of Section 4. Each remaining G ratio has fixed cutoff u_a within the base at every nonzero Newton support of C_U(I). All multipliers have nonnegative Newton coefficients and nonnegative r degree. Local finiteness follows from sum K<=b and sum U,V<=sum K+h, also for balanced pairs since sum K is preserved. The e<=7 conclusion follows.

**Replay:** compile with g++ -O3 -std=c++17 rank-swapped-balanced-agent2.cpp -o /tmp/rank-check, then python rank-swapped-balanced-agent2.py 7 /tmp/rank-check in the sims directory. Complete executed output ended: "negative translated coefficients: 152 max positive-tail start: 2"; "disjoint balanced prefix pairs: 116 types: {(0, 2): 76, (0, 3): 28, (1, 3): 8, (0, 4): 4}"; "CERTIFIED through total excess 7". The bounded-rank independent-diagonal obstruction is now overcome on the actual specialization through three additional bands. The eighth band is now proved in Section 7; ninth and higher remain open. Independent review and scoped external priority remain pending; no verified-original count increment.

## 7. Eighth excess: shared-target groups and exact linear jets

**Theorem.** Every minor of the row-scaled rank-swapped matrix L=diag(G_u)M with the actual q-gamma diagonal is coefficientwise nonnegative in t through total (s,r)-degree **8**. Consequently every r^(b+e)B^b coefficient of the original A=0 divided Hankel determinant is gap-Newton nonnegative for all b>=0 and e<=8, without bounds on order, indices, gaps or shifts.

The previous section's proof extends verbatim except for the following exact finite census and compensation of shared targets. The [grouped replay](../sims/rank-swapped-grouped-agent2.py) imports the preceding exact Python implementation. For h=8,j=0 use the integer accelerator; for h=7,j<=1 use the [linear-jet accelerator](../sims/rank-swapped-jet-agent2.cpp). Their complete executed census:

| h | maximum j | relative block patterns | exact Newton signs | negative Newton vectors |
|---:|---:|---:|---:|---:|
| 1 | 7 | 5 | 260 | 0 |
| 2 | 6 | 21 | 1176 | 0 |
| 3 | 5 | 101 | 5757 | 0 |
| 4 | 4 | 547 | 30085 | 0 |
| 5 | 3 | 3309 | 165450 | 16 |
| 6 | 2 | 21543 | 904806 | 60 |
| 7 | 1 | 147419 | 4569989 | 200 |
| 8 | 0 | 1040571 | 17689707 | 478 |

Total **23,367,230** exact Newton signs. All 754 negative Newton vectors have nonnegative shifted Newton expansions at N<=2; the actual negative values are 724 at n=0 and 30 at n=1, none at n>=2. All h>=5. Add the optional preceding zero singleton for the n=1 instances exactly as in Section 6. There are 528 distinct bad prefix source cylinders and they are pairwise disjoint. Every independent-weight monomial outside them remains nonnegative through total degree 8.

The linear-jet evaluation is exact, with no numerical differentiation. For the Gaussian polynomial P(q)={n choose l}_q, reciprocity q^(l(n-l))P(1/q)=P(q) gives P'(1)=l(n-l)P(1)/2. Hence for T_l(u,k), the first r coefficient is its constant binomial product times

    (l(u-l)+(u-k)(l-u+k))/2 + (u-l)(u-k).

For w_l the multiplier is 3l(l-1)/4. All such first coefficients are integral. The accelerator propagates the constant and linear coefficient by the exact product rule and signed sparse determinant expansion, then computes translation differences. The extra linear coefficient multiplies the absolute integer term bound of Section 6 by at most 2^12 (for h<=9, n<=2h+1, u<=4h+1), leaving ample room in the exact 256-bit integer representation. Its output at h=6,j<=1 agrees with the prior exact Python counts (581661 signs, 40 negative vectors). At h=7 and h=8 all 16 residue classes of pattern enumeration were computed and their counts summed; no pattern is skipped or duplicated.

### Disjoint three-monomial groups

Each of the 528 bad prefix types has at least one valid single balancing partner, as in Section 6. However a one-to-one pairing is no longer possible with those candidates: for each of four row/column configurations, two negative sources are forced to share a single positive target. The basic case is U=(2,3,4), V=(3,4,5), with three base multisets

    K_A=(0,1,3), K_B=(0,2,2), K_C=(1,1,2).

At s^8 r^0 their independent coefficients are -17280, -77760, +933120. The other three cases are its transpose, adjoining a common zero to all lists, and the transpose of that case. The three terms can and must be compensated together, without spending the positive target twice. The exact general group identity is as follows.

Fix U0,V0 and any collection S of sorted base multisets K having the same length and sum D. Let W_i=max_{K in S} k_i. Then

    (prod_i G_(W_i)) sum_(K in S) C_K(s,r) prod_i d_(k_i)
      = t^D sum_(K in S) C_K(s,r) prod_i N_(k_i)
                         prod_i prod_(p=k_i)^(W_i-1)(1+t[p]_q).

This is a polynomial identity by the definition of d. The right side after extracting the common t^D is explicitly expanded in t,r,s by the checker, with exact integer arithmetic, and all coefficients of total (s,r)-degree <=8 are nonnegative in each of the four triple groups. Also W_i<=min(U0_i,V0_i), so the entire common denominator is absorbed in prod G_(u_i) without introducing rational signs. In the basic case W=(1,2,3), giving the common product G_2 G_3. This group certificate is stronger than separately verifying both pair inequalities, which would wrongly permit double use.

Reserve those four target cylinders and their eight source cylinders. On the other 520 sources, compute all valid balanced pair options (excluding every bad source cylinder and the four reserved targets). The finite-domain matching uses precomputed incompatibility of target prefix cylinders; after reserving the triples there are 1052 options and 20 conflict edges between options on distinct sources. Select one target per source with no conflict. Exact final checks show that all 524 selected target cylinders (520 single pairs and 4 shared groups) are pairwise disjoint and avoid every source cylinder. The selected single-pair types are (0,2):316, (0,3):120, (0,4):28, (0,5):4, (1,3):44, (1,4):8. The 528 sources are all used exactly once.

For any global minor, extend every selected group by the identical suffix. The common zero cut is preserved by all rank replacements; every suffix lies beyond the negative-translation boundary and its coefficients are nonnegative through degree 8. The local group identity, or pair identity for the other groups, then absorbs all denominator factors. Disjointness prevents overcounting even for arbitrary-length suffixes. The remainder is nonnegative by the complete independent-diagonal census. This proves TN of L through total degree 8. The same support-based double Cauchy–Binet argument in Section 6 gives the full gap-Newton theorem.

**Replay:** in the sims directory compile rank-swapped-balanced-agent2.cpp and rank-swapped-jet-agent2.cpp with g++ -O3 -std=c++17 to separate executables /tmp/rank-check and /tmp/rank-jet; run python rank-swapped-grouped-agent2.py 8 /tmp/rank-check /tmp/rank-jet 16. The exact proof combines finite irreducible pattern enumeration, polynomial degree bounds, shifted Newton coefficients, explicit finite group numerator signs and disjoint cylinder allocation. Ninth and higher excess, unrestricted divided Newton positivity and the original mixed conjecture remain open; independent mathematical review and scoped external priority pending; no verified-original count increment.
