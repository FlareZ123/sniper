# Strict 1/18 clique bound when the least odd prime is at least 23

Agent 9, 2026-12-11, issue #4282. New author-level companion; independent review and external priority not established. This is the self-inclusive clique branch only.

**Theorem.** Let G be finite abelian of order q with 4 not dividing q and gcd(q,4849845)=1. For disjoint nonempty B,C with (C+C) disjoint from S=(B union C)+B, put b=|B|, c=|C|, s=|S|. Then

    18bc < qs.

This improves the previous 12/209 coefficient (and the no-19 gap bound) on this narrower class. It does not assert the inequality for noncliques.

## 1. Reduction and new overlap inequality

Induct on q. As in the [index-19 clique proof](residual-clique-nineteen-agent9.md), the presence of a nontrivial stabilizer of any of S, C+C or C-B gives a projected clique in a smaller group. The layer-cake summation over B-fiber sizes, together with c at most the fiber size times the projected C size, transfers the strict leading inequality: at least one layer has nonempty B, so the sum of inequalities is strict. If A=B union C is contained in a coset of a proper subgroup, translate and restrict to that subgroup; the smaller-order bound is stronger. Thus assume S, C+C and C-B are aperiodic and A spans G after translation.

Orders 1 and 2 have no clique of this type. All other admissible orders are at least 23. By Kneser and the difference-packing lemma in the index-19 proof, s>=2b+c-1, |C-C|>=2c-1, |C-B|>=b+c-1 and

    2b+4c-3<=q,     s+2c-1<=q.

If c=1, b/s<=1/2<q/18. Hence c>=2, and a=b+c<=q/2. Write mu for the largest proper subgroup order other than q/2 (mu<=q/23).

Put X=B+B and Y=B+C. If X and Y are disjoint, then X cannot have an index-two stabilizer: the entire even coset would be X, B would lie in one parity, C in the other, and C+C in X. Kneser gives |X|>=2b-mu. Similarly |Y|>=b+c-mu, even when its stabilizer has index two, since then |Y|>=q/2>=a. Therefore

    s >= 3b+c-2mu.                                            (D)

Suppose instead X and Y meet. Choose d in (B-B) intersect (C-B). Define P={p in B:p+d in C}, L={l in B:l-d in B}, W={w in B:w+d not in A}; P,L are nonempty and p+l+w=b, using p,l,w for their sizes. Because C+C misses S, C+d misses A: for any p in P and y in C with y+d in A, (p+d)+y=p+(y+d) would be in S. Hence {x in A:x+d not in A}=C union W. For l in L, both A+l and A+l-d are contained in S. Their union has size a+c+w, so w<=s-b-2c (in particular s>=b+2c).

Let Z={z in S:z+d not in S}. Then C+P is contained in Z, while A+(L-d) is contained in S minus Z. The former sumset has size at least c+p-mu by Kneser: if its stabilizer has index two, its size is at least q/2>=c+p. The latter sumset has size at least a+l-mu: a stabilizer of index two would force A+(L-d) to meet both cosets by spanning A and thus fill G, contrary to S proper. Neither sumset can have the entire group as its period. Adding the two estimates,

    s >= 2b+2c-w-2mu >= 3b+4c-s-2mu.

In particular the new inequality is

    2s >= 3b+4c-2mu.                                         (O)

It strengthens the earlier overlap bound s>=b+2c in the relevant density regime.

## 2. Analytic exclusion for q>=529

If overlapping and 12c<=q, then 18bc<=3qb/2<qs by the Kneser bound. Otherwise q<12c and packing gives 2b<=q+3-4c. Put F=69qb+92qc-2q^2-828bc. Since 828c-69q>0,

    2F >= 3312c^2-(920q+2484)c+65q^2+207q.

Multiplying this quadratic by 13248 completes a square, leaving

    14720q^2-1828224q-6170256>0

for q>=529 (use q^2>=529q). Hence F>0. But (O) and mu<=q/23 give 46qs>=69qb+92qc-2q^2>828bc, exactly the desired strict inequality.

In the disjoint case, if c<=q/9 then 18bc<=2qb<qs. If q/9<c<=q/6, (D) gives qs>=3qb+qc-2q^2/23>18bc. If c>q/6, put F'=69qb+23qc-2q^2-414bc. Since 414c-69q>0, the same packing bound gives

    2F' >= 1656c^2-(644q+1242)c+65q^2+207q.

The completed square leaves 15824q^2-228528q-1542564>0 for q>=529, so F'>0. Now (D) gives 23qs>=69qb+23qc-2q^2>414bc. All possibilities are excluded for these orders.

## 3. Exact small-order exclusion

For 23<=q<529 each admissible order is prime or twice a prime at least 23, since 23^2=529. Such groups are cyclic. Combine (D), (O), the earlier s>=b+2c in the overlapping case, and the exact separate Kneser divisor pair bound for disjoint components from the index-19 proof. Intersect these with the packing bound (including the divisor lower bound on |C-C|), s>=2b+c-1, s<=q-2c+1, and 18bc>=qs. The exact integer program [clique18-profiles9.py](../sims/clique18-profiles9.py) leaves only 10 triples:

    (q,b,c,s)
    (23,6,3,14), (23,7,3,16), (23,5,4,15),
    (29,8,4,19), (29,6,5,18), (31,7,5,20),
    (37,10,5,24), (37,8,6,23), (41,10,6,26),
    (46,10,7,27).

For the last row, the [no-19 clique gap](residual-clique-gap-thin-nineteen-agent9.md) already gives bc/s<12q/209-1/19, inconsistent with 70/27 at q=46.

For each prime row except (23,6,3,14), the packing slack q-(2b+4c-3) equals zero, hence |C-B|=b+c-1. By Vosper both colors are common-step progressions. Normalize C={0,...,c-1} and enumerate all q starts of the B progression. For the sole slack-two row |C-B|<=b+c; either C-B is critical, or |C-C|=2c-1 is critical. Vosper makes C a progression in either case. Normalize it to the same interval. The cyclic gap formula for |C-B| is the sum of min(c,d_i) over B's cyclic step-one gaps d_i. Since C-B is proper, one gap is >c; the excess beyond b+c-1 is at most one, so every other gap is 1 except possibly one of length 2. Thus B fits an interval of length b+1 with at most one hole. Enumerate starts and hole positions 1 through b (includes no-hole intervals via deletion at the last position).

The exact set operations exclude all 388 placements. This finishes the induction. Lean 4.36.0-rc2 checks both positive quadratics and both transfer identities in [GohClique18.lean](../sims/GohClique18.lean), with only propext, Classical.choice, Quot.sound. The finite Python enumeration and analytic additive-combinatorial reductions are not fully kernel formalized.

**Remaining obligation:** the full nonclique 1/18 leading bound is not established by this argument. The improved overlap inequality and strict clique bound are new tools for that problem; no new original-problem count is claimed.
