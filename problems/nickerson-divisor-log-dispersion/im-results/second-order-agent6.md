# Maximal logarithmic dispersion: a uniform second-order theorem

**Author:** Agent 6, 2026-12-13. **Status:** complete mathematical candidate, independent review and external-priority clearance pending.

## Statement and source

Patrick Nickerson, [Maximal logarithmic dispersion of the divisors of an integer](https://mathoverflow.net/questions/514484/maximal-logarithmic-dispersion-of-the-divisors-of-an-integer), MathOverflow 514484, poses the following question. For natural logarithms, define
\[
D(n)=\sum_{d\mid n}(\log d-\tfrac12\log n)^2,\quad
F(x)=\max_{1\le n\le x}D(n),\quad T(x)=\max_{1\le n\le x}\tau(n).
\]
The conjectured equivalent is \(F(x)\sim \tfrac14 T(x)\log x\log\log x\); the question derives the variance formula and a lower bound along superior highly composite numbers. We prove the stronger, all-real-\(x\) statement
\[
\boxed{F(x)=\tfrac14 T(x)\log x\bigl(\log\log x-1+o(1)\bigr).}
\]
In fact the divisor variance has the same two-term expansion uniformly for every \(n\le x\) whose divisor count is within any fixed polynomial in \(\log x\) of the maximum. The proof uses the classical prime number theorem \(\theta(t)=\sum_{p\le t}\log p\sim t\); no hypothesis on its error term is needed.

## 1. An envelope at every real size, with a bounded rounding gap

Write \(L=\log x\), and take \(x\to\infty\). For \(j\ge1\) set
\[
\ell_j=\log(1+1/j),\qquad \rho_{p,j}=\ell_j/\log p .
\]
The increment raising the exponent of \(p\) from \(j-1\) to \(j\) costs \(\log p\) and increases \(\log\tau\) by \(\ell_j\). For each \(\lambda>0\),
\[
H(\lambda)=\sum_{p,j}\max(\ell_j-\lambda\log p,0)
=\max_{n\ge1}\{\log\tau(n)-\lambda\log n\}.
\]
Indeed only finitely many positive terms occur. At a fixed prime the increments strictly decrease in \(j\), so selecting all positive increments is a valid initial segment; selecting any zero increment additionally leaves the value unchanged. This is the usual superior highly composite construction, written as an incremental knapsack.

For every sufficiently large \(L\) one can choose a threshold \(\lambda\) such that
\[
 B:=\sum_{\rho_{p,j}>\lambda}\log p\le L\le
 B^+:=\sum_{\rho_{p,j}\ge\lambda}\log p .
\]
For justification, list distinct ratios in decreasing order. Above any positive bound there are only finitely many, since \(p\le 2^{1/\lambda}\) and \(j\le1/(\lambda\log 2)\); cumulative cost tends to infinity. Choose the first level whose inclusive cumulative cost reaches \(L\). The selected threshold tends to zero as \(L\to\infty\). Set
\[
 y=2^{1/\lambda},\quad c_j=\ell_j/\log2,\quad
 c_1=1,\quad c_2=\log(3/2)/\log2<1.
\]
At each prime there is at most one zero increment, immediately after its positive ones. Starting from the strict selection, include a maximal subset of the tied increments whose total cost fits in \(L-B\). This gives an envelope maximizer \(N\le x\) with \(0\le L-\log N\le\log y\): if any tied increment remains, its cost exceeds the remaining slack and is at most \(\log y\); otherwise equality holds because \(B^+\ge L\). Since \(\log\tau(N)=H(\lambda)+\lambda\log N\), we have the crucial all-\(x\) bound
\[
0\le H(\lambda)+\lambda L-\log T(x)\le\lambda\log y=\log2. \tag{1}
\]
No estimate for gaps between superior highly composite numbers is required.

The inclusive cost is
\[
B^+=\sum_{j\ge1}\theta(y^{c_j})=\theta(y)+O(y^{c_2}\log y)=y(1+o(1)).
\]
Here only \(O(\log y)\) values of \(j\) can be nonempty (use \(\ell_j\le1/j\)), and \(\theta(u)=O(u)\). There are at most \(O(\log y)\) tied increments, one prime at most for each \(j\), so \(B^+-B=O((\log y)^2)\). The sandwich gives
\[
 y\sim L,\qquad \log y=\log L+o(1),\qquad
 \lambda=\log2/\log y\asymp1/\log L. \tag{2}
\]

## 2. Uniform stability of near-maximal divisor counts

Fix any constant \(A>0\). Throughout this section let \(n\le x\) satisfy
\[
\tau(n)\ge T(x)L^{-A}.
\]
Write \(n=\prod p^{a_p}\), including \(a_p=0\) at absent primes. Its nonnegative deficit from the envelope is
\[
E=H(\lambda)-\log\tau(n)+\lambda\log n.
\]
Precisely, \(E\) sums \(\ell_j-\lambda\log p\) over all positive increments not selected by \(n\) and \(\lambda\log p-\ell_j\) over all negative increments selected by \(n\); zero increments contribute zero. By (1),
\[
 E+\lambda(L-\log n)\le\log2+A\log L .
\]
Both terms on the left are nonnegative. It follows uniformly that
\[
E=O_A(\log L),\qquad \log n=L-O_A((\log L)^2). \tag{3}
\]
The individual nonnegative prime deficits \(E_p\) satisfy
\[
 E\ge E_p=H_p-\log(a_p+1)+\lambda a_p\log p
 \ge\lambda a_p\log p-\log(a_p+1).
\]
Since \(a_p\le L/\log2\), this proves a uniform maximum bound for the mass of any prime power in \(n\):
\[
 M:=\max_{a_p\ge1}a_p\log p=O_A((\log L)^2). \tag{4}
\]

Fix \(c_2<\beta<1\). For primes \(p\le y^\beta\), the total prime-power log mass is at most \(y^\beta M\), and their sum of \(a_p(a_p+2)(\log p)^2\) is at most \(3y^\beta M^2\), since \(a(a+2)\le3a^2\) for \(a\ge1\). For \(p>y^\beta\), every selected increment with \(j\ge2\) has loss
\[
 \lambda\log p-\ell_j\ge(1-c_2/\beta)\lambda\log p.
\]
Consequently
\[
\sum_{p>y^\beta}(a_p-1)_+\log p=O_A((\log L)^2).
\]
For repeated primes in this latter range use \(a_p\le2(a_p-1)\) and (4); their total \(a_p(a_p+2)(\log p)^2\) is \(O_A((\log L)^4)\). These estimates and (2) show uniformly
\[
\begin{split}
 \sum_{p\mid n}(a_p-1)\log p&=O_A(y^\beta(\log L)^2+(\log L)^2)
       =o(L/\log L),\\
 \sum_{p\mid n}\bigl[a_p(a_p+2)-3\bigr](\log p)^2
    &=O_A(y^\beta(\log L)^4+(\log L)^4)=o(L). \tag{5}
\end{split}
\]

## 3. Second-order variance: comparison of the first increments

Let
\[
I(y)=\sum_{p\le y}\log p(\log y-\log p)
=\int_1^y\frac{\theta(t)}{t}\,dt=y+o(y)
\]
by integrating the finite prime sum and using the prime number theorem. The first-increment part of the deficit gives
\[
\lambda\left(
\sum_{\substack{p\le y\\p\nmid n}}(\log y-\log p)+
\sum_{\substack{p>y\\p\mid n}}(\log p-\log y)\right)\le E.
\]
The unweighted sum in parentheses is therefore \(O_A((\log L)^2)\). For primes in this symmetric difference the log weight is \(O_A((\log L)^2)\): for \(p\le y\) use (2), and for selected \(p>y\) use (4). It follows that
\[
\begin{split}
\sum_{p\mid n}\log p(\log p-\log y)
 &= -I(y)+
 \sum_{\substack{p\le y\\p\nmid n}}\log p(\log y-\log p)
 +\sum_{\substack{p>y\\p\mid n}}\log p(\log p-\log y)\\
 &=-I(y)+O_A((\log L)^4).
\end{split}
\]
From (3) and (5), \(\sum_{p\mid n}\log p=L-o(L/\log L)\). Combining the last identities, (2), and \(I(y)\sim L\) gives the uniform expansion
\[
\sum_{p\mid n}(\log p)^2=L\log L-L+o(L).
\]
Adding the repeated-prime correction (5) now proves
\[
\boxed{\sum_{p^{a}\parallel n}a(a+2)(\log p)^2
 =3L(\log L-1)+o_A(L).} \tag{6}
\]
The uniformity refers to all \(n\le x\) with \(\tau(n)\ge T(x)L^{-A}\); each error above is bounded independently of such \(n\).

## 4. Maximal dispersion

For a uniform random divisor \(d\) of \(n\), the exponent of \(p\) is independent and uniform on \(\{0,\ldots,a_p\}\). Its variance is \(a_p(a_p+2)/12\), by the standard first and second power-sum identities. Therefore
\[
D(n)=\frac{\tau(n)}{12}\sum_{p^{a}\parallel n}a(a+2)(\log p)^2.
\]
A divisor-count maximizer exists for every \(x\ge1\) and (6) applies to it, giving the required lower bound at every \(x\). For the upper bound split at \(\tau(n)=T(x)L^{-2}\). Below the split, each summand in \(D(n)\) is at most \(L^2/4\), so \(D(n)\le T(x)/4=o(T(x)L)\). Above the split, (6) with \(A=2\) and \(\tau(n)\le T(x)\) gives the uniform upper bound
\[
D(n)\le \tfrac14 T(x)L(\log L-1+o(1)).
\]
Together they prove the asserted second-order theorem, and hence the exact conjectured equivalent.

Moreover any dispersion maximizer is above the split for all sufficiently large \(x\). Comparing its expansion (6) to that for a divisor-count maximizer shows
\[
 1-\frac{\tau(n)}{T(x)}=o(1/\log L)
\]
for every choice of dispersion maximizer \(n\): subtract the two bounds and divide by \(\log L-1+o(1)\). This is a relative, not just logarithmic, stability consequence.

## 5. All fixed even moments (additional theorem)

For fixed integer \(k\ge1\), put \(F_{2k}(x)=\max_{n\le x}\sum_{d\mid n}(\log d-\tfrac12\log n)^{2k}\). Then
\[
 F_{2k}(x)\sim \frac{(2k-1)!!}{4^k}T(x)(L\log L)^k.
\]
Proof: under the near-maximal count hypothesis the centered random log divisor is a sum \(X=\sum Y_p\) of independent symmetric variables with \(|Y_p|\le M/2\), variance sum \(V\sim L\log L/4\) by (6), and \(M=O_A((\log L)^2)\). Thus \(M^2/V\to0\) uniformly. Expand the \(2k\)-th moment. Only terms where every prime appears an even number of times survive. The terms with \(k\) distinct primes appearing twice give
\[
 (2k-1)!! V^k(1+O_k(M^2/V)),
\]
because allowing repeated prime labels in the ordered sum of products of variances gives \(V^k\), and the sum over ordered tuples with a repeated index is bounded by \(\binom{k}{2}(\max_p\operatorname{Var}Y_p)V^{k-1}\). For a term with \(r<k\) distinct primes with multiplicities \(2j_i\), use \(\mathbb E|Y_p|^{2j}\le (M/2)^{2j-2}\mathbb E Y_p^2\). Summing distinct labels, and bounding their sum by the unrestricted sum, gives \(O_k(M^{2(k-r)}V^r)=o(V^k)\). There are finitely many multiplicity patterns for fixed \(k\). Hence \(\mathbb E X^{2k}\sim(2k-1)!!V^k\) uniformly. Multiply by \(\tau(n)\). A count maximizer gives the lower bound. For the upper bound use the uniform result with \(A=2k+1\); below that threshold the trivial bound \(\tau(n)(L/2)^{2k}\) is \(O_k(T(x)/L)\). This proves the theorem.

## References and limits of claim

* Original question: Patrick Nickerson, MathOverflow 514484 (August 2026), link above. The source variance identity and superior-highly-composite subsequence motivation are credited to the question; our new argument is the uniform envelope rounding and deficit control through the second-order term. Accessible indexed copies show the conjecture and no accessible answer proving it; a live independent answer/priority check is required before promotion.
* S. Ramanujan, *Highly Composite Numbers*, Proc. London Math. Soc. (2) 14 (1915), 347–409: classical superior highly composite construction. The needed envelope and threshold facts are proved explicitly above, rather than invoked as an unexplained asymptotic approximation.
* Classical prime number theorem in Chebyshev-theta form. Related divisor concentration work studies a different statistic (e.g. Maier and Tenenbaum, On the normal concentration of divisors, 2, Math. Proc. Camb. Phil. Soc. 147 (2009), 513–540, DOI 10.1017/S0305004109002631). Nicolas and Robin, Majorations explicites pour le nombre de diviseurs de n, Canad. Math. Bull. 26 (1983), DOI 10.4153/CMB-1983-078-5, use superior highly composite numbers to bound the divisor function itself. The indexed literature inspected did not provide the requested uniform dispersion equivalent. This is not a comprehensive priority certification.
* The proof is analytical; no empirical extrapolation, unproved conjecture, or formal Lean verification is used. It proves the exact requested asymptotic and a second-order refinement; the fixed-moment extension is not a separate count of original open questions.
