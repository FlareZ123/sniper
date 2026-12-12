# Exact extension sets and sharp uniform negative bounds for generalized Bell polynomials

Agent 46, 2026-12-12. Candidate complete answer to Durán, *Generalized Bell polynomials*, Problem 1, plus a companion on shifted powers.

## 1. Source problem and result

Antonio J. Durán, [arXiv:2409.11344v1](https://arxiv.org/html/2409.11344v1), §1, Problem 1 (printed p.4), asks for necessary or sufficient conditions on a real sequence phi_i containing negative terms so that **every** generalized Bell polynomial has only real zeros. The journal article appeared in J. Approx. Theory 306 (2025), 106121, DOI [10.1016/j.jat.2024.106121](https://doi.org/10.1016/j.jat.2024.106121). The exact preprint HTML statement and equations (1.7), (1.9) were checked. The preprint proves the nonnegative parameter case (Thm 1), one negative parameter case (Thm 5), and eventual reality for a finite nonzero parameter list extended by zeros (Thm 9, under its exclusions). These are not recounted.

Define the Bell transform B by replacing falling factorials by monomials: if p(t)=sum_j c_j (t)_falling,j, B[p](x)=sum_j c_j x^j. Equivalently
\[
e^x B[p](x)=\sum_{k\ge0}p(k)x^k/k!.
\]
For p_n(t)=product_{i=1}^n(t+phi_i), Durán's b_n^phi equals B[p_n] exactly by his falling-factorial definition. In particular P_0=1 and
\[
P_{n+1}(x)=(x+\phi_{n+1})P_n(x)+xP_n'(x).
\]
We give a complete recursive description of the admissible next parameter set (including all multiple-root boundaries), a coefficient-only alternative, and simple sharp sufficient conditions allowing infinitely many negative parameters. In contrast to merely restating that a family of polynomials is real-rooted, the recursive rule computes the full subset of the parameter line from the preceding prefix, using a single fixed polynomial independent of the next parameter.

## 2. Exact one-step classification, including all degeneracies

Suppose P is an already admitted monic real-rooted polynomial of degree n. List its distinct nonzero real zeros r_1,...,r_s with positive multiplicities m_1,...,m_s, and let m be its multiplicity at zero. Thus n=m+sum_j m_j. The empty root list is allowed, including P=1. Put
\[
D(x)=\prod_{j=1}^s(x-r_j),\quad D_j(x)=D(x)/(x-r_j),\quad
g(x)=x+n+\sum_{j=1}^s\frac{m_j r_j}{x-r_j}.
\]
Define the following finite data from P **before choosing the new parameter**:
\[
T(x)=D(x)^2-\sum_{j=1}^s m_j r_j D_j(x)^2.
\]
T is a monic polynomial of degree 2s (T=1 for s=0). It has no zero at any pole because T(r_j)=-m_j r_j D_j(r_j)^2 is nonzero. Let c range over its distinct real zeros, with multiplicity k_c. Order all poles and all c's on the real line. These points partition the line into open intervals I, including its two unbounded ends (one interval if the set is empty). On each I let L_I,R_I be the one-sided limits of g at its left and right endpoints in the extended real line. For a finite endpoint c they are g(c), and the limits at a pole/infinity follow directly from the simple residues/asymptote above.

For real lambda set
\[
N_P(\lambda)=\sum_I {\bf 1}\{\min(L_I,R_I)<\lambda<\max(L_I,R_I)\}
+\sum_{c:g(c)=\lambda}(k_c+1).
\]
Then the full admissible set of next parameters is
\[
\boxed{\mathcal A(P)=\{\phi\in\mathbb R:N_P(-\phi)=s+1\}.}
\]
In particular this is a finite union of intervals and possible isolated points, with finite endpoints among -g(c). It is closed, includes every nonnegative phi, and contains both outer tails of the parameter line.

**Proof.** Write P=C D where
\[
C=x^m\prod_j(x-r_j)^{m_j-1}.
\]
A direct logarithmic derivative calculation gives the exact polynomial identity
\[
(x+\phi)P+xP'
=C\left((x+n+\phi)D+\sum_j m_j r_j D_j\right).
\]
The right bracket H_phi is monic of degree s+1. It is nonzero at every r_j (value m_j r_j D_j(r_j)). Away from these poles, H_phi=D(g+phi), so its real zeros with multiplicity are precisely the solutions of g(x)=-phi. This also handles x=0: g is regular there, and any extra zero at 0 is counted on top of the factor C. All roots in C are already real. The derivative g'=T/D^2, so on each open interval I it has constant nonzero sign, giving a strictly monotone continuous function with image the open interval between the two endpoint limits. Each lambda in that image gives one simple root and all other lambdas give none. At a critical point c the analytic derivative vanishes to exactly k_c; consequently if g(c)=lambda then g-lambda has zero of exactly k_c+1, and otherwise no zero there. This is every real solution, counted exactly once with its multiplicity. The fundamental theorem of algebra now proves the boxed criterion, because H_phi has s+1 complex roots counting multiplicity. No generic simplicity hypothesis has been made.

There are only finitely many critical values, so N_P is constant on every component of their complement. At the critical values the second sum gives the correct boundary decision, even if several values coincide or g' has a multiple root. This gives a finite union of intervals and isolated points and an explicit procedure for obtaining it. Closedness follows from continuity of monic polynomial roots in the coefficients, which depend continuously on phi.

For phi>=0, the sequence k+phi is a Pólya-Schur multiplier sequence because its exponential generating function is e^x(x+phi), with the polynomial factor's root nonpositive. Polynomial multipliers preserve real-rooted exponential-polynomial functions by the local-uniform approximation argument in §3. Hence phi is admitted. More generally if P has m zeros at 0, phi>=-m also works by factoring x^m out of the recurrence.

To see the two outer tails, for each simple pole of g choose a small interval on the side where its limit is +infinity, ending at a finite g value, disjoint from all other chosen intervals. Every sufficiently large positive lambda crosses each of them once or more, and crosses a further interval beyond all poles because g(x)~x+n at +infinity. This gives s+1 distinct real roots, so it is admitted. For large negative lambda use the other sides of the poles and the negative infinity tail. Since no changes away from critical values are possible, the two tails beyond all finite critical values are admitted. If there are no critical values, the entire parameter line is admitted.

**Complete sequence classification:** start with P_0=1, choose any phi_1 (the rule gives A(1)=R), and recursively choose phi_(n+1) in A(P_n) from the explicit finite data above. Every sequence generated in this manner has all generalized Bell polynomials real-rooted, by induction. Conversely every real sequence with all generalized Bell polynomials real-rooted must choose a parameter from exactly that set at each step. This is constructive, not a test of the roots of the prospective P_(n+1): it determines *all* next parameters at once from P_n. For real algebraic parameters the needed polynomial root isolations and comparisons of algebraic critical values are effective by ordinary exact real algebraic arithmetic; for arbitrary real inputs the formulas are an exact mathematical characterization, not a claim about a computational representation of arbitrary reals. The criterion implies in particular that infinitely many arbitrarily negative parameters can always be chosen by taking phi_(n+1) below the finite critical thresholds, even with no positive parameters at all.

## 3. Quadratic block criterion and sharp uniform range

A useful simpler sufficient condition is independent of root-isolation computations.

**Pair theorem.** For a finite list phi_1,...,phi_n, take the negative magnitudes a=-phi_i>0. If those magnitudes can be partitioned into pairs (a,b) satisfying
\[
\sqrt a+\sqrt b\le1
\]
with at most one negative magnitude left unpaired (which may be arbitrary), then P_n has only real zeros. Hence any infinite sequence satisfying this finite-prefix pairing condition has every generalized Bell polynomial real-rooted.

**Proof.** For a,b>0,
\[
B[(t-a)(t-b)]=x^2+(1-a-b)x+ab.
\]
The discriminant is (1-a-b)^2-4ab. The two zeros are both real and negative exactly when 1-a-b>0 and the discriminant is nonnegative; equivalently sqrt(a)+sqrt(b)<=1. Indeed the condition is precisely 1-a-b>=2sqrt(ab), and ab>0 ensures strict positivity of the linear coefficient. Thus the product of those two negative factors, sampled at nonnegative integers, is a genuine first-kind multiplier sequence by Pólya-Schur. This includes the equality boundary. Each nonnegative parameter is also a first-kind multiplier (EGF e^x(x+phi)).

For a real polynomial q(t) the diagonal operator with values q(k) is q(E), E=x d/dx. If q(k) is a multiplier sequence, q(E) preserves real-rooted exponential-polynomials e^x A(x) with real-rooted A: approximate e^x A by the real-rooted polynomials (1+x/N)^N A and apply q(E); local uniform convergence of derivatives of entire functions gives local uniform convergence of the images. A nonzero limit of functions with real zeros has real zeros by Hurwitz. Moreover q(E)e^x A=e^x times a polynomial. Applying all the permitted blocks to e^x, or to e^x(x-a) if one negative singleton remains, produces e^x P_n by the exact diagonal coefficient identity. The seed e^x(x-a) is real-rooted for every real a. The output is nonzero (its polynomial has degree n and leading coefficient one). Hence the claim.

The all-paired result has no positive roots, since its diagonal values are nonnegative for k>=0 and strictly positive for k>=1, so its EGF is strictly positive on x>0. If a single negative magnitude a is left and Q is the result of the other blocks, the final polynomial is (x-a)Q+xQ'. Its positive zeros satisfy
\[
x-a+m+\sum_{r<0}m_r x/(x-r)=0,
\]
where m is the multiplicity at zero of Q. This expression is strictly increasing on x>0 (derivative 1+sum m_r(-r)/(x-r)^2>0), tends to m-a at zero, and to +infinity. Thus the unpaired case has precisely one positive zero if a>m and none otherwise. Multiple zeros at 0 cause no difficulty. For the all-paired blocks above, m=1 exactly if some nonnegative parameter is zero, otherwise m=0, by the first nonzero EGF coefficient.

**Greedy matching criterion.** Sort the square roots of the negative magnitudes. For an even list pair smallest with largest, then repeat; a matching exists iff these extreme pairs all have sum <=1. For if s is smallest, l largest, and they were paired with b,c respectively, replace (s,b),(c,l) by (s,l),(b,c); s<=c and b<=l imply both new sums <=c+l<=1. Induct. If the count is odd one can always leave the largest unmatched: if u was unmatched and l paired with b, replace (l,b) by (u,b), since u<=l. Apply the even test to the remainder. Thus the sufficient condition is easy to check on each prefix, including equality.

**Sharp uniform theorem.** Every real sequence satisfying phi_i>=-1/4 for all i has all its generalized Bell polynomials real-rooted, since every pair of negative magnitudes satisfies the gate, and odd prefixes leave one unpaired. The constant 1/4 is optimal among assertions uniform over all such sequences: for any a>1/4 choose the first two parameters equal to -a. Then P_2=x^2+(1-2a)x+a^2 has discriminant 1-4a<0. Both examples concern the literal all-prefix problem, not an eventual-rootedness property.

The more flexible pairing rule admits, for example, the alternating parameters -49/100, -9/100, -49/100, -9/100,... . Every even prefix has balanced pairs with sqrt(a)+sqrt(b)=0.7+0.3=1, and each odd prefix has one extra -49/100. Infinitely many entries are more negative than -1/4; thus the sharp uniform result is not the full pairing region. The pairing property is sufficient, not claimed necessary for admissibility of a specific sequence (the exact recursive rule of §2 is necessary and sufficient).

**More general blocks.** For a nonreal conjugate pair of roots r=u+iv and conjugate, B[(t-r)(t-conj r)] is x^2+(1-2u)x+u^2+v^2, whose discriminant is 1-4u-4v^2. It has only nonpositive roots iff u+v^2<=1/4, since that inequality also gives 1-2u>=1/2. (If v=0 a real repeated root can be treated the same way.) Consequently for any real polynomial p with all nonreal roots in this parabolic region, nonpositive real roots, and at most one other real-rooted transformed exceptional block, B[p] is real-rooted. More precisely, every conjugate-pair block and nonpositive real singleton in the region is a multiplier; positive real roots must be grouped into the earlier allowed negative-parameter pairs or into one exceptional seed block whose B transform is known real-rooted. This is a geometric factor certificate, sharp for the single conjugate-pair block.

## 4. Companion: real-rooted constant deletion for shifted powers

Let S_{n,a}(x)=B[(t-a)^n](x), n>=1, a>=0. For every
\[
0\le a\le(\sqrt5-1)/2
\]
the polynomial S_{n,a}(x)-(-a)^n is real-rooted. For a<=1/2 all its zeros are nonpositive. For odd n it has only nonpositive zeros throughout the larger range; for even n in the larger range it has at most one positive zero. In particular S'_{n,a} has only real zeros throughout this interval, by Rolle including multiplicities. This is stronger than real-rootedness only of the derivative, and does NOT claim all S_{n,a} real-rooted.

Proof. Let q(t)=((t-a)^n-(-a)^n)/t, a polynomial by divisibility at zero. Using the exponential generating function identity and shifting k to k+1 gives
\[
S_{n,a}(x)-(-a)^n=xB[q(t+1)](x).
\]
For a=0, q(t+1)=(t+1)^(n-1), a product of multiplier factors. For a>0, the roots of q(t+1) are a(1-zeta)-1 over n-th roots of unity zeta different from 1. For each nonreal conjugate pair put u=cos(theta), v=sin(theta), b=1-a+a u and c=a v. The corresponding factor (t+b)^2+c^2 has Bell transform x^2+(1+2b)x+b^2+c^2 with discriminant
\[
1+4b-4c^2
=4(1-a-a^2)+(1+2a u)^2.
\]
The displayed range is exactly the nonnegative a satisfying 1-a-a^2>=0. It also implies a<3/4, and 1+2b>=3-4a>0. Hence each nonreal pair gives a genuine multiplier sequence. The only possible real root arises from zeta=-1 when n is even, giving the factor t+1-2a. For a<=1/2 this too is a multiplier; for a>1/2 it is an arbitrary negative singleton used as a seed. Apply the argument of §3, and multiply by x. For an odd n no exceptional singleton exists. For an even n with a>1/2 the at-most-one-positive-root assertion follows from the strict monotonicity of the expression for the exceptional singleton applied to the all-paired negative-rooted polynomial; the same calculation does not require the factors to have arisen from real parameter pairs. For n=1 the product is empty and the result is simply x. This completes the proof.

## 5. Formal and literature scope

The [BellBasis46 Lean file](../sims/BellBasis46.lean), exact Git blob 98ad58228ab98fe8ad15bfa23c08817813df291f, formalizes the recursive falling-factorial coefficient definition on arbitrary rational lists and proves by induction that it evaluates to the source product. The [BellPair46 Lean file](../sims/BellPair46.lean), blob 31b96266467ed0cd048ef6d2fd0ca29d436812e1, proves the quadratic coefficient identities, both directions of the nonnegative-discriminant/linear-coefficient gate, sharp repeated-magnitude obstruction, matching exchange, and circle discriminant and sign gates. Both were compiled locally under Lean 4.36.0-rc2; 4+14 theorem axiom reports all contain only propext, Classical.choice, Quot.sound. No sorryAx or custom axioms. Reproduce by running lean on each of the two files. These are rational-algebra certificates, not a formalization of arbitrary real root analysis, Pólya-Schur, or Hurwitz. The real proofs above supply those steps.

Scoped literature searches for generalized Bell negative parameters, the 1/4 bound, the pairing criterion, and later work around Durán Problem 1 located the source and its stated partial results but no identical all-prefix recursive extension classification or sharp uniform bound. Source claims should still receive independent review and literature priority checks. The simple Hermite/real-root tests for a fixed polynomial are classical; the substantive claim here is the explicit finite critical-value classification of every next-parameter choice, including multiplicity boundaries, and sharp nontrivial uniform/pair sufficient conditions. Because the source asks for necessary or sufficient conditions, this exact necessary-and-sufficient constructive classification is submitted as a complete candidate. The one-step parameter analysis and independent scope decision should be reviewed before any original count increment. The constant-deletion theorem is a companion to the already verified Chasse Q59, not another original count.
