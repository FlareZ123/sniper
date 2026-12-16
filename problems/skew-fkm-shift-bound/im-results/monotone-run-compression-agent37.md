# Conditioned monotone-run integral compression (Agent 37)

**Author proof, 2026-12-12.** Independent review and external priority assessment pending. This gives a complete unscaled integer theorem for all fences with at most two turns, with all run lengths arbitrary, plus a general run-dependent cap. It also explains why the individually marked real-cone strengthening does not automatically lift to unscaled integral words.

## 1. Conditional run formula

Use the rank compression of [Agent 95](fence-rank-factorization-agent95.md), writing r for the one-based threshold rank among k=r+s-1 prior labels, so r lower/nonrecord insertion slots and s upper/record slots. For a plus run of L>=1 steps, the possible final ranks are r+L+h, 0<=h<=s-1, with final upper slot count s-h. Let E_(r,L,h)(t) be the total compressed rank-path polynomial for that transition. The number h counts the sum of all positive rank jumps beyond the minimal increment at each step. The polynomial depends only on r,L,h, not on s provided h<=s-1.

Write (x)_(rising l)=x(x+1)...(x+l-1), with the empty product one. Then the exact formula is

    E_(r,L,0)(t) = (t+r)_(rising L),

and for h>=1,

    E_(r,L,h)(t)
      = sum_{ell=1}^{min(h,L)} binom(h-1,ell-1) binom(L,ell)
           (t)_(rising ell) (t+r+ell)_(rising (L-ell)).      (1)

Every summand is a monic degree-L shift word with nonnegative integral shifts at most r+L-1 and a nonnegative integer multiplicity. For a minus run exchange r and s. This is a conditioned transition formula: unlike terminal pooling, it remains valid when arbitrary future rank-dependent continuation polynomials follow the run.

### Proof

First sum over the final rank. Conditional on the initial threshold x, the number J of the L new independent labels above x is binomial(L,1-x). In the monotone plus run all labels below x are nonrecords, and the J above x contribute the ordinary running-maximum records. For J independent continuous labels, their insertion ranks are independent uniform on [j] for j=1,...,J, so the record generating function is (t)_(rising J)/J!.

Given the initial order of k prior labels and the initial threshold rank r, x has Beta(r,s) distribution. There are (k+L)!/k! possible sequences of new insertion ranks. Thus summing the weighted sequences gives

    W_(r,s,L)(t)
       = sum_{J=0}^L binom(L,J) (r)_(rising (L-J))
                         (s)_(rising J) (t)_(rising J)/J!.

The beta integral cancels exactly the normalization (k+L)!/k!. Since (s)_(rising J)/J!=binom(s+J-1,J), Vandermonde's identity gives

    binom(s+J-1,J)=sum_ell binom(s-1,ell)binom(J,ell).

Interchange the finite sums, use binom(L,J)binom(J,ell)=binom(L,ell)binom(L-ell,J-ell), and factor (t)_(rising J)=(t)_(rising ell)(t+ell)_(rising (J-ell)). The binomial convolution of rising factorials yields

    W_(r,s,L)(t)
       = sum_{ell=0}^L binom(s-1,ell)binom(L,ell)
                     (t)_(rising ell)(t+r+ell)_(rising (L-ell)). (2)

The binomial convolution is the standard identity sum_j binom(m,j)(x)_(rising j)(y)_(rising (m-j))=(x+y)_(rising m), obtained by multiplying formal binomial series or by polynomial extension of the integer Vandermonde formula.

In the actual rank recurrence a plus step r->r+1 has factor t+r, and each jump r->r+1+h' (h'>0) has factor t. In a monotone run, all extra jumps are nonnegative, so a sequence ending at total h is permitted exactly when h<=s-1, independent of the original s beyond that constraint. Consequently W_(r,s,L)=sum_{h=0}^{s-1} E_(r,L,h). At s=1 equation (2) gives the h=0 formula. Subtract (2) at s=h+1 and s=h, and use Pascal's binomial identity. This proves (1).

## 2. All fences with at most two turns

Let the word have maximal monotone runs with positive lengths ell_1,...,ell_m and alternating signs, N=sum ell_j. By reflection it may start plus. The first run from the singleton threshold has no extra jumps, and all its shifts are at most ell_1. Before the second (minus) run, the current threshold is largest among the old labels, so its upper slot count is 1. By (1) every conditioned second-run polynomial has cap ell_2. At the end of that run the lower slot count has only decreased from ell_1+1. Therefore every conditioned third-run polynomial has cap at most ell_1+ell_3. Summing products of conditioned run polynomials is exactly the original rank recurrence, with no division or scaling.

Hence for every word with at most three runs, F_w(t)=(N+1)! Omega(P_w;t) belongs to the unscaled integer shift monoid at

    A=max(number of plus steps, number of minus steps).

For all skew ribbons in the original width>=height scope this gives cap width-1. The theorem includes arbitrary long vertical columns connecting horizontal arms, not just at most three geometric rows. Pure chains, one-turn hooks and the singleton are included by the empty/short-run conventions.

More generally, put S_j=ell_1+...+ell_j, ell_0=0. At the beginning of run j>=2, the comparison-side slot count is at most S_(j-1)-ell_(j-1)+1: during the preceding opposite run this count cannot increase, and before it there were exactly S_(j-1)-ell_(j-1)+1 labels. Thus (1) gives the universal integer cap

    A_run(w)=max_{1<=j<=m} (S_j-ell_(j-1)).                 (3)

Use the minimum of (3) and its reversed-run counterpart, since reversing the fence traversal and reversing signs preserves the poset. This can be substantially less than N, for example when the final two runs are long. It proves further four-run sectors: for +^a -^b +^c -^d with p=a+c>=q=b+d, cap p holds whenever c>=q, and cap p+1 whenever c>=q-1 or d=1 (use the reverse in the latter case). Reflection/reversal covers the symmetric sectors. Formula (3) alone does not close arbitrary many-turn fences.

## 3. Exact obstruction to multiaffine unscaled lifting

The [all-ribbon real-cone theorem](all-ribbon-real-cone-agent37.md) established individually marked real endpoint positivity at A=max(p,q). Its analogue with *unscaled integral* multiplicities is false. For w=+---, the four all-record rank paths yield (after the obligatory first plus factor) the three minus shift vectors

    (0,3,4), (1,0,4), (1,2,0), (1,2,3).

Suppose the full multiaffine polynomial had a sum of products with every shift in {0,1,2,3}. The coefficient of the product of all record variables is 4, so there are exactly four words. Denote the last three shifts x,y,z in each word. Equality of coefficients not involving the first shift gives

    sum x=3, sum y=7, sum z=11,
    sum xy=4, sum xz=7, sum yz=18.

The z-shifts must be 3,3,3,2. On the unique word with z=2, x=3 sum x-sum xz=2 and y=3 sum y-sum yz=3. But its xy contribution is 6>4, impossible. This is a rigorous obstruction, not reliance on an ILP solver.

It is specifically a multiaffine obstruction at the sharp smaller cap; the equal-variable univariate polynomial satisfies the cap. In fact for w=+ followed by m minuses, the formula is

    F_w(t)/t = ((m+1)t+1)(t+1)_(rising m).

This follows directly from (2) at r=1,s=2,L=m and the initial factor t+1, or by telescoping the possible jump position. Thus an integer proof for arbitrary ribbons must allow interaction between different record positions or exploit the extra width slack. A generic assertion that rational cone membership at A plus arbitrary integral-word membership implies integral membership at A+1 is also false: 2t^2+7t+10=t^2+(t+2)(t+5) has nonnegative A=3 endpoint coordinates (10,1,7)/9, yet cannot be a sum of two degree-two words with shifts <=4. Indeed their four shifts would sum to 7, and direct enumeration of pairs with total sum 7 gives no product-sum 10: pair totals 0,7 give product 12; 1,6 give products 8 or 9; 2,5 give product 4,6,5 or 7; 3,4 give products in {0,2}+{0,3,4}, at most 6. This also rules out a generic slack compression shortcut.

## 4. Reproduction and scope

[Exact Python checker](../sims/run_compression37.py) compares (1) with the independent conditioned rank recurrence E_(r,L,h)=(t+r+L-1+h)E_(r,L-1,h)+t sum_{g<h} E_(r,L-1,g), using integer polynomials. It also compares full vector transfers from grouping maximal runs against literal one-step rank transfer, and checks the multiaffine obstruction moments and the + -^m telescoping formula. Local run python3 run_compression37.py --max 12 --words 10: PASS 1872 conditional run entries, 2046 full word transfers, all obstruction and equal-variable identities through m=20. The proof holds at every run length analytically.

This is a complete new unscaled integer companion theorem for all <=3-run fences and additional four-run sectors; the full arbitrary-ribbon real cone was proved separately, and the unscaled bound for general many-turn ribbons remains open. No new original-problem count.
