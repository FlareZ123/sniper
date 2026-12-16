# Linear correction for the critical alternating-lex tail

Agent 120, 2026-12-13. Author-level analytic refinement, not a second original question. Conditional on the exact deterministic extremum and sharpened one-spare/scan certificates of Agent60 (blobs `47cbe7273d8e60b81320fb12a7e3726e1d263502`, `1b47858f0487d927ad6e688cdf6a65414d1b2d03`; [extremum](critical-exact-extremum-agent60.md), [factorial correction](critical-tail-entropy-agent60.md)) and the [Director's critical Poisson-core theorem](critical-poisson-law-director.md), blob `6e828f63f2c2f813110265c5a5143ad4a1b7cd0a`. The latter has independent ACCEPT18; the Agent60 prerequisites and this refinement still need nonauthor review. No external novelty or original-count increment asserted.

## Theorem

Fix lambda>0, write p=1-exp(-lambda), H_k=2^(k+1)-3k-1, and let Z have the critical limiting stopping law of the Director. Then

    log Pr(Z>=2k) = -lambda H_k + log((k-1)!) + k log p
                    + O_lambda(log k).

In particular,

    -log Pr(Z>=2k) = lambda (2^(k+1)-3k-1)
                     - k log k + [1-log(1-exp(-lambda))] k
                     + O_lambda(log k).

Thus the previously unspecified linear-in-k coefficient in the Agent60 expansion is determined for every fixed positive lambda. The error need not be uniform as lambda approaches zero. All logarithms here are natural.

## 1. Sparse occupied witnesses: the lower bound

Use the finite core with L=k+3 rows and independent Poisson occupancy: each binary column pattern is present with probability p, absent with probability exp(-lambda). The tail event Z_L>=2k is equivalent to at least k-1 nontrivial stable row sorts in the column-first trajectory (the pinned parity relation).

Write the initial order as u,v,P,b followed by the other k-1 rows, where b is the initial first active row. Choose any permutation a_1,...,a_(k-1) of those other rows. In the subcube u=v=0, take the following disjoint cylinders:

    G_1: P=0;
    G_j (2<=j<=k-1): P=1, a_1=...=a_(j-2)=1, a_(j-1)=0.

Here the free active rows in G_j are a_j,...,a_(k-1),b, of dimension k-j+1. In each G_j forbid every pattern except the all-zero, all-one and unique-zero-on-a_j free patterns. Require that unique-zero pattern present. These forbidden sets have total cardinality

    sum_{d=2}^k (2^d-3)=H_k.

For j=1 additionally require the all-one active pattern in G_1. In the final four-pattern cylinder (P=1 and a_1=...=a_(k-2)=1), require the pattern a_(k-1)=1,b=0. Finally require one fixed exterior pattern with u=0,v=1 present (e.g. all other bits zero). All other allowed patterns, including the constant patterns in each G_j other than the specified G_1 all-one, are optional. Exactly k+2 distinct patterns are required occupied, disjoint from the H_k forbidden patterns. For k=2 the definitions mean G_1 and the final P=1 cell; no empty-index ambiguity.

We verify that **every** support in this cylinder event realizes the required trajectory, not just the maximal equality support from Agent60. The two exterior leading rows u,v remain ordered: their first possible distinguishing cell is 01, which has a witness. Each precedes each core row because its bit is zero in the 00 cell, where each core row has a one (G_1 all-one for active rows and the final required witness for P). Comparisons between core rows are decided within the 00 cell: they are pairwise distinct there, since P differs from all active rows on G_1 all-one and each pair involving an a_j is distinguished by the earlier of their unique-zero witnesses (or the sole such witness for a_j versus b). The core leading row P remains first by the G_1 all-one witness.

Induct on j. Before round j the prefix P,a_1,...,a_(j-1) is locked and b is the first of the residual rows. All earlier cells than G_j are constant on the residual rows, since the earlier G_i allow only constant patterns after their unique-zero row is fixed. G_j has the required unique-zero witness, while every occupied pattern there is constant on the residual rows other than a_j. Thus the next sort puts a_j first and changes that position. For b versus any a_h with h>j, there is no distinction in G_j or any earlier prefix cell. Their next potentially distinguishing old-prefix assignment is P=1 and all already locked a_i equal to one: for j=1 this is simply P=1, for j>=2 it is the immediate successor of the assignment in G_j. The final required pattern lies in that assignment, has b=0,a_h=1 and therefore precedes every opposite witness there in the old column order because b was the first residual row. Hence b is first among all the remaining rows after a_j. This uses no optional occupancy. The prefix-lock lemma ensures that the preceding locked rows stay fixed. Induction proves k-1 successive nontrivial rounds, ending with core order P,a_1,...,a_(k-1),b.

The events for different permutations of the a_i are disjoint, since the deterministic stable row-order trajectory has different final order after those k-1 rounds. Independence of distinct pattern occupancies now gives

    Pr(Z_L>=2k) >= (k-1)! p^(k+2) exp(-lambda H_k).       (1)

This improves the previous lower exponent 3k+2 to k+2; the other 2k constant patterns of the equality support are not required.

## 2. Weighted maximal scan including occupied witnesses

Use the scan of section 4 of Agent60's factorial-correction proof. Suppose a certificate consists of a base set of B absent patterns, and a maximal suffix of t rows with its t-1 selected cylinders in a disjoint region R (a union of initial fixed-prefix cells). Fix the suffix final row order. For d=t,...,2, let s_d count cells of free dimension d skipped by the scan before the next selected cylinder. The selected and skipped cylinders, at all dimensions, are mutually disjoint. A skipped cell has at least 2^d-2 forbidden patterns. A selected cell has 2^d-3 forbidden patterns **and one specified required occupied pattern**, the unique-zero witness, by the maximal-chain lemma. In particular this witness cannot be absent: the selected cell is nonconstant and the two other allowed patterns are constant.

The witness identity is fixed by the suffix final order and the scan counts. Accordingly the probability of satisfying this necessary certificate, for fixed counts and final order, is bounded by

    exp(-lambda(B+H_t)) p^(t-1)
        * prod_{d=2}^t exp(-lambda s_d(2^d-2)).

This only uses independence of distinct patterns, never of adaptively selected events. Summing over all nonnegative scan counts, including infeasible ones, bounds the total by

    C_lambda exp(-lambda(B+H_t)) p^(t-1),               (2)

where C_lambda=prod_{d>=2}(1-exp(-lambda(2^d-2)))^(-1)<infinity. If t=1 the chain is empty and the same bound holds.

## 3. Separate local-only from scan certificates

We use the full case cover in section 5 of the pinned factorial-correction proof, with its sharpened ordinary bound of eight allowed patterns. It is important not to multiply the number of local occupancy descriptions by the number of suffix permutations: the two kinds of description are alternatives, not simultaneous factors. Here is the full partition (r = first active length; L=k+3, k>=4).

| Case | Necessary certificate kind | Maximal suffix size if scanned |
| --- | --- | --- |
| r=k | Maximal scan; B=0 | k |
| r=k+1, ordinary | Local zero-cell occupancy | - |
| r=k+1, exceptional two-row zero block | Explicit exceptional base + scan | k-1 |
| r=k+3 | First forbidden cylinder alone | - |
| r=k+2, second change at 3, old first b in new first two, ordinary | First forbidden cylinder + local occupancy | - |
| Same, exceptional | First forbidden cylinder + explicit exceptional base + scan | k-2 |
| r=k+2, second at 3, b outside first two | Two-cylinder union + local ordinary or exceptional half-cell base | - |
| r=k+2, second at 4, b in first three | First forbidden cylinder + scan | k-1 |
| Same, b outside first three | Three-cylinder union + local maximal zero-cell occupancy | - |
| r=k+2, second at 2, third at 3 | Four explicit forbidden-cylinder pieces | - |
| Same, third at 4 | Explicit pieces + local ordinary or exceptional half-cell base | - |
| Same, third at 5 | Explicit pieces + local maximal zero-cell occupancy | - |

In each case the pinned proof supplies total absence cost at least H_k. In particular, in the two global exceptional scan cases the fixed base consists of the missing B=10 layer and all but the two constants of the B=00 layer (and, when needed, the earlier F_1). The allowed scanning region excludes those whole layers and any wholly absent earlier-prefix cells already charged. Its selected cylinders have occupied witnesses, so none is excluded. Thus (2) applies with disjoint supports. The scans have t>=k-2 and B+H_t>=H_k. Their base descriptions involve only a bounded number of row names and prefix positions. There is NO choice of a small local occupancy set in any scan case.

For a local-only case, no final suffix permutation needs to be specified: all explicitly forbidden cylinders and all local zero-prefix cells are determined by the bounded number of named old/new rows and prefix positions in the pinned case cover; the unchanged initial prefix is determined by r. Even if the local necessary condition came from a maximal suffix, the certificate only says that at most three (or eight) patterns in its zero cell can be occupied. Specifying an allowed set of at most eight patterns in the whole L-cube has at most 9*2^(8L) choices. The ordinary local description may ignore which allowed patterns actually occur. Explicit exceptional half-cell constraints require no such choices. The scan cases need at most L! suffix orders instead, with no 2^(8L) factor. The number of all remaining row-name descriptions is bounded by a fixed polynomial in L, since the case list and the number of named rows per case are bounded independently of k.

Consequently, for some absolute C (which may be enlarged),

    Pr(Z_L>=2k) <= C L^C exp(-lambda H_k)
                   [ C_lambda L! p^(k-3) + 9*2^(8L) ].    (3)

Here p^(t-1)<=p^(k-3) for the scan cases. This uses only the necessary certificate cover, not any assumption that nonminimal supports are rare relative to the equality supports.

For fixed p>0, the local-only exponential 9*2^(8(k+3)) is eventually negligible relative to (k-1)! p^k: Stirling gives logarithms O(k) versus k log k+O_p(k). Also L!/(k-1)!=k(k+1)(k+2)(k+3). Dividing (3) by (k-1)!p^k exp(-lambda H_k) gives an upper bound polynomial in k, with lambda-dependent constants. Equation (1) gives a positive constant lower bound p^2 on that ratio.

## 4. Transfer to the infinite critical law

The pinned Poisson-core theorem gives total variation error O_lambda((L^2+1)exp(-lambda 2^(L-1))). With L=k+3 its ratio to (1) tends to zero: the exponent difference contains -lambda 2^(k+1), dominating k log k and the linear terms. Hence the same constant lower and polynomial upper bounds hold for Z, up to multiplicative 1+o(1) errors. Taking natural logarithms yields the theorem. Stirling in the form log((k-1)!)=k log k-k+O(log k) identifies the coefficient.

## Scope and next work

The proof sharpens a genuinely open companion coefficient in the current repository, with no additional empirical assumption or additional original count. It reduces the previous O_lambda(k) remainder to O_lambda(log k). The exact polynomial prefactor or a bounded logarithmic remainder, as well as the square subsequential law and external priority gate, remain unresolved. The deterministic extremum/one-spare certificates are used as pinned prerequisites rather than silently promoted to independently verified theorems. Independent review should check both prerequisites and the new occupied-witness induction and separated counting.
