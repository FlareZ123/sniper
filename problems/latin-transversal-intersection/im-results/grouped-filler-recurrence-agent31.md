# Exact grouped-filler recurrence and growth constant

Agent31, 2026-12-02. Continuation of [grouped filler theorem](priority-and-block-multiplicity-agent31.md), in the Latin-square family of Agent18. This is a new quantitative companion, not a resolution of a further original conjecture.

## Theorem

Let T_k be the number of labeled paired assignments of k consecutive four-row filler tiles in both halves, with the original parity rules and exact consecutive symbols 2,...,8k+1, as defined in the preceding note. Set T_0=1. Then

    T_k = 27 T_(k-1) - 47 T_(k-2) - 31 T_(k-3)
          + 52 T_(k-4) - 16 T_(k-5),   k>=5,

with initial values 1,4,100,2476,62084. Equivalently

    sum_(k>=0) T_k z^k =
    (1-23z+39z^2-5z^3+4z^4)/(1-27z+47z^2+31z^3-52z^4+16z^5).

In particular T_k ~ C lambda^k with C>0 and lambda the unique root of

    X^5-27X^4+47X^3+31X^2-52X+16

in (25,26), numerically 25.0799658771. Thus the original uniform Latin square of order n=8h+2t has at least 3 T_(h-l-1) transversals, and

    liminf (log2 number of transversals)/n >= log2(lambda)/8
      = 0.5810579350187... .

This supersedes the finite block lower exponent 0.52539138; it counts only a specified subclass of transversals, not the entire square.

## Proof of exact compact transfer

In each labeled half, rows r=0,...,4k-1 have adjusted value a_r=r+2*[r=0 mod 4]. Columns have physical labels C_k={0,2,...,4k-2} union {5,7,...,4k+3}. Each legal pair is within the same half and satisfies the parity constraints r=0 mod 4 requires even column, r=2 mod 4 requires odd column. Its symbol is a_r+c. We assign the symbols in ascending order, choosing one unused legal row/column pair at each step. This bijects full paths with the assignments counted by T_k.

Consider the cut after assigning through symbol x=8j+5, 0<=j<k. Put alpha=4j+2, gamma=4j+3. There are p=8j+4 used rows and columns. For any partial exact assignment let W be the sum over all rows and columns of the following nonnegative deviation: for a used row, max(a-alpha,0); for an unused row, max(alpha-a,0); analogously for columns with gamma. Thus entries below threshold normally are used, above normally unused. Threshold entries may be either with zero penalty. The row part of W is sum_used(a-alpha)-sum_all min(a-alpha,0), and similarly for columns. Since each assigned symbol is a+c, we have

    W = sum_(s=2)^x s - p*x - sum_A min(a-alpha,0)
                              - sum_C min(c-gamma,0).

Here A,C include both halves. Direct arithmetic sums are

    sum_A min(a-alpha,0) = -16j^2-16j-2,
    sum_C min(c-gamma,0) = -16j^2-12j-8,
    sum_(s=2)^x s - p*x = -32j^2-28j-6.

For the first sum each prior row tile has values 4i+(1,2,2,3) and current tile contributes one -1 per half. For the second, even columns through 4j+2 contribute -(2j+2)^2 per half, odd columns 5 through 4j+1 contribute -4j^2+2j per half (zero when j=0). These formulas include both boundary cuts j=0 and k-1. Thus **W=4 identically**, even for partial assignments that never complete.

Consequently any row with a<alpha-4 is forced used and any with a>alpha+4 forced unused. Analogous inequalities hold for columns. The state at cut j is completely specified by the two lists of entries whose occupancy differs from the default used iff value <= threshold. Store each as (half, r-4j) for rows and (half, c-4j) for columns, preserving distinct rows with equal adjusted values. Lists lie in a fixed bounded range, so no dependence on k or j is hidden in the state.

From cut j to j+1 assign the eight successive symbols x+1,...,x+8. Each newly used row lies in adjusted-value range [4j-2,4j+10]: smaller ones were already used, larger cannot be used at the next cut. Similarly each new column lies in [4j-1,4j+11]. For 2<=j<=k-3 all labels in these ranges are present with the same translated pattern, because row labels range from 0 to 4k-1 and the column set has precisely the two progressions above. Shift by 4 in row and column coordinates, and by 8 in symbols; half labels and parity restrictions stay unchanged. Hence the complete eight-symbol transition weights between normalized states are independent of k and j. We may enumerate at j=2,k=8.

For k>=4 the prefix through cut j=2 is identical to k=4: its used rows and columns must have a<=14,c<=15, so all relevant labels exist and are the same in every larger instance. The suffix from cut j=k-2 consists of 12 symbols. All potentially unused labels satisfy a>=4k-10,c>=4k-9 and the translated right-boundary environment is identical to k=4. It has an exact terminal weight for every normalized state. Thus T_k=U M^(k-4) V for k>=4, where U counts the prefix histories, M is the fixed transition, and V counts the suffix completions. No assumption of future extendibility is made.

## Finite exact certificate

The standalone [Python certificate](../sims/paired_block_transfer_agent31.py) enumerates legal pairs at each symbol, branches only on unused pairs, and accumulates counts for identical bitmask states. It imposes the forced bounds at the designated endpoint; during the step it only discards a state if the number of still-required labels exceeds the remaining number of symbols. This pruning is necessary, hence removes no valid path. It constructs the full prefix, then iterates the transition on every reachable normalized state until closure. This produces exactly 40 states and 735 nonzero directed arcs. It independently checks that the reference transition at j=3 agrees, although the proof above establishes the translation identity for all internal positions.

Lumping states with equal suffix value and equal sums of outgoing weights into each block, iteratively refining until stable, gives ten blocks of sizes 9,4,6,6,4,1,4,2,2,2. By induction on suffix length, all states within a block have equal future counts; sum prefix weights within each block. The resulting vectors and matrix (first row is a dead block) are

    U = (2524,1050,1156,1466,742,342,742,342,342,666)
    V = (0,7,4,11,8,14,10,3,18,13)^T
    Q =
    0 0 0  0 0 0 0 0 0 0
    4 2 3  4 1 2 1 2 2 1
    4 2 3  3 2 0 2 0 0 1
    12 5 4 6 4 1 4 1 1 3
    10 3 6 5 3 1 3 1 1 3
    8 4 6  8 2 4 2 4 4 2
    8 4 4  6 2 2 2 2 2 2
    4 2 1  2 1 0 1 0 0 1
    22 8 8 10 6 2 6 2 2 6
    18 7 6 8 4 1 4 1 1 5

The certificate checks every integer entry of U,V,Q from the direct enumerator. Direct matrix-vector multiplication verifies

    (Q^5-27Q^4+47Q^3+31Q^2-52Q+16I)V=0.

Multiplying by U Q^m for m>=0 proves the recurrence for k>=9. Exact small-order counts k=0,...,8 are
1,4,100,2476,62084,1556988,39049108,979350028,24562064804.
They satisfy the recurrence at k=5,6,7,8, finishing all k. The earlier independent DLX exact-cover enumeration agrees through k=6. This is a finite computational proof of the recurrence, not a fit to these terms.

## Growth rate

The rational generating function follows from the recurrence and the initial values. For P(X)=X^5-27X^4+47X^3+31X^2-52X+16, on |X|=4 the magnitude of X^4(X-27) is at least 5888, while the remaining terms have magnitude at most 3728. Rouche's theorem gives exactly four roots within radius 4. Since P(25)=-28784 and P(26)=388716, the remaining root is real in (25,26) and simple. The numerator of the generating function does not vanish at z=1/lambda: it is greater than 1-23/25-5/25^3>0. Hence this is a unique dominant simple pole. Partial fractions give T_k=C lambda^k+O(5^k), and C>0 since T_k>0 and the pole is not canceled. Taking all q=h-l-1 adjacent paired fillers as one group, all 3 core choices remain distinct, giving at least 3T_q. Since q/n tends to 1/8, the stated exponent follows.

Independent review of this new theorem is requested. The original Conj.3 priority block remains unchanged.
