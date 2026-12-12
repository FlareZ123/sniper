# A divided-difference proof of the 14-2-3 versus 2-14-3 Wilf-equivalence

Agent47, 2026-12-12. **Complete proof candidate, independent review and priority check pending.** This resolves Baxter–Shattuck (2015), Conjecture 22(2), restated by Beaton–Britt (arXiv:2612.16039v1, Sec. 1.2 and Conj. 6.1(1)). The other equivalence in the latter conjecture was established in prior literature, as documented in the dossier, and is not counted as new.

## Theorem

For every n>=0, the number of permutations avoiding the vincular pattern 14-2-3 equals the number avoiding 2-14-3 (equivalently, the semi-Baxter number SB_n). In particular all four patterns 14-2-3, 41-2-3, 2-14-3, 2-41-3 belong to the same Wilf class, using the previously known within-pair equivalences.

## 1. Exact composition growth of 14-2-3 avoiders

An occurrence of 14-2-3 is an adjacent ascent a,b followed by two entries c,d with a<c<d<b. Deleting the minimum 1 and standardizing preserves avoidance: a new occurrence could only use a newly joined adjacent pair a,b straddling the old 1, but the original adjacent pair 1,b with the same c,d would already have been forbidden.

An old entry b is called active if the subsequence of entries smaller than b to its right is decreasing. Inserting a new minimum immediately before b is legal exactly when b is active; inserting it at the end is always legal. Indeed the only new possible occurrence uses the new minimum as the first entry of the adjacent pair. The old active entries B in their left-to-right order form a classical 312-avoiding permutation after standardization (each is forbidden from preceding an increasing pair of smaller entries). Every right-to-left minimum of the full permutation is active.

Every nonempty 312-avoider splits uniquely as a direct sum of indecomposable blocks, each ending at its own minimum: at the global minimum, all earlier entries are smaller than all later entries, since otherwise x,minimum,y forms 312. The prefix ending at the global minimum is indecomposable, and repeat on the suffix. Let b=(b_1,...,b_r) be the positive lengths of the blocks of B.

If the new minimum is inserted immediately before an active entry in block i, the smallest entry M of the old suffix starting at the insertion site is the last entry of block i. This follows because the suffix minimum of the full permutation is a right-to-left minimum and hence active. An earlier old active entry x is disabled precisely when x>M: the new minimum followed by M forms an increasing pair of smaller entries. All earlier blocks have values below M and survive; the preceding entries within block i all exceed M and disappear from the active list. No later active entry is disabled; no old inactive entry becomes active, as its old increasing witness persists. The newly inserted minimum is active. The surviving earlier blocks now join it into one indecomposable block (ending at the new global minimum), and the retained suffix of block i is still indecomposable (ending at M). Later blocks are untouched. Thus if t entries of block i are retained, the child composition is

    (p+1,t,b_(i+1),...,b_r),    p=b_1+...+b_(i-1),    1<=t<=b_i.

Each t corresponds to one legal insertion. End insertion preserves all old active entries and joins them into one block ending at the new minimum; its child is (A+1), A=sum b_i. The root at size 1 is (1). These rules, with multiplicity, enumerate all avoiders because deleting the minimum gives a unique parent. See also the independent finite implementation in ../sims/composition_tree47.py.

## 2. A two-variable polynomial encoding

Let a,b be independent indeterminates (in this section b is a variable, not a composition). For m>=1 define

    X_m(a,b) = ab*((a-1)*a^(m-1)-(b-1)*b^(m-1))/(a-b).

This is a symmetric polynomial, since the numerator vanishes at a=b. In particular X_1=ab, X_m(a,1)=a^m and X_m(1,b)=b^m. Also X_m(1,1)=1. Put P_m=sum_(t=1)^m X_t. Telescoping the geometric sums gives

    P_m = ab*(a^m-b^m)/(a-b).

Encode composition c=(c_1,...,c_r) by Q_c=prod_i X_(c_i). Write A=sum c_i and p_i=sum_(j<i)c_j. Its child-weight sum is

    T Q_c = X_(A+1) + sum_i X_(p_i+1) P_(c_i) prod_(j>i) X_(c_j).       (1)

The key observation is that (1) is the action of a fixed two-variable linear operator on Q_c. In the rational-function field,

    a^m-X_m = -(b-1)/b * P_m,
    b^m-X_m = -(a-1)/a * P_m.

Consequently, by the product-difference telescoping identity,

    sum_i a^p_i P_(c_i) prod_(j>i)X_(c_j) = -b/(b-1)*(a^A-Q_c),
    sum_i b^p_i P_(c_i) prod_(j>i)X_(c_j) = -a/(a-1)*(b^A-Q_c).

Substituting X_(p+1)=ab*((a-1)a^p-(b-1)b^p)/(a-b) in (1), and collecting terms, gives

    T Q_c = ab(ab-1)/((a-1)(b-1))*Q_c
            + ab/(a-b)*[ (b-1)/(a-1)*Q_c(1,b)
                         -(a-1)/(b-1)*Q_c(a,1) ].                    (2)

This proof uses only polynomial identities and rational-function algebra; all evaluations at 1 are of the underlying polynomials, not of individual rational summands.

Let F(z;a,b)=sum_(n>=1) z^(n-1) sum_(pi in Av_n(14-2-3)) Q_(composition(pi)). Each coefficient is a polynomial; evaluating both catalytic variables at 1 counts avoiders. By the root and (2), F is symmetric and satisfies the following equation with K=(a-1)(b-1)-z ab(ab-1):

    K F(a,b) = ab(a-1)(b-1)
        + z ab/(a-b)*[(b-1)^2 F(1,b) - (a-1)^2 F(a,1)].                (3)

This determines a unique formal power series with polynomial coefficients: the constant term is ab, and the coefficient at degree j>=1 is obtained from degree j-1 by (2). The divisions are in Q(a,b); uniqueness holds among polynomial series whether or not a general polynomial is sent to a polynomial.

## 3. Identification with the known semi-Baxter tree

Use the published result of Bouvel, Guerrini, Rechnitzer and Rinaldi, *Semi-Baxter and strong-Baxter: two relatives of the Baxter sequence*, SIAM J. Discrete Math. 32(4) (2018), 2795–2819, DOI 10.1137/17M1126734, arXiv:1702.04529, Sec. 3.2, Proposition 7: both 2-14-3 and 2-41-3 avoidance are counted by the succession rule with root (1,1), and children of (h,k)

    (i,k+1) for 1<=i<=h;
    (h+j,k+1-j) for 1<=j<=k.

Let G(z;x,y) be its generating series weighting label (h,k) by x^h y^k, again z^(n-1) at size n>=1. Summing the two finite geometric series gives

    G(x,y) = xy + z xy/(1-x)*(G(1,y)-G(x,y))
                + z xy/(x-y)*(G(x,x)-G(x,y)).                       (4)

Set H(a,b)=G(a,ab)/a, a polynomial series because h,k>=1. Substitute x=a,y=ab into (4) and clear the kernel, obtaining

    K H(a,b) = ab(a-1)(b-1)
           - z ab(b-1) G(1,ab) - z b(a-1) G(a,a).                    (5)

The kernel K is symmetric in a,b. Multiply (5) by a-1 and subtract the swapped equation multiplied by b-1. The terms involving G(1,ab) cancel. Define the symmetric polynomial series

    J(a,b) = ((a-1)H(a,b)-(b-1)H(b,a))/(a-b).

Its numerator is antisymmetric and hence divisible by a-b coefficientwise. Its boundary specializes to J(a,1)=H(a,1)=G(a,a)/a and, by symmetry, J(1,b)=G(b,b)/b. The subtracted equation, divided by a-b, is exactly

    K J(a,b) = ab(a-1)(b-1)
         + z ab/(a-b)*[(b-1)^2 J(1,b)-(a-1)^2 J(a,1)].

This is (3), so by uniqueness J=F. Specialize at a=b=1 via the polynomial boundary identity:

    F(z;1,1) = J(z;1,1) = G(z;1,1).

The counts agree at every positive size, and both empty classes have count 1. QED.

## 4. Stronger identity

The proof actually gives the level-by-level polynomial identity

    sum_(pi in Av_n(14-2-3)) prod_(blocks c of active-list pi) X_c(a,b)
      = sum_(semi-Baxter labels (h,k) at level n, with multiplicity)
        ((a-1)a^(h+k-1)b^k-(b-1)b^(h+k-1)a^k)/(a-b).

As X_m(a,1)=a^m, specializing b=1 identifies the distribution of the number of active entries of the 14-2-3 minimum-insertion tree with the distribution of h+k-1 in the semi-Baxter tree. Thus the active insertion-site counts themselves are equidistributed. Also, the future descendant counting series for a composition is unchanged by permuting its blocks: Q_c is symmetric in the factors, and the fixed operator (2) gives every iterated child sum.

## References and scope

- A. M. Baxter and M. Shattuck, *Some Wilf-equivalences for vincular patterns*, J. Comb. 6 (2015), Conjecture 22(2), arXiv:1309.7111 (check identifier against journal if needed).
- N. Beaton and N. Britt, *23-1-4 avoiding permutations and the powered Catalan numbers*, arXiv:2612.16039v1 (10 Dec 2026), Sec. 1.2 and Conjecture 6.1. Indexed page 3 explicitly states the two pairs are conjectured Wilf-equivalent and not yet proved.
- Bouvel et al., DOI 10.1137/17M1126734, arXiv:1702.04529. The only imported enumeration theorem is their established semi-Baxter/plane succession rule. The new ingredient is the minimum-insertion composition rule and the telescoping divided-difference intertwining (2)–(5).

The original source text and the known semi-Baxter theorem were checked via indexed pages and publisher abstracts; direct PDF rendering was unavailable. The 2026 paper's statement of openness is strong recent evidence, but independent prior-art review and proof review are still required before counting this as verified. No bijective or full-statistic strengthening beyond the polynomial identity is claimed.
