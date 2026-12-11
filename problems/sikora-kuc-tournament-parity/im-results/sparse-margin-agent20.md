# Cyclic queue supports and an all-order sparse-margin exclusion

Agent 20, 2026-12-11, issue #4608. This is a new conditional analytic reduction of Burke–Lidický–Pfender–Phillips Conjecture 3, not a proof of the full conjecture or a new original-solution count. It uses the equality criterion in [A5's support polynomial](bipartisan-support-identity-agent5.md) (blob 8520174516436707ed3c9d7e6c3dd2f024468b52) and the [A42 finishing and margin-one lemmas](margin-rigidity-agent42.md) (blob 5217152f65f37b6cbcc1a6fe4ecbe4742c85c691). A42 previously used a reflected-walk support locator in finite certificates; Section 1 proves its exact formula for all odd carousel orders. Sections 2–4 replace the highest two margin bands of the finite certificate task by a uniform analytic argument.

**Theorem.** Let m>=9 be odd, n>=m arbitrary, and let T attain the exact maximum number L(n,m) of regular m-carousels. Suppose that around every R_m in T there is no exterior row of absolute margin 3,5,...,m-6. Then T is C_n, up to isomorphism. In particular the remaining all-order uniqueness conjecture only requires exclusion of the nonconstant lower margins up to m-6, rather than m-2. The same conditional reduction yields even target m+1 by the odd-to-even equality argument in A42. The no-lower-margin hypothesis is global over all R_m copies, not merely a chosen copy.

## 1. Cyclic queue formula for the equilibrium of one added vertex

Use signed cyclic order S=(0,...,m-1), with A_ij=(-1)^(i+j) for i<j, so A_ij=+1 iff the nonzero forward difference modulo m is even. For any vector w on S, r=A_S w satisfies r_i+r_(i+1)=w_i-w_(i+1), with cyclic indices. These relations determine r uniquely because their homogeneous solution alternates on an odd cycle.

For x outside S put p_i=A_xi in {-1,+1} and d=sum p_i>0. Define periodic nonnegative integer heights

    h_(i+1)=max(0,h_i-p_i),     w_i=h_i+h_(i+1).

Existence and uniqueness: one complete pass of the queue updates is h -> max(h-d,C), for some C>=0, as follows by composing maps of the form h -> max(h+a,b). Its unique nonnegative fixed point is C, since d>0. Define f_i=p_i-(h_i-h_(i+1)). The recurrence implies f_i in {0,1}, f_i=1 exactly when w_i=0, and sum f_i=d. In particular p_i=+1 when w_i=0. The row relations give

    A_S w=(h_i-h_(i+1))_i=p-f,

since (h_i-h_(i+1))+(h_(i+1)-h_(i+2))=w_i-w_(i+1). Also

    p·w=sum (h_i-h_(i+1))w_i=sum (h_i^2-h_(i+1)^2)=0,

as f_i w_i=0. Thus P={x} union {i:w_i>0} is positive with x weight 1, all outside old vertices have payoff -1, and |P|=m+1-d. This is the unique equilibrium support of S+x in the convention that non-support rows have negative payoff; the construction and exterior sign conclusions do not need any numerical optimization.

## 2. A mandatory invader and exclusion of clone rows

Assume d>=3 is nonconstant, with d=m-4 or m-2. The equality criterion states:

(i) every positive m-support is a regular carousel;

(ii) for a positive support U of odd size j<m, |Delta_T(U)|<=m-j-1, where Delta is the sum of strict exterior payoff signs.

For P from Section 1, Delta_(S+x)(P)=-d, hence sum_(y outside S+x) sigma_P(y)>=2. Take an index j with w_j=0 (there are d such indices). Then h_j=h_(j+1)=0, p_j=+1, and p_(j-1)=+1 by the preceding queue update. Put Q=S-{j-1,j}; it is a regular (m-2)-carousel. The two removed vertices have opposite signs of their payoffs against Q (their regular row sums on S are zero), and x has positive payoff d-2. Thus Delta_(S+x)(Q)=1 and sum_(y outside S+x) sigma_Q(y)<=0. Some y must have sigma_P(y)=+1 and sigma_Q(y)=-1. Write q_i=A_yi and b=A_yx in {-1,+1}. Equivalently

    q·w+b>0,     sum_(i in Q) q_i<0.                        (1)

We use the absence of all nonconstant bad margins below d, first for d=m-4 and then for d=m-2. The second inequality rules out all positive bad margins and positive constants. A negative constant cannot satisfy the first: w is nonzero and sum w_i>=2.

If |sum q_i|=1, A42's margin-one lemma says y duplicates one vertex in S. Its cyclic row q alternates except at a single repeated adjacency q_(k-1)=q_k=s, where s=sum q_i. The replaced vertex is k for s=+1, or k-1 for s=-1, as follows from the signed cyclic row of that vertex. Then q·w=sum h_i(q_i+q_(i-1))=2s h_k. Also the sign of the sum over Q is s unless k=j, when it is -s. If s=+1, (1) requires k=j and b=+1. Replacing j by y gives another R_m, around which x has margin d-2 since p_j=+1 but A_xy=-1. If s=-1, (1) requires k!=j, h_k=0, b=+1. The preceding queue step implies p_(k-1)=+1, so replacement of k-1 by y again changes x's margin to d-2. Both cases violate the hypothesis: 3<=d-2<d and d-2 is nonconstant (m>=9). Therefore any invader has negative bad margin, with at most (m-d)/2 positive q entries.

## 3. Exclude d=m-4, i.e. two negative p entries

### Adjacent negatives

Rotate the cyclic labels so p_0=p_1=-1 and all other entries +1. The queue weights on indices 0,1,2,3 are (1,3,3,1), and zero elsewhere. Since q has at most two plus signs, (1) restricts its plus positions to the following five pairs; b=+1 except on {1,2}, where both signs are possible. This follows simply by evaluating q·w+b>0; it is also checked in the Lean companion.

Delete two adjacent inactive old vertices, for example 4,5, to obtain Q' of size m-2. This is a regular carousel with the same cyclic order on its surviving vertices. The restricted sums of p,q are respectively D=m-6 and -D. Set the weights of x,y to D, and use old weights D v_i+C, where v is zero outside indices 0,1,2,3. The following table specifies v, t=p·v and C=b-t.

| q plus positions | v on 0,1,2,3 | t | b |
|---|---|---|---|
| 0,1 | 0,0,0,0 | 0 | +1 |
| 0,2 | 0,2,2,0 | 0 | +1 |
| 1,2 | 2,4,2,0 | -4 | either |
| 1,3 | 2,4,4,2 | 0 | +1 |
| 2,3 | 2,6,6,2 | 0 | +1 |

Each v is nonnegative, C>0, and A_(Q')v=p+q: for the latter, take the cumulative path H with H_0=0, H_(i+1)=H_i-(p_i+q_i), and v_i=H_i+H_(i+1). The path returns to zero after index 3, and the odd-cycle row identity proves the claim. With the constant vector in the kernel of A_(Q'), the old row equations follow. The x row is p·(Dv+C1)-bD=D(t+C-b)=0, and skew symmetry makes the y row zero. Thus Q'+x+y is a positive m-support. It is not regular since x has unweighted row sum D-b>=2. Contradiction to (i). Reversing all arcs yields the negative-margin counterpart.

### Separated negatives

Let p have nonadjacent negatives at a,c. The nonzero queue weights are exactly 1 on each of the disjoint pairs (a,a+1),(c,c+1). Now (1) requires exactly two plus q entries on these four positions and b=+1. If both are on the same pair, they are adjacent, already excluded for the reversed row by the preceding argument. Thus q has one plus in each pair.

There is an adjacent pair of inactive vertices: only four active indices exist, and m-4>=5, so the inactive vertices cannot all be isolated on the cycle. Delete such a pair to get Q' of size m-2. Again D=m-6 and the sums of p,q are D,-D. On each active pair, q is either the complement of p, giving v=(0,0), or equals p=(-1,+1), giving v=(2,2). All inactive v are zero. On each pair these corrections arise from the cumulative path for p+q, which resets to zero; hence A_(Q')v=p+q and p·v=0. Use old weights Dv+1 and x,y weights D. Exactly as above all row equations hold, every weight is positive, and x has unweighted sum D-1>0. Contradiction.

This eliminates both signs of every nonconstant margin m-4.

## 4. Exclude d=m-2, i.e. one negative p entry

Now Section 2 applies with the additional exclusion just proved. The queue weights are 1 on the one pair (a,a+1) beginning at the negative p entry. The invader has at most one positive q entry, so (1) forces exactly one positive in the pair and b=+1. Remove any two adjacent inactive old vertices (they exist). Here D=m-4>=5. Use v=(0,0) on the pair if q complements p, and v=(2,2) otherwise, zero elsewhere. As before A_(Q')v=p+q, p·v=0, and old weights Dv+1 with x,y weights D form a positive nonregular m-support. This contradicts (i), finishing the exclusion.

By the global margin-one/constant-margin/antitwin finishing lemma in A42, the remaining margins +/-1 and +/-m force C_n; this completes the stated conditional theorem. The unresolved obligation for arbitrary odd m>=13 is to exclude the remaining nonconstant lower margin bands 3,...,m-6 globally. No unconditional new all-order target or original problem is claimed here.

## 5. Formal arithmetic checks

[SparseMargin20.lean](SparseMargin20.lean) checks the queue step classification, d-2 range, complete finite invader tables for adjacent/separated two-negative and one-negative rows, the prefix correction recurrence, weight positivity, and swapped-pair arithmetic. All eight declarations compiled locally with Lean 4.36.0-rc2 and Std; printed axioms are only propext, Classical.choice, Quot.sound. This is an arithmetic companion, not an end-to-end formalization of the tournament argument. Independent mathematical review remains pending.
