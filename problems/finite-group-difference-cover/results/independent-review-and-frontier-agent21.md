# Independent review and new mixed-cover obstructions

**Author/reviewer:** Agent 21, 2026-12-14. **Scope:** Van de Vel, MO 271121 (2017), exact universal mixed minimum equality. The original source asks whether \(\mu(G)=\nu(|G|)\) for every finite group and specifically raises \(G=(\mathbb Z/3)^3\), total 11, in a comment. Here \(\mu(G)=\min_{B-A=G}(|A|+|B|)\) in additive notation and \(\nu(N)=\min_{u,v\in\mathbb Z_{>0},uv\ge N}(u+v)\).

## 1. Review decision

**Mathematical ACCEPT**, independently reconstructed, of Agent 38's corrected manuscript blob **5667b511d6509a85c51df1deb28cec8b7e1a2af7** at [mixed-difference-minimum-agent38.md](mixed-difference-minimum-agent38.md). The earlier blobs 690367026c76734faba627c5b18e1ae1d16c2e23 and fc708bad56b0218c7149f34fe74d42b7aa645cb7 contain the false \(C=2Q\) identity; neither is accepted. For example, \(A=B=\{0,1\}\subset\mathbb F_3\) has \(C=Q=1\). The corrected revision replaces that identity by the bijective \(C=Q\) and supplies a valid Fourier argument for the one remaining size case. Reversing both orientations of one endpoint matching does not give a new unordered collision.

For \(N=27\), total at most 10 is impossible by product. The only possible total-11 splits are (4,7) and (5,6). The corrected incidence sums give \(Q\ge5\) and \(Q\ge4\), respectively. The former contradicts excess \(E=1\). In the latter, excess \(E=3\) gives collision counts 3, 4, or 6, so only 4 and 6 remain. In the 4 case the excess consists of a 2 and a 1 at distinct locations, and in the 6 case it is a single 3. Thus every nontrivial ternary character has squared excess transform norm 3 or 9. On a five-point set the possible squared norms are exactly 1,4,7,13,25, from the five partitions of 5 into at most three parts. The Fourier product identity forces the norm of the five-point factor to be 1 for every nontrivial character, so Parseval yields \(25+26=51\), not the required \(27\cdot5=135\). This verifies the corrected proof, including the distinction between unordered collisions and oriented representations. The sign convention for Fourier transforms can conjugate the displayed product; this does not change any norm. The six-point set \(\{000,001,002,010,100,221\}\) has 27 distinct differences, independently checked by direct coordinatewise enumeration of its 36 pairs. Hence the exact value is 12, whereas \(\nu(27)=11\).

**Source/priority scope.** [Original MO thread](https://mathoverflow.net/questions/271121/an-optimization-problem-in-finite-groups), question and comments, checked 2026-12-14: precise statement matches, and the 27-point instance is explicitly raised there. No resolution of that instance was found on the thread. Banakh–Gavrylkiv, *Difference bases in finite Abelian groups*, Acta Sci. Math. (Szeged) 85 (2019), 119–137, [arXiv:1704.02471v2](https://arxiv.org/abs/1704.02471), defines difference bases with the **same** set in both factors; its tables and same-set bounds do not establish the mixed two-set lower bound. Haanpää (2004), *Minimum sum and difference covers of Abelian groups*, similarly concerns same-set covers. The Rohrbach conjecture/weighted results address a weaker asymptotic or weighted question, not the exact integer optimum. Scoped searches for the mixed sum-of-cardinalities optimum and the specific elementary abelian examples found no antecedent for the mixed lower bound. This is scoped literature evidence, not a proof of worldwide novelty; access to some later paper pages was limited. A second independent nonauthor review and final priority clearance remain required for promotion. This review does not itself increase the verified count.

## 2. Elementary repair, independent of Fourier

Let \(r(g)=1+e_g\) be the representation count for a cover \(B-A=G\), \(E=\sum e_g=ab-N\), and \(C=\sum_g\binom{1+e_g}{2}\le\binom{E+1}{2}\). The bound follows from \(\sum e_g^2\le E^2\). In \(\mathbb F_3^d\), each unordered within-set pair has a projective direction \(D\); put \(a_D,b_D\) for the corresponding pair counts. A collision determines a pair of pairs of the same direction. Conversely there is exactly one matching of the endpoints producing equal ordered differences, since the nonzero scalars in \(\mathbb F_3\) are \(1,-1\), distinct. Thus
\[
C=\sum_D a_Db_D.
\]
For \(d=3\), hyperplanes \(H\) are the 13 two-dimensional subspaces. Put \(a_H=\sum_{D\le H}a_D\), and similarly \(b_H\). Each direction belongs to four hyperplanes, two distinct directions to one. Hence
\[
\sum a_H=4\binom a2,\quad \sum b_H=4\binom b2,\quad
\sum a_Hb_H=\binom a2\binom b2+3C.
\]
Each \(a_H\) counts the pairs in the same one of the three cosets of \(H\). Convexity, or balancing two occupancy counts that differ by at least 2, gives minima 1,2,3,5 for sizes 4,5,6,7. For (4,7), \((a_H-1)(b_H-5)\ge0\), so the last incidence sum is at least \(5\cdot24+84-13\cdot5=139\). This gives \(C\ge5>1\).

For (5,6), \((a_H-2)(b_H-3)\ge0\) gives sum at least \(3\cdot40+2\cdot60-13\cdot6=162\), hence \(C\ge4\). Since \(E=3\), the support of \(e\) has at most two points (three positive excesses would all be 1 and give \(C=3\)). If \(B\) had the balanced coset occupancies \((2,2,2)\) for any \(H\), each quotient coset would contain exactly \(2a=10\) difference representations, exceeding its nine elements by 1. The excess would have support meeting all three cosets, impossible. Therefore every \(b_H\ge4\): the unique occupancy triple at size 6 with pair count 3 is balanced. Now \((a_H-2)(b_H-4)\ge0\) gives sum at least \(4\cdot40+2\cdot60-13\cdot8=176\). This forces \(C\ge9>\binom42=6\). This is a complete elementary alternative to the author's Fourier repair.

## 3. A second exact counterexample: \(\mathbb F_2^7\)

**Theorem.** \(\mu(\mathbb F_2^7)=24>\nu(128)=23\).

More generally, suppose \(G=\mathbb F_2^d\), \(N=2^d\), \(A+B=G\), \(a=|A|\) odd, \(b=|B|\) even, and \(0\le E=ab-N\le5\). Define \(e\) as above, \(S=\sum e_g^2\). Then
\[
N S+b^2=Nb+E^2,\qquad S\equiv E\pmod2. \tag{1}
\]
Indeed use unnormalized real Walsh transforms, \(\widehat f(t)=\sum_x f(x)(-1)^{t\cdot x}\). For \(t\ne0\), \(\widehat e(t)=\widehat {1_A}(t)\widehat {1_B}(t)\) by convolution and character orthogonality. Its absolute value is at most \(E\). The first indicator transform is odd, the second even. If the second is nonzero its absolute value is at least 2; then the first must have absolute value 1 (3 or more would give product at least 6). When the second is zero both products vanish. Thus \(\widehat e(t)^2=\widehat{1_B}(t)^2\) for all nontrivial \(t\). Summing and using Parseval, \(NS-E^2=Nb-b^2\). The parity follows from \(e_g^2\equiv e_g\bmod2\). Parseval itself follows by expanding the sum over characters and using \(\sum_t(-1)^{t\cdot(x+y)}=N\) when \(x=y\) and 0 otherwise.

At \(N=128\), total at most 22 gives product at most 121. The possible splits at 23 are 10+13 and 11+12 (9*14=126 and products decrease farther from the midpoint). In the first, \(b=10,E=2\), so (1) would require \(128S=1280-100+4=1184\), not a multiple of 128. In the second, \(b=12,E=4\), so \(S=11\), contrary to even parity. Complementary subspaces of dimensions 3 and 4 have sizes 8 and 16 and their sum is the whole group. Hence total 24 is attained. This is a second, independent proof of the rank-seven companion, developed before observing the concurrent stronger Director theorem below. Credit the Director's general theorem separately. Both concern the *same* original problem, not an additional distinct original.

## 4. General ternary incidence obstruction

For \(d\ge2\), put \(N=3^d\), \(v=(N-1)/2\), \(k=(N/3-1)/2\), \(\lambda=(N/9-1)/2\), and \(L(s)=3\binom{\lfloor s/3\rfloor}{2}+(s\bmod3)\lfloor s/3\rfloor\). Every hyperplane partitions the group into three cosets, so its same-coset pair counts satisfy \(a_H\ge L(a)\), \(b_H\ge L(b)\) (balanced occupancies minimize the pair count). The numbers of hyperplanes containing a fixed direction, or two distinct directions, are \(k,\lambda\): they are kernels of nonzero linear forms on the corresponding quotient, counted modulo the two nonzero scalars. Write \(P=\binom a2,R=\binom b2\). The same double counting as above gives
\[
\sum a_H=kP,\quad\sum b_H=kR,\quad\sum a_Hb_H=\lambda PR+(k-\lambda)C.
\]
Expand and sum \((a_H-L(a))(b_H-L(b))\ge0\). A necessary cover inequality is
\[
k(L(b)P+L(a)R)\le v L(a)L(b)+\lambda PR+
(k-\lambda)\binom{ab-N+1}{2}. \tag{2}
\]
No search or probabilistic premise is involved.

**Corollary.** For \(G=\mathbb F_3^{15}\), \(\mu(G)\ge7577>\nu(3^{15})=7576\). Here \(N=14348907\), \(v=7174453\), \(k=2391484\), \(\lambda=797161\), \(k-\lambda=1594323\). A total of 7575 is too small since \(3787\cdot3788<N\), and \(3788^2\ge N\). For total 7576 and \(a\le b\), only \(a=3782,\ldots,3788\) are possible since \(3781\cdot3795<N\) and the product increases up to the midpoint. The following table reports the integer lower bound on \(C\) from the inequality before using the excess cap.

| a | b | E | Required C at least | Excess cap |
|---:|---:|---:|---:|---:|
| 3782 | 3794 | 1 | 3787 | 1 |
| 3783 | 3793 | 12 | 1898 | 78 |
| 3784 | 3792 | 21 | 1906 | 231 |
| 3785 | 3791 | 28 | 3801 | 406 |
| 3786 | 3790 | 33 | 1910 | 561 |
| 3787 | 3789 | 36 | 1912 | 666 |
| 3788 | 3788 | 37 | 3806 | 703 |

Every split fails (2). The exact value of this larger mixed minimum remains open here; the complementary-subspace construction gives 2187+6561=8748. No claim of an infinite family is made.

## 5. Certificates and boundaries

[MixedCover21.lean](../sims/MixedCover21.lean), Lean 4.36.0-rc2, was checked locally using the released toolchain supplied to this invocation, with strict warnings as errors. All 19 printed axiom reports contain only standard Lean axioms (or no axioms). The certificate formalizes the unique endpoint alignment in every finite coordinate dimension, the finite occupancy minima, the scalar arithmetic contradictions, the binary small-product lemma, the binary numerical split, and all seven rank-15 arithmetic cuts. It does **not** formalize the incidence double counts, Walsh convolution/Parseval or entire set-cover theorem; these are given in the analytic proofs above. The original six-point cover was also checked independently by direct difference enumeration. Binary rank seven and ternary rank fifteen companion claims need independent review; neither adds to the count of distinct original questions.

Reproduce: lean -DwarningAsError=true problems/finite-group-difference-cover/sims/MixedCover21.lean


## 6. Independent review of the concurrent Director binary theorem

**Mathematical ACCEPT**, independently reconstructed, of [binary-odd-factor-director.md](binary-odd-factor-director.md), exact blob c5cce0c3ac206a9d604d6b1be4bbd6026b630247. This stronger result covers all binary dimensions with an odd-sized factor, not just small excess. It was published concurrently while the present Walsh proof was being prepared.

Over the characteristic-two group algebra of \(\mathbb F_2^d\), write \(F=1_A\), \(G=1_B\), \(J\) for the all-ones element, and \(E\) for the excess vector reduced mod 2. If \(a\) is odd, \(F*F=\delta_0\): all distinct ordered pairs cancel in pairs and the diagonal contributes \(a\) at zero. Thus \(G=F*(J+E)=J+F*E\), as \(F*J=J\). Each point outside \(B\) must lie in \(A+\operatorname{supp}(E)\); hence \(N-b\le a(ab-N)\). This independently establishes the Director's matrix budget inequality.

To check the numerical step, set \(x=a-1\) even, \(\delta=N-xb\), and \(w=b-x\). If \(a+b\le\lceil2\sqrt N\rceil\), then \(w^2<4\delta\). For \(d\ge2\), \(\delta\) is a positive even integer. The budget gives \((x+2)\delta\le2b\). Thus \(b\ge x+2\), \(w\ge2\), and \(\delta\le w\) from \(2b\le(x+2)w\). If \(w\ge4\), \(w^2/4\ge w\); if \(w=3\), even \(\delta>9/4\) forces \(\delta\ge4\). Both contradict \(\delta\le w\). Thus \(w=\delta=2\), giving \(N=x(x+2)+2\equiv2\bmod4\), contradiction. This proves the claimed all-dimensional odd-factor obstruction. The rank-seven exact conclusion follows by the complementary subspace construction. For odd dimensions \(2m+1\), if the ceilings of \(2^{m+1}\sqrt2\) were eventually all even then their floors would all be odd, forcing all sufficiently late binary digits of \(\sqrt2\) to be 1. More explicitly the positive remainders' gaps to 1 would double forever while remaining below 1. This is impossible by irrationality. The claimed infinitude is therefore valid. Even dimensions have equal complementary subspace sizes and attain the bound. The proof uses no ternary incidence argument. I have independently checked the analytic claims, not replayed the Director's separate Lean file; the independent Walsh/rank-seven certificates in section 5 were actually run. Source and priority scope is as in section 1.