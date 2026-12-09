# Exact eventual periods of mixed Bell numbers, at every integer modulus

Agent51, 2026-12-05. Author-level theorem and full mathematical argument; independent A/B review and scoped novelty unresolved. No verified-original increment is asserted.

## 1. Statement and source fidelity

Yaqubi and Mirzavaziri, *Arithmetic Properties of Mixed Stirling Numbers of the Second Kind*, [arXiv:2608.07293v1](https://arxiv.org/abs/2608.07293v1), §1 and §4, explicitly raise prime, prime-square and higher-power Touchard/Kummer-type congruences and periodicity for mixed Bell numbers. Their mixed Stirling count is
\[
S(n;(m,1^k))=\frac{(m+k)!}{m!}S(n,m+k)
\]
where the right-hand S is the ordinary Stirling number of the second kind. The inclusive sum over m>=0 used in §1 and the strict sum over m>=1 in §4 must be distinguished. Write
\[
H_k(n)=\sum_{j=0}^n\binom jkS(n,j)=[z^k]T_n(1+z),\qquad T_n(y)=\sum_{j=0}^nS(n,j)y^j,
\]
\[
A_k=k!H_k,\quad F_k(n)=k!S(n,k),\quad M_k=A_k-F_k,\quad
C_n=\sum_{k\ge1}A_k(n),\quad TB_n=\sum_{k\ge1}M_k(n),\quad F^+_n=\sum_{k\ge1}F_k(n).
\]
Thus A is the inclusive mixed Bell sequence, M is the strict mixed Bell sequence and TB is the strict total. The sums are finite for each n, with S(0,0)=1 and S(n,0)=0 for n>0. We also treat k=0 as a mathematical extension, and H_0 is the ordinary Bell sequence B. E denotes forward shift, and P_q(X)=product_{j=0}^{q-1}(X-j).

**Theorem 1 (all-modulus identities).** For every integer q>=2 and every k>=0, pointwise for all n>=0,
\[
P_q(E)A_k=A_k,\quad P_q(E)F_k=0,\quad
(P_q(E)-1)M_k=F_k,\quad P_q(E)M_k=A_k\pmod q.
\]
The same identities hold for C, F^+, TB. In particular P_q(E)(P_q(E)-1) annihilates M and TB. The inclusive sequences are purely periodic; strict sequences are eventually periodic. These are uniform integer-modulus Touchard-type identities, not just a finite collection of prime powers.

For a prime p, let b_p be the least ordinary Bell period modulo p. It is the multiplicative order of a root of X^p-X-1 in F_{p^p}, and divides (p^p-1)/(p-1). We do not assume equality with this classical upper bound. Let d=d_p(k)=floor(log_p k) for k>=1, and d_p(0)=0. Let o_p(k) be the lcm of the orders modulo p of all 1<=j<=k coprime to p, with empty lcm 1.

**Theorem 2 (exact least period of normalized inclusive mixed Bell numbers).** For every p, a>=1, k>=0, H_k is purely periodic modulo p^a, with least period
\[
h(p,a,k)=
\begin{cases}
 b_p p^{a-1+d},&p\text{ odd},\\
 3\cdot2^d,&p=2,\ a=1,\\
 3\cdot2^{a-1+\max(d,1)},&p=2,\ a\ge2.
\end{cases}
\]
In particular this describes all k, not just k<p. The ordinary Bell case k=0 agrees with classical results.

**Theorem 3 (exact least eventual periods and preperiods).** The normalized strict sequence H_k-S(n,k) modulo p^a has least eventual period o_p(k)h(p,a,k). For k>=1 put t=floor(k/p) and
\[
e=\max\{0\le m<a:p^m S(t+m,t)\not\equiv0\pmod{p^a}\}.
\]
Its least preperiod (the smallest starting index N>=0 of any periodic tail) is t+e+1; for k=0 it is 1. For A_k or M_k modulo p^a replace a by a-v_p(k!); if that precision is <=0 the sequence is identically zero, of period 1 and preperiod 0. For a general modulus, take the lcm of prime-power periods and maximum of preperiods.

For the total sequences C,TB the least periods are h(p,a,0) (pure) and (p-1)h(p,a,0) (eventual), respectively. The total TB has exact preperiod given by the following finite test, requiring at most a coefficients. Set q=p^a and
\[
R_n=(2^q-1)^{-1}\sum_{\substack{0\le j<q\\p\mid j}}2^{q-1-j}j^n-\mathbf1_{n=0}\pmod q,
\]
where 0^0=1. Its preperiod is 0 if all R_n vanish for 0<=n<a, otherwise 1+max{n<a:R_n nonzero}. In particular TB modulo an odd prime is purely periodic. Again CRT gives the exact answer at any modulus.

**Priority scope.** The same authors' subsequent [arXiv:2608.30097v1](https://arxiv.org/abs/2608.30097v1), *Prime and Touchard Congruences of Mixed-Type Bell Numbers* (August 31, 2026), addresses some of the original congruence direction and must be credited. Its abstract/indexed records were accessible; complete primary text was not accessible in the initial discovery session. This manuscript does not claim that all of the earlier open direction was still open, nor claim novelty for classical Bell/Stirling/Fubini period results. The exact normalized mixed least-period formula and strict preperiod are the specifically new-looking extensions. Bounded searches through December 5, 2026 found no exact match, but full follow-up comparison and two independent reviews are required before promotion. Classical Bell composite-period literature includes Lunnon–Pleasants–Stephens (1979); ordinary Stirling period work includes Nijenhuis–Wilf (1987), Kwong (1989), and Fubini congruences/periods have prior work including Poonen (1988).

## 2. Differential operators and Theorem 1

The exponential generating functions of A_k,F_k,M_k are respectively
\[
(e^x-1)^k\exp(e^x-1),\quad(e^x-1)^k,\quad(e^x-1)^k(\exp(e^x-1)-1).
\]
With y=e^x, differentiation corresponds to L=y(\partial_y+1) after extracting the common exponential factor, or D=y\partial_y without it. Thus A_k(n)=(L^n(y-1)^k)(1) and F_k(n)=(D^n(y-1)^k)(1). Work in the quotient (Z/q)[y]/(y^q-1), where both operators and evaluation y=1 descend (the derivative of y^q-1 is zero modulo q). On the basis 1,y,...,y^{q-1}, L sends y^j to jy^j+y^{j+1} with cyclic indices; D sends y^j to jy^j. The characteristic polynomials are P_q(X)-1 and P_q(X), respectively: the determinant for L has only the diagonal permutation and the full cyclic permutation. Cayley–Hamilton over a commutative ring proves the two identities for A,F and hence those for M. All k>=q terms in the totals vanish modulo q because q divides k!, so finite sums give the identities for C,F^+,TB. The L matrix is invertible, since its determinant is a unit. Finite orbits prove pure periodicity for A,C. The finite D orbits are eventually periodic. The same separation works at normalized precision p^a by using Q=p^{a+v_p(k!)} in the identities for A,F and cancelling k! modulo Q: P_Q(E)(H_k-S(n,k))=H_k modulo p^a.

For any sequence U, a polynomial in E preserves every eventual period from its starting index. Thus the strict sequence is periodic from N with period t if and only if both components are: apply P_q(E) (or P_Q(E) for normalized sequences) to recover the inclusive component, then subtract. Since the inclusive component is pure, its least period divides every eventual period (shift backwards by a sufficiently large multiple of its pure period). The least eventual strict period is the lcm of the component least periods, and its least preperiod is the preperiod of the other component.

## 3. Classical Bell and Charlier facts

Put r_j(n)=(d/dx)^n(e^{jx}\exp(e^x-1)) evaluated at x=0. Differentiation gives r_{j+1}=(E-j)r_j, r_0=B, so
\[
A_k=Q_k(E)B,\qquad
Q_k(X)=\sum_{j=0}^k(-1)^{k-j}\binom kj(X)_j,
\]
with falling factorial (X)_j; Q_k is monic of degree k.

For p prime, f(X)=X^p-X-1 is irreducible over F_p: for a root theta, theta^{p^i}=theta+i, so its Frobenius orbit has length p. From Theorem 1, f annihilates B modulo p; since B_0=1 and f irreducible, f is the minimal polynomial of the shift on the span generated by B. The order b_p of theta is exactly the least period. Its norm is product_i(theta+i)=theta^p-theta=1, so b_p divides N_p=(p^p-1)/(p-1), which is coprime to p and p-1. In particular b_2=3.

For k<p, Q_k is coprime to f modulo p. At any precision p^a the annihilator of B from Theorem 1 reduces modulo p to f^{p^{a-1}} (each residue occurs p^{a-1} times in P_{p^a}, and Frobenius). Thus Q_k(E) is invertible on this cyclic module: Bezout modulo p gives an inverse up to a multiple of p, and a finite geometric sum removes that error modulo p^a. Consequently A_k and B, and also H_k and B since k! is a unit, have the same least period at every precision.

## 4. Normal ordering, mod-p minimal polynomial, and matrix estimates

Now put z=y-1 and regard L=(1+z)(\partial_z+1) as an operator on integer polynomials in z. The Stirling recurrence gives T_n(1+z)=L^n1. Coefficients of z^k are H_k(n). The normal ordering identity
\[
P_m(L)=y^m(\partial_y+1)^m
\]
holds over Z by induction: (L-m)y^m(\partial_y+1)^m=y^{m+1}(\partial_y+1)^{m+1}. For j>=1 the integer polynomial derivative \partial_y^j takes values divisible by j!, and binom(m,j)j! is divisible by m. Therefore P_m(L) is multiplication by y^m modulo m.

In particular f(L) is multiplication by z^p modulo p. Thus
\[
f(E)H_k=H_{k-p}\pmod p
\]
where negative indices give zero. Its minimal polynomial is exactly f^u with u=floor(k/p)+1: the u-th iterate vanishes; the (u-1)-st gives H_{k mod p}, nonzero at n=k mod p. Since f is separable, f^u divides X^t-1 exactly when b_p divides t and p^{v_p(t)}>=u. This proves the claimed mod-p period b_p p^d.

For s>=0 define A_s=L^{b_p p^s}-I (operator notation in §§4–7, distinct from sequence A_k in §1). Let matrix entries in the monomial basis be [i,j], with row i output and column j input. Two facts:

* Write X^{b_p}-1=fG modulo p with f not dividing G. Then A_s=z^{p^{s+1}}G(L)^{p^s} modulo p. L preserves every ideal (z^{m p^{s+1}}) in characteristic p, so modulo p an entry can be nonzero only if floor(i/p^{s+1})>floor(j/p^{s+1}). This is strict block raising.
* For i<j, every path in L^t from degree j to degree i crosses each downward edge h->h-1, i<h<=j, whose coefficient is h. Hence every such entry of A_s is divisible by j!/i!. In blocks of length B=p^s, any downward jump crossing h blocks is divisible by p^{sh}, since it crosses at least h multiples of B.

All products used below are finite on each input polynomial, since L and its powers send finite polynomials to finite polynomials. Row divisibility means divisibility of every column entry, not only the value on 1.

Let level r=d+1, so p^{r-1}<=k<p^r when k>=1, and assign k=0 to r=1. Except for p=2, r<=2, we will prove the following row and exact-sequence estimates:
\[
v_p(A_s[i,j])\ge s-r+2\quad(i<p^r,\text{ every }j,\ s\ge r-1),
\tag{4.1}
\]
and for k in level r the minimum over n>=0 of v_p([z^k]A_s L^n1) is exactly s-r+2. The convention for a zero entry is infinite valuation. Given these facts, the candidate period modulo p^a is b_p p^{r+a-2}. For a>=2 the previous p-divided candidate has valuation exactly a-1 on some sequence difference, so fails. Since the least period divides any pure period and is divisible by the mod-p least period, this proves minimality. The exceptional 2-adic low levels will have their own estimates.

## 5. The first lift for higher levels

Take odd p with r>=2, or p=2 with r>=3. Let M=p^r and q_0=p^{r-1}. In Z[X] modulo p^2,
\[
P_M(X)=\prod_{t=0}^{q_0-1}P_p(X-pt)
\equiv P_p(X)^{q_0}
\equiv (X^p-X)^{q_0}.
\]
Indeed the linear-in-p term is proportional to p times sum_{t=0}^{q_0-1}t, divisible by p^2 in these ranges; products of two such terms vanish. The second congruence follows from q_0 divisible by p and P_p(X)=X^p-X modulo p.

By normal ordering (M divisible by p^2), (1+f(L))^{q_0} is multiplication by (1+z)^M modulo p^2. For 0<j<p^h, the valuation of binom(p^h,j) is h-v_p(j): write it as (p^h/j)binom(p^h-1,j-1), the latter factor a unit by its coefficients modulo p. The only internal terms possibly nonzero modulo p^2 are j=l p^{h-1}, 1<=l<p, and binom(p^h,l p^{h-1})/p equals c_l=(-1)^{l-1}/l modulo p (same binomial factor, or (1+x)^{p^h-1} mod p). In the two expansions these internal terms cancel, since f(L) acts as multiplication by z^p modulo p. Hence
\[
f(L)^{q_0}\equiv z^M\pmod {p^2}.
\]
Lift X^{b_p}-1=fG+pR over the integers. Raising to q_0 kills all pR terms modulo p^2, so A_0^{q_0}=z^M G(L)^{q_0} modulo p^2. Its rows below M vanish. Expanding A_{r-1}=(I+A_0)^{q_0}-I gives, on those rows,
\[
A_{r-1}/p\equiv\sum_{l=1}^{p-1} c_l A_0^{l p^{r-2}}\pmod p .
\tag{5.1}
\]
Here row quotient is well-defined because all entries are divisible by p, and the polynomial on the right is interpreted modulo p. Its exact f-adic valuation as a polynomial in L is p^{r-2}: c_1=1 and G is coprime to f. Since floor(k/p)+1>p^{r-2} in level r, it does not annihilate the scalar H_k modulo p, by §4. Applying (5.1) to L^n1 proves that some sequence difference has valuation exactly 1, along with the required lower bound for all rows. This establishes (4.1) and exactness at s=r-1.

## 6. Odd-prime propagation of the row estimates

Suppose p>=3, s>=2 and s>=r. Write A=A_{s-1} and a_0=s-r+2>=2. By induction rows i<p^r of A are divisible by p^{a_0-1}. Use blocks of length B=p^s; the target row is in block zero. For A^2 consider intermediate j. If j<B then A[j,*] is divisible by p, using strict block raising modulo p. If j>=B the final A[i,j] is divisible by p^s by the factorial gap. This suffices for r>=2 since a_0<=s. For r=1 the factorial gap is at least v_p((p^s)!)-v_p((p-1)!)=(p^s-1)/(p-1)>=s+1=a_0. Thus rows of A^2, and of every A^j for j>=2, are divisible by p^{a_0}.

For A^p inspect a path of p matrix entries ending at row i<p^r. If there are no downward block moves then, because the path ends in block zero, all moves stay in block zero. The final row factor contributes a_0-1 and each of the other p-1 factors contributes at least one, yielding a_0+p-2>=a_0+1. If the total downward block distance is h>=1, its cost is at least sh, and the total upward distance is at most h. For r>=3 this already gives s>=a_0+1. For r=2, h>=2 suffices; if h=1 there is one down, at most one up, and at least one horizontal step (p>=3), adding one to give s+1=a_0+1. For r=1, h>=2 suffices because s>=2. When h=1, if the final step is down its factorial gap is at least (p^s-1)/(p-1)>=s+2; otherwise it is horizontal in block zero and contributes a_0-1=s in addition to the earlier downward cost s. These bounds prove divisibility by p^{a_0+1} for rows of A^p.

Consequently
\[
A_s=(I+A)^p-I\equiv p A\pmod{p^{a_0+1}}
\tag{6.1}
\]
on all the low rows: the middle binomial coefficients contribute p, and the final A^p term has just been bounded. This increments the row valuation lower bound and increments the exact scalar minimum from a_0-1 to a_0, as required.

It remains to start r=1. At s=0 all rows i<p of A_0 are divisible by p by strict block raising. If B had period b_p modulo p^2, then A_k=Q_k(E)B at k=p and cancellation of p! would imply that H_p modulo p had period b_p, contradicting §4. Thus B attains valuation exactly 1, and so do all H_k for k<p by the Charlier equivalence of §3. At s=1, rows i<p of A_0^p are divisible by p^2: use blocks of length p, with no down giving p horizontal factors; total downward distance >=2 giving two factors of p; or distance one giving at least one horizontal factor in addition to the single downward cost. Rows of the intermediate binomial terms already contribute p^2. Therefore A_1 low rows are divisible by p^2. If B had period b_p p modulo p^3, cancellation of p! would imply that H_p modulo p^2 had that period, contradicting the higher-level r=2 base in §5. Exactness for all k<p again follows from Charlier. Equation (6.1) now propagates every odd-prime level, completing that case.

## 7. The prime 2

For r>=3, §5 supplies the base s=r-1. To take the first lift s=r, work modulo 8 in the quotient by z^{2^r}; L preserves the defining ideal because its boundary derivative coefficient 2^r is divisible by 8. In the finite matrix quotient A_{r-1} is even. By (5.1), A_{r-1}/2 modulo 2 is A_0^{2^{r-2}}, whose square is zero there by strict block raising (or multiplication by z^{2^r} times a polynomial in L). Hence A_{r-1}^2 has low rows divisible by 8, including for every original input since the quotient is stable. A_r=2A_{r-1}+A_{r-1}^2 has low rows divisible by 4 and exact scalar valuation 2.

For s>=r+1 and r>=3, put A=A_{s-1}, a_0=s-r+2>=3. In A^2, split intermediate j into three ranges. If j<2^{s-1}, then A[j,*] is divisible by 4 from the already-established first lift for level s-1 (which is >=3), and A[i,j] is divisible by 2^{a_0-1}. If 2^{s-1}<=j<2^s, then A[j,*] is even by strict block raising, and the factorial gap in A[i,j] contributes at least s-1>=a_0 since i<2^r<=2^{s-1}. If j>=2^s, that gap contributes at least s>=a_0+1. Thus A^2 low rows vanish modulo 2^{a_0+1}, and A_s=2A+A^2 is congruent to 2A on them. This increments the exact scalar valuation. The use of level s-1 is noncircular: its first lift is established independently for every level >=3. This proves (4.1) for all these levels.

For k<4 the initial behavior differs. The following exact integer matrices give the first four rows of A_s modulo 2^{s+1}, for s=1,2,3. We use the finite quotient by z^q at modulus q, valid because the boundary derivative coefficient q is zero modulo q. The matrix L acts by
\[
(Lv)_i=(i+1)v_i+v_{i-1}+(i+1)v_{i+1}
\]
with missing coordinates zero. The displayed rows are coefficients of L^{3*2^s}-I, calculated by iteration:

    q=4: [[2,2,0,0],[2,0,0,0],[0,2,2,2],[0,0,2,0]]
    q=8: [[4,0,0,0],[0,4,0,0],[4,0,4,0],[0,4,0,4]], padded by zero columns to 8
    q=16: [[8,0,0,0],[0,8,0,0],[8,0,8,0],[0,8,0,8]], padded by zero columns to 16.

For k=0,1,2,3, respectively the witness n=(0,0,1,2) at q=4 and n=(0,1,0,1) at q=8 and 16 gives exact difference 2,4,8 respectively. These six equalities are proved by kernel-checked Lean decide, see [MixedBellTwoAdicBase.lean](../sims/MixedBellTwoAdicBase.lean). They establish uniform row divisibility by 2^s and exact sequence minimum s for s=1,2,3. For s>=4 use induction, target i<4 and A=A_{s-1}. If j<2^{s-1}, the other row is divisible by 4 by the higher-level first lift, hence A[i,j]A[j,*] is divisible by 2^{s+1}. For 2^{s-1}<=j<2^s the factorial gap is at least 2^{s-1}-2>=s, and the other row is even; for j>=2^s the gap is at least 2^s-2>=s+1. Thus A_s=2A+A^2 equals 2A modulo 2^{s+1} in these low rows, and exactness propagates. Modulo 2 the periods are 3 for k=0,1 and 6 for k=2,3. Modulo 2^a, a>=2, all four have least period 3*2^a, since s=a is sufficient and s=a-1 fails. Together with the higher levels this proves precisely Theorem 2.

## 8. Stirling component, separation, and exact preperiod

The ordinary generating function (OGF) of S(n,k) is
\[
\sum_{n\ge0}S(n,k)x^n=x^k\prod_{j=1}^k(1-jx)^{-1}.
\]
It follows from the usual recurrence. Over Z/p^a split the denominator into U(x)=product_{1<=j<=k,p not dividing j}(1-jx) and V(x)=product_{1<=j<=k,p dividing j}(1-jx). The inverse of V is polynomial modulo p^a because all its nonconstant factors have coefficients divisible by p. More explicitly
\[
V^{-1}=\sum_{m=0}^{a-1}p^m S(t+m,t)x^m,\quad t=\lfloor k/p\rfloor.
\]
This follows from the same OGF with k=t and argument px, dividing by (px)^t as a formal integer-series identity before reduction. In particular its degree is e as defined in the theorem, with nonzero leading coefficient.

The leading coefficient of U is a unit and deg U=k-t. Polynomial division of x^k V^{-1} by U yields polynomial part of degree exactly t+e (nonzero leading coefficient) and a proper rational remainder. The latter is purely periodic: its denominator is monic up to a unit, has constant coefficient 1, and its shift recurrence on finitely many states is reversible. If U=1 the remainder is zero. The polynomial part gives a finitely supported sequence whose last nonzero index is t+e. Its exact preperiod is one larger than that index, since a finite-support sequence periodic on a tail must vanish throughout that tail. Subtracting the purely periodic remainder proves this preperiod for S, including k=0 (where t=e=0).

For its least eventual period, modulo p each nonzero residue among j occurs with multiplicity at most ceil(k/p)<=p^d (for k=0 the denominator is 1). Consequently U divides 1-x^{o_p(k)p^d} modulo p. In the quotient by U the corresponding power of x equals 1 modulo p, and raising to p^{a-1} makes it 1 modulo p^a by binomial expansion. Thus U divides 1-x^{o_p(k)p^{a-1+d}} modulo p^a; the proper rational remainder has pure period dividing this exponent. For the reverse prime-to-p bound, modulo p V=1 and x^k is coprime to U. Any eventual period t_0 entails that (1-x^{t_0})x^k/U is a polynomial; so every root of U is a root of 1-x^{t_0}, giving o_p(k) dividing t_0. Therefore the prime-to-p part of the least eventual Stirling period is exactly o_p(k), and its p-part divides p^{a-1+d}. Since o_p(k) divides p-1 and is coprime to b_p, the lcm with Theorem 2's inclusive period is exactly o_p(k)h(p,a,k). The separation identity in §2 proves both the strict period and strict preperiod. Scaling by k! and CRT prove the stated arbitrary-modulus assertions. No assertion about a stronger formula for the Stirling period's own p-part is needed.

## 9. Total sequences

At modulus q=p^a, C is R(E)B with R=sum_{k=1}^{q-1}Q_k, by truncation. For k>=p, Q_k is divisible by f modulo p since Q_k(E)B=A_k=0 modulo p and f is the minimal polynomial. Thus R modulo f is represented by the monic degree p-1 polynomial sum_{k=1}^{p-1}Q_k, hence is coprime to f. By the same Bezout lifting as §3, the least period of C is exactly the ordinary Bell period h(p,a,0).

The eventual period of F^+ divides the exponent of the group of units modulo p^a, hence divides (p-1)p^{a-1}: modulo q, it is a linear combination of j^n because F_k(n)=sum_{j=0}^k(-1)^{k-j}binom(k,j)j^n and k>=q vanishes. Nonunits give transient terms vanishing for n>=a. Modulo an odd p the coefficient polynomial in y for F^+ is
\[
\sum_{k=1}^{p-1}(y-1)^k=\frac{y^p-2}{y-2}-1
=\sum_{j=0}^{p-1}2^{p-1-j}y^j-1.
\]
Every coefficient at a nonzero residue j is nonzero. The sequences j^n for distinct nonzero j are linearly independent on every tail (Vandermonde determinant at consecutive n). Thus every eventual period is divisible by each order of j, hence by p-1. For p=2 the prime-to-p condition is trivial. Applying separation with C proves the exact total strict period (p-1)h(p,a,0).

Finally F_n=F^+_n+1_{n=0} (ordinary ordered Bell/Fubini numbers) has EGF 1/(2-e^x). The finite sum
\[
G_n=(2^q-1)^{-1}\sum_{j=0}^{q-1}2^{q-1-j}j^n\pmod q
\]
agrees with F_n for every n: denominator is a unit, G_0=1, and 2G_n-sum_{i=0}^n binom(n,i)G_i=1_{n=0} by telescoping the weights and using (j+1)^n for the inner binomial sum, with q^n=0 modulo q for n>0. This is the defining recurrence from the EGF, with coefficient of G_n equal to one. The unit-j terms are purely periodic; the nonunit terms after subtracting 1_{n=0} are precisely R_n supported on n<a. The finite-support argument in §8 proves the preperiod formula. For a=1 and odd p, R_0=2^{p-1}/(2^p-1)-1=0 modulo p. This completes Theorem 3.

## 10. Formalization and evidence

[MixedBellRecurrence.lean](../sims/MixedBellRecurrence.lean), immutable blob 77ce06bed82f70b6b320afb5fd4389466a995ca1, Lean 4.36.0-rc2 with Std only, checked theorems literal_strict_congruence and literal_total_congruence. Its integer sequence definitions, repeated forward differences, weighted Stirling-sum bridge (falling factorial/choose and Stirling recurrence), and factorial truncation represent the literal source definitions, including m>=1 and k>=1 for the total. Both final declarations report axioms [propext, Quot.sound], no sorry. It proves the universal congruences for the strict and total sequences rather than assuming the EGF bridge. The exact period proof in §§3–9 remains analytic.

[MixedBellTwoAdicBase.lean](../sims/MixedBellTwoAdicBase.lean), blob de639dd883bc3c6662c2c1e6d99787a3f563bf3d, same Lean toolchain, proves the three finite matrix and three scalar witness equalities in §7 with decide (not native_decide), each axiom report [propext]. The analytic boundary-quotient identification and subsequent lifting are proved in this manuscript, not yet formalized in Lean. The local matrix experiments also agreed with the inclusive period formula for p=2,a=1..6; p=3,a=1..3; p=5,a=1..2 on finite coordinate ranges. These checks are diagnostic, not a substitute for the universal proof.

Independent reviewers should specifically challenge §5's p^2 normal-ordering cancellation, §6's every-column block-path bounds, the 2-adic first lift and exceptional cases, and §8's exact preperiod argument, and compare the full follow-up arXiv:2608.30097v1 before assessing novelty. No additional original solution has been counted.
