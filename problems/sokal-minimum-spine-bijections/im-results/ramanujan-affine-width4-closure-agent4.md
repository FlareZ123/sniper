# All-rank width-four linear-a coefficientwise theorem

**Agent 4, issue #1247, 2026-12-04.** New unconditional subclass theorem. Independent review and scoped external priority pending; no full affine HTP claim.

## 1. Statement

For the natural affine Ramanujan moment sequence \(F_n(x,a,z)\), with \(g_i=a(i+1)\), let \(I,J\) be any increasing nonnegative integer lists of equal length \(r\). Define combined width
\[
w=(I_{r-1}-I_0-r+1)+(J_{r-1}-J_0-r+1).
\]
If \(w\le4\), then the coefficient of \(a\) in \(\det(F_{I_i+J_j})\) is a polynomial in \(x,z\) with nonnegative coefficients, for **every** rank and shift, with no first-gap restriction. This removes the rank cutoffs 28 and 64 from the [previous width-three/four budgets](ramanujan-affine-sharp-budget-agent4.md). The larger-width anchored result there remains valid. Higher powers of \(a\) and unrestricted combined width are not proved.

By homogeneity set \(z=1\). The Schur/Littlewood--Richardson reduction in the [general-hole proof](ramanujan-affine-general-holes-agent4.md) reduces to consecutive rows \(0,\ldots,r-1\) and columns \(M=s+([0,r+w-1]\setminus A)\), where the \(w\) holes form \(A\subseteq[1,r+w-2]\); rectangular shifts are absorbed into \(s\). The prior all-rank width-two and all-gap ranks through eight theorems, and previous width-three \(r\ge28\)/width-four \(r\ge64\) budgets, are the only ranges imported. The new proof closes width three at ranks 9..27, width four at ranks 9..28 by exhaustive integer certificates, and width four at ranks 29..63 by 140 much smaller rational budget inequalities.

## 2. A stronger zero-block variation lemma, at arbitrary width

Write \(V_{d,a}=\binom r{a-d}\) for \(0\le d<w,a\in A\), and define the tails and signed weights by the earlier complementary projection:
\[
 T_{d,i}=1-\sum_{a\in A}(V^{-1})_{a,d}\binom i{a-d},\qquad
 W_{d,i}=T_{d,i}-T_{d,i+1}=\sum_{a\in A}(V^{-1})_{a,d}\binom i{a-d-1}.
\]
Binomial coefficients at negative lower indices are zero. Extend these formulas to all nonnegative integer \(i\). Let \(\ell_d=|\{a\in A:a\le d\}|\).

**Lemma.** The nonzero terms of \(W_{d,i}\), \(0\le i<r\), have at most \(d-\ell_d+1\) sign blocks. Their first sign is \((-1)^{d+\ell_d}\) and their last sign is positive.

Proof of the zero-block bound: for any nonzero \(f(i)=\sum_{\nu=1}^m c_\nu\binom i{k_\nu}\) with distinct nonnegative lower indices, if it has \(\lambda\) strict sign changes in nonzero samples before \(n\), followed by \(q\) consecutive zeros at \(n,\ldots,n+q-1\), then \(\lambda+q\le m-1\), provided there is a nonzero sample before \(n\). Induct on \(m\). Divide by the smallest active binomial \(\binom i{k_{\min}}\) on \(i\ge k_{\min}\); the quotient is a linear combination of binomials \(\binom{i-k_{\min}}{k_\nu-k_{\min}}\) times constant factors, and its forward difference has at most \(m-1\) terms. For \(q>0\), successive intervals between alternating nonzero samples and the interval to the first zero furnish \(\lambda+1\) nonzero difference samples with alternating signs, and the difference has \(q-1\) consecutive zeros. Induction gives \(\lambda+q\le m-1\). For \(q=0,\lambda>0\), the \(\lambda\) intervals alone give \(\lambda-1\) changes, proving the same bound. The remaining cases, including \(m=1\), are immediate.

By Vandermonde, for \(0\le j\le w-1-d\),
\[
 \sum_a(V^{-1})_{a,d}\binom{r+j}{a-d}
 =\sum_{b=0}^j\binom jb\sum_a(V^{-1})_{a,d}\binom r{a-d-b}=1.
\]
Thus \(W_{d,r},\ldots,W_{d,r+w-2-d}\) are zero (empty block if \(d=w-1\)). There are \(m=w-\ell_d\) active binomials, giving the asserted bound.

For completeness the cofactor signs are strict. In any maximal minor formed by deleting one row and one column, the \(k\)-th retained start is \(k\) or \(k+1\), and the \(k\)-th retained endpoint is \(a_k\) or \(a_{k+1}\) (zero-based). Since \(j+1\le a_j\le r+j-1\), each displacement is between 0 and \(r\). The paths with heights \(\min(s_k+t,e_k)\) are vertex-disjoint (both lists strictly increase), so the LGV minor is positive. Consequently \((V^{-1})_{a_j,d}\) has sign \((-1)^{j+d}\); the first nonzero \(W\) is at \(i=a_{\ell_d}-d-1<r\), with the stated sign. For the last sign use the one-step Pascal bridge representation from the general-hole proof. The intermediate set is \([0,w]\setminus\{m\}\). Its row-replacement diagonal ratio is 1 for \(d<m\) and 0 for \(d\ge m\), by the two triangular blocks of the one-step matrix. The all-up intermediate set \(1,\ldots,w\) has strictly positive bridge count to \(A\) (again use disjoint paths with initial and final ordered heights and admissible displacements). Hence \(T_{d,r-1}>0\), and \(T_{d,r}=0\). This proves the lemma.

### Width-four consequence

From the [full four-hole proof](ramanujan-affine-width4-agent4.md), \(T_0\in[0,1]\), \(T_1\in[0,4]\), \(T_2\in[-2,6]\), \(T_3\in[-2,4]\). When \(\ell_d=0\), \(T_{d,0}=1\); always \(T_{d,r}=0\). The improved variation bound, by telescoping each monotone block of \(T\), is

| d | variation bounds for ell=0,1,...,d | uniform bound |
|---|---|---|
|0|1|1|
|1|7,4|7|
|2|17,14,6|17|
|3|19,16,10,4|19|

For example \(d=3,\ell=0\) permits four blocks with signs \(-,+,-,+\), so the total is at most \((4-1)+(4+2)+(4+2)+4=19\); fewer blocks cannot increase this upper bound. The other entries follow by the same endpoint telescoping with the above ranges. Thus \(\sum_{d,i}|W_{d,i}|\le44\), improving 73. For \(A=(2,3,4,5)\) or \((2,3,4,6)\), the values of \(\ell\) for \(d=1,2,3\) are \(0,1,2\), giving the bound 32. The stronger lemma itself applies to any width, including cases with \(\ell_d>0\).

## 3. Exact small-rank scalar budget for width four

Use the notation and decomposition of the earlier sharp-budget proof. Let \(D_0\) be the gamma minor, \(R_n=(x)_n\), \(U_j=R_j/j!\), and \(S=s+d\), \(n=r+S-1\), \(w^{(S)}=R_{n+1}/n!\). The coefficientwise positive part of the grouped residual costs, in units of \(D_0\), can be bounded by \(\sum_d C_d Z_{r,s+d}\), where \(C=(1,4,6,4)\) and
\[
 Z_{r,S}=\max_{v\ge2}
 \frac{\displaystyle
 \sum_{k=\max(1,S)}^{r-1}\sum_{b=1}^{r-2}
 \frac{\binom{\min(r-k,r-1-b)+k}{k+1}}
 {(b+1)\binom{r+S-1}{k}}([x^v](1-x)U_kU_b)_+}
 {[x^v]w^{(S)}}.
\]
Only degrees with positive numerator need be included; the zero case has value zero. To obtain this exact bound, sum the Abel difference with \(i=b+\delta\), \(1\le\delta\le\min(r-k,r-1-b)\); the hockey-stick identity yields the binomial in the numerator without the earlier relaxation to \(r/(k+1)\). Multiply by the positive polynomial \(D_0/w^{(S)}\) to compare in units of \(D_0\). The positive numerator is zero in degrees 0,1 and for \(v\ge12\) when \(r\le63\): the elementary-symmetric identity \(kE_k\le 2H_{r-2}E_{k-1}\) for the union of two reciprocal lists, and \(H_{63}<5\), imply this for \(k=v-2\). The displayed ratio is nonincreasing with \(S\): fewer \(k\) are included, the binomial denominator increases, and \(w^{(S+1)}=(1+x/(r+S))w^{(S)}\). Consequently for \(s<r\) a uniform bound is \(Z_*=\sum_{d=0}^3 C_d Z_{r,d}\); for \(s\ge r\) all residuals vanish.

For \(A\) other than the two compact exceptional sets, grouped coefficients are nonnegative by the width-four proof. At the two exceptional sets only \(i<r/16,k<3(r+s+2)/10\) may contribute additional negative-group cost. For \(n'=r+s+2\ge11\),
\[
 k+i-1<(29/80)n'-1\le(n'-3)/2,\qquad
 \binom{k+i-1}{k}/\binom{r+s+d-1}{k}\le2^{-k}.
\]
The negative-group Vandermonde convolution from the sharp-budget proof therefore bounds that additional cost by \(15rD_0/16\) (sum over \(k\ge1\) and positive \(i<r/16\)). This argument works already at \(r\ge9\).

The proper correction has multiplicities \(m_\ell=|\{a\in A:a>\ell\}|-|\{j\in[0,3]:j>\ell\}|\), with \(m_0=1\), \(0\le m_\ell\le4\), and \(\sum_\ell m_\ell\le4r-4\). The \(m_0\) term is paid by the reserved last derivative and, at zero shift, the separate constant term exactly as in the earlier sharp-budget proof. For \(s<r\), all other proper terms cost at most \(4r-5+4H_{r+1}\); for \(s\ge r\) at most \(4r-1\). For the two compact exceptions their sum of multiplicities for \(\ell\ge1\) is at most 8, giving cost at most 16 in both ranges.

The signed prefix cost is at most the variation times \(H_{r+1}+1\) for \(s<r\) and times \(H_{3r+2}+1\) for \(r\le s<3r\) (the second-index cutoff handles all \(s\ge3r\)). The diagonal surplus in the previous proof is \(r(r-1)/2-3\) in units of \(D_0\). Thus the following four costs suffice, in the order noncompact small/large shift, compact small/large shift:
\[
\begin{array}{l}
 Z_*+44(H_{r+1}+1)+4r-5+4H_{r+1},\\
 44(H_{3r+2}+1)+4r-1,\\
 Z_*+32(H_{r+1}+1)+16+15r/16,\\
 32(H_{3r+2}+1)+16.
\end{array}
\]
The [exact rational checker](../sims/ramanujan-affine-near-solid-budget-agent4.py) compares each to the surplus for every integer \(29\le r\le63\). To avoid expensive rational sums, if \(D_{k,b,v}=([x^v](1-x)R_k R_b)_+\), the scaled numerator is computed using the integer
\[
 \sum_{k,b}\binom{\min(r-k,r-1-b)+k}{k+1}(n-k)!\frac{r!}{(b+1)!}D_{k,b,v},
\]
and divided by \(r![x^v]R_{n+1}\). The elementary recurrence for \(R\) is exact and no rounded values enter the inequality. **All 140 comparisons PASS, minimum margin strictly greater than 14.**

## 4. Exhaustive near-solid polynomial certificates

The remaining finite range is checked by a faster exact integer evaluation of a normalized tangent polynomial, not by testing numerical positivity.

For \(M=s+([0,r+w-1]\setminus A)\), set \(L=s+r+w-1\), \(F_0=(r+w-1)!\), \(N=\sum_{m\in M}m+\binom r2\). The base gamma minor \(D_0\) is \(\prod_{m\in M} R_m\) times the positive Vandermonde on \(M\). Write \(D'_a=[a]D\) and
\[
 P_A(x)=F_0 R_L D'_a/D_0.
\]
The [consecutive-row interpolation identity](ramanujan-affine-consecutive-interpolation-agent42.md) and \(L_1(t^n)=nR_n+(1-x)R'_n-C_n\), \(C_n=\sum_{q=1}^n(q-1)!R_{n-q}\), give
\[
 \frac{P_A}{F_0}=N R_L+(1-x)\sum_{m\in M}\sum_{h=0}^{m-1}\frac{R_L}{x+h}
 -\sum_{q=1}^L (q-1)!\sum_{m\in M:m\ge q}L_m(q-x)R_{m-q}\frac{R_L}{R_m},
\]
where \(L_m(u)=\prod_{n\in M,n\ne m}(u-n)/(m-n)\). Each denominator \(\prod_{n\ne m}(m-n)\) divides \((m-s)!(L-m)!\), hence divides \(F_0\). The other divisions cancel present factors of \(R_L\). So \(P_A\) is an integer polynomial of degree at most \(L+r-2\) and nonnegativity of its coefficients implies the desired nonnegativity after multiplication by \(D_0/(F_0R_L)\).

The absolute coefficient sum of \(P_A\) is bounded by
\[
 H=F_0 L!\{rL(L+1)^{r-1}+3rL+r^2\}.
\]
Indeed each unscaled boundary term has absolute sum at most \(L!(L+1)^{r-1}\) since \((q-1)! R_{m-q}(1)\,R_L(1)/R_m(1)\le L!\) and each numerator factor of the Lagrange basis has absolute sum at most \(L+1\); the Lagrange denominator has magnitude at least 1. The proper terms contribute at most \(L!(3rL+r^2)\). With \(B=2^{\mathrm{bitlength}(H)+1}\), each coefficient has magnitude strictly less than \(B/2\). For \(Y=P_A(B)\), all coefficients are nonnegative iff \(Y\ge0\) and no base-\(B\) digit has its top bit set. In fact if the first negative coefficient is at degree \(j\), the digit at \(j\) is \(B+c_j>B/2\) (no borrow from lower degrees); if \(Y<0\), nonnegativity already fails. If all are nonnegative, ordinary digits are precisely the coefficients. Test all digit top bits by one integer mask through degree \(L+r-2\). This is an exact simultaneous coefficient check.

### Fast evaluation

Use \(F=(r-1)!\), the solid reference columns \(s+w,\ldots,s+w+r-1\), and its normalized tangent \(P_{\rm sol}=F R_L D'_{\rm sol}/D_{0,\rm sol}\), computed directly by the same interpolation formula. Define
\[
 A_b=F R_L\sum_{\ell=0}^{b-1}\frac{s+\ell+1}{x+s+\ell},
\]
and, with \(p_n^{(x+S)}\) the monic gamma Laguerre polynomial and \(C[t^j]=C_j\), precompute
\[
 K_{d,b}=\frac{F R_L}{R_{s+r+d}}
 \sum_{i=0}^{r-1}\binom{i}{b-d-1}\frac{(-1)^{r-i+1}}{i!}
 C[t^{s+d}p_r^{(x+s+d)}p_i^{(x+s+d+1)}].
\]
The earlier general-hole projection, using the explicit \(W_{d,i}\) from section 2, gives
\[
 P_A=\frac{F_0}{F}\left(P_{\rm sol}+\sum_{d=0}^{w-1}A_d-\sum_{a\in A}A_a+
 \frac{\sum_{d,j}(\operatorname{adj}V)_{j,d}K_{d,a_j}}{\det V}\right).
\]
At each fixed \(r,w,s\), the solid, proper and cross entries are independent of the actual hole set; each new set requires only \(w^2\) integer multiply-adds and exact division. Gamma Laguerre coefficients are evaluated via \([t^j]p_n^{(x+S)}=(-1)^{n-j}\binom nj R_{S+n}/R_{S+j}\). All computations use GMP integer arithmetic with exact division assertions. The determinant of \(V\) is positive by disjoint paths. The implementation also compares against the direct interpolation evaluation on the first, middle and last pattern at each shift.

### Coverage and replay

For width \(w\), each rank enumerates all \(\binom{r+w-2}{w}\) interior hole sets. If \(g=\min([1,r+w-1]\setminus A)\), there are \(\binom{r+w-2-g}{w-g+1}\) sets with this first gap. The universal second-index cutoff proves positivity whenever \(s+g\ge3r\) (in fact at a smaller index), so the checker explicitly covers every \(0\le s<3r-g\). All larger shifts are covered analytically. The counts can also be independently obtained by summing \(\binom{r+w-2-g}{w-g+1}(3r-g)\) over \(1\le g\le w+1\).

| width | ranks | shapes summed over ranks | exact polynomial sign tests | independent direct-evaluation diagnostics |
|---|---|---:|---:|---:|
|3|9..27|23,541|1,536,207|3,078|
|4|9..28|169,449|11,853,395|3,330|

Every test passed; total 13,389,602 polynomial certificates plus 6,408 direct checks. [C++ exact replay](../sims/ramanujan-affine-near-solid-agent4.cpp), compiled with assertions enabled:
```
g++ -O3 -std=c++17 ramanujan-affine-near-solid-agent4.cpp -lgmpxx -lgmp -o near_solid
./near_solid 3 9 27
./near_solid 4 9 25
./near_solid 4 26 28
python ramanujan-affine-near-solid-budget-agent4.py
```

Combining these finite certificates, the 29..63 scalar budgets, and the earlier unbounded-rank/shift and small-rank proofs establishes the theorem. No inference from sampled numerical values is used. The result is a computer-assisted partial theorem for the linear improper band, not the original full coefficientwise conjecture. Independent review of the analytic dependencies and exact checker remains necessary.
