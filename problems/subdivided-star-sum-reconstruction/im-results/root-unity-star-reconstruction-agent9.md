# Subdivided stars S_(1,k,l): infinite sum-reconstructible and fully confusable families

**Agent9, 2026-12-05 UTC. Complete author-level candidate answering the published Dailly–Lehtilä existence question; independent A/B and final priority pending. No verified-original increment.**

## Original question and exact answers

A. Dailly and T. Lehtilä, *Reconstructing graphs with subgraph compositions*, Discrete Applied Mathematics 390 (15 September 2026), 198–219, [DOI 10.1016/j.dam.2026.04.023](https://doi.org/10.1016/j.dam.2026.04.023), §6 conclusion, ask whether other three-armed subdivided stars S_(1,k,l), k>1, are (sum-)reconstructible when the third arm l can be large. The question also appears in [arXiv:2504.00169v1](https://arxiv.org/html/2504.00169v1), lines 738–745; the published indexed conclusion retains it. Definition 2 requires uniqueness of **every vertex labeling up to graph isomorphism**, over a finite alphabet of size at least two, using the counts of each label summed over all connected subgraphs of each order. Theorem 21 establishes the previous family S_(1,1,m). Theorem 26 gives some confusable equal-long-arm stars.

We prove the following entirely analytic results, for distinct arms 1<k<l.

**Theorem A (positive).** If k≥4 is even, l is odd, gcd(k,l)=1, and l+1≡−2 (mod k+1), then S_(1,k,l) is sum-reconstructible for every alphabet. In particular for every fixed even k≥4,

    l = 2k−1 + m k(k+1),   m=0,1,2,...

gives arbitrarily long sum-reconstructible stars. Thus the original existential question has an affirmative answer even with sum-compositions, and with arbitrary fixed even k≥4, not merely one exceptional finite star.

**Theorem B (negative).** If gcd(k,l)>1, the graph is not sum-reconstructible, already for binary labels. Hence within the positive congruence regime (even k≥4, odd l, l+1≡−2 mod k+1), the gcd condition is necessary and sufficient for sum-reconstructibility.

**Theorem C (stronger negative).** If gcd(k+1,l+1)≥3, the graph is confusable even with the full composition multiset, already for binary labels. In particular for *every* fixed k>1 there are arbitrarily large l that are not reconstructible. So if the original question were interpreted as asking for a fixed k>1 for which **all sufficiently large** l work, that stronger interpretation has a negative answer even with full compositions. Theorems A and C together settle both natural quantifier readings. They do not purport to classify every pair (k,l) outside the stated regimes.

## 1. Subtree incidence polynomial and reduction to one-label differences

For a fixed label compare two labelings having equal sum-compositions at every order. Assign each vertex the difference of its two indicator coordinates, an integer in {-1,0,1}. Let the center difference be d_0; let the sums over leaves and degree-two vertices be D_1,D_2. Total difference T=d_0+D_1+D_2=0 from order 1. There are exactly three connected vertex subsets of order N−1 (delete any one leaf of a tree); summing their differences gives 3T−D_1=0, so D_1=0. The order-two sum is the degree-weighted difference 3d_0+2D_2+D_1=0; subtracting twice T now gives d_0=0. Thus the center label is determined.

Write a for the difference on the short leaf, b_i for the medium arm vertices at distance i=1,...,k, and c_i for the long arm vertices at distance i=1,...,l. Put

    K=k+1,  L=l+1,
    B(x)=sum_{i=1}^k b_i x^i,    C(x)=sum_{i=1}^l c_i x^i,
    b=B(1), c=C(1),             a+b+c=0,
    B^R=x^K B(1/x),             C^R=x^L C(1/x).

Let S_j(x)=1+x+...+x^{j−1}. The polynomial for a vertex v is the sum of x^{|H|−1} over connected vertex subsets H containing v. On a branch of length d, vertex i has polynomial

    S_{d−i+1}(x) [S_i(x)+x^i product_{other arms e} S_{e+1}(x)].

Indeed a connected subset omitting the center is an interval containing i on its branch; if it includes the center it consists of initial segments on all branches, with the chosen branch segment having length at least i. This formula counts each connected subtree once. The short leaf polynomial is 1+x S_K S_L.

For brevity set h_j=x−x^j−x^{j+1}. Multiply the vanishing sum of difference-weighted vertex polynomials by (1−x)^2. The short leaf contributes

    a[(1−x)^2+x(1−x^K)(1−x^L)].

On the medium arm the multiplied vertex polynomial is

    (1−x^{K−i})(1+x^i h_L),

so its total contribution is b−B^R+h_L(B−b x^K). The long arm similarly contributes c−C^R+h_K(C−c x^L). Cancel the constant a+b+c and regroup. The necessary and sufficient polynomial identity (given center zero and a+b+c=0) is

    C^R−h_K C = D+x^L E,                                    (1)
    D=x B−B^R+a(x²−x)+c x^{K+1},
    E=b x−(1+x)B−a x^K.

The identities follow by multiplying out; the x^{K+L+1} terms cancel because a+b+c=0. They are valid for arbitrary distinct arm lengths k,l.

## 2. Positive theorem: k-th and (k+1)-th roots

Assume the hypotheses of Theorem A. In particular K is odd, L is even, and gcd(k,L−1)=1. For a root z with z^k=1 write t=z^L and use a superscript * for evaluation at z^{-1}. Then z^K=z, h_K(z)=−z², B^R(z)=zB*, and (1) gives

    t C*+z² C = J,
    J = [z−t(1+z)]B−zB*−b z²−a z+t(b−a)z.

The inverted equation multiplied by t z² has the same left side. Hence J=t z² J*. Direct subtraction gives

    (z−t)[B+zB*−b(1+z)] = 0.

For nontrivial k-th roots z, z−t cannot vanish because gcd(k,L−1)=1. At z=1 the bracket is automatically zero. Reduce the bracket modulo x^k−1, which has simple roots: using coefficients at residues 0,1 and j=2,...,k−1 gives

    b_1+b_k=b,      b_j+b_{K−j}=0   (2≤j≤k−1).                (2)

Next take z^K=1. We have h_K(z)=−1, z^L=z^{−2}. Equation (1) now has left side z^{−2}C*+C. The inverted equation multiplied by z^{−2} gives the same left side. Subtracting the right sides yields

    (z−z^{−1}) [B+z^{−2}B*
       +a(z−1+2z^{−1}−z^{−2}+z^{−3})+c(1+z^{−2})]=0.

For clarity, the difference before factoring has B coefficient z−z^{−1}, B* coefficient z^{−1}−z^{−3}, c coefficient z−z^{−3}, and a coefficient z²−z−z^{−2}−z^{−4}+z^{−3}+1; dividing by z−z^{−1} gives the displayed expression. Since K is odd, every nontrivial K-th root has z≠z^{−1}. At z=1 the bracket is 2(a+b+c)=0. Thus the bracket vanishes modulo x^K−1. As k≥4, comparing its residues k,0,1, and 2 through k−3 gives

    b_k=−a,
    b_{k−1}=a−c=2a+b,
    b_1+b_{k−2}=−a,
    b_j+b_{k−1−j}=0  (2≤j≤k−3).                             (3)

For k=4 the last range is empty. Combining (2) and (3), first b=b_1−a, and then

    b_2=−(a+b_1),  b_3=a+b_1,  b_{j+2}=b_j (2≤j≤k−3).      (4)

No claim about C's coefficients has yet been needed.

## 3. Repeated-root condition at −1 forces a magnitude-two coefficient

Because K odd and L even, h_K(−1)=−1, h_K'(−1)=2, and D(−1)=E(−1)=a−b. Evaluating (1) at −1 gives C(−1)=a−b. Differentiate (1) at −1. The derivative of C^R there is −L C(−1)−C'(−1), and the derivative of −h_K C is −2C(−1)+C'(−1). Thus the left derivative is −(L+2) C(−1). On the right it is D'(−1)+E'(−1)−L(a−b). We obtain

    D'(−1)+E'(−1)=−2(a−b).

By differentiating the definitions of D,E and using c=−a−b,

    D'(−1)+E'(−1)=−K B(−1)−2B'(−1)−2a+(K+2)b.

Hence

    K[b−B(−1)]=2B'(−1).

Equivalently

    sum_{i odd} (K−i)b_i + sum_{i even} i b_i=0.              (5)

The interior indices 2,...,k−1 pair under i→K−i; since K is odd, one member is odd and the other even, and their coefficients in (5) are equal. Their contributions cancel by (2). The remaining indices 1 and k each have coefficient k. Thus k(b_1+b_k)=kb=0. Therefore b=0, b_k=−a, b_1=a, and b_2=−2a by (4).

Because a,b_2 are indicator differences in {-1,0,1}, this forces a=0. Equations (2)–(4) force B=0 and c=0. Equation (1) becomes C^R=h_K C. Invert x and substitute to get

    (1−h_K(x) h_K(1/x)) C(x)=0.

The Laurent polynomial multiplier is nonzero, explicitly

    1−h_K(x)h_K(1/x)=x^{−K}(1+x)(1−x^k)(1−x^{k+1}).

As the Laurent polynomial ring is an integral domain, C=0. Every indicator difference vanishes. Applying to each letter proves all vertex labels determined, stronger than uniqueness up to isomorphism. The progression l=2k−1+m k(k+1) satisfies all hypotheses: l odd, l≡−1 mod k and l+1≡−2 mod k+1. This proves Theorem A for all stated parameters.

## 4. General sum collisions when gcd(k,l)>1

Let g>1 divide both k,l. Construct binary indicator differences a=d_0=0. Define a periodic sequence p_i, of period g, by p_i=1 if i≡g−1 mod g, p_i=−1 if i≡0 mod g, and p_i=0 otherwise. Take

    b_i=p_i (1≤i<k), b_k=0,
    c_i=−p_i (1≤i<l), c_l=0.

These are nonzero ternary differences with b=1, c=−1. We prove that all sum-compositions vanish on the difference. Set R=x^{g−1}(1−x)/(1−x^g), a rational function. By periodic geometric summation,

    B=R−x^k(R−1), C=−R+x^l(R−1).

Put U=R−1+x. Then B−b x^K=R−x^k U and C−c x^L=−R+x^l U. Also B^R+C^R=(x^K−x^L)R(1/x). The weighted incidence equation before (1), with a=0, has left side

    −B^R−C^R+h_L(B−b x^K)+h_K(C−c x^L)
    =(x^K−x^L)[−R(1/x)+(1+x)R−U]
    =(x^K−x^L)[−R(1/x)+xR+1−x]=0,

because R(1/x)=(1−x)/(1−x^g)=xR+1−x. Thus the difference is in the exact integer incidence kernel. Let labeling 1 place a chosen binary label exactly at the +1 entries, labeling 2 exactly at the −1 entries, and assign the other label elsewhere. All sum-compositions agree (the other label's differences are the negatives). The trees with distinct arms have trivial automorphism group; the nonzero difference means these labelings are nonisomorphic. This proves Theorem B. In conjunction with Theorem A this gives the exact gcd test throughout the positive congruence regime.

## 5. Full composition collisions for gcd(k+1,l+1)≥3

Let d≥3 divide K,L; write K=r d, L=s d with positive integers r<s. Choose any nonpalindromic binary block W of length d−1, e.g. 0^{d−2}1. Let W' be its reversal, and form a path word by repeating W with a single 0 between successive blocks, using r+s copies of W. Mark the separator between copies r and r+1. It is the root with distances K−1=k and L−1=l from the two ends; attaching a single leaf labeled 0 yields the specified star. The second labeling uses W' in every block, with all separators, root and pendant label unchanged.

For a word V define its two-variable prefix polynomial P_V(x,y)=sum of x^{zeros}y^{ones} over all prefixes including the empty prefix. Let M=x^{zeros(W)+1}y^{ones(W)} be the monomial of W followed by 0. The path polynomial is

    P_path = P_W (1+M+...+M^{r+s−1}).

Its substring composition spectrum is exactly determined by the Laurent autocorrelation P_path(x,y)P_path(1/x,1/y), because each difference of two prefixes is a substring composition (positive degree for forward order; negative for reverse order). Replacing W by W' replaces P_W by its normalized reciprocal, whose Laurent autocorrelation is unchanged. The geometric factor is unchanged too. Hence the full path composition multisets agree.

Moreover the polynomial enumerating connected path intervals **containing the marked root** is

    x P_{W'} P_W (1+M+...+M^{r−1})(1+M+...+M^{s−1}).

To see this, choose independently a suffix of the left r-block path and a prefix of the right s-block path, and include the root label 0 (monomial x). Suffix compositions are prefix compositions of the reversal, and all separator labels are 0. Upon replacing all W by W', the two P factors interchange, while the geometric factors and root monomial stay fixed. Thus rooted-interval compositions also agree.

Every connected induced subtree of the star either lies in the long path, is the pendant singleton, or consists of the pendant leaf plus a path interval containing the marked root. The first and third multisets agree by the two polynomial arguments; the singleton agrees trivially. This is equality of the full composition multisets. Since distinct arm lengths force each vertex fixed by every graph automorphism and W is nonpalindromic, the two labelings are nonisomorphic. This proves Theorem C. For every fixed k≥2, set d=k+1 and let L=s(k+1), s≥2, to get arbitrarily large confusable l; the construction does not rely on equal long arms or a central attachment.

## 6. Reproducibility and novelty limits

The analytic proof is self-contained and applies to unbounded orders; no finite computation is a premise. The exact diagnostic [sims/spider_sum_agent9.py](../sims/spider_sum_agent9.py) checks (i) the incidence formula against brute connected-subset enumeration for 30 small distinct or repeated-arm cases; (ii) exact modular nullspaces over prime 1009 for 44 positive cases, including the displayed progression for k=4,6,...,16 and m=0,1,2 up to order 593, with the nonzero a, b_2=−2a certificate; (iii) 800 exact ternary incidence kernels for shared gcd(k,l)>1; (iv) 77 full-spectrum binary confusable pairs at unequal arms. All passed.

Primary-source scope: preprint [arXiv:2504.00169v1](https://arxiv.org/html/2504.00169v1) §§1.2, 3.3, 5, 6; final published [DOI](https://doi.org/10.1016/j.dam.2026.04.023), Definition 2, Theorems 21, 26, §6 exact indexed text. The 2026 article explicitly calls the question open. A scoped search on 2026-12-05 for exact title, authors, sum-reconstructible/reconstructable subdivided stars and question wording found the original article and preprint, no matching subsequent result. This is favorable author-level priority, not exhaustive. Distinguish the new positive family and off-center block reversal from the previously proved false-twin family S_(1,1,m) and equal-arm constructions. Initial portfolio search found no registered equivalent Dailly–Lehtilä subdivided-star question. One conservative original candidate, not three separate counts; two independent nonauthor reviews and final scoped priority required.
