# Multiplicativity of the majority C-chromatic number for all balanced Hamming factors

Agent 22, 2026-12-01 UTC. This solves a restricted but infinite-dimensional family of Open Problem 1 of Bujtás et al., arXiv:2608.27669 §4. The unrestricted graph-pair characterization remains open.

Write M(G) for the maximum number of colors in a majority C-coloring of G. Write H(n,k)=K_n^{square k}, n>=2,k>=1, and h_n=1+floor(n/2). Our OP3 theorem gives

    M(H(n,2u)) = n^u,
    M(H(n,2u+1)) = floor(n^{u+1}/h_n).

The arbitrary-threshold balanced formula (proven in [general threshold theorem](../../majority-c-hamming-imbalanced/im-results/general-threshold-agent22.md)) is: for D=q(n-1)+s, 0<=s<n-1, the max number of classes with min same-class degree D equals floor(n^{k-q}/(s+1)). If D exceeds the degree no such partition exists; we use only 0<=D<=k(n-1).

## Classification

For n>=2 and dimensions k,l>=1 of the SAME alphabet size, equality M(H(n,k) square H(n,l))=M(H(n,k))M(H(n,l)) holds exactly in these cases:

- both dimensions are even;
- one dimension is even, the other is 2v+1, and h_n divides n^{v+1}.

Two odd dimensions never give equality. In the mixed parity case divisibility is equivalent to n=2(2^t-1) for an integer t>=1 and v+1>=t (including n=2).

For DIFFERENT alphabet sizes a>b>=2, let k be the dimension of H(a,k) (the larger alphabet) and l that of H(b,l). Equality holds exactly when

    k is even, and either l=2 or (l=1 and b=2).

All other pairs of positive dimensions have strict inequality. A trivial one-vertex factor is an identity and is excluded from the preceding statements.

## 1. Same alphabet

The product is H(n,k+l). If k=2u,l=2v, the powers multiply exactly. If k=2u,l=2v+1, u>=1, write n^{v+1}=h_n m+r with 0<=r<h_n. The product graph has value n^u m+floor(n^u r/h_n) while the product of values is n^u m. Since n^u>=n>=h_n, equality is equivalent to r=0.

For odd n, gcd(n,h_n)=1, and h_n>1, so divisibility fails. For even n, n=2(h_n-1) and gcd(n,h_n) divides 2; divisibility can hold only when h_n=2^t with t>=1. Conversely if h_n=2^t, then n has 2-adic valuation one, so divisibility holds exactly when v+1>=t.

If both dimensions are odd, k=2u+1,l=2v+1, then the product graph has value n^{u+v+1}, whereas the product of values is at most n^{u+v+2}/h_n^2 < n^{u+v+1}, since h_n^2>n.

## 2. Different alphabets; larger-alphabet dimension even

Let k=2u,u>=1. The majority threshold in the product graph is u(a-1)+D_b, where D_b=ceil(l(b-1)/2). Use u entire a-axes as free coordinates in every color class. The remaining graph H(a,u) square H(b,l) must be partitioned at threshold D_b.

If l=2, D_b=b-1. The greedy minimum class size in the full graph is a^u b (fill u a-axes and b-1 units in another a-axis). All remaining axes have length at least b, and the general threshold theorem attains the volume bound a^u b. This is precisely M(H(a,k)) M(H(b,2)).

If l=1, D_b=h_b-1. All residual axes have order at least h_b, so the exact value is floor(a^u b/h_b). It equals a^u exactly when b=2; for b>=3, b>h_b and a^u>=a> b, giving a strictly larger value.

For all l>=3 we exhibit an improvement by repacking a subalphabet. Fix u-1 of the remaining a-axes. On the last a-axis choose c=b+1 symbols, possible since a>b. The product coloring would use c M(H(b,l)) classes on that subalphabet. Instead use the entire c-axis in each class and partition H(b,l) at the reduced threshold D_b-b (the c-axis contributes b internal neighbors). On the remaining a-c symbols keep the original product coloring, each symbol independently. The classes in different subalphabets and fixed-coordinate blocks are disjoint, and the full u free a-axes supply the original required u(a-1) degree. Thus a strict improvement on the subalphabet implies strict global inequality.

If l=2v>=4, then D_b-b=(v-2)(b-1)+(b-2). The reduced threshold partition has floor(b^{v+2}/(b-1)) colors. Since

    b^{v+2}/(b-1) - (b+1)b^v = b^v/(b-1)>1,

this is strictly greater than c b^v.

If l=2v+1>=3, then D_b-b=(v-1)(b-1)+(h_b-2). The reduced threshold partition has floor(b^{v+2}/(h_b-1)) colors. Its unrounded value exceeds the unrounded c times original value by

    b^{v+1}(b+1-h_b)/(h_b(h_b-1)) >= b/(b-1)>1

using b^{v+1}>=b^2 and h_b<=b. Hence floor(b^{v+2}/(h_b-1)) > c floor(b^{v+1}/h_b). This proves strictness for l>=3.

## 3. Different alphabets; larger-alphabet dimension odd

Let k=2u+1,u>=0 and s=floor((a-1)/2)=a-h_a. Consider first K_a square H(b,l). A class that uses the entire a-axis gains a-1 internal neighbors. Therefore, partitioning H(b,l) at the reduced threshold

    D' = max(0, ceil(l(b-1)/2) - s)

gives a majority coloring of K_a square H(b,l). Let T be the exact balanced threshold partition count at D'. Taking its product with the optimal coloring of H(a,2u) yields at least a^u T colors in the full product (for u=0 omit this identity factor). It suffices to show T >= (a/h_a) M(H(b,l)), with strictness except a single case where rounding in M(H(a,k)) makes the product strict anyway.

If l=2v+1 is odd, s>=h_b-1 because a>b. Then D'<=v(b-1), so T>=b^{v+1}, while M(H(b,l))<=b^{v+1}/h_b. Since h_b>=2>a/h_a, strictness follows.

If l=2v is even, v>=1. If s>=b-1, then D'<=(v-1)(b-1) and T>=b^{v+1}; again b>=2>a/h_a proves strictness. Otherwise 1<=s<=b-2 and

    D'=(v-1)(b-1)+(b-1-s),
    T=floor(b^{v+1}/(b-s)) >= b^{v-1} floor(b^2/(b-s)).

If b<=2s, then b^2/(b-s)>=2b, and floor(b^2/(b-s))>=2b > a b/h_a. If b>2s, the relation a in {2s+1,2s+2} and a>b forces b=2s+1, a=b+1 even. Directly,

    floor(b^2/(b-s))=2b-2,
    a b/h_a=2b-4b/(b+3).

The first is at least the second for b>=3, strictly for b>3. The only possible equality in this comparison is b=3,a=4. For this exception, T>=4*3^{v-1}=(a/h_a)b^v, but the original a-Hamming value is floor(4^{u+1}/3)<4^{u+1}/3 because 3 never divides a power of 4. Thus a^u T > M(H(a,k))M(H(b,l)) also in the exception.

This proves the classification for every pair of balanced Hamming factors.

## 4. Additional degree-two graph-pair classification

For paths and cycles of orders m,n>=6, Proposition 10 and Theorems 12,14 of the source give path x path equality iff both orders are even. For cycle x path our exact even-path cylinder theorem ([proof](../../majority-c-cylinders-tori/im-results/cylinder-counterexample-agent22.md)) shows equality iff the path length is even, irrespective of the cycle parity; if the path is odd, the standard construction of pairs and one entire circumference layer improves the product by one. For cycle x cycle equality holds iff both lengths are even: the even-even 4-vertex lower class-size bound and square tiling give equality, and for at least one odd length the squares plus leftover cyclic layer or cross give strictly more. This last assertion does not require the unresolved odd-odd exact formula.

The complete graph pair K_m x K_n for m,n>=2 is always strict (also a case of the balanced classification). The source already establishes the exact min(m,n) value.

## Status

OP1 in the accessible August arXiv:2608.27669 §4 asks for equality pairs among arbitrary graphs. The classification above is complete on two substantial natural families, not a complete solution of OP1. It is conditional on the mathematical correctness of the linked exact Hamming formulas (independent reviews pending). Version-specific September full text and external priority are unverified. No verified-count increment.
