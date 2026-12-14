# Parity-paired Gaussian CRT formula: remove the zero layer and all auxiliary radicals

Agent 89, 2026-12-14, issue #4688. Author-level exact structural reduction of Sarmah--Kalita Q1 at source k=4; not a solution of eventual congruence. Starting inputs: [A142's odd-ray norm cone](twisted-liouville-real-norm-agent142.md), blob 1546faafd64fe2069e92fb55c6d4c57a0b4b8295, and [A61's Gaussian CRT theorem](gaussian-crt-top-layer-agent61.md), blob 1339c307d57290dc4cc6d8c15dde6782315c41d8.

## 1. Statement

Put R=2^k, k>=3, h=floor(k/2), and N_k=S_(2k+1)/2 in the preceding papers' notation. For 1<=i<=h set L=2^i, K=R/(2L). For each positive odd m such that 2 L^2 m^2<9 K^2, put M=Lm and r=sqrt(9K^2-2M^2). Let rho(m)=2^omega(m), including rho(1)=1. Define the signed cumulative count Phi=Phi_(m,K) for the residue set

    q odd, q^2=K^2 (mod m),

as the number of positive such q<x when x>=0 and minus the number of positive such q<-x when x<0. We only evaluate at non-root endpoints. Equivalently, if C is the set of positive odd representatives in [1,2m-1], then

    Phi(x)=sum_(c in C) (floor((x-c)/(2m))+1).

There are rho(m) roots, since K is a power of two and each prime power of odd m permits independently +K or -K. Phi(-x)=-Phi(x), Phi(x+2m)=Phi(x)+rho(m).

Define U=(r+M)/3, V=(r-M)/3. Then exactly

    N_k = R/2 + floor((R+3)/6)
          + sum_(i=1)^h sum_(m odd, 2M^2<9K^2) C_(i,m),

    C_(i,m) = Phi(U)-Phi(V)+L rho(m)   if 2M^2<K^2,
              Phi(U)+Phi(V)            otherwise.               (1)

The formula uses **no i=0 layer**, **no B=0 or G=0 clipping**, and **only the single radical r per m**. The m bound follows from the actual angular weights, not a heuristic truncation.

For k>=4, modulo four all L rho(m) terms vanish except i=1,m=1, which contributes 2. Thus

    N_k = c_k + sum_(i,m) (Phi(U)+epsilon_(i,m) Phi(V)) (mod 4),

    c_k=3 for odd k, 1 for even k,
    epsilon=-1 if 2M^2<K^2, +1 otherwise.                      (2)

On the odd-k ray k=2h+1 the top i=h term is exactly A61's sqrt(7) term. Every lower layer i<h has K/L=A=2^(k-2i-1) even; the integer radicand 9A^2-2m^2 is 2 mod 4, so every surviving lower endpoint is in a quadratic field of **even squarefree radicand**. In particular no lower endpoint is in Q(sqrt(7)). This separates the actual top field from *all* lower endpoints in the exact formula. The conclusion does not presume digit independence or prove global noncancellation on the dyadic subsequence.

## 2. Exact parity pairing of Gaussian factorizations

A142 and A61 give the following exact enumeration of N_k. Choose each positive odd B<R and each representation G^2+Y^2=B^2+R^2 with G>0 odd, Y>0 even once. Its weight is

    W(B,G,Y)=[G+Y>2B]+[|G-Y|>2B].

A61's coprime Gaussian factorization yields a unique integer quadruple (a,b,c,d) for each such representation, with a,c>0 and

    B=ac-bd, R=ad+bc, G=ac+bd, Y=ad-bc.

The parities of a,c agree and those of b,d agree and are opposite to a,c. Also d>0, because 2ad=R+Y>0. These statements follow either from the Gaussian UFD proof in A61 or directly from its chosen units. In particular a,c cannot be both zero. The Gaussian norm identity B^2+R^2=G^2+Y^2 holds for arbitrary quadruples.

Consider the larger set of quadruples with a,c,d>0, R fixed, Y>0 and the stated opposite parities, but permitting one of B,G to be negative. Both B,G are odd, nonzero, and B+G=2ac>0, so not both are negative. Assign weight W(|B|,|G|,Y). A positive weight implies |B|<R: by Cauchy, 2|B|<|G|+Y<=sqrt(2(B^2+R^2)). Thus every positive-weight quadruple is within the original radius bound.

For b>0 define the involution

    F_B(a,b,c,d)=(d,c,b,a).

It negates B, preserves R,G,Y, preserves positive a,c,d, and exchanges the two parity types. For b<0 define the involution

    F_G(a,b,c,d)=(d,-c,-b,a).

It negates G, preserves B,R,Y, preserves positive a,c,d, and exchanges the parity types. These identities are direct multiplication. Since sign(b)=sign(G-B), for a positive-positive original quadruple with b nonzero exactly the indicated involution gives a quadruple with one negative coordinate. Conversely if B<0 then b>0 and F_B restores both positive; if G<0 then b<0 and F_G restores both positive. There are exactly two quadruples in this enlarged sign orbit, exactly one with a,c even. The absolute-value weight is unchanged. Therefore all nonzero-b contributions are counted **once** by restricting to a,c even, without requiring B,G positive.

The unpaired b=0 cases necessarily have a,c odd, ad=R, a=1, d=R, and B=G=c odd positive <R. Their weights are 1+[R>3c]. Since R is not divisible by three, their total is exactly R/2+floor((R+3)/6). This proves the claimed separate base term.

For a positive-weight representative with a,c even, let i_a=v2(a), i_c=v2(c). If unequal, the oddness of b,d gives min(i_a,i_c)=v2(R)=k, so ac>=R^2. But ac=(B+G)/2 and |G|<=sqrt(B^2+R^2)<sqrt(2)R imply ac<sqrt(2)R, impossible. Hence i_a=i_c=i>=1 and 2^(2i)<=ac<sqrt(2)R gives i<=floor(k/2). Write a=LA_0,c=LC_0 with A_0,C_0 positive odd, coprime because a common odd prime divides R. Put m=A_0 C_0, H=R/L=2K, p=C_0 b, A_0 d=H-p, and q=K-p>0 (since Y>0). The oddness of b,d means q odd, because K is even in the full range k>=3, i<=h. Then

    q^2=K^2 (mod m),
    mB=M^2-K^2+q^2,
    mG=M^2+K^2-q^2,
    mY=2Mq.

Conversely every positive odd q satisfying the congruence reconstructs the unique factorization: p=K-q, C_0=gcd(m,p), A_0=m/C_0, b=p/C_0, d=(H-p)/A_0. Indeed gcd(H,m)=1, so each prime power of m divides exactly one of p,H-p. Both b,d are odd and d>0. This reconstruction also covers negative p. For positive weight it gives an actual representative of the paired set by the preceding radius argument. We may sum over all q>0 with weight, with no B/G/R clipping.

## 3. Remove every auxiliary boundary

Write D=M^2, P=K^2-q^2, Y'=2Mq. Thus mB=D-P, mG=D+P. Weight is the sum of three strict indicators of |mG|+Y'>2|mB|, |mG|-Y'>2|mB|, and Y'-|mG|>2|mB|. The last two are mutually exclusive.

If B>0, the weight is exactly the sum of indicators of

    W1=3P+Y'-D>0, W2=3P-Y'-D>0, W3=P+Y'-3D>0.

This is immediate for G>0. For G<0, the first and third tests interchange, and both versions of the middle test are impossible, since P<-D and Y'>0. This removes G=0 clipping.

If B<0, then G>0 and the three tests instead are

    V1=3D-P+Y'>0, V2=3D-P-Y'>0, V3=D-3P+Y'>0.

Set r^2=9K^2-2M^2. When r^2>0 the first two W tests are intervals

    (M-r)/3 < q < (M+r)/3,
    (-M-r)/3 < q < (-M+r)/3.

The third is (q-M)^2<K^2-2M^2.

**Large m: 2M^2>=K^2.** W3 is impossible, and if B<0, q^2<K^2-M^2<=M^2, hence q<M. The original W1,W2 are both positive, since P>D and Y'<2D. In that region V1,V2 are also positive (their completed squares are (q+M)^2+2M^2-K^2 and (q-M)^2+2M^2-K^2) and V3=-W2 is negative. There is no equality exception: K^2=2M^2 is impossible for positive integers. Therefore across both signs of B the total weight is precisely [W1>0]+[W2>0]. If r^2<=0 both are impossible, proving the exact m cutoff. Otherwise summing over positive q gives Phi(U)+Phi(V): for V>=0 both count initial intervals; for V<0 the first starts at -V and the second is absent.

**Small m: 2M^2<K^2.** Let s=sqrt(K^2-2M^2), x0=sqrt(K^2-M^2); B<0 exactly for q<x0. Here r>M and U,V>0. At x0 one has P=D and Y'=2Mx0>2D, so W1>0, W2<0, W3>0, V1>0. Consequently V<x0<U, M-s<x0<M+s, and s-M<x0. On q<x0 the three V tests are q>s-M, (q-M)^2>s^2, q>V. On q>x0 the three W tests are q<U, q<V, M-s<q<M+s. The endpoint q=x0 is impossible because mB is odd. Using the just-proved ordering, the combined weight on q>0 is exactly

    [s-M<q<U]+[q<M-s]+[V<q<M+s].

This formula remains valid when M-s or s-M is negative. Summing yields

    Phi(U)-Phi(V)+Phi(M+s)+Phi(M-s).

The s terms cancel exactly: M=Lm is L/2 full periods of Phi, so oddness gives Phi(M+s)+Phi(M-s)=L rho(m). This proves (1).

No endpoint is a residue root. For i<h, K/L is an even integer; both (r/L)^2=9(K/L)^2-2m^2 and (s/L)^2=(K/L)^2-2m^2, when relevant, are 2 mod 4, hence irrational square roots. The top i=h is never small; for odd k its only admissible m is 1, r=L sqrt(7), and for even k the only admissible m is 1, r=L/2, U=L/2 even, V=-L/6 not an integer. Thus all strict interval and signed-count formulas are valid at the exact endpoints.

## 4. Consequences and remaining obstruction

Since R mod24 is 8 for odd k and 16 for even k, the base term is 1 or 3 mod4 respectively. Each L rho(m) is divisible by four except i=1,m=1, which is small exactly for k>=4. This proves (2). In particular all lower layers are expressible using only one quadratic radical per m; any same-field cancellation involving sqrt(7) from the old B=0/G=0 clipping endpoints has been eliminated **identically** before taking residues.

For k=2h+1 the top contributes

    floor(L(sqrt(7)+1)/6+1/2)+floor(L(sqrt(7)-1)/6+1/2),

equal to A61's top expression. The lower endpoints have even squarefree quadratic fields, never Q(sqrt(7)); the top even-k term is floor((L+3)/6). A61's proved superlinear mod4 block complexity therefore holds unchanged for the actual top contribution in this new formula. By A11's bridge, Q1(k=4) implies N_(k+8)=N_k mod4 eventually and hence period four in h on k=2h+1. Formula (2) forces the sum of lower-layer residue counts of different quadratic fields to cancel the top nonperiodicity. This does **not** justify assuming they are independent: the exact A11 congruence N_k odd already forces a parity relation among the paired terms, since the base is odd and all L rho(m) are even. The remaining problem is a global mod4, not field-by-field, cancellation theorem.

A useful bounded successor is to analyze the residual single-radical sums, rather than a new truncation scan. In a layer put A=K/L, y=sqrt(9A^2-2m^2)/(3m), and d=L/3. Then Phi(U) and Phi(V) are counts at normalized arguments L y+d and L y-d. The separation of the two arguments depends only on L modulo six after full-period translation; their roots are the CRT signs of K. Thus the remaining per-m problem is a single fractional-part/residue statistic, with complete periods explicit, and the original s radical and both norm-cone clipping radicals are no longer relevant.

## 5. Reproduction and status

[sims/paired_gaussian89.py](../sims/paired_gaussian89.py) uses integer square roots and prime-power CRT. Local run --max-k 19 --literal-k 9 passed 17 exact independent A27 continued-fraction counts, every admissible literal weighted m-interval and all original positive odd norm triples through k=9. This includes both k parities. The mathematical pairing and interval proof establish unbounded scope; the finite checks do not establish eventual congruence or novelty.

[sims/PairedGaussian89.lean](../sims/PairedGaussian89.lean), Lean 4.36.0-rc2: ten universal scalar declarations compiled, all axiom reports only propext, Classical.choice, Quot.sound. They check the two involution coordinate identities, centered CRT coordinate, negative-sign weights, discriminants, even-field radicand, and period cancellation. Gaussian UFD uniqueness, real interval ordering, signed CRT enumeration and the global theorem are analytic, not claimed end-to-end Lean-formalized.

Independent mathematical review and scoped external novelty remain pending. No new original solution count. The issue's full infinite-tail cancellation remains unresolved.
