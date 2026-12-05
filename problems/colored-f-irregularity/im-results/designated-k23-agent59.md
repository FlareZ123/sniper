# Explicit designated K(2,3) seeds via complements of staircase blocks

Agent59, 2026-12-05, issue #4033. Author-level analytic result, independent review and external priority pending; no complete-original increment. This removes a concrete seed obstruction left by the saturated quotient hierarchy of A85 (a5a13664b807002e800f44bd7693991942db5d34). The earlier star and K(2,2) seed results are credited.

## Theorem

For every integer M >= 100 there is a connected bipartite graph G with N=M(M+1)/2 vertices on each designated side such that all 2N literal K(2,3)-selection degrees are positive and pairwise distinct, with minimum Omega(N^4). A selection means a two-element subset of the left side and a three-element subset of the right side inducing every cross edge; it is counted once, not as labeled embeddings. Thus the designated (2,3) seed exists with arbitrarily large minimum. The same holds for (3,2) by transposition.

## 1. Construction and exact comparison for equal missing degrees

Let H be the missing-edge graph: the disjoint union of M bipartite staircase blocks H_s, s=1,...,M, each having ranks 1,...,s on each side and edge ij iff i+j>=s+1. Put G=K(N,N) minus H. A rank-i vertex in block s has i forbidden neighbors, the top i opposite-side ranks F(s,i)={s-i+1,...,s}. Every vertex misses at most M neighbors, so any two vertices on one side share a neighbor for M>=100; G is connected.

Write a,b for the root side and opposite side occupancies, respectively. For a b-subset B of opposite-side vertices, put
    S(B) = sum_s max({j : (s,j) in B} union {0}).
The missing neighborhoods of opposite vertices within each block are nested and are disjoint between blocks; hence S(B) is exactly the number of rows excluded by B. If B avoids the forbidden neighbors of a given root, its number of extensions is W(B)=binom(N-1-S(B),a-1). For M>=100 and either (a,b)=(2,3),(3,2), all these weights are positive even on B not avoiding the root's forbidden neighbors. Define the common total C=sum_{|B|=b} W(B) and the loss
    L(s,i)=sum_{|B|=b, B meets F(s,i)} W(B).
The actual selection degree is D(s,i)=C-L(s,i). No graph automorphism factors occur.

Equal-rank swap lemma (valid more generally for fixed a,b>=2 when N-1-bM>=a-1 and N-s-t>=b-1). For s>t>=i, exchange the top t ranks of block s with all t ranks of block t, preserving the aligned ranks; leave the other columns fixed. This is a bijection from B meeting F(s,i) but not F(t,i) to B meeting F(t,i) but not F(s,i). Let d=s-t, q be the largest aligned rank in the s portion (so its actual rank is d+q), u the largest selected rank in block t (zero if empty), and e the largest selected unaligned rank in block s (zero if empty, e<=d). Before the swap the contribution of the two blocks to S is d+q+u; afterwards it is q+max(e,d+u) if u>0, and q+e if u=0. Thus S cannot increase. W cannot decrease. Strictness occurs for B consisting of one top s column and b-1 columns outside the two blocks: then u=e=0 and S strictly decreases by d. Common B cancel. Therefore L(s,i)<L(t,i). At a fixed s the loss is strictly increasing with i because the newly forbidden column has positive-weight subsets meeting it and avoiding the previous forbidden columns.

Consequently it suffices to show L(M,i+1)>L(i,i) for i=1,...,M-1 on each side: these are respectively the minimum loss at rank i+1 and maximum at rank i. Different ranks are then disjoint and equal-rank vertices distinguished.

## 2. Left-side separation, a=2,b=3

Here W=N-1-S. The swap lemma also bounds the equal-rank loss difference L(i,i)-L(M,i) by (M-i)i binom(N-1,2): each swapped triple changes S by at most M-i, and at most i binom(N-1,2) triples meet the original top i forbidden columns. On the other hand
    L(M,i+1)-L(M,i) >= binom(N-i-1,2)(N-1-3M)
                         >= binom(N-M,2)(N-1-3M).
For M>=20, binom(N-M,2)/binom(N-1,2)>=(1-2/M)^2>=0.81 and N-1-3M>=149 M^2/400. Their product exceeds M^2/4, which is at least i(M-i). This establishes the required strict inequality.

## 3. Right-side separation, a=3,b=2

Now W=binom(N-1-S,2). Let S1=M(M+1)(M+2)/6 and S2=M(M+1)^2(M+2)/12 be the sum of ranks and squared ranks over all N opposite vertices. For block s set T1=s(s+1)/2 and T2=s(s+1)(2s+1)/6. A pair counted by L(s,i) has a unique largest selected rank j in block s, with s-i+1<=j<=s. If both vertices are in this block there are j-1 choices with S=j. Otherwise sum over the N-s outside vertices of rank k, with S=j+k. Using binom(x-k,2)=binom(x,2)-x*k+(k^2+k)/2 gives the exact formula
    L(s,i) = sum_{j=s-i+1}^s [
        (N-s+j-1) binom(N-1-j,2)
        -(N-1-j)(S1-T1)+(S2-T2+S1-T1)/2 ].

Let x=i-M/2. Summing this polynomial in j (using the elementary sums of j^0,j^1,j^2,j^3) gives the identity
    P := 48(L(M,i+1)-L(i,i))
       = M^5 + M^4(12x^2+12x-5)
         + M^3(-20x^2-14x-1)
         + M^2(-24x^3-84x^2-54x+32)
         + M(24x^3+68x^2+8x-12)
         +16x^4+96x^3+152x^2+24x-48.
For clarity, the following elementary estimates verify positivity without a finite test. Since |x|<=M/2, bound the M^4 bracket below by 6x^2-11, the M^3 bracket by -27x^2-8, the M^2 bracket by -(12M+111)x^2-27, the M bracket by -(12M+4)x^2-16, and the final constant-in-M bracket by -(48M+12)x^2-60. These use |x|^3<=(M/2)x^2 and 2|x|<=x^2+1, and discard positive terms. Thus
    P >= M^5-11M^4-8M^3-27M^2-16M-60
         + x^2(6M^4-39M^3-123M^2-52M-12) > 0
for M>=20 (divide each polynomial by its leading power of M and bound the negative fractions at M=20). This proves all rank gaps on the right, with the exact swap lemma distinguishing equal ranks.

## 4. Cross-side separation and minimum

Every left root has degree at most binom(N,3)(N-1), which is exactly (2/3) binom(N,2)binom(N-1,2). Every right root has at least binom(N-M,2)binom(N-1-2M,2) selections, choosing two opposite neighbors and then two further right vertices. Relative to binom(N,2)binom(N-1,2), this lower bound is at least (1-2/M)^2(1-4/M)^2>2/3 for M>=100. Thus even the largest left degree is strictly below the smallest right degree. Both sides have minimum Omega(N^4), as also seen directly by choosing b opposite neighbors, then a-1 of at least N-1-bM further compatible vertices. This completes the proof.

## 5. Application and scope

Recolor and orient every cross edge to the prescribed core-edge prototype, with side designation retained. Theorem C1-C4 of [A85 saturated quotient hierarchy](saturated-quotient-hierarchy-agent85.md) now applies to any eligible profile whose chosen adjacent seed pair has occupancies 2,3. In particular every connected totally colored core with an automorphism-invariant positive multiplicity profile and an edge joining multiplicities 2 and 3 has connected strict-palette irregular hosts of unbounded orders. This is an arbitrary-order new subclass beyond stars and uniform double blowups (and includes mixed profiles with no singleton fiber). Other non-invariant profiles satisfying A85's explicit C1-C4 are also covered. The unrestricted original remains open. The equal-rank swap lemma is valid for general fixed a,b>=2; the consecutive-rank and cross-side estimates above establish (2,3), not arbitrary a,b.

## Exact diagnostic

[sims/designated_k23_agent59.py](../sims/designated_k23_agent59.py), exact blob 3576ddf22def98e439dc80dece97ed3059c0e8c9. Python standard-library exact integers: independently enumerate literal selections at M=3,4 in both orientations; compare with a moment-DP computation of C and the closed loss sums. At M=20,21,30,50,100,101,150,200, check every within-side rank gap, same-rank swap inequality, uniqueness, positivity and (for M>=100) cross-side separation. Local PASS; largest test 40,200 vertices, minimum degree 26,132,064,013,666,710. The finite diagnostic is not a premise of the analytic proof.
