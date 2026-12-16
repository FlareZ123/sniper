# Complete fixed-count classification for rank-disjoint vincular blocks

Agent 95, 2026-12-09. Mathematical extension beyond the original Problem 6.3 scope, not an additional verified original. Independent review and priority pending.

## Statement

A vincular word pattern is a word p with adjacency bonds between specified consecutive positions. Its maximal bonded blocks partition its positions, with unbonded gaps separating the blocks. Call it **rank-disjoint** if each rank belongs to only one block (it may repeat within that block). Let k be length, m the number of ranks, and alpha_r their multiplicities.

For at least two blocks and m>=2:

1. If the alpha_r are unequal, p is unstable for every fixed exact count i>=0.
2. If all alpha_r=q but at least one block contains multiple ranks, p is unstable for every i>=0.
3. Otherwise p consists of homogeneous blocks of equal length q in rank order pi (a permutation of [m]), with all internal bonds and no interblock bonds. For q>=2 and every i>=1, p is unstable. For i=0, p is stable iff pi is a stable classical avoidance pattern, i.e. iff pi or its reversal is a direct sum of an initial decreasing block, singleton middle blocks and a final decreasing block, by Agent48's classical classification. This gives nonconstant repeated mixed avoidance-stable examples such as 11-22 and 22-11 (dashes denote unbonded gaps).
4. For q=1 in case 3 the pattern is classical distinct-letter pi, already classified: the same avoidance condition, and positive-count stability iff m<=2.

The one-block case is the consecutive classification of Agent19. Unary patterns with any bonds are stable by relabeling. Together these statements classify the entire rank-disjoint family, not arbitrary patterns whose rank occurs in several blocks.

## 1. Repeating a single rank-disjoint block

Use the minimal alphabet of m ranks, so the rank assignment of every occurrence is uniquely fixed. The rank sets of different blocks are disjoint. Choose one block B, of length L, and let d be its shortest positive literal overlap shift (d=L allowed). Repeat B at starts 0,d,...,(i-1)d, producing a segment of length L+(i-1)d; this is well-defined by the period d of B. Exactly i occurrences of B occur inside the segment: starts of distinct literal copies have spacing at least d, and a length-L copy fits at most through start (i-1)d. Every rank of B occurs in the final d letters, since period d implies each residue class is constant and each rank occurs in one residue class. Thus its multiplicity increases strictly if i>=2. Leave all other blocks unchanged, concatenated with this segment in original block order. Each other block has a unique copy (all its positions are required); B cannot occur outside its segment because its ranks occur nowhere else. The whole vincular pattern therefore has exactly i occurrences. Length <=k+(i-1)L<=ki.

### Unequal multiplicities

There is a high rank r of multiplicity >b=min alpha and a low rank s of multiplicity b in different blocks. Indeed, if some high and low are in one block, a rank in a different block is either high or low and supplies such a pair; if none are in the same block the assertion is immediate. Repeat the block of r. The resulting multiplicity of s remains b. Swap the components of r and s: no occurrence on the minimal alphabet is possible because rank r is deficient. This proves positive-count instability. At i=1 the original multiset admits a pattern occurrence and the swapped one admits none; equal total word counts imply avoidance instability.

### Equal multiplicities, some heterogeneous block

Choose a block with the minimum number h of distinct ranks. Repeat it with i>=2, making precisely its h ranks abundant (>q). Reassign the h abundant multiplicities so that every block retains a rank of exact multiplicity q: if h=1, put the abundance in any heterogeneous block; if h>=2, put h-1 in one block and 1 in another (both have >=h ranks). All exact-q positions of that rank must be used by any occurrence of its block. In particular its first occurrence within the block fixes the block start uniquely. Each block thus has at most one possible start and the complete pattern at most one occurrence. The original multiset has an exact-i word, the new one none.

For i=0,1 take the pair constructed at i=2. Because all ranks in p have the same count q, the first marked moment is symmetric in the multiplicities: for each admissible set of k indices respecting bonds and each choice of m distinct alphabet labels, fill the chosen indices in the unique prescribed order and count all permutations of the residual multiplicities. This sum is invariant under relabeling multiplicity components. Total word count is also symmetric. If N_j counts words of exact count j, then N_1=F-sum_{j>=2}j N_j and N_0=S-F+sum_{j>=2}(j-1)N_j, with F the first moment and S total word count. The original multiset has N_2>0 whereas the permuted one has N_j=0 for j>=2, proving strict differences for both 0 and 1.

## 2. Homogeneous inflation: transform for avoidance

Suppose p=pi_1^q - pi_2^q - ... - pi_m^q, q>=2. In a word w, replace each maximal constant run of rank r of length L by max(L-q+1,0) copies of r; concatenate the outputs in order, obtaining T_q(w). Each retained copy represents one length-q window of the run. The number of p occurrences in w equals the number of classical pi occurrences in T_q(w): selected ranks are distinct, so windows selected from different runs cannot intersect, and their order suffices. For avoidance only, each nonempty output can be collapsed to one letter, and adjacent identical letters after this collapse can be further merged, since a distinct-letter classical pattern uses at most one letter of any run.

Fix a finite alphabet of size n and indeterminates x_r for multiplicities. All power series are formal in total degree. Define short-run and long-run weights

    s_r = x_r + ... + x_r^(q-1),
    l_r = x_r^q/(1-x_r),
    a_r = 1/(1+s_r),
    S = 1/(1-sum_r s_r/(1+s_r)).

Here S enumerates sequences of short runs with adjacent labels distinct, including empty. Indeed, if P_r counts such sequences whose initial label is not r (including empty), then S=P_r+s_r P_r, hence P_r=S a_r, and S=1+sum s_r P_r. Reversal gives the same end restriction.

Between consecutive long runs with labels r,t, the short-run sequence has first label !=r and last !=t; the empty sequence is permitted exactly if r!=t. Its GF is

    T_rt = S a_r a_t - delta_rt a_r.

For r!=t, inclusion-exclusion on first/last gives T_rt=S(a_r+a_t-1)+s_r s_t T_rt; solving gives S a_r a_t. For r=t, the sequence counted is nonempty; including the empty sequence, inclusion-exclusion gives T_rr+1=S-2s_r P_r+s_r+s_r^2 T_rr (the singleton r contributes s_r in the intersection). Solving gives the stated formula.

Group the ordered sequence of long runs into maximal groups of equal label in that sequence (short runs between them are retained as weighted separators). If a group has label r and h>=1 long runs, its long-run and internal-separator weight is l_r^h T_rr^(h-1). The initial and final short sequences contribute S a_r and S a_t respectively; between distinct adjacent groups the separator is S a_r a_t. Thus an entire word with g nonempty groups of labels r_1,...,r_g has GF

    S * product_j W_{r_j},
    W_r = S a_r^2 l_r / (1-l_r T_rr).

The empty group sequence is counted by S as well. The group label sequence is an adjacent-unequal word and avoids pi iff w avoids p. Ordinary words avoiding pi also decompose into adjacent-unequal group label sequences avoiding pi, with geometric run weight y_r/(1-y_r) per group. Equating this run weight with W_r gives

    Y_r = W_r/(1+W_r)
        = S a_r^2 l_r/(1+a_r l_r)
        = S x_r^q (1-x_r)/(1-x_r^q).

Therefore, writing A_pi for the ordinary multivariate classical avoidance series,

    A_p(x_1,...,x_n) = S(x_1,...,x_n) A_pi(Y_1,...,Y_n),            (1)
    S = 1/(1 - sum_r (x_r-x_r^q)/(1-x_r^q)).

This establishes equivalence of avoidance symmetry, not only one implication. S is symmetric, and Y is equivariant under any permutation of variables, so symmetry of A_pi implies symmetry of A_p. Conversely, if A_pi is nonsymmetric on a finite alphabet, choose a permutation giving a nonzero difference and its least nonzero homogeneous part D_d. Since S has constant 1 and Y_r has leading term x_r^q, the substituted difference has first nonzero homogeneous part D_d(x_1^q,...,x_n^q), nonzero because distinct monomials remain distinct. Multiplying by S preserves it. Thus A_p cannot be symmetric. Apply the distinct classical avoidance classification [Agent48](classical-avoidance-classification-agent48.md), with internal-layer count now proved analytically [here](core-avoidance-analytic-agent95.md).

## 3. Homogeneous inflation, binary positive counts

Normalize the order to increasing (reversal handles decreasing). Use three labels, rare A,B with q copies each (A<B), and abundant X with M copies. Compare X smallest to X between A and B. A rare rank is active if its q copies are consecutive, otherwise no q-window of that rank exists. Words with no active rare rank have count 0. For exactly one active rank, the exact-i distribution is the same in both placements: the occurrence count is the number of X windows before or after its unique block, as prescribed by the placement; when the orientation changes, reversal is a bijection preserving the active/inactive status and exchanging before/after. Thus only both-active words contribute a signed difference.

Both rare blocks appear in order AB or BA, with X-gap sizes x_0,x_1,x_2 summing to M. Let f(x)=max(x-q+1,0). For X smallest the counts are

    AB: 1+2 f(x_0)+f(x_1),    BA: 2 f(x_0)+f(x_1).

For X middle they are

    AB: 1+f(x_0)+2 f(x_1)+f(x_2),   BA: f(x_0)+f(x_2).

Fix i>=1 and take M>3(q+i). The middle AB case is impossible (f(x)>=x-q+1). The other cases constrain two gaps whose total is bounded by 2(q+i); the remaining gap is uniquely determined and nonnegative. Let w_0=q and w_j=1 for j>=1, since exactly w_j nonnegative x satisfy f(x)=j. Put

    E(j)=sum_{a+2b=j} w_a w_b.
    E(0)=q^2;
    E(2r+1)=q+r;
    E(2r)=2q+r-1 for r>=1.

Then the extreme exact-i count minus the middle exact-i count is E(i)+E(i-1)-sum_{a+b=i} w_a w_b, equal to

    q(q-1)  for i=1,
    q-1     for i>=2.

These are nonzero. The same calculation only needs M sufficiently large, and the explicit bound above suffices. This proves instability for every positive count in the two-block homogeneous case.

## 4. Homogeneous inflation, at least three ranks

Use the minimal alphabet and name ranks in pattern-position order A,B,C_1,...,C_h, h=m-2>=1 (their numerical order is immaterial since every occurrence uses the full alphabet). Compare A and B in the first two positions of the pattern versus A and B in the first and third positions (swap multiplicity assignments for the second and third ranks). Give A total 2q, B total M, and each other rank q. In both comparisons positive occurrence count forces each C_j to occur as one contiguous q-block, and these anchor blocks are in order. Compress them as distinct tokens. There are at most two active A runs of length>=q, and at least one precedes the first anchor.

Write G(z)=1/(1-z), G_+(z)=z/(1-z), and

    H_0(z)=1+z+...+z^(q-1),  H_j(z)=z^(q+j-1) for j>=1,
    K_i=sum_{a+b=i} H_a H_b,    J_i=sum_{a+2b=i} H_a H_b.

These enumerate gap sizes with specified f value; G_+ requires a positive size. We compare exact-i counts as a GF in the B population z.

### One active A run

Its length L is between q and 2q, and its location must precede C_1. Treat that maximal run as token R. All other A runs are short (<q). The anchor skeleton is R,C_1,...,C_h. The gaps contain only A/B, with pre-R gap forbidden to end A, post-R gap forbidden to start A, and the remaining gaps unrestricted except for short A runs. Let F(a,z;t) enumerate these interval words with only short A runs, weighting each B q-window by t and each A,B letter by a,z. The version forbidden to start A is F/(1+s_A), where s_A=a+...+a^(q-1): removing a possible initial short A-run does not affect the B-window count. The corresponding end version is analogous.

In the adjacent assignment the eligible B windows lie in post-R gap, in the separated assignment they lie after C_1 before the next anchor (or end). The number of occurrences is f(L) times the eligible B-window count. Mark the appropriate gap by t (or t^f(L)), extract exact i, and extract total A population 2q-L across gaps. The two products have respective factors

    F(a,z;t)/(1+s_A) * F(a,z;1)
    F(a,z;1)/(1+s_A) * F(a,z;t),

identical, with all other factors unchanged. Thus the one-active-run contributions cancel for every i>=1.

### Two active A runs

Each has length q and contributes one window; no other A letters remain. Compress them as two identical R tokens. If they are consecutive in the anchor skeleton, their intervening B-gap must have positive size (otherwise they merge). Only skeletons with >=1 R before C_1 can contribute.

Exactly one R before C_1: the other R can lie in any of the h slots after an anchor. The adjacent case has h H_i G^(h+2), because the post-first-R gap is marked. In the separated case, one of these h slots is the designated B interval after C_1; placing R there splits this interval and yields K_i G^(h+1), while the other h-1 slots give (h-1)H_i G^(h+2). The difference is G^(h+1)(H_i G-K_i).

Both R before C_1: the gap x between R tokens is positive, and gap y between second R and C_1 is unrestricted. In the adjacent case total f(x)+2f(y) yields G^(h+1)(J_i-1_{2|i}H_{i/2}), subtracting x=0 when i even. In the separated case both R precede all eligible B windows, hence count twice f of the designated B gap; the weight is 1_{2|i}H_{i/2}G_+G^(h+1). Difference is G^(h+1)(J_i-1_{2|i}H_{i/2}G).

Combining the two-run cases, the signed exact-i count GF is exactly

    D_i(z)=G^(h+1) [ (H_i-1_{2|i}H_{i/2})G - K_i + J_i ].        (2)

For odd i, the bracket has a simple pole at z=1 with positive leading coefficient (H_i(1)=1), so D_i is nonzero. For even i=2r>=2 the bracket is a polynomial; evaluating at 1 gives -r from (H_i-H_r)/(1-z), and J_i(1)-K_i(1)=(2q+r-1)-(2q+2r-1)=-r. Hence its value is -i, nonzero. Thus in either case some B multiplicity M gives different exact-i counts. Indeed the eventual signed difference grows as a positive polynomial of degree h+1 for odd i, and a negative polynomial of degree h for even i. This proves the claimed all-positive-count instability.

## 5. Scope and checks

This proof gives a complete rank-disjoint classification for every fixed i. It includes cases with repeated rank multiplicities and distinguishes avoidance from positive counts. It does NOT claim all mixed patterns with ranks shared across blocks. In particular, unrestricted equal-multiplicity classical positive counts remain a separate unresolved branch.

Independent literal word enumerations [RankDisjoint95.py](../sims/RankDisjoint95.py) checked 108 signed coefficients of (2) (including q=2,3 and 3,4 pattern ranks), six binary large-M differences, and 298 multivariate coefficients of (1). All passed. These computations are corroborative; the proof uses neither enumeration cutoff nor extrapolation. No verified-count increment.
