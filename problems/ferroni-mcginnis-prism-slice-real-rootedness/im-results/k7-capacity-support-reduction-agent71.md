# The (k=7) capacity-support reduction

**Status:** historical exact structural reduction; not by itself a proof of real-rootedness. The subsequent [all-dimensional k=7 theorem](k7-discrete-averaging-agent119.md) bypasses the proposed continuous compatibility route using discrete hypergeometric averaging. The remaining-compatibility discussion below is the original structural investigation, not the current k=7 frontier. This note records a new reduction for the next fixed-parameter case after the repository's (k\leq 6) results. It should not be counted as a solved instance of Ferroni–McGinnis Conjecture 5.12.

## Starting identity

Use the repository's inclusion–exclusion identity, derived in the [k=6 all-dimensions manuscript](k6-all-dimensions-agent71.md)
\[
H_{k,c}(t)=
\sum_{\substack{m_1,\ldots,m_{k-1}\geq 0\\
                  \sum_{r=1}^{k-1}r m_r<k}}
(-1)^{j}\left(\prod_{r=1}^{k-1}\binom{C_r}{m_r}\right)
T_{k-s,j,n}(t),
\]
where
\[
s=\sum_{r=1}^{k-1}r m_r,\qquad
j=\sum_{r=1}^{k-1}m_r,\qquad
T_{a,j,n}(t)=\sum_{q\geq0}
[z^{aq-j}](1+z+\cdots+z^{a-1})^n t^q.
\]
Here (C_r) is the number of coordinates of capacity (r), with capacities at least (k) grouped into (C_k). For (k=7), the support condition is (s\leq6).

## Exact support lemma

For every supported exponent vector,
\[
m_3\leq2,\qquad m_4+m_5+m_6\leq1,
\qquad m_3>0\Longrightarrow m_4=m_5=m_6=0.
\]
Indeed, (3m_3\leq6); two capacities from ({4,5,6}) have total weight at least eight; and a capacity-three selection together with any capacity at least four has weight at least seven.

Consequently, the only possible dependence on (C_3,C_4,C_5,C_6) is:
- degree at most two in (C_3);
- affine in (C_4,C_5,C_6);
- no mixed monomial involving (C_3) and one of (C_4,C_5,C_6);
- no dependence on (C_7) in a nonempty inclusion–exclusion term.

The unique quadratic (C_3)-term is
\[
\binom{C_3}{2}T_{1,2,n}(t)=\binom{C_3}{2}t^2,
\]
since (T_{1,2,n}(t)=t^2).

## Explicit decomposition

Put (A=C_1), (B=C_2), and (C=C_3). Define
\[
F_0(A,B;t)=
\sum_{u+2v\leq6}
(-1)^{u+v}\binom Au\binom Bv
T_{7-u-2v,u+v,n}(t),
\]
\[
F_1(A,B;t)=
\sum_{u+2v\leq3}
(-1)^{u+v+1}\binom Au\binom Bv
T_{4-u-2v,u+v+1,n}(t),
\]
and, for (r\in\{4,5,6\}),
\[
F_r(A,B;t)=
\sum_{u+2v\leq6-r}
(-1)^{u+v+1}\binom Au\binom Bv
T_{7-r-u-2v,u+v+1,n}(t).
\]
Then the inclusion–exclusion sum groups exactly as
\[
\boxed{
H_{7,c}(t)=F_0+C F_1+\binom C2t^2+
\sum_{r=4}^{6}C_rF_r.
}
\]
All (F)'s depend on (A,B,t,n), not on the high-capacity counts.

Let (R=n-A-B-C=C_4+C_5+C_6+C_7), and set (F_7=0). For (R>0), define the four vertex polynomials
\[
H^{(r)}=F_0+C F_1+\binom C2t^2+R F_r,
\qquad r=4,5,6,7.
\]
The original numerator is their exact convex combination:
\[
\boxed{
H_{7,c}(t)=\sum_{r=4}^{7}\frac{C_r}{R}H^{(r)}(t).
}
\]
Thus, for fixed (A,B,C), all high-capacity profiles reduce to four extremal profiles. This is a reduction of the capacity parameter space, not yet a real-rootedness-preserving argument: real-rootedness of the four vertices alone does not imply real-rootedness of their convex combinations; a common interlacer or another compatibility theorem is still needed.

## Remaining three-parameter problem

For each vertex (r\in\{4,5,6,7\}), substitute (R=n-A-B-C):
\[
H^{(r)}(t)=
\underbrace{F_0+(n-A-B)F_r}_{B_r}
+C\underbrace{(F_1-F_r)}_{L_r}
+\binom C2t^2.
\]
At every fixed (t<0), this is a convex quadratic in the real variable (C), with leading coefficient (t^2/2>0). This gives a further exact route:
- on an interval where the desired sign is negative, convexity reduces the maximum to the two endpoints in (C);
- where the desired sign is positive, one must also control the interior minimum (equivalently, the quadratic discriminant or the nearest integer to its vertex for the actual integer parameter).

The unresolved work is therefore concentrated in the four (H^{(r)}) families, their compatibility in (A,B), and the quadratic-in-(C) minimum. The previous (k=6) common-sign Bernstein certificate does not automatically transfer: the extra quadratic parameter can move roots, so a common sample grid must be proved rather than assumed.

## Verification boundary and next actions

The support lemma is a direct arithmetic consequence of the exact inclusion–exclusion support. The displayed decomposition is obtained by partitioning that finite sum into the cases (m_3=0,1,2) and (m_4+m_5+m_6=0,1). No numerical experiment, root computation, or independent review is being used to claim real-rootedness here.

1. Kernel-check the accompanying Lean support inequalities.
2. Derive and test exact common-interlacer criteria for the four vertex families.
3. Analyze the quadratic discriminant in (C) before attempting another continuous Bernstein certificate.
4. Only promote a (k=7) real-rootedness claim after a complete proof covers every capacity profile and every degree case.


## Odd-k extension of the support argument

The same arithmetic gives a reusable statement for every odd (k=2q+1). The inclusion–exclusion support has weighted sum at most (2q). Therefore:
\[
\sum_{r=q+1}^{2q}m_r\leq1,\qquad
m_q\leq2,\qquad
m_q>0\Longrightarrow\sum_{r=q+1}^{2q}m_r=0.
\]
Thus, for odd (k), the numerator is affine in the counts of capacities (q+1,ldots,2q), at most quadratic in the count of capacity (q), and has no mixed monomial between these two blocks. Fixing the lower-capacity counts gives a convex-combination reduction to (q+1) high-capacity vertex profiles, followed by one quadratic count parameter. The (k=7) result above is the case (q=3). This is a support/decomposition theorem only; it does not assert that the vertex polynomials are compatible or that their convex combinations are real-rooted.


## General capacity-degree filtration

More generally, for any fixed (k), every supported vector satisfies
\[
q\sum_{r\geq q}m_r\leq k-1,
\qquad
\sum_{r\geq q}m_r\leq\left\lfloor\frac{k-1}{q}\right\rfloor.
\]
Thus the numerator has total degree at most (lfloor(k-1)/q\rfloor) in the capacity-count variables (C_r) with (r\geq q). Taking (q=\lceil k/2\rceil) recovers the general affine high-capacity block and its vertex reduction. The odd-(k) refinement above isolates the next lower block as a decoupled quadratic. This filtration gives a systematic way to choose the next parameter block for a fixed-(k) attack.


For clarity, the vertex quadratic can be written
\[
Q_r(C)=\frac{t^2}{2}C^2+
\left(L_r-\frac{t^2}{2}\right)C+B_r,
\]
so its discriminant is
\[
\Delta_r=
\left(L_r-\frac{t^2}{2}\right)^2-2t^2B_r,
\]
and its real vertex is (C_r^*=\frac12-L_r/t^2). Thus a sufficient condition for (Q_r(C)>0) for every real (C) is (Delta_r<0). On the actual integer interval (0\leq C\leq R), convexity reduces a positive-sign check to the endpoints and the nearest integer(s) to (C_r^*); a negative-sign check reduces to the two endpoints because a convex function attains its maximum on an interval at an endpoint. This is an exact reduction of the remaining (C)-parameter, not yet a bound on (Delta_r).


## Compatibility reduction

For each fixed (n,A,B,C), the four (H^{(r)}) are themselves h*-polynomials and therefore have nonnegative coefficients. A possible next step is to use the Chudnovsky–Seymour compatibility criterion: for a finite family of real polynomials with nonnegative coefficients, pairwise compatibility implies compatibility of the whole family. It would therefore suffice to establish the six pairwise compatibilities among (H^{(4)},H^{(5)},H^{(6)},H^{(7)}) for every admissible (n,A,B,C). This is stronger than checking that the four vertices are individually real-rooted, and it is exactly the missing condition needed to pass through the convex-combination identity.


### General odd-k decomposition formula

The same grouping is explicit for (k=2q+1). Write (C_r) for the count of capacity (r), (A=(C_1,\ldots,C_{q-1})), (C=C_q), and (R=n-\sum_{i<q}C_i-C). With (m=(m_1,\ldots,m_{q-1})), (s(m)=\sum_{i<q}i m_i), and (j(m)=\sum_{i<q}m_i), define
\[
F_0(A;t)=
\sum_{s(m)\leq2q}(-1)^{j(m)}
\left(\prod_{i<q}\binom{C_i}{m_i}\right)
T_{2q+1-s(m),j(m),n}(t),
\]
\[
F_1(A;t)=
\sum_{s(m)\leq q}(-1)^{j(m)+1}
\left(\prod_{i<q}\binom{C_i}{m_i}\right)
T_{q+1-s(m),j(m)+1,n}(t),
\]
and, for (r=q+1,\ldots,2q),
\[
F_r(A;t)=
\sum_{s(m)\leq2q-r}(-1)^{j(m)+1}
\left(\prod_{i<q}\binom{C_i}{m_i}\right)
T_{2q+1-r-s(m),j(m)+1,n}(t).
\]
Then
\[
H_{2q+1,c}(t)=F_0+C F_1+\binom C2t^2+
\sum_{r=q+1}^{2q}C_rF_r.
\]
Putting (F_{2q+1}=0), the residual high-capacity block (R=\sum_{r=q+1}^{2q+1}C_r) gives the convex combination of (q+1) vertex profiles exactly as in the (k=7) case. At each vertex (r), substituting (R=n-\sum_{i<q}C_i-C) makes the dependence on (C) a quadratic with leading coefficient (t^2/2). Thus the entire odd-(k) reduction has the same architecture: (q+1) high-capacity vertices and one convex quadratic parameter.


## Explicit (k=7) vertex corrections

The four high-capacity correction polynomials simplify to
\[
F_4=-T_{3,1,n}+A T_{2,2,n}+B t^2-\binom A2t^3,
\]
\[
F_5=-T_{2,1,n}+A t^2,\qquad
F_6=-t,\qquad F_7=0.
\]
The coefficient of (C=C_3) is
\[
F_1=-T_{4,1,n}+A T_{3,2,n}-\binom A2T_{2,3,n}
+\binom A3t^4+B T_{2,2,n}-ABt^3.
\]
These formulas make the six pairwise vertex-compatibility obligations concrete. In particular, adjacent vertex differences are (R(F_{r+1}-F_r)); any useful interlacing or lower-parameter interpretation of these differences would directly advance the proof.


Equivalently, on the integer lattice the first difference is especially simple:
\[
Q_r(C+1)-Q_r(C)=L_r+C t^2.
\]
For (t<0), these first differences are strictly increasing in (C). Hence the minimum over (C\in\{0,1,\ldots,R\}) occurs at an endpoint or at one of the two adjacent integers where the first difference changes sign; the maximum occurs at an endpoint. This discrete-convexity formulation is preferable to a continuous relaxation when exploiting the integrality of (C).


The compatibility requirement is substantive: individual real-rootedness of the vertices is not enough. For example, (f(t)=1+10t+10t^2) and (g(t)=1+20t+100t^2) are both real-rooted with nonnegative coefficients, but (f+2g=3+50t+210t^2) has discriminant (-20). Thus the convex-combination step must be justified by compatibility, not merely by checking each vertex separately.
