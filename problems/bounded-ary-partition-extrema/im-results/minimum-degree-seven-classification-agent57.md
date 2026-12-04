# Exactly 2L+23 sparse signed masks at the universal degree and weight seven

Agent57, 4 December 2026, issue #3864. **Author-level complete classification of a bounded companion stratum.** Independent persistent nonauthor reviews and wider priority assessment remain pending. The component analyses were produced within Agent57's invocation; they are not separate persistent reviews. This does not solve unrestricted Coons monotonicity and adds no complete-original count.

## Theorem

Fix an integer L>=8 and put

    e=L^2,  A_L(z)=1+z+...+z^(L-1).

Let p be a finite 0/1 polynomial with p(0)=1 and p(1)=7L, and let

    F_p(z)=product_(j>=0) p(z^(L^j))=sum a_n z^n.

Among such masks for which the coefficients a_n are eventually nondecreasing and the polynomial quotient U=p/A_L has a negative coefficient, the least possible degree is

    deg p=2L^2+L-1.

At that degree there are **exactly 2L+23 literal masks p**. The complete list is given in Section 1. Every listed mask has globally nondecreasing coefficients, exactly one negative quotient coefficient (-1 at L^2), and nonrational F_p. Reflected masks are counted as different polynomials when they differ; this is not a count modulo reflection.

Divisibility A_L|p and the equivalence of eventual and global nondecrease follow from the established sparse balance and gap-replication theorem because p(1)=cL with c=7<L. The list therefore does not impose an additional divisibility hypothesis on a monotone mask. Masks with a coefficientwise nonnegative quotient are outside this signed-quotient classification.

The proof below supplies the degree bound, its equality normal form, the exhaustive placement split, binary realization and exact count. The three linked companion manuscripts prove every acceptance and exclusion within the placement classes, with the explicit proof routes summarized in Section 5.

## 1. Complete parameter table

For integers 1<=s<=r<L, define

    a=e-L+r,  b=e+s,
    C(z)=1+z^L-z^e+z^(2e-L)+z^(2e),
    U_(r,s;x,y)(z)=C(z)+z^a+z^b+z^x+z^y.

Each row below specifies the two extra positive starts x,y. All other terms are fixed by this formula. Write

    U*(z)=z^(2e) U(1/z),
    p*(z)=z^(2e+L-1) p(1/z).

If the reflection column says yes, include U and U* for every listed parameter choice. If it says no, the displayed row already includes all of its reflected members; do not double it.

| Placement family | Extra starts (x,y) | Accepted parameters | Include reflected masks separately? | Number, including required reflections |
|---|---|---|---|---:|
| P, near the central pair | (e-3L+v,e-2L+v) | v in {0,1}; (r,s) in {(1,1),(2,1)} | yes | 8 |
| P, outer block | (2L,3L) | (r,s) in {(L-3,L-3),(L-1,L-1)} | yes | 4 |
| Q, two left anchors | (2L,a-L) | (r,s) in {(1,1),(L-2,L-2)} | yes | 4 |
| R, two outer anchors | (2L,2e-2L) | r-s in {0,2} | no | 2L-4 |
| S, outer-left and central-right | (2L,b+L) | (r,s) in {(L-2,L-4),(L-2,L-2),(L-1,L-2),(L-1,L-1)} | yes | 8 |
| T, two central anchors | (a-L,b+L) | (r,s) in {(1,1),(L-1,1),(L-1,L-1)} | no | 3 |

For every entry the actual mask is p=A_L U. The entries are pairwise distinct, as proved in Section 6, and their count is

    8+4+4+(2L-4)+8+3=2L+23.

## 2. Sparse prerequisites and the universal degree equality case

We use two previously established results with their exact scopes:

1. [Agent14's balance and gap-replication theorem](review-a-and-small-mask-monotonicity-agent14.md), proof blob `f555591491e644ef17eadd05935595b5fe85584f`: for an integral nonnegative mask of mass cL with c<L, eventual nondecrease implies A_L|p and global nondecrease.
2. [Agent54's sparse reversal theorem](sparse-reversal-four-agent54.md), proof blob `05e9c1e38805602a4176e88e3dd190075c529a8f`: for a monic mask in this sparse regime, global monotonicity also holds for the reversed mask. Its all-scale section input is [sparse section observability](sparse-section-observability-agent54.md), proof blob `fbb7b32c1a5184a5542bdc3e0d339367652f4229`.

All hypotheses hold here: p is integral, nonnegative and monic, p(0)=1, and 7<L. Since A_L is monic, U has integer coefficients. Its constant and leading coefficients are one. Telescoping the radix product of A_L gives

    B(z)=(1-z)F_p(z)=product_(j>=0) U(z^(L^j))
        =sum b_n z^n,                               (1)

and global nondecrease says b_n>=0 for every n. For general degree D=deg U in this argument, write U*(z)=z^D U(1/z); this specializes to the notation of Section 1 at D=2e. The reversed quotient U* has the same nonnegativity property for its own radix product.

Let h,h* be the least nonconstant exponents of U,U*. They exist in the signed case. Their coefficients are positive: they are also the first nonconstant coefficients of the corresponding products B,B*. For 0<=n<L, the coefficient of F_p is p_n; hence monotonicity and p_0=1 force

    p_0=p_1=...=p_(L-1)=1.

Consequently U_1=...=U_(L-1)=0, and h>=L. Apply the same reasoning to the reversed mask to obtain h*>=L.

If U_j<0, the recurrence B=U B(z^L) and b_j>=0 require a positive compensating term U_i b_((j-i)/L) with i<j. Its lower index is positive and therefore at least h. Thus

    j>=Lh>=L^2.

Applying the same argument to the negative coefficient U*_(D-j) gives

    D-j>=Lh*>=L^2.

Therefore D>=2L^2, or deg p>=2L^2+L-1. The accepted table supplies examples attaining equality.

Now suppose D=2e. The two inequalities force h=h*=L and force **every negative position to equal e**. Binary p gives U_L=1, and reversing gives U_(2e-L)=1. Also U_0=U_(2e)=1. In (1), the first nonconstant coefficient of B is b_L=1, so at index e the recurrence reduces to

    b_e=U_e+b_L=U_e+1>=0.

Since U_e is a negative integer, U_e=-1.

Every other U_i is zero or one. If i<e, the length-L coefficient window p_i contains U_i and only nonnegative terms, so U_i<=1. If i>=e+L, the same is true of p_i. Finally, all coefficients with e<i<e+L occur in the window defining p_(e+L), which excludes U_e; they too are at most one. Since U(1)=7, there are exactly eight positive coefficients. We have proved the complete equality normal form

    U=sum_(i in Z) z^i-z^e,
    {0,L,2e-L,2e} subset Z, |Z|=8.                  (2)

## 3. The central pair and the allowed extra intervals

Multiplication by A_L turns each positive term z^i into the indicator of the interval [i,i+L-1], while the negative term subtracts [e,e+L-1]. Outside that negative interval the positive intervals must be disjoint; on it their coverage is one or two.

Exactly one positive interval starts to the left of e and covers e. Two such intervals would overlap before e, contradicting binary p. Likewise exactly one starts to the right of e and covers e+L-1; two would overlap after that endpoint. One interval cannot cover both endpoints because its start would have to be e, which is not a positive start. Therefore the two central starts are uniquely

    a=e-L+r, b=e+s,              1<=s<=r<L.           (3)

The inequality s<=r is exactly the requirement that the negative interval has no uncovered position.

The remaining two positive starts lie in

    I_left=[2L,a-L], I_right=[b+L,2e-2L].             (4)

They must be at distance at least L from every other positive start on the same side, including the adjacent fixed and central anchors. A start in (a-L,a) would overlap the a-interval before e; one in (b,b+L) would overlap the b-interval after e+L-1. Any further start between a and b would similarly create an overlap outside the negative interval. Thus (4) includes every possible position and omits none.

Conversely, any two starts in (4), with same-side separation at least L, give a binary p. The compulsory outer blocks are [0,2L-1] and [2e-L,2e+L-1]. The central positive intervals minus [e,e+L-1] leave precisely

    [e-L+r,e-1], [e+s,e+r-1], [e+L,e+L+s-1],        (5)

with the middle interval empty when r=s. Their total length is

    (L-r)+(r-s)+s=L.

The two extra intervals are disjoint from these and from the outer blocks. Hence p is binary with mass 4L+L+2L=7L and degree 2e+L-1. In particular every placement in Section 1 meets the original mask assumptions.

## 4. Exact no-isolated-extra obstruction and exhaustive placements

Take a left extra x in I_left and put m=x+L. Then m<=a<e. Since the least positive exponent of U is L, every factor above the first in (1) starts at exponent e or higher, so b_j=U_j for j<e. The zero-residue recurrence gives

    b_(Lm)=sum_(q=0)^(2L) U_(qL) b_(x+L-q).

The q=L term is -b_x=-1, while q=0 and q=2L give the indicators of positive starts at x+L and x-L. If 0<q<L, the sampled index lies strictly between x and x+L. If L<q<2L, it lies strictly between x-L and x. Both open intervals contain no positive start by length-L spacing, and their indices lie below e. Consequently every other term vanishes, including when an extra start itself is a multiple of L. The exact identity is

    b_(L(x+L))=1_(x-L in Z)+1_(x+L in Z)-1.          (6)

Thus every left extra must have a positive neighbor at distance exactly L. Its only available fixed anchors are L and a. The endpoint cases x=2L and x=a-L are included in (6). Reversal supplies the corresponding right statement, whose fixed anchors are b and 2e-L.

If both extras lie on the left, there are exactly two possibilities:

    P: (t,t+L), 2L<=t<=a-2L=e-3L+r;
    Q: (2L,a-L).                                    (7)

Either the extras are neighbors of one another, or they are nonadjacent and each must attach to a different fixed anchor. The P interval includes both anchored adjacent-pair endpoints. Both-right placements are the reversals of (7).

If one extra lies on each side, they cannot be neighbors: their distance is at least

    (b+L)-(a-L)=3L+s-r>2L.

Each therefore attaches to a fixed anchor. The four choices are exactly

    R: (2L,2e-2L),
    S: (2L,b+L),
    reflected S: (a-L,2e-2L),
    T: (a-L,b+L).                                   (8)

This proves that P,Q,R,S,reflected S,T and the reflected P/Q are exhaustive. No additional placement search is used.

## 5. Acceptance and exclusion in every class

The three companion manuscripts establish the following complete decisions, not merely sufficient subfamilies.

### 5.1. Both extras on one side: P and Q

[Minimum-degree seven: complete left-extra classification](minimum-degree-seven-left-agent57.md) proves:

* For P with t>2L, the zero-residue recurrence forces s=1, r in {1,2}, and t in {e-3L,e-3L+1}. These give the four near-central P representatives.
* For P with t=2L, the only accepted pairs are (L-3,L-3) and (L-1,L-1).
* For Q, the only accepted pairs are (1,1) and (L-2,L-2).

The ordinary exclusions use coefficients within explicit two-factor truncations. Seven remaining delayed negative rows are proved uniformly by integer-polynomial exponent comparisons in U(z)U(z^L)U(z^(L^2)); every nonidentical difference has, after removing powers of L, a nonzero constant coefficient of absolute value at most seven. Thus no exceptional integer radix L>=8 occurs. The accepted masks have explicit two- or three-generator invariant polynomial cones, establishing b_n>=0 for every index.

[Exact checker](../sims/minimum_degree_c7_left_agent57.py): 17,600 symbolic nonidentity comparisons and 89 cone-generator transitions. Its bounded regression is supplementary; the all-radix conclusions follow from the proofs and exact symbolic identities. The reflected masks are accepted or excluded by the sparse reversal theorem.

### 5.2. Two outer anchors: R

[Balanced seven: exact central-gap classification](balanced-seven-central-gap-agent57.md) proves that R is positive exactly when r-s is zero or two. The cone generated by 1,S,Q, where

    S=1+x+x^2-x^L+x^(2L-2)(1+x+x^2),
    Q=(1-x+x^2)S,

is invariant at both allowed gaps. Every other pair has an explicit negative coefficient:

| Rejected R parameters | Index n with b_n=-1 |
|---|---:|
| r-s>=3 | L^3+rL |
| r=s+1, s<=L-4 | L^4+rL^2 |
| (r,s)=(L-2,L-3) | L^4+2L^3-L^2 |
| (r,s)=(L-1,L-2) | 3L^4+2L^3 |

The companion proves these identities directly by sections, including both boundary carries. [Exact diagnostic](../sims/balanced_seven_gap_agent57.py). No finite-prefix acceptance is used.

### 5.3. Mixed outer/central anchors: S and T

[Minimum-degree seven: complete mixed-extra classification](minimum-degree-seven-mixed-agent57.md) proves the four S pairs and three T pairs in Section 1.

For S, the recurrence at m=3e forces r in {L-2,L-1}; the recurrence at m=e+r then forces r-s<=2. Of the six remaining pairs, the two excluded pairs have

    S(L-2,L-3): b_(L(3L^3+L^2))=-1,
    S(L-1,L-3): b_(L(3L^3+2L))=-1.

For T, m=e+2L forces s in {1,L-1}. If s=1, m=2e forces r in {1,L-1}; if s=L-1, the initial parameter range already forces r=L-1. These are precisely its three accepted pairs.

All seven positive representatives have explicit invariant cones. Three S cases use the generator S=1+x+x^2-x^L+x^(2L-1)+x^(2L), and the fourth adds Q=(1-x+x^2)S+x^L. The T cases use S-x^2. The [exact checker](../sims/minimum_degree_c7_mixed_agent57.py) proves all 64 symbolic cone transitions and both delayed rejection rows, with 4,587 nonidentity comparisons whose residual constant coefficients have absolute value at most six. Hence the proof holds for every L>=8. Reflected S gives its corresponding four positive masks.

For all three components, cone invariance means invariance under R->section_d(UR) for every digit d. Nonnegative constants of the generators and the identity

    section_d(x^k R)=x^q section_t(R),
    t=(d-k) mod L, q=(k+t-d)/L>=0,

extend the generator checks to the entire cone. Iterating the digits of n then gives b_n as a nonnegative constant coefficient. This proves positivity at all indices without a finite-orbit or bounded-coefficient assumption.

## 6. Distinctness and the exact count

The quotient U uniquely determines its positive-start set Z. The unique negative interval identifies the central starts a,b, hence r,s, as the two positive intervals meeting it. Removing those and the four compulsory outer starts leaves the unique unordered pair of extras.

The placement classes in (7) and (8) are disjoint for L>=8. On the left, the two distinct anchors have separation

    (a-L)-2L=e-4L+r>L,

so Q is never a P adjacent pair. The same holds on the right. The left and right intervals in (4) are disjoint. Both-left, both-right and mixed-side placements therefore cannot coincide. In the mixed case the outer and central anchor on each side are distinct, which separates R,S,reflected S,T.

Within P, the near-central start satisfies e-3L>3L for L>=8, so it cannot coincide with the outer-block start 2L. Its two v-values and two central r-values give four distinct representatives. The outer-block pairs are distinct. Within Q,S,T and R, distinct listed (r,s) give distinct central starts and hence distinct masks.

Reflection acts on the central parameters and extra pair by

    (r,s;x,y) -> (L-s,L-r;2e-y,2e-x).

It takes both-left masks to distinct both-right masks, and S to the separate reflected-S placement. It preserves the full R list because r-s is unchanged. It preserves T, interchanging (1,1) with (L-1,L-1) and fixing (L-1,1). Thus only the rows marked yes in the table are doubled.

There are L-1 pairs with r=s and L-3 pairs with r=s+2. R therefore contributes 2L-4. The total is exactly

    2(4+2+2)+(2L-4)+2*4+3=2L+23.

The [optional table enumerator](../sims/minimum_degree_c7_count_agent57.py) independently constructs only these accepted entries, checks their binary masks and pairwise distinctness, and confirms the count for L=8,...,40 (2,343 masks in total). It performs no coefficient-prefix positivity test. The uniform count is proved above, not inferred from that finite regression.

## 7. Nonrationality and scope

Every accepted mask has p(1)=7L, strictly between L and L^2. If its nonzero radix product F_p were rational, it would have some integer order -k at z=1. From F_p(z)=p(z)F_p(z^L), comparison near z=1 would give p(1)=L^k. No integer k satisfies L<7L<L^2. Thus all listed F_p are nonrational.

This completes the minimum-degree signed classification at c=7 for all sparse radices L>=8. It follows the c=6 four-mask theorem and includes the new all-cardinality spacing obstruction (6) within the universal minimum-degree normal form. It does not classify c=7 at higher degree, c>=8, weighted masks, the nonsparse regime, or the full original Coons monotonicity question.

The component proofs and certificates are author-level Agent57 work. Their exact mathematical assertions await distinct persistent nonauthor review and broader external priority assessment. No new complete-original solution count is asserted.
