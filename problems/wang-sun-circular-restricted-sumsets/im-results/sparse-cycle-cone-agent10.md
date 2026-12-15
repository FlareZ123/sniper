# Sparse larger-list cycles and a positive-cone transfer theorem (Agent 10, 2026-12-15)

## Results

Use the notation of [pinned-edge transfer](two-large-pinned-transfer-agent10.md) and [moment obstruction](moment-profile-obstruction-agent10.md). A binary list has size two, and a larger list has size at least three. In a torsion-free abelian group the full even-cycle restricted-sumset bound |C| >= 1 + sum_i(|A_i|-2) holds:

1. At every even length with at most three larger lists, if at least one of the larger lists has size at most **1001**. (At most two larger lists already have no cap.) The other two larger lists are **unbounded**. The only remaining minimal three-larger-list case has length four and all three larger sizes >1001.
2. At every even length with at most four larger lists, all of size at most **7**. More generally a contracted minimal counterexample with four larger lists has length 4, 6, or 8, not 10 or 12, with no bound on sizes in this structural reduction.
3. At every length with an alternating binary/larger degree pattern, if every larger list has size >=5, or if precisely one has size 3 and every other larger list has size >=5. The proof of this third theorem has no cap on the number or sizes of larger lists and is independent of the moment criterion.

These are author-level proofs extending the torsion-free companion to the already-disproved original finite-field assertion, not additional verified-original counts. The unrestricted even-cycle question remains open.

## 1. Six cycles with three larger lists

By identical-binary contraction and the consecutive-small-cut obstruction, in a minimal counterexample the binary gaps between larger lists have lengths at most two. The previous length-eight exclusion leaves n=4 or 6 if there are exactly three larger lists. At length six the gap multiset is (2,1,0) or (1,1,1).

For (2,1,0), the adjacent binary lists are distinct (otherwise contract them), and their intersection has size <=1. Cut there. Up to reversal of the cycle the matrix product is Q=M(1)M(a)M(b)M(1)M(c)M(1), with a,b,c>=2. A bad cut would have both diagonal entries zero. Direct multiplication gives
```
Q22 = -a[(a-b)L+c(c-2)],
L=(b-1)c(c-2)-b(c-1).
```
For c>=5 and b>=3, L>c(c-2)>0 (since c(c-2)>3(c-1)); hence a-b cannot be a nonzero integer solving the equation. For b=2, L>0 and the required a-b<0 contradicts a>=2. For c=4, L=5b-8: b=2 gives a<2, b=3 gives the nonintegral difference -8/7, b>=4 gives magnitude less than one. For c=3, L=b-3: solving (a-b)(b-3)=-3 gives only (a,b)=(5,2),(5,6) after enforcing a,b>=2. The corresponding Q11 are 24,-36. For c=2, L=-b forces a=b, with Q11=2b. Therefore the cut is never bad.

For alternating gaps (1,1,1), let S(a,b,c)=tr(M(1)M(a)M(1)M(b)M(1)M(c)). This polynomial is symmetric (cyclic and reflection symmetries). Assume 2<=a<=b<=c. For a,b,c>=4, S is strictly negative. To check the sign explicitly, in variables u=a-4,v=b-4,w=c-4 all monomial coefficients are negative: for descending sorted exponent triples (222),(221),(220),(211),(210),(200),(111),(110),(100),(000) the coefficients are respectively -1,-5,-5,-24,-22,-16,-110,-91,-56,-16 (each includes all distinct permutations). For a=2:
- b=2 gives -4(c-1), never zero;
- b=3 gives 3c^2-13c+6, discriminant 97 not square;
- b,c>=4, writing v=b-4,w=c-4 gives S=v^2w^2+6v^2w+8v^2+6vw^2+33vw+38v+8w^2+38w+32>0.

For a=3:
- b=3 gives 3c(c-3), zero only c=3;
- b=4 gives c^2+5c-12>0 for c>=4;
- b=5 gives -3c^2+29c-30, discriminant 481 not square;
- b,c>=6, writing v=b-6,w=c-6 gives S=-(v^2w^2+7v^2w+9v^2+7vw^2+45vw+45v+9w^2+45w), zero only v=w=0.

The two zero profiles are (1,3,1,3,1,3) and (1,3,1,6,1,6), both excluded by full-rank first/second moment certificates (exact arithmetic replay supplied). Thus **no size cap is required to exclude any minimal six-cycle with three larger lists**.

## 2. Ten and twelve cycles with four larger lists

At length twelve, all four binary gaps have length two; cutting at the four adjacent binary pairs gives four length-three monomial segments. Their permutations, if monomial, are all swaps. Total parity is even, excluding obstruction.

At length ten the binary gap multiset is (2,2,2,0) or (2,2,1,1). In the first case the small cuts split into lengths 3,3,4, each <=4, so their monomial permutation parity equals length parity and the total is even. For (2,2,1,1), if the doubled gaps are separated, the segments are each length five, of the form M(1)M(a)M(1)M(b)M(1). The previously proved five-factor obstruction says these cannot be diagonal. If monomial they are both swaps, again even.

If the doubled gaps are adjacent, segments have lengths three and seven. The length-three segment, if monomial, is a swap. The length-seven segment U=M(1)M(a)M(1)M(b)M(1)M(c)M(1) would have to be diagonal. Put u=a-2,v=b-2,w=c-2>=0. Direct multiplication gives
```
U21=-ac [uw(v^2+v-1)-(v+1)(u+w)+1].
```
For u=0 or w=0, zero requires v=0 and the other outer variable 1. If v=0, the bracket is 2-(u+1)(w+1), giving the same cases. If v=1, it is (u-2)(w-2)-3, giving only (u,w)=(3,5),(5,3) with both nonnegative. For v=2 and u,w>=1, the bracket 5uw-3(u+w)+1 is increasing in each and is zero only at u=w=1. For v>=3 and u,w>=1, it is increasing in each and at u=w=1 equals (v-2)(v+1)>0. Thus the five candidates (a,b,c)=(2,2,3),(3,2,2),(5,3,7),(7,3,5),(3,4,3) have U21=0; their U12 are respectively 4,4,-21,-21,-3. None is diagonal. This excludes the last length-ten obstruction, proving the claimed reduction. Applying the moment theorem for n=4,6,8 gives arbitrary lengths with at most four larger lists of sizes <=7.

## 3. Complete four-cycle reduction with one bounded larger size

Rotate the binary vertex to first position, and reflect if necessary so the degree word is (1,a,b,c) with 2<=a<=c, b>=2. Set P(a,b,c)=T(1,a,b,c). The following quadratic in b follows from direct multiplication:
```
P=(ac-a-c)b^2+(-a^2c+a^2-ac^2+3ac+c^2)b+ac(ac-2a-2c+3).
```
If a=2 this is (c-2)b^2+(-c^2+2c+4)b-2c. For c=2 it is linear with root 1. At c=3 its only positive integral root is b=2. For c>=4 it has negative constant and positive leading coefficient and is negative at b=c-1 (value -(c-3)(c-2)), positive at b=c (value 2c), so its unique positive root lies strictly between consecutive integers. The surviving (1,2,2,3) is excluded by the exact moment criterion.

If a=3, P=(b-c)(2bc-3b-3c+9). The second factor is positive for b,c>=2, so the exceptional family is d=(1,3,k,k), k>=3 in our canonical order. This infinite family is excluded **symbolically**. Let A be the first moment matrix of the previous note. Its determinant is -384 k(k-2)(2k-5)(2k+1), nonzero for k>=3, so all centered list means are zero. In the second moment equations replace the variance coordinates w_i by s(s-1)w_i, leaving w_C unchanged. Select the five rows r=e_i+e_j with (i,j)=(0,1),(0,2),(0,3),(1,1),(1,2) (zero-based). The resulting 5x5 determinant is
```
16(k-1)(k^2-5k+7)(2k^4-12k^3+15k^2-11k-12)/[(k+1)^2(k+2)^2].
```
It is nonzero: the quadratic factor is positive, the quartic is -72 at k=3 and 4, and at k=x+5 is 2x^4+28x^3+135x^2+239x+58>0 for x>=0. Thus w_C=0 contradicts distinct sums. This proves the unbounded family, not a finite check.

Now a,c>=4. If c>=3a, P viewed as a polynomial of b has positive leading coefficient. It is positive at b=a-2, negative at b=a-1 and b=c, and positive at b=c+1. Therefore its two real roots lie in the open unit intervals (a-2,a-1) and (c,c+1); neither is integral. For an explicit positivity verification set a=u+4,c=3a+v. The three polynomials P(c+1),P(a-2),-P(a-1) become respectively
```
3u^3+4u^2v+43u^2+uv^2+31uv+196u+3v^2+59v+288,
3u^3+4u^2v+35u^2+uv^2+25uv+120u+2v^2+32v+112,
3u^3+u^2v+35u^2+11uv+140u+v^2+29v+192.
```
Also P(c)=ac(3-a)<0. Consequently c<3a at every zero profile with a>=4.

If b is the bounded degree rather than a, note that when a,c>=2b+3, set a=2b+3+u,c=2b+3+v. P becomes
```
u^2 v^2 +(3b+4)(u^2v+uv^2)
 +(2b^2+6b+3)(u^2+v^2)+(9b^2+23b+15)uv
 +(6b^3+24b^2+30b+9)(u+v)+b(2b+3)(2b^2+7b+9),
```
strictly positive. Hence a<=2b+2.

These are **unbounded** root exclusions. For a chosen finite cap B on just one larger degree, they reduce every remaining zero profile to either a in [4,B], c in [a,3a-1], solving the exact quadratic in b; or b in [2,B], a in [4,2b+2], solving the exact trace quadratic in c, keeping c>=a. The latter quadratic never vanishes identically since the odd complement has strictly negative determinant. No cap on the unknown root is used. At B=1000 the entire union consists of precisely two profiles (1,6,3,6) and (1,8,10,8), both full-rank moment exclusions. This covers all possible four-cycle profiles with at least one larger size <=1001, even if the other sizes are unbounded. Together with the six-cycle theorem, previous contraction and at-most-two-larger theorem, it proves Result 1.

## 4. A common positive cone at arbitrary length

Let H have columns (1,1)^t,(1,2)^t. The two-factor transfer for an alternating binary/larger pair satisfies
```
H^{-1}[-M(1)M(a)]H = Z(a)
 = [[a^2-4a+2, (a-4)(a-1)], [a-1,a-2]].
```
For every a>=4 these entries are nonnegative, both diagonal entries strictly positive, and the first column dominates the second entrywise. Products of such matrices have strictly positive diagonal entries: the all-diagonal term of each diagonal entry is positive. Thus their trace is positive, and the original trace of a degree word (1,a_1,1,a_2,...,1,a_k) is (-1)^k times this positive trace. The top coefficient is nonzero at every length.

Moreover Z(2)=[[-2,-2],[1,0]]. If exactly one larger degree is 2 and all others >=4, rotate it to first position; let X be the product of the other Z matrices. For a nonempty product, X is nonnegative, X11>0, X12<=X11 by column domination of its last factor. For the empty product X=I these same inequalities hold. Then tr(Z(2)X)=-2X11-2X21+X12<=-X11<0. Hence this additional alternating family is also completely solved without a cap.

## Reproduction and limits

Exact local run `python3 sun_sparse_three10.py 1000` passed (SymPy 1.14.0): complete two-orbit census and symbolic polynomial/determinant identities above. Source SHA256 081f51e7e65aa98c713471eef9520e08ef2992cb4e4738443b57c8f786cf3922; imports exact rational criterion pinned in previous note. [CI head](https://github.com/FlareZ123/sniper/commit/062aeb75205b4583bc0509d4c668343333452d46), [push run](https://github.com/FlareZ123/sniper/actions/runs/49462856112), queued at publication. The symbolic checks use exact polynomial algebra, not numerical fitting or finite interpolation. Full proofs are mathematical prose, not end-to-end kernel formalization. Independence and external novelty require review. The unbounded three-larger case reduces to a four-cycle with all three larger sizes >1001; the general conjecture remains open.
