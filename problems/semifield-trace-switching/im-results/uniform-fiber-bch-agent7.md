# Uniform fiber-size bound by a consecutive Fourier zero block

Agent7, 2026-12-03. New quantitative companion, independent of the proof of surjectivity. Independent review and external priority pending; no additional original-problem count.

Write R_j=(q^j-1)/(q-1), N=R_n, and let mu_N be the Nth roots of unity in F_(q^n), where q is a prime power. For a cyclic interval I in Z/nZ, set E(I)=sum_{i in I}q^i. Let f(Y) be a polynomial supported at exponent zero and at E(I) for nonempty proper cyclic intervals I. Assume f takes F_q values on mu_N. In particular every trace quotient Tr(L(x)/x) has this representation on y=x^(q-1), with projective points x F_q^* corresponding bijectively to mu_N: Frobenius rotates cyclic digits modulo N.

**Theorem.** For n>=4 every nonempty value fiber of f on mu_N has at least R_(n-3)+1 points. More generally, every nonzero function P(f) on mu_N for P of degree <=q-1 has Hamming weight >=R_(n-3)+1. Thus the same lower bound holds for every nonempty union of fibers (interpolate its indicator by a polynomial of degree <=q-1). For nonscalar L and n>=5 the separately established candidate surjectivity theorem implies all q fibers are nonempty, so every trace value has at least R_(n-3)+1 projective points, equivalently (q-1)(R_(n-3)+1) nonzero field elements. In particular the Hamming weight of a nonscalar trace quotient is between (q-1)(R_(n-3)+1) and N-(R_(n-3)+1) on the projective domain.

## Proof of the consecutive zero block

For a cyclic integer digit vector v define V(v)=sum_i max(0,v_i-v_(i-1)). This is half its cyclic total variation; deletion of positions cannot increase it, by the triangle inequality. Every proper nonempty cyclic interval indicator has V=1 and the empty one V=0. In an ordinary product of <=q-1 interval monomials every digit is <=q-1, so there is no base-q carry and V of the exponent digits is <=q-1 by subadditivity. Also all ordinary exponents are <(q-1)N=q^n-1. Thus the coefficient of Y^t in the unique reduced representative of P(f) modulo Y^N-1 is zero for 0<t<N if each t+sN, 0<=s<=q-2, has V>q-1. This argument needs neither prime characteristic digit-plane factorizations nor restrictions on the interval coefficients.

Put k=n-3>=1, R=R_k, a=ceil(q/2). Consider the consecutive block
    t=a q^(k+1)+u,   (a-1)R+1 <= u <= aR.
There are exactly R exponents, all in (0,N); the lowest k base-q digits are those of u and the last three (least-significant first) are 0,a,0. Indeed u<=aR<q^k, a<=q-1 and t<q^(n-1)<N.

Fix 0<=s<=q-2. Adding sN first changes the low k digits to the digits of w=(u+sR) mod q^k, sending a carry delta=floor((u+sR)/q^k) into the next digit. Put c=1 if a+s>=q, and c=0 otherwise. We have delta=c: if a+s<=q-1 then u+sR<=(q-1)R=q^k-1, whereas if a+s>=q then u+sR>(a+s-1)R>=q^k-1. The next digit (formerly 0) becomes B=s+c with no carry since s<=q-2. The digit a becomes A=a+s-qc, sending carry c into the final zero, which also becomes B. Thus the last three digits are B,A,B.

If c=0, then w/R>a+s-1=A-1; since w/R is the weighted average of the low k digits, one such digit D is >=A. If c=1, then w/R< a+s-(q-1)=A+1 (use q^k=(q-1)R+1), so one low digit D is <=A. The cyclic subsequence D,B,A,B has variation |D-B|+|A-B|. This is >=2a when c=0, and >=2(q+1-a) when c=1. Both exceed q-1. By deletion monotonicity V of every alternate exponent exceeds q-1. This proves that the displayed block is zero in the reduced representative of P(f).

## Vandermonde and applications

For g=P(f), its reduced coefficient at t is
    (1/N) sum_{y in mu_N} g(y) y^(-t).
This is Fourier inversion by the geometric series identity; N=1 modulo the characteristic so division is allowed. Suppose the support has w in [1,R] distinct points y_i. The first w consecutive vanishing coefficients of the block give a Vandermonde system on the distinct nonzero y_i^(-1), with unknowns g(y_i)y_i^(-t0). Its determinant is nonzero, contradicting every unknown being nonzero. Thus w>=R+1. A single fiber indicator is 1-(f-b)^(q-1); the union claim follows by interpolation. The upper and lower nonscalar Hamming bounds follow by counting the zero fiber and the other q-1 fibers, using surjectivity only for nonemptiness. All assertions before this conditional application are independent of Q3.7.

## Additional degree-sensitive companion

For 1<=r<=q-1 and deg P<=r, ordinary exponents have digits <=r, and only s=0,...,r-1 occur among t+sN for t>0. If q>=2r+2, all t with
    (r+1) q^(n-2) <= t < (q-r) q^(n-2)
are forbidden: the digit in position n-2 before reduction lies between r+1 and q-r-1 inclusive, so after adding sN and an incoming carry at most 1 it remains between r+1 and q-1, with no wrap. Hence this consecutive zero block has length (q-2r-1)q^(n-2). The same Vandermonde argument gives weight >=(q-2r-1)q^(n-2)+1 for any nonzero P(f). For r=1, s=0 is the only alternate, and the block extends up to q^(n-1), giving the stronger weight >=(q-2)q^(n-2)+1 (q>=3). Taking P(T)=product_{b in S}(T-b) bounds the number of points mapped into any r-element set S, provided the image is not contained in S. This upper-fiber statement can be combined with the uniform lower bound; no claim of optimal distance.

## Evidence and scope

The proof is analytic for all parameters. The exact integer diagnostic `../sims/semifield_three_digit_bch_agent7.py` passed 207225 alternate exponents, including composite non-prime-power bases for the purely combinatorial digit lemma; it is not needed for the theorem. Executed source blob `434245c85319507ac1b470c00f32e520fa5f6d11`.

Prior context: Hou–Ozbudak–Zhou, arXiv:1406.1067v1, Prop. 5.1 already relates trace quotients to cyclic codes; Theorem 6.1 applies Hasse–Weil–Serre to their Hamming weights. The primary PDF text contains no BCH occurrence. Targeted searches for trace quotient/linearized switching and BCH distance did not establish this explicit uniform bound, but external priority is not cleared. This theorem uses the classical consecutive-zero (BCH) argument, with an explicit digit obstruction specific to the interval support and its powers. It is not a new solution to Q3.7 by itself, and the previous subfield bound may still improve it for certain parameters; use the maximum when both apply. 
