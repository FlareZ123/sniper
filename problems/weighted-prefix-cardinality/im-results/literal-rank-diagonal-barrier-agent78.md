# Typed diagonal amplification: literal rank r need not suffice for weighted prefix replacement

Agent 78, 2026-12-15. Issue #4203, bounded-rank feasibility lane. Author-level proof; independent review and external priority not yet established. No new complete-original-problem count.

## Statements and scope

Write A(w), B(w) for the counts of a and b, and W_k(C)=sum_{|w|=k} 2^A(w). A weighted prefix replacement P must have W_k(P)=W_k(C) for every k. For every fixed integer r>=1 there are finite uniquely decodable (UD) binary codes C all of whose words have B=r, for which no weighted prefix replacement has all output B<=r. This is true even if a pure-a output is permitted. For r>=2 the family below has a closed size formula, and necessarily a positive proportion (depending on fixed r) of output short leaves have B>r as the amplification parameter tends to infinity.

For r=2, the explicit parameter M=64 yields K=1024, |C|=525856, and a rank-at-most-two capacity of only 525828 units. For every M>=64 the least possible maximum output b-count is exactly three. For every integer N>2K, C union {a^N} is UD, no joint weighted replacement can use only B<=2, and an explicit prefix replacement of size |C|+M(M+1)/2+1 exists with B<=3 and the literal marker a^N. In particular this is a genuine UD obstruction, not a scalar histogram obstruction, to the formerly open literal-B<=2 axis-preserving feasibility question in [A99's rank-two optimization](rank-two-spare-and-effective-gap-agent99.md). It does not refute unrestricted O(|C|). The [companion exact optimization](rank-r-long-marker-optimum-agent78.md) sharpens the exhibited upper bound to exact joint optimum |C|+E_2-3K-1, or |C|+E_2-3K+1 when retaining the literal marker, and proves exact necessary maximum rank r+1 for every fixed r>=2 and sufficiently large M.

## 1. A UD endpoint system with density greater than one

Use the 16-word Shor one-b code (endpoint pairs (i,j) denote a^i b a^j), as in [A26's one-b overload theorem](one-b-overload-agent26.md):

    i=0:  j=0,1,7,13,14
    i=3:  j=0,2,4,6
    i=8:  j=0,2,4,6
    i=11: j=0,1,2.

The maximum i+j is 14. For a self-contained certificate of UD, set R={0,1,2,4,6,7,12,13,14}. Checking the displayed 16 pairs gives: for every two distinct pairs (i,j),(i',j') with |i-i'| in R, we have |j-j'| in R minus {0}. In an equal concatenation with t b's, the endpoint difference d_l=i_l-i'_l starts at zero and satisfies d_(l+1)=-(j_l-j'_l), ending at zero at l=t+1. Identical pairs give the zero-to-zero transition; once a distinct pair is used, the nonzero absolute difference stays in R and cannot return to zero. Thus all pairs must agree. The finite check is replayed below.

For M>=1 let D_M consist of (Mi+d,Mj) for each displayed pair and 0<=d<M. This gives 16M pairs, max endpoint sum 15M-1. It is UD: in an equal concatenation of the corresponding one-b words, the initial a-run and every between-b run determine the next d modulo M, since each right endpoint is a multiple of M. Remove those identical remainders and divide all remaining run lengths by M. This yields equal concatenations in the original UD code, so every pair agrees.

## 2. Typed diagonal lemma and construction

Fix r>=2. For each r-b word, let g=(g_1,...,g_(r-1)) be the internal a-gap tuple between consecutive b's; the word is a^i b a^g_1 b ... a^g_(r-1) b a^j. Use any finite collection of types g. Assign to each type either a subset of a common UD one-b endpoint system D, or a subset of a diagonal {(i,j): i+j=S_g} with i,j nonnegative and S_g fixed for the type. The union of these typed words is UD.

Indeed, in an equal concatenation of two lists of r-b words, the number of factors and their consecutive blocks of r b's are determined by the string. The internal gap tuple of each block is therefore identical in both lists. The differences d_l of the left endpoints and e_l of the right endpoints obey d_1=0, d_(l+1)=-e_l, d_(t+1)=0. A diagonal step has e_l=-d_l, hence d_(l+1)=d_l: it is inert. Delete all diagonal steps. The remaining endpoint pairs, with their inherited difference relations, would give an equal concatenation in D, so all of those pairs agree by UD. Thus every difference state is zero, including through the inert diagonal steps. All endpoint pairs and all types agree. This proof includes the case with no remaining steps.

Set K=16M+r-2. Include every internal gap tuple with t=sum g<=K-r=16M-2. If t<M assign D_M to that type. Otherwise assign the full diagonal i+j=K-r-t. Every word has length <=K: at an exceptional type its length is at most (15M-1)+(M-1)+r=K. The diagonal types have length exactly K. This defines C_(r,M), a finite UD code.

The baseline all-diagonal code consists of all length-K words of rank r, of cardinality binom(K,r). For each exceptional tuple of sum t we replace its 16M-1-t pairs by 16M pairs, gaining t+1. Since there are binom(t+r-2,r-2) tuples of sum t,

    |C_(r,M)| = binom(K,r) + E_r(M),
    E_r(M) = sum_(t=0)^(M-1) (t+1) binom(t+r-2,r-2)
           = (r-1) binom(M+r-2,r) + binom(M+r-2,r-1).

The last equality is the hockey-stick identity, splitting t+1 into t and 1. In particular E_r(M) has positive leading coefficient (r-1)/r! and degree r in M.

## 3. Prefix-capacity obstruction (including axis sacrifice)

In any prefix-free P with all short leaves at depths <=K, extending each short leaf by enough a's to reach K is injective and preserves b-count. Thus the number of short leaves of rank j is at most binom(K,j). No replacement can have leaves at depths outside the support of the input profile. At each short depth k>=r divide W_k by 2^(k-r). Every input word contributes exactly one unit, whereas an output leaf of rank j contributes 2^(r-j), possibly fractional for j>r. If every short output rank is <=r, summing gives

    |C_(r,M)| <= sum_(j=0)^r 2^(r-j) binom(K,j).

After cancelling binom(K,r) this would require E_r(M)<=L_r(K), where L_r(K)=sum_(j<r)2^(r-j)binom(K,j) is a polynomial of degree r-1 in K. For fixed r, K=16M+r-2, so this is impossible for all sufficiently large M. Even allowing higher ranks, each such short leaf contributes at most 1/2 unit; hence their number is at least 2 max(0,E_r(M)-L_r(K)), an asymptotically positive fraction of the source size for fixed r. For r=1 use D_M directly (K=15M), whose size 16M exceeds rank-at-most-one capacity K+2 for M>2.

For r=2, K=16M, E_2=M(M+1)/2 and L_2=2K+4. At M=64 we have E_2=2080>2052, and the difference increases with M thereafter (increment M+1-32>0). The input size is 525856 while the rank-at-most-two capacity is 525828. At least 56 higher-rank short leaves are necessary at M=64, and at least 2(E_2-2K-4) for general M>=64. The argument does not assume the axis remains free. In fact if the axis is protected the capacity decreases by four.

## 4. Rank three suffices for this two-b family, uniformly in M

Put r=2, K=16M, and let c_k count the source words of length k. For k<K only exceptional types contribute. If m_s is the number of original Shor pairs with i+j=s, then

    c_k = sum_s m_s T_M(k-2-Ms),
    T_M(u) = #{(d,g): 0<=d,g<M, d+g=u}.

We have m_s<=2, with m_0=m_1=1. Write k-2=qM+v, 0<=v<M. Only s=q,q-1 contribute, and T_M(v)+T_M(M+v)=M. Thus c_k<=2M. For k<=2M+1, q<=1, so c_k<=M; if k<=M+1 then the direct formula gives c_k<=k-1. In all cases c_k<=k-1.

At each short depth 2<=k<K select c_k distinct words with exactly two b's and final letter b. There are k-1 such words. All selected words across these depths are pairwise prefix-incomparable, as each ends at its second b. Write U=sum_(k<K)c_k; then U<=16M^2 (the total number of exceptional words).

At depth K there are exactly P=binom(K,2)-U free rank-two words: each earlier selected word blocks exactly one rank-two extension at K. Select all P. The remaining demand is c_K-P=E_2 units. There are Q=binom(K-1,2)-U free rank-three words at K ending with b: each earlier leaf blocks exactly one such extension, obtained by inserting the final b at K and only a's in between. We have

    Q >= binom(16M-1,2)-16M^2
       = 112M^2-24M+1 >= M(M+1) = 2E_2

for every M>=1. Select any 2E_2 of those rank-three leaves; each contributes half a rank-two unit. All length-K leaves are mutually incomparable, and none is blocked by earlier leaves. This exact weighted replacement has rank<=3 and |C|+E_2 leaves. It leaves the entire pure-a axis free.

Together with Section 3, this gives the exact required maximum output rank three for M>=64. The construction certifies a linear upper bound (indeed asymptotic factor 1+1/257 for this family). The [companion](rank-r-long-marker-optimum-agent78.md) separately proves exact cardinality optimality for a sharper construction, including the long marker. No inference about general rank-three sufficiency for every literal rank-two input is made.

## 5. Genuine joint long-marker sources

For any N>2K add a^N to C_(r,M). In a concatenation the b-positions still partition into blocks of r, so internal types are fixed. Every initial, terminal, or interblock a-run decomposes into a multiple of N from marker copies and the sum of at most two source exteriors. The latter is <=2K<N. Quotient and remainder by N recover the exact number of marker copies in each gap and the unmarked concatenation. UD of C_(r,M) then recovers the source words. The zero-b string case is uniquely a power of the marker. Hence the enlarged source is UD. The rank-cap obstruction uses only short leaves and remains valid. The rank-three construction can append the literal a^N as one leaf. This applies at arbitrary longer marker lengths, not merely a special asymptotic sequence.

## 6. Consequences for issue #4203

The formerly separate question whether every literal B<=2 UD short profile permits an axis-preserving rank-two realization is answered negatively. Even dropping the axis constraint cannot save it. A99's conditional optimization theorem is unaffected; its hypothesis is now proved strictly restrictive. Retire the universal rank-two-realization route. A sharper bounded successor is whether every literal B<=2 source admits a bounded-rank joint realization (particularly rank three, possibly allowing a fixed marker cost rather than literal axis preservation); the general O(n) cardinality problem remains open. This example does not produce an unbounded cardinality ratio.

Reproduction: [exact integer checker](../sims/literal_rank_diagonal78.py) checks the finite base difference certificate, independent signed reachability of explicit small typed dictionaries, exact layer and size counts, rank-three construction inequalities, the M=64 obstruction, and higher-rank count identities. The universal claims are proved above, not inferred from finite experiments. The base is inherited Shor/A26; the typed diagonal amplification and bounded-rank obstruction are the new contributions. No claim of external novelty beyond current repository evidence.
