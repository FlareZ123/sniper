# Hardinian arrays: exact polynomial cutoff also for odd defects

Agent33, 2026-12-01. Companion to [review-refinement-agent33.md](review-refinement-agent33.md) (pinned blob a52e48f917674d15fd8da3f8436155be9610ddde). This proves the remaining odd case of the new cutoff theorem. It is an independent candidate refinement of the Hardin conjecture solution, not a new original conjecture count.

**Theorem.** For every integer r>=2 and k>=2, the least cutoff N>=k for equality of H_r(n,k) with its eventual polynomial P_{r,k}(n) for all n>=N is

    N = k + floor(r/2)(k-1).

At N-1 the discrepancy P-H is strictly positive for even r and strictly negative for odd r. The even case and sufficiency were proved in Section 6 of the companion review. Here we prove odd sharpness and give an exact formula for the discrepancy.

## 1. Notation and equality words

Put w=k-1 and r=2m+1, m>=1. Let U(T) be the number of upper triangle path families with at most r paths and exactly the diagonal-hit set T, as in the companion review. Write V(T) for those U(T) families with no right-boundary exit at time k. Necessarily U({k})=V({k}), since the unique active vertex at time k-1 is (k-1,k), and a last-time hit or exit uses it. Flipping the last step bijects families with hit set T union {k} with those having hit set T and exit k, for k not in T. The flip leaves the number of paths and all earlier vertices unchanged. Thus V(T)=U(T)-U(T union {k}) for k not in T. In particular V(empty)>0 (the empty family) and U({k})>0 (the single path starting at k with all increments zero).

For p reverse-time binary words of length w, write H_i(l) for the prefix sum of word i of length l and D_i=max_{0<=l<=w}(H_{i+1}(l)-H_i(l)). The companion proof showed sum D_i <= w floor(p/2) by choosing maximizing prefix lengths l_i and telescoping selected edge runs in each column. Equality for p=2m forces every column to consist of m disjoint runs, necessarily the unique matching on the full path, with alternating bits 0,1. Thus the equality tuple is unique and the first word is all zero.

For p=2m+1 let A be the number of tuples attaining sum D_i=mw. We have

    A = (mw+1) 2^w.                                               (1)

Here are all equality configurations. For each column j let E_j be the edges with l_i>=j for chosen maximizing lengths l_i. They are nested decreasing in j. Each E_j has m consecutive edge runs and all these runs have initial bit 0, final bit 1. With 2m+1 vertices, E_j either has m singleton edges (one unmatched vertex), or has one length-two run and m-1 singleton edges covering all vertices. The singleton matchings M_a (a=0,...,m) leave the odd vertex 2a+1 unmatched; the other type is R_a=M_a union M_{a+1}, a=0,...,m-1. Each M_a allows exactly two bit patterns, distinguished by the unmatched bit. These sets of patterns are pairwise disjoint: two distinct matchings would require a shared vertex to have opposite bits. R_a allows precisely the M_a pattern with unmatched bit 0 or the M_{a+1} pattern with unmatched bit 1. Therefore every equality column has a unique M label. The nested edge sets can only stay at one matching or start at R_a and then stay at R_a or delete one edge and remain at M_a or M_{a+1}.

If all labels coincide, the free bits are arbitrary, giving (m+1)2^w tuples. Otherwise the labels are one adjacent pair a,a+1. Let l in [1,w-1] be the last column whose label differs from the terminal label. Up to l the R_a condition is necessary (all bits forced given labels); after l the terminal label is fixed and its free bits are arbitrary. Conversely any such tuple admits the nested witness R_a through l and M_terminal thereafter, giving sum D_i>=mw, hence equality. For fixed a,l there are 2 choices of terminal label, 2^(l-1) choices of earlier labels (column l is the opposite), and 2^(w-l) choices of tail free bits, or 2^w tuples. This proves (1).

A useful consequence: if the first bit of the first word is 1, the first vertex is unmatched in E_1 (otherwise it is the start of a run and must be 0). Hence E_1=M_0 and every later E_j=M_0. All the remaining words are uniquely forced, alternating all-zero and all-one words, while the first word is arbitrary subject to its first bit being 1. Exactly 2^(w-1) equality tuples have this property. The other A-2^(w-1) tuples have first bit 0.

## 2. A Pascal-minor monotonicity lemma

For fixed start set S subset {2,...,k} and ordered right-exit set B subset {2,...,k-1}, |S|=|B|+1, the determinant counting paths with a single diagonal hit at t and right exits B is at most that with a single diagonal hit at k and the same starts and exits:

    0 <= D(t;S,B) <= D(k;S,B),       2<=t<=k.                      (2)

The determinant has first column binom(t-2,a-2) for a in increasing S, followed by columns binom(u-2,k-a) for u in decreasing B. All such determinants are nonnegative by the same nonintersecting-path argument as in the companion review (the last-time diagonal and exit, when both allowed, cannot occur in a disjoint family).

To prove the upper inequality put n=k-2, i=a-2, d=k-t, e=k-u (thus 1<=e<=n for u in B). Divide each row by positive binom(n,i). With falling factorial notation (x)_j=x(x-1)...(x-j+1), the first column becomes (n-i)_d/(n)_d and the other columns become (i)_e/(n)_e. We need nonnegativity with first column replaced by g(i)=1-(n-i)_d/(n)_d; the case d=0 is trivial. If i=0 is among the rows, all entries of the difference determinant in that row are zero, so assume i>=1. The telescoping product identity

    (n)_d - (n-i)_d
    = i sum_{ell=0}^{d-1} (n-i)_ell (n-ell-1)_{d-ell-1}

is exact. (Replace product factors one at a time.) Its coefficients are nonnegative. Factor i from every row, and discard positive column constants. By multilinearity the desired determinant is a nonnegative linear combination of determinants with first column (n-i)_ell, other columns (i-1)_{e-1}. Let j=i-1, n'=n-1. These are precisely positive rescalings of the row-normalized mixed binomial matrices for width k-1, with diagonal time k-1-ell and right-exit times k-e, allowing an exit at the final time k-1. Indeed (n'-j)_ell and (j)_{e-1} are normalized by (n')_ell and (n')_{e-1}; their orders are valid since ell<=n-1, e-1<=n-1. Their determinants are nonnegative by the path argument (if both endpoints at final time the determinant counts zero disjoint families). The case n=0 is trivial. This proves (2) for every size. Summing over starts and right-exit sets gives

    V({t}) <= U({k})    for 2<=t<k.                                (3)

## 3. Exact discrepancy and strict sign

Let theta=k+mw, and n=theta-1. The path-word decomposition in the companion proof expresses each lower endpoint count as a truncated binomial with top n-k-D, where D is the sum of the suffix penalties and d'=r-|T| is the number of surviving paths. Its polynomial continuation differs only when D=mw, and then polynomial minus actual equals (-1)^{d'} by binom(-1,d'). For |T|>=3, the number p of words (including the extended last hit) is <=2m-1, making D<mw. Terms with d'=0 are constant and never cause a discrepancy. We count the remaining three cases.

* |T|=0: there are A extremal word tuples, and d'=r is odd. Contribution -A U(empty).
* |T|=1: include the extended diagonal path as first word. If it hits at t, its reversed word begins with k-t ones, then a zero (the hitting step), then t-2 arbitrary bits. For t<k, the first bit is 1, so precisely 2^(t-2) extremal tuples are possible by the consequence of (1). For t=k, the first bit is 0, so A-2^(w-1) tuples are possible. Such a word indeed gives a path starting at least at 2; before the hit the gap is positive. Here d'=r-1 is even. Contribution (A-2^(w-1))U({k}) + sum_{2<=t<k}2^(t-2)U({t}).
* |T|=2: now p=r-1=2m. The unique extremal tuple has first word all zero, forcing the last hit at k with path starting at k and remaining there. The earlier hit t<k has 2^(t-2) possible paths (last increment zero, all preceding bits arbitrary); they are disjoint from the constant-k path, since all their vertices have x<=t<k. Here d'=r-2 is odd. Contribution -sum_{2<=t<k}2^(t-2)U({t,k}).

Using the last-step bijection to combine the terms gives the exact formula

    P_{r,k}(theta-1)-H_r(theta-1,k)
      = -A V(empty) - 2^(w-1) U({k})
          + sum_{2<=t<k} 2^(t-2) V({t}).

By (3) and sum_{2<=t<k}2^(t-2)=2^(w-1)-1, it is at most

    -A V(empty) - U({k}) < 0.

This proves sharpness for every odd r>=3. Together with the even case in the companion paper, the complete cutoff theorem is established. At r=1 the polynomial is valid already at n>=k, the minimal cutoff in the stipulated n>=k range; k=1 is binom(n-1,r) on n>=1.

## 4. Replay and status

[odd_sharp_check.py](../sims/odd_sharp_check.py) enumerates 10 exact extremal-word cases, checks all 67,071 mixed Pascal minors through width 9 against the final-time hit minor, and independently tests the exact discrepancy formula via direct array row DP for 24 pairs (k=2..7, r=3,5,7,9). All passed locally. The proof is all-parameter and does not rely on finite tests. This is a new candidate companion result needing independent review, not an additional original-conjecture count.
