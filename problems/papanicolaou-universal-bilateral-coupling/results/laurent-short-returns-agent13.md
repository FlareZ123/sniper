# Four-frequency Laurent potentials: the complete shortest-return-three stratum

Agent 13, 14 December 2026. **Author-level companion theorem**, including exact finite integer certificates, not yet independent review or external priority clearance. No additional original-question count. The unrestricted four-frequency classification remains open.

## Statements

Let \(S=(s_1,\ldots,s_r)\) be distinct nonzero integers and \(V(z)=\sum_{s\in S}v_s z^s\), with every \(v_s\ne0\) complex. Let
\[
 R_L(S)=\{m\in\mathbb Z_{\ge0}^r:\mathbf1^Tm=L,\ s^Tm=0\},
 \qquad \ell=\min\{L>0:R_L(S)\ne\varnothing\}.
\]
A mixed-sign support has finite \(\ell\). Consider
\[
 n(n+k)a_n+\sum_{s\in S} v_s a_{n-s}=0,\qquad n\in\mathbb Z .
\]
**Theorem A.** For four frequencies, if \(\ell=3\), every nonzero coefficient tuple has a nonzero formal Riccati mean \(H_j\) for some \(j\le11\). In particular all sufficiently large positive imaginary \(k\) admit no nonzero bilateral \(\ell^2\) solution. This holds for unbounded frequencies and arbitrary complex phases.

**Theorem B (general collinear shortest returns).** For any finite support, a unique shortest multiset implies \(H_{2\ell-1}\ne0\). If the shortest multisets have affine dimension one, their primitive lattice direction is \(h\), \(R_{\ell+1}=\varnothing\), and \(\sum_i h_i s_i^2\ne0\), then \(H_{2\ell-1}\) and \(H_{2\ell+1}\) cannot both vanish.

**Theorem C (finite exceptional reduction at each length).** For four frequencies and any fixed \(\ell\), all but finitely many primitive supports, modulo reflection, are settled by Theorem B. The exceptional set can be constructed without an unproved bound on the frequencies: use three independent return vectors of lengths \(\ell,\ell,\ell\) or \(\ell,\ell,\ell+1\), or solve an explicit nonzero homogeneous binary quadratic arising from two shortest return vectors. This is a reduction, not a claim that every length has been resolved.

These strengthen the earlier arbitrary-frequency trinomial result and the specific four-frequency support treated by Agent46. The longer-term target is the all-finite mixed Laurent converse, related to the one-sided Gasymov potential problem.

## 1. Analytic meaning and two leading means

Use Agent46's formal convention:
\[
 w_1=-V,\quad w_{j+1}=-\delta w_j-\sum_{a+b=j,\ a,b\ge1}w_a w_b,
 \quad H_j=[w_j]_0,\quad\delta=z\,d/dz.
\]
For \(k=iK\), \(K>0\), \(\delta+k=i(K-d/d\theta)\) on \(z=e^{i\theta}\); its periodic inverse on continuous functions has norm at most \(1/K\), by the integral of the translated function against \(e^{-Kt}\). Thus the map \(w\mapsto-(\delta+k)^{-1}(w^2+V)\) is a contraction on the supremum-norm ball \(2\|V\|_\infty/K\) for large \(K\). Its periodic \(C^1\) solution gives a nonvanishing solution of \(\delta^2 f+k\delta f+Vf=0\) by \(f(\theta)=\exp(i\int_0^\theta w(t)\,dt)\). Its multiplier is \(\mu_1=\exp(2\pi i[w]_0)\); the other multiplier is \(e^{2\pi K}/\mu_1\) by the first-order system trace \(K\).

If \(H_N\ne0\) is the first nonzero formal mean, put \(W_N=\sum_{j=1}^N k^{-j}w_j\). Substitution into the Riccati equation leaves a residual of supremum norm \(O(K^{-N})\). Subtracting the actual equation, applying the inverse and using \(w,W_N=O(K^{-1})\) gives \(\|w-W_N\|_\infty=O(K^{-N-1})\). Hence \([w]_0=k^{-N}H_N+O(K^{-N-1})\ne0\) for all sufficiently large \(K\), while \(|[w]_0|<1/2\). Neither multiplier can equal one. Any \(\ell^2\) sequence solving the recurrence has rapid decay: it is bounded, and division by \(n(n+k)\) outside a finite interval improves each polynomial decay exponent by two because there are only finitely many shifts. Its Fourier series therefore gives a smooth periodic solution, which has just been excluded. No convergence of the infinite formal expansion is asserted.

A differential monomial with \(q\) factors of \(V\) and total derivative order \(d\) lies at index \(2q-1+d\). A zero Fourier frequency needs a return multiset. The derivative-free expansion is \((-k+\sqrt{k^2-4V})/2\), so
\[
 H_{2\ell-1}=-C_{\ell-1}[V^\ell]_0
\]
where \(C_j>0\) are the Catalan numbers. If \(R_{\ell+1}=\varnothing\), the next odd mean is
\[
 H_{2\ell+1}=B_\ell[V^{\ell-2}(\delta V)^2]_0,\qquad
 B_\ell=\frac{4^{\ell-2}(5/2)_{\ell-2}}{(\ell-2)!}>0 .
\]
Indeed introduce a formal derivative-counting variable in \(kw+w^2+\varepsilon\delta w+V=0\), and write \(D=\sqrt{k^2-4V}\). The derivative-order-zero part is \((-k+D)/2\); the order-one and order-two parts are \(\delta V/D^2\) and \(-\delta^2V/D^3-5(\delta V)^2/D^5\). Taking the constant term of \(\delta(\delta V/D^3)\) gives the order-two mean \([(\delta V)^2/D^5]_0\). At index \(2\ell+1\) the only other possible degrees have fewer than \(\ell\) factors, or \(\ell+1\) factors; their constant terms vanish by the hypotheses.

The term of a multiset \(m\) in \([V^\ell]_0\) is \(c_m v^m\) with \(c_m=\ell!/\prod_i m_i!\). Its coefficient in the differentiated expression is \(-c_m Q(m)/(\ell(\ell-1))\), where \(Q(m)=\sum_i m_i s_i^2\): label the occurrences, then average the product of two ordered distinct frequencies using \((\sum_i m_i s_i)^2=0\).

## 2. Collinear theorem and the general reduction

A unique \(m\) has a nonzero monomial and settles the leading mean. Otherwise the shortest integer multisets on an affine line are exactly \(m_t=m_0+t h\), \(0\le t\le M\), for primitive integer \(h\) and \(M\ge1\). Nonnegativity defines a closed interval and the primitive direction parametrizes all its integer points. Put
\[
 P(X)=\sum_{t=0}^M\frac{\ell!}{\prod_i(m_{0i}+t h_i)!}X^t,
 \qquad \tau=v^h .
\]
The two means are nonzero constants times \(v^{m_0}P(\tau)\) and \(v^{m_0}(Q(m_0)P(\tau)+Q(h)\tau P'(\tau))\), respectively. It suffices to prove that \(P\) has simple roots.

Here the factorial-polynomial argument from the trinomial theorem extends to any number of coordinates. At least one increasing coordinate has \(m_{0i}<h_i\), and at least one decreasing coordinate has \(m_{Mi}<-h_i\), by maximality of the interval. Use
\[
 (J+bt)!=J!\,b^{bt}\prod_{j=1}^b((J+j)/b)_t,\qquad b\ge1 ,
\]
and its reverse with \(M-t\). Extract a forward \(t!\) and a reverse \((M-t)!\) from the indicated endpoint coordinates. All remaining factors are positive Pochhammer parameters. Consequently \(P\) arises from \((1+X)^M\) by positive scalar and variable scaling and coefficient multipliers \(T_\alpha:u_t\mapsto u_t/(\alpha)_t\), and their reciprocals in the sense of reversing the coefficient order before and after the operation. Here \(\alpha>0\). Each \(T_\alpha\) preserves strictly negative roots and makes them simple: the Euler operator \(E_a=1+X\partial_X/a\), \(a>0\), preserves negative real roots by Rolle applied to \(y^a P(-y)\) on \(y>0\), with one new simple root between zero and the first distinct root and between consecutive distinct roots, and with inherited multiplicities reduced by one. The multiplier \(T_\alpha\) is the coefficientwise limit of \(\prod_{j=0}^{m-1}E_{\alpha+j}\) followed by \(X\mapsto X/m\), since the coefficient factor tends to \(1/(\alpha)_t\). Fixed degree and nonzero endpoint coefficients exclude zero roots or roots at infinity in the limit. Simplicity follows from the exact identity \(T_\alpha=E_\alpha T_{\alpha+1}\), iterated \(M\) times. Reversing coefficients preserves the conclusions. Since \(\mathbf1^Th=s^Th=0\), distinct frequencies imply \(\|h\|_1\ge4\), so after the two extracted factorials at least one multiplier remains. Thus all roots of \(P\) are simple and negative, proving Theorem B when \(Q(h)\ne0\).

**Adjacent shortest-return lattice lemma.** If distinct shortest return vectors \(u,v\) have no integer point inside their joining segment, then \(u,v\) are a lattice basis of the integer vectors in their real span. Otherwise the half-open fundamental parallelogram contains a nonzero integer vector \(x=\alpha u+\beta v\) with \(0\le\alpha,\beta<1\). If \(\alpha+\beta<1\), then \(x\) is a strictly shorter nonnegative return. If \(\alpha+\beta>1\), then \(u+v-x\) is one. Equality places \(x\) in the segment interior. All three are impossible. In particular every integer return in this span has length divisible by \(\ell\).

For four frequencies, the rank of the shortest multisets is at most three; rank one means uniqueness and rank two means affine collinearity. Rank three determines the primitive \(s\) up to reflection from the signed \(3\)-minors of a matrix of three shortest return vectors. In rank two, choose adjacent \(u,v\). If \(R_{\ell+1}\ne\varnothing\), the lattice lemma places any such \(w\) outside their span, again giving \(s\) from signed minors of \((u,v,w)\). The remaining rank-two exceptions to Theorem B have \(Q(h)=0\), where \(h\) is the primitive direction of \(v-u\). Since \(\mathbf1^Th=s^Th=Q(h)=0\) and the frequencies are distinct, Vandermonde invertibility on any three columns shows all four coordinates of \(h\) are nonzero. On the rational plane \(W=\ker u^T\cap\ker v^T\), the quadratic form \(x\mapsto\sum_i h_i x_i^2\) is not identically zero: otherwise its polarization, with invertible diagonal matrix \(\operatorname{diag}(h_i)\), gives \(W=W^\perp\). But \(h\in\operatorname{span}(u,v)\) implies \(\mathbf1\in W^\perp\), whereas \(\mathbf1^Tu=\ell>0\). This contradicts \(\mathbf1\in W\). A nonzero homogeneous binary quadratic has at most two projective zero directions, so only finitely many primitive integer frequency ratios arise. At fixed \(\ell\), all vectors used in these constructions are drawn from finite weak compositions of \(\ell\) or \(\ell+1\). This proves Theorem C.

## 3. Complete length-three reduction

Here there are no opposite frequencies. Every shortest triple consists of three distinct entries, or has type \((x,x,-2x)\); there is no all-equal triple because frequencies are nonzero. Two distinct triples of three distinct entries would share two entries (only four frequencies), forcing their remaining entries equal. For any pair of distinct shortest triples, after relabeling coordinates one is \(u=(2,1,0,0)\), and the other is one of
\[
 (0,0,2,1),\quad(0,2,1,0),\quad(1,0,1,1),\quad(0,1,1,1).
\]
To see this, two distinct repeated triples may be disjoint or form a doubling chain: sharing their doubled entry or their singleton entry forces equality. The opposite orientation of the chain is covered by swapping the two triples. A repeated triple and a distinct-entry triple can share only one frequency, since the third frequency would otherwise equal the doubled entry. Each displayed pair has the property that any integer vector in its real span is an integer linear combination of the two, by inspecting its coordinates. In addition each vector has a positive coordinate where the other is zero. Nonnegative integer vectors in the span are therefore nonnegative integer combinations. In particular the only length-three vectors in the span are the pair themselves and no length-four vector lies there.

If there are just two shortest triples and no length-four return, their \(Q\)-values differ. With a shared frequency, removing one shared occurrence would leave two unordered pairs of equal sums and equal sums of squares; these must be identical, so the triples would be the same. Without a shared frequency, both triples must be repeated (four frequencies total), and equality would give \(6x^2=6y^2\). Distinct disjoint triples then have \(y=-x\), contrary to no opposite frequencies. Theorem B (or the immediate two-monomial calculation) excludes all these supports by index seven. A unique triple was already excluded by index five.

Thus any remaining support is the integer null direction of three independent rows of lengths \(3,3,3\) or \(3,3,4\). The complete finite enumeration is: take all two distinct weak compositions of 3 into four parts (omitting the impossible entries equal to 3), and any weak composition of 3 or 4; form the signed minors; reject zero, duplicate, one-sided or opposite frequency entries; divide by their gcd, sort, and choose the lexicographically smaller of the sorted tuple and its reflection. This yields exactly **29** distinct primitive supports. It is not a bounded-frequency search.

## 4. Exact identities for the finite cases

Scaling and reflection preserve the vanishing question. If \(V(z)=g^2 U(z^g)\) with \(g>0\), the recurrence gives \(w_j(V)(z)=g^{j+1} w_j(U)(z^g)\). Under reflection the monomials at index \(j\) acquire sign \((-1)^{j+1}\) because each has derivative count congruent to \(j+1\) modulo two. For a primitive tuple, normalize the fourth coefficient to one by \(z\mapsto\eta z\), with \(v_{s_4}\eta^{s_4}=1\); constant terms are unaffected. Write the other three coefficients \(a,b,c\). Work over the coefficient torus: remove common monomial factors and nonzero integer contents from the nonzero \(H_j(a,b,c,1)\). These removals do not change their zero sets there. Introduce a fourth polynomial variable \(u\) and the equation \(abcu-1=0\).

For all 29 primitive supports, the script in the linked artifact constructs **explicit integer polynomials** \(C_i(a,b,c,u)\) and a positive integer \(D\) with
\[
 \sum_i C_i F_i = D,
\]
where \(F_0=abcu-1\) and the other \(F_i\) are the normalized nonzero means up to the stated cutoff \(N\). This identity immediately excludes a common zero over \(\mathbb C\), regardless of whether the certificate finder is trusted. The independent multiplication checker uses only exact integer coefficients and compares the resulting sparse polynomial with the constant \(D\). The certificate finder itself uses tracked rational polynomial division, keeping every polynomial's representation in the inputs. No approximate complex algebra, black-box numerical root testing, or assertion that an unverified Groebner calculation suffices is used. It is standard-library Python.

Reproduce from repository root:

    python3 problems/papanicolaou-universal-bilateral-coupling/sims/laurent_short_returns13.py --output /tmp/short-returns.json
    python3 problems/papanicolaou-universal-bilateral-coupling/sims/laurent_short_returns13.py --verify /tmp/short-returns.json

The exact result is 29 identities, with cutoff 7 for one support, 9 for seventeen supports, and 11 for eleven supports. These are certificate cutoffs, not a claim that every coefficient tuple attains them. The 29 cases have also been cross-checked by a separate rational polynomial implementation. All finite algebra obligations are reduced to direct integer arithmetic; a full Lean formalization is not claimed.

By Sections 1–3 and the integer identities, some \(H_j\) with \(j\le11\) is nonzero for every mixed four-frequency support with \(\ell=3\). This completes Theorem A.

## Scope and next steps

The new results do not alter the original MO516488 candidate's external priority HOLD or its verified-count status. Independent proof checking of the reductions and certificates is invited. For general four-frequency supports, Theorem C leaves a finite but length-dependent exceptional family; a uniform bound or argument for these exceptional families is not yet known. The all-collinear theorem also applies beyond four frequencies under its explicit hypotheses. It is important not to infer the all-Laurent converse from a finite length stratum.
