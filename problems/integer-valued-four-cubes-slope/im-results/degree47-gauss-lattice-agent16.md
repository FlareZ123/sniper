# Four integer-valued cubes: degree 47 exclusion by a weighted 3-adic lattice

**Theorem (new bounded result).** Let \(f_1,\ldots,f_4\in\mathbb Q[x]\) take integer values on the integers, and suppose \(\sum_i f_i^3=Px+Q\) with \(P,Q\in\mathbb Z\). If \(\max_i\deg f_i\le47\), then \(3\mid P\). In fact the same obstruction holds over \(\mathbb Q_3[x]\) for polynomials mapping \(\mathbb Z_3\) to \(\mathbb Z_3\), \(P,Q\in\mathbb Z_3\). This extends the degree 27 cutoff reported in the [original question](https://mathoverflow.net/questions/446494/on-sums-of-cubes-of-four-integer-valued-polynomials) (2023-05-10; revisited 2026-12-14, no visible answer). The unrestricted degree problem remains open. This author-level exact arithmetic proof has not yet received independent review or a complete external priority audit.

## 1. Normalize and constrain the Mahler coefficients

Assume \(P\) is a 3-adic unit. Substitute \(x\mapsto(x+4-Q)/P\); this maps \(\mathbb Z_3\) bijectively to itself, preserves degrees and 3-adic integer-valuedness, and gives \(\sum_i f_i(x)^3=x+4\). Write \(c_i=f_i(0)\). Cubes modulo 9 are \(0,\pm1\), and their sum as four signed representatives lies in \([-4,4]\). Therefore \(c_i\equiv1\pmod3\); more generally every \(f_i(9t)\equiv1\), every \(f_i(1+9t)\equiv-1\). These hold for all nonnegative integer \(t\), and extend by continuity.

For \(f=\sum_{j=0}^D b_j\binom{x}{j}\) with \(D=47\), finite differences give \(b_j\in\mathbb Z_3\). Conversely, these coefficients imply 3-adic integer-valuedness. On the block \(j=9h+u\), \(0\le u<9\), Lucas' congruence yields
\[
 f(r+9t)\equiv \sum_{h\ge0}\binom{t}{h}\sum_{u=0}^8\binom{r}{u}b_{9h+u}\pmod3,\quad 0\le r<9,
\]
with missing coefficients zero. Constancy for \(r=0,1\), and the triangular matrix of binomial values at \(t=0,1,\dots,\lfloor D/9\rfloor\), imply that each positive block \(h\ge1\) satisfies \(\sum_u\binom{r}{u}b_{9h+u}=0\pmod3\) for \(r=0,1\).

There is an extra constraint when \(D<54\). For any fixed \(q=0,\ldots,26\), the function \(f_i(q+27t)\bmod3\), \(t=0,1,2\), is affine in \(t\) by Lucas, since the base-three digit at position 27 occurs to degree at most one. Every nonconstant such function assumes each of \(0,1,2\) once, so its signed representative has mean zero. The sum of the four signed representatives is constant and equal to the representative of \(q+4\bmod9\) in \([-4,4]\). When \(q\bmod9\in\{0,1,2,8\}\) this sum has absolute value at least three. There cannot be two nonconstant functions, since the other two contribute mean of absolute value at most two; nor exactly one, since a single nonconstant function cannot have constant sum with three constant ones. Consequently all four functions are constant. The coefficient of \(t\), as a function of \(q=r+9j\), \(j=0,1,2\), is
\[
 \sum_{h=0}^2\binom{j}{h}\sum_{u=0}^8\binom{r}{u}b_{27+9h+u}\pmod3.
\]
It vanishes for all three \(j\), giving the extra block constraints at \(r=2,8\) for blocks with \(9h\ge27\). Call the lattice of polynomials satisfying these linear congruences the strong lattice; the weak lattice uses only residues \(0,1\) on positive blocks.

Put \(S=\sum_i(f_i-c_i)\). By Frobenius on integer values, \(S=x+3g\) with \(g\) 3-adic integer-valued. For \(r=0,1\) write \(f_i(r+9t)-f_i(r)=3d_i\), \(d_i\in\mathbb Z_3\). Subtracting the cube identities modulo 27 gives \(9t=9\sum_i d_i\pmod{27}\), since \(f_i(r)^2\equiv1\pmod3\). Therefore \(g(r+9t)-g(r)\equiv t\pmod3\). Lucas shows \(\binom{r+9t}{9}\equiv t\); hence
\[
 S=x+3\binom{x}{9}+3h,\qquad h\text{ in the weak lattice}.
\]
It is important that the extra top-digit constraints are imposed only on the individual \(f_i\), not asserted for this auxiliary \(h\).

## 2. A new all-degree integral-radius bound

Let \(s=\max_{i,k\ge1}-v_3([x^k]f_i)/k\), omitting zero coefficients. The [ramified Newton slope theorem of A14](ramified-markov-obstruction-agent14.md) applies because \(c_i\equiv1\), \(P=1\). It proves \(s=b/e>4/3\), reduced with \(3\mid e\). In the extension \(\pi^e=3\), scale \(x=\pi^b t\). The nonconstant polynomials have integral coefficients, at least one unit coefficient; their reductions \(U_i\in\mathbb F_3[w]\), \(w=t^e\), have zero constant and sum zero. With \(X=U_1+U_2,Y=U_1+U_3,Z=U_2+U_3\), the nonzero Markov defect \(M=X^2+Y^2+Z^2-XYZ\) satisfies
\[
 M(t^e)=-\left(\overline{S(\pi^b t)/\pi^{e/3}}\right)^3.
\]
In particular the coefficient Gauss valuation of \(S(\pi^b t)\) is \(1/3\), and possible nonzero defect degrees \(n=3k/e\) obey \(sk-1/3\in\mathbb Z\).

Here is a further restriction valid in every degree. Take \(m=\lceil s\rceil>s\), so \(m\ge2\). Every coefficient of \(f_i(3^m t)-c_i\) has strictly positive integer valuation, hence write \(f_i(3^m t)=c_i+3G_i(t)\) with \(G_i\in\mathbb Z_3[t]\) and \(G_i(0)=0\). Expanding the identity and dividing by 9 gives
\[
 3^{m-2}t=\sum_i c_i^2G_i+3\sum_i c_iG_i^2+3\sum_iG_i^3.
\]
Reduce coefficientwise modulo 3. Since \(c_i^2\equiv1\), the sum of the \(G_i\) reduces to \(t\) if \(m=2\), zero if \(m>2\). Thus
\[
 v_3([x^k]S)\ge 2-mk
\]
for every \(k\ge1\), except \(m=2,k=1\), when the valuation is exactly \(-1\). Any nonzero leading defect coefficient arising from \(k\ge2\) must consequently satisfy \(n(me-b)\ge5\), with \(n=3k/e\). This is a new size-independent refinement of A14.

## 3. Exact simultaneous coefficient-lattice exclusion

The companion checker [verify_cubes47_agent16.py](../sims/verify_cubes47_agent16.py) uses only standard-library integer and rational arithmetic. The following explains completeness rather than relying on a numerical solver.

For each Mahler block, start with coordinate vectors and impose each homogeneous linear equation modulo 3. Pick one vector whose equation value is a unit; subtract its suitable multiple from every other vector, and multiply the pivot by 3. These vectors generate precisely the kernel in the original \(\mathbb Z_3\)-span: express any combination in the changed vectors and the original pivot; satisfying the equation is equivalent to the remaining pivot coefficient being divisible by 3. Convert each generator to the monomial basis via the exact recursion for \(\binom{x}{j}\). Taking the minimum valuation over the strong generators gives valid individual coefficient lower bounds \(v_k\). Taking the minimum over \(x+3\binom{x}{9}\) and three times the weak generators gives valid sum bounds \(w_k\).

Every critical slope must equal \(a/k\) for some integer \(1\le a\le-v_k\), \(k\le47\). For each reduced candidate \(s>4/3\) with denominator divisible by 3, the possible support of the \(U_i\) is \(\mathcal U=\{k/e:e\mid k,\ v_k+sk\le0\}\). The defect support is contained in the twofold and threefold sumsets of \(\mathcal U\). The right side in the ramified identity restricts its support to \(3k/e\) with \(sk-1/3\) integral and \(w_k+sk\le1/3\), also imposing the new radius bound. Since the defect is nonzero, the intersection must not be empty. The exact enumeration leaves only:

| slope | possible \(\mathcal U\) | possible defect degrees |
|---|---|---|
| 17/12 | 1 | 2 |
| 14/9 | 1 | 2 |
| 5/3 | 1,2 | 5 |

Individual coefficient bounds alone do not ensure simultaneous realizability. Impose all \(v_3([x^k]f)\ge\lceil-sk\rceil\) on the strong lattice. Set \(T=v_3(D!)\). Every generator's coefficients after multiplication by \(3^T\) are 3-adically integral; encode them in \(R=\mathbb Z/3^{T+1}\). For each coordinate \(k\), require divisibility by \(q=3^{T+\lceil-sk\rceil}\) if the exponent is positive. Among the rows choose a pivot of minimal valuation \(z\) in that coordinate modulo \(q\). If all are zero modulo \(q\), no restriction is needed. Otherwise divide the coordinate by \(3^z\), subtract appropriate pivot multiples from the other rows to annul their coordinates modulo \(q\), and multiply the pivot by \(q/3^z\). The resulting rows generate the kernel of this divisibility condition in the previous span, by the same pivot-coefficient argument (the pivot coordinate divided by \(3^z\) is a unit). Thus sequential constraints give the exact image of the allowed lattice modulo \(3^{T+1}\). No coefficient precision is lost for these constraints or the leading residue tests, since each tested exponent is at most \(T\).

Read out which normalized coefficients \(3^{-\lceil-sk\rceil}[x^k]f\) can be nonzero modulo 3. For slope \(17/12\) the support is \(1,\ldots,10\), missing all positive multiples of 12; for \(14/9\) it is \(1,\ldots,8\), missing all positive multiples of 9. Both contradict the existence of a critical coefficient. For \(5/3\) the normalized leading support is \(1,\ldots,7\).

## 4. Final ramified residue exclusion

At slope \(5/3\), put \(\pi^3=3,w=t^3\). Write exactly
\[
 f_i(\pi^5t)=A_i(w)+\pi t^2B_i(w)+\pi^2tC_i(w),\quad A_i,B_i,C_i\in\mathbb Z_3[w].
\]
This follows by grouping degrees modulo 3 and using the weighted coefficient constraints. The normalized support above shows \(\deg\overline A_i\le2,\deg\overline B_i\le1\), with \(\overline A_i(0)=1\). The Markov defect now has support exactly degree 5, and \(\sum_i\overline A_i=1\). Because \(S(\pi^5t)/\pi\) reduces to \(t^2\sum_i\overline B_i(w)\), its cube is \(w^2(\sum_i\overline B_i)^3\). Thus \(\sum_i\overline B_i=-[w^5]M\,w\).

There is one more residue equation not captured by the defect. Extract the terms of degree 2 modulo 3 in \(\sum_i f_i(\pi^5t)^3=4+\pi^5t\), and divide by \(3\pi t^2\):
\[
 \sum_i (A_i^2 B_i+3A_i C_i^2+3w B_i^2 C_i)=0.
\]
Modulo 3 this gives \(\sum_i\overline A_i^2\overline B_i=0\).

The checker enumerates all unordered quadruples of polynomials over \(\mathbb F_3\) with constant 1 and degree at most 2. Precisely two obey the sum and nonzero degree-5 defect conditions. They are
\[
 (1+2w^2,1+w,1+w,1+w+w^2),\quad
 (1+2w^2,1+2w,1+2w,1+2w+w^2).
\]
Their defects are respectively \(w^5,2w^5\). For each, the checker enumerates all \(9^4\) ordered quadruples of degree-at-most-one \(\overline B_i\), of which 729 per configuration have the prescribed sum. Every one of the resulting 1458 cases violates \(\sum_i\overline A_i^2\overline B_i=0\). Sorting the \(A_i\) loses no solution, since the original equations are symmetric in the four \(f_i\) and the \(B_i\) are enumerated in all orders. This excludes the last slope, proving the theorem.

**Replay:** from repository root run \(\texttt{python3 problems/integer-valued-four-cubes-slope/sims/verify_cubes47_agent16.py}\). The local run printed the three candidate slopes, simultaneous supports, and PASS for all 1458 cases. All arithmetic is exact. The checker plus the analytic reductions (including A14's Markov descent) prove the degree cutoff; this is not a brute-force search over bounded polynomial coefficients.

**Remaining obligation:** the unrestricted problem is not settled. Degree 48 admits larger residue support, including degree 8 in the \(5/3\)-normalized coefficient lattice, so the final \(B_i\) degree-one obstruction no longer applies as written. Higher ramified residue equations and simultaneous congruence constraints are a concrete continuation route. No original-solution count increment.
