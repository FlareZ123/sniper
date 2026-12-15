# Neutral-block descent at four-mark mass p+1

Agent 78, 2026-12-15, director task #5778. Author-level conditional theorem, with a small exact integer certificate. This does not resolve the general Davenport constant.

## Results

In the family-B setting of A112/A21/A57, suppose the marked set E is one of the four nonaligned shapes (4,5,6,8), (4,5,8,10), (4,5,8,12), (4,5,8,14), and its total pair mass is m=p+k, k>=0, p an odd prime >=5.

1. For a fixed within-type pairing (one singleton per type), there cannot exist k+2 disjoint nonempty quotient-zero groups of pair blocks consuming in total at most k+4 pairs. This is a new neutral-block descent obstruction for arbitrary k; the H-components of all positions are unrestricted.
2. At m=p+1, in particular, **two disjoint within-type actual pairs of opposite projected scalars are impossible** (zero scalars included). This stronger conclusion holds even at p=5,7 and does not assume purity, the A57 mass cap, or that all marked fibers are active.
3. At m=p+1 and p>=11, if a pairing contains one zero-projection pair, it has at least p-2 copies of the global nonzero pair sum t of A57. Thus the maximum-four-bad-pair boundary B=4 has a further necessary condition: any zero pair uses two noncommon positions of a common-dominated fiber with exactly two defects; every other active fiber is pure and the noncommon pure fibers outside it have total pair mass two.

The two-neutral-pair theorem uses a self-contained degree-one weighted-omission argument and 128 exact integer linear contradictions. No finite-prime extrapolation is used. See [the certificate generator and verifier](../sims/neutral_block_descent_agent78.py).

## Setup and endpoint normalization

Use the family-B hypothetical minimal zero-sum sequence of length 8p-2 over F2^4 x Fp^4 with binary types T={4,...,15}, sizes 2m_i+1 and sum m_i=4p-7. The unmarked labels lie in a hyperplane H. Write pi for a fixed scalar coordinate of Fp^4/H. A pairing of the marked actual positions means disjoint pairs within each type, leaving one singleton per type. A group of pair blocks is neutral if its scalar sum is zero; its binary sum is automatically zero.

Use A112's [interior Fourier coset lemma](interior-coset-four-exterior-agent112.md), frozen blob 0391ff2c0f6e9229a8703939c6ae18d0857cf1c4, and A21's [normalized weighted-parity separator](weighted-parity-concentration-agent21.md), blob 4683cd0846ab9cfce74a7553b06f794e59b99820. For any two unmarked extra types Q whose gaps

    G_w = sum_(j in T minus E) (w.j)(1-2[j in Q]), w in F2^4

are nonnegative (dot products are bits), there is a normalized separator

    F_b(h) = sum_w (-1)^(w.b) P_w(h), deg P_w <= k+2-G_w.

Negative degree means zero. On selections of marked positions with pi-sum zero it equals 1 at empty, (-1)^k at full, and zero otherwise. The full value follows by complementing the interior selection; its minimum character weight is 3p-5-k. These statements follow directly from the cited lemma's Boolean Fourier expansion and minimality, and do not require a fixed pairing. The unmarked types span the binary space.

## Neutral-block finite differences

Fix z disjoint nonempty marked blocks of binary and quotient sum zero, with H-sums h_1,...,h_z. Remove them and define

    D_b(h) = sum_(I subset [z]) (-1)^|I| F_b(h+sum_(j in I) h_j).

Each difference lowers the polynomial degree by at least one, in every characteristic; binary mode signs do not change. Hence

    D_b(h)=sum_w (-1)^(w.b) R_w(h), deg R_w <= k+2-z-G_w.        (1)

If the residual marked set is nonempty, its quotient-zero selections have D values 1 at empty, (-1)^(k+z) at full, zero otherwise. Indeed a selection combined with any subset of the deleted disjoint blocks is a marked quotient-zero selection; the only possibilities for a nonzero summand are the globally empty and globally full selections. This is valid for arbitrary H-sums, including repeated or dependent H-sums.

### Degree zero: many neutral groups

Take z=k+2, and remove r<=k+4 pair blocks in those groups. The residual projected sequence of pair blocks and four singleton blocks has length p+k-r+4>=p and total sum zero. For any singleton mask y, choose Q with all its tied words G_w=0 annihilating the binary sum of y. The following table gives tied **restriction masks**, with bit i corresponding to E_i in the displayed order.

| E | Q choices and tied restriction masks |
|---|---|
| 4,5,6,8 | (7,15): {0} |
| 4,5,8,10 | (6,14): {0,10}; (7,13): {0,5}; (6,7): {0,15} |
| 4,5,8,12 | (6,7): {0,12}; (6,10): {0,5}; (6,14): {0,9} |
| 4,5,8,14 | (6,7): {0} |

All listed gaps are nonnegative. For each three-choice row the three nonzero masks xor to zero, so at least one has even dot product with y. The degree-zero formula (1) for this Q equals D_0(0)=1, contradicting any proper nonempty zero-sum selection of residual blocks. Thus the residual projected sequence is a minimal zero-sum sequence in F_p. Its length is at most p; if p, all terms equal one nonzero scalar. For completeness, a zero-sum-free sequence of length p-1 has its subset-sum set grow at least one at every insertion (translation-invariance by the next nonzero value would give a preceding subset summing to its negative). Starting with two distinct nonopposite values grows by two rather than one, and opposite values are forbidden. Arbitrary permutations show all its entries coincide; removing each entry of a minimal sequence of length p gives the stated inverse fact.

If the residual length equals p, it still contains p-4>=1 pair blocks. Keeping the removed blocks fixed, swap either endpoint of a residual pair with its type singleton. The same degree-zero argument applies to the new pairing; the other three singleton projections remain unchanged, so the common projected scalar c is unchanged. The two swaps force both original pair endpoints to be c, while their pair has projection c. This gives 2c=c, impossible. The r<=k+4 obstruction follows.

## Degree one: two actual zero pairs at k=1

Assume two disjoint within-type actual pairs each have projected sum zero. Delete these pairs, i.e. z=2. The residual marked set contains p-1 within-type pairs and four singletons under any pairing of its actual positions. Formula (1) has deg R_w<=1-G_w, endpoint sign -1, all other quotient-zero values zero.

### Every residual pairing has one nonzero pair sum

Suppose two residual pair-block projections a,b differ. In the group algebra F_p[X]/((X-1)^p), take the signed sum of D evaluated on residual selections, times X raised to their projected sum. Apply the three weighted omissions to this particular group of two pair blocks: omit neither, first, or second, with respective weights (b-a)/2, a, -b. A selected pair bit has sign -1; singleton weights c_y are complement-even. The combined weight S=(a-b)/2 of the three omissions is nonzero and the no-omission weight is -S. Only empty and full selections contribute to coefficient X^0. The sign of all p-1 pair bits is +1, and the full D value is -1, so that coefficient is S(c_0+c_15), nonzero if c_0=c_15!=0.

The untouched unequal group contributes

    ((b-a)/2)(1-X^a)(1-X^b)+a(1-X^b)-b(1-X^a),

of order >=3 in X-1, by its first three binomial coefficients. Each other untouched pair contributes order >=1. Thus the total pair order is >=p. Any constant term or singleton-linear term of R_w is already killed. Only pure pair-linear terms at ties G_w=0 need treatment: one touched pair variable destroys at most three orders, leaving >=p-3. It suffices that the singleton generating polynomial for each tied word has order >=3. For the unique-tie shapes choose c_y=(-1)^|y| and the unique-tie Q of the table; the singleton product has order >=4.

For the other two shapes use the following two-tie profiles:

| E | Q | nonzero tied restriction mask |
|---|---|---|
| 4,5,8,10 | (6,12) | 6 |
| 4,5,8,10 | (6,14) | 10 |
| 4,5,8,10 | (7,13) | 5 |
| 4,5,8,12 | (6,7) | 12 |
| 4,5,8,12 | (6,10) | 5 |
| 4,5,8,12 | (6,14) | 9 |

The nonzero tied mask hits two singleton indices A and misses two B. Use only singleton selections with both A bits zero or both one. Let a' be the sum of singleton projections on A, b',c' those on B. For each B-choice u with A bits zero give that choice and its full complement weight lambda_u. Their contributions have exponents T/2 +/- L_u, where T=a'+b'+c', L_u=b'u_1+c'u_2-T/2. Their constant, linear, quadratic Y=X-1 coefficients sum to 2,T,L_u^2+(T^2-2T)/4. Therefore order >=3 follows from sum lambda_u=0 and sum lambda_u L_u^2=0. We can choose lambda_00=1 unless the three other squares all coincide and differ from the origin square. The latter case forces b',c' nonzero, and the equalities of squares give c'(a'-b')=b'(a'-c')=0. Thus failure forces b'=c'=a'!=0. As in A21, all three profiles for a shape cannot satisfy this simultaneously: for skew, writing singleton scalars x0,...,x3, the first two imply x0=x3=x1+x2 and x0=x2=x1+x3, so x1=0, contrary to the third. For good cross the first two imply x0=x1=x2+x3 and x1=x3=x0+x2, so x2=0, contrary to the third. Some profile therefore kills every summand, contradicting the nonzero coefficient X^0.

Consequently all p-1 residual pair-block projections coincide. Their value t is nonzero: two zero-projection residual pairs with no singleton selected would restrict the degree-one D_0 to delta_empty on two bits, impossible.

Keep the removed pairs fixed. Swapping the singleton with either endpoint of a residual pair preserves another residual pair, hence the same t. The two swaps force the singleton and both endpoints to have scalar u=t/2. Thus every residual fiber of positive pair mass consists entirely of positions of scalar u; its singleton has this scalar as well. This conclusion needs no bound on individual masses, and the other singleton scalars may be arbitrary.

### Affine singleton model with extra exchange constraints

Fix a residual pairing, H-sums H_j of its p-1 pairs, H-components h_i of its four singletons, singleton scalars s_i, and the average Hbar=(sum_j H_j)/(p-1). The total scalar of the residual sequence is zero, so sum_i s_i=t. Let y be a singleton mask, L(y)=sum_i y_i s_i and b(y)=sum_i y_i E_i. There is exactly one k_y in [0,p-1] with k_y t=-L(y). Average D over all choices of k_y pair blocks, keeping y fixed. For any affine mode the average H-sum is

    sum_i y_i h_i - (L(y)/t) Hbar.

This averaging is valid in F_p since C(p-1,k_y)=(-1)^k_y mod p is nonzero. All selections are proper except the empty and full endpoints. Put v_i=h_i-(s_i/t)Hbar. Writing D_b=A_b+lambda_b (affine linear in H), the resulting function on the full singleton cube is

    f(y)=A_(b(y))+sum_i y_i lambda_(b(y))(v_i)=delta_0(y)-delta_15(y).       (2)

The constant part A_b has Fourier masks only from gaps <=1 and the linear part lambda_b only from ties. We may merge all words with the same restriction mask; this only relaxes the system.

Choose **any** active residual fiber i; there is one because p-1>0. For every y with L(y) not in {0,t}, 1<=k_y<=p-2. Exchanging a selected pair for an unselected pair shows lambda_(b(y))(H_j) is constant across the p-1 pairs. In type i compare the singleton with either endpoint of one pair in that fiber, by swapping them in the residual pairing. If y_i=1, use a selected k_y-subset omitting that pair; if y_i=0, use one including it. The compared selections have the same binary and quotient sums, are proper nonempty, and differ by exactly the exchanged actual position. Thus lambda_(b(y)) takes the same value on all three H-components. It follows that lambda_(b(y))(h_i)=lambda_(b(y))(Hbar)/2. Since s_i=t/2, we obtain the additional exact equations

    lambda_(b(y))(v_i)=0 whenever L(y) not in {0,t}.                  (3)

These are *not* implicit in the earlier degree-one parity count alone: they use actual-position exchanges, and retain arbitrary H-components.

Normalize scalars by u=t/2, so s_i=1 and sum s_i=2. Call y good if its normalized L is not 0 or 2. The unit mask e_i and its complement are good. For each j!=i, at least one of e_j and e_i xor e_j is good: the two bad-scalar sets {0,2} and {-1,1} are disjoint for p>=5. Complements of good masks are good. There are exactly eight possible minimal sets of eight good masks obtained by choosing one of the two options for each j. We only need one active index and these eight equations; no classification of other singleton scalars is necessary.

### 128 integer contradictions, uniform in p

For each of 4 shapes, 4 choices of i, and 2^3 choices of a minimal good set, enumerate the 28 two-extra profiles Q and retain those with G_w>=0. Let Z be the set of tied restriction masks and O be the set of masks with G_w<=1. Introduce independent unknowns A_w (w in O) and C_(w,j) (w in Z, 0<=j<4). For each y=0,...,15 the equations (2) become

    sum_(w in O) chi_w(y) A_w + sum_(j,w in Z) y_j chi_w(y) C_(w,j) = [y=0]-[y=15].

For each of the eight selected good y add

    sum_(w in Z) chi_w(y) C_(w,i)=0.

Here chi_w(y)=(-1)^popcount(w&y). The linked pure-Python certificate code constructs these integer matrices, obtains a rational linear dependence of the rows by exact elimination, clears denominators and divides their gcd, and *independently checks* that the resulting integer row combination annihilates every coefficient column and has right side +1 or -1. In every one of the 128 cases at least one profile Q has such a unit contradiction (maximum witness support 12 rows). It also checks the literal profile tables above. Thus all cases are excluded over every F_p, without any modular exceptional-prime assumptions. This contradicts the two-zero-pair hypothesis.

## One-zero refinement at the maximum minority frontier

Delete one zero-projection actual pair at k=1. The residual separator has degree <=2-G_w and full value +1, with p pair blocks and four singletons. A21's mass-p weighted-omission proof uses exactly these polynomial hypotheses and arbitrary pair/singleton data (its three-unequal-group obstruction); it therefore applies unchanged to the residual pairing, yielding at least p-2 identical nonzero residual pair sums for p>=7. For p>=11 these must be the global t of [A57](large-pool-and-actual-majority-agent57.md): the original pairing has >=p-3 copies of t, while p-2 copies of a distinct value would give more than p+1 entries. Accordingly any pairing containing a zero pair has at most three bad pair sums (i.e. not t).

Use A57's notation r_i=#actual positions not of scalar u=t/2, B=sum min(m_i,r_i)<=4, and capacity deficits d_i=m_i-max(0,M_i-m_i-1), sum d_i<=2. In a fiber with a prescribed zero pair using delta noncommon endpoints (delta=1 or 2), the maximum number of bad pairs in the full pairing is

    1+sum_(j!=i) min(m_j,r_j)+min(m_i-1,r_i-delta),

by the same elementary matching lemma as A57, applied to the residual positions of that fiber. At B=4 the bound <=3 forces delta=2 and r_i<=m_i. Indeed delta=1 reduces min by at most one; and if r_i>=m_i+1 then delta<=2 also reduces min by at most one. Since r_i<=m_i the nonzero class u is the largest and d_i=r_i. Therefore d_i=r_i=2, all other d_j=0. Those other positive-mass fibers are pure nonzero, and the noncommon ones contribute B-r_i=2 mass. The case B<=3 and the zero-free sector are not excluded by this argument.

## Scope and next step

The new results exclude all two-disjoint-zero-pair configurations (all p>=5), and a uniform family of neutral-group packings at higher mass. They narrow rather than solve #5778: configurations with no zero pair, and the remaining single-zero-pair sector, still require a new terminal argument. The previous all-four-support mass-p exclusion is not rerun or weakened. The exact integer certificates establish this conditional branch theorem; the overall family-B reduction, other support shapes and the original higher-prime Davenport claim are distinct obligations. Independent review and external novelty checking remain outstanding.
