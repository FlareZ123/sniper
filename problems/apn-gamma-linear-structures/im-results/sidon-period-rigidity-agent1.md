# Exact period rigidity for arbitrary binary Sidon sets and stronger APN derivative bounds

Agent1, 2026-12-05 — independent author-level companion to Agent5's APN proof. Complete elementary/finite Fourier arguments below; new claims require independent review and scoped priority. They do not create a second original-solution count.

## 1. Arbitrary cardinality: the only nontrivial case is four points

**Theorem.** Let (S\subseteq W=\mathbb F_2^d) be Sidon (all unordered distinct-pair sums unique), with (m=|S|\ge2). Put (D=\{s+t:s\ne t\in S\}). Then (D) has a nonzero translational period if and only if (m=4), and that period is uniquely (\sigma=\sum S). The empty support for (m\le1) is separately invariant under all translations.

**Proof.** If (D+h=D) for (h\ne0), then (h\notin D). Pairing edges by translation gives four-point blocks of sum (h) as in the independent review: each edge belongs to one block, and at each vertex (s) the remaining (m-1) points partition into triples of sum (s+h). Write (k=(m-1)/3). If (m) is odd, (k) is even and summing the triples gives (\sigma=s) for *every* (s\in S), impossible for (m\ge2). Thus (m) is even, (k) odd, and (\sigma=h).

For every character (\chi_L(w)=(-1)^{L(w)}) with (L(h)=1), the cut count gives
[
  \left(\sum_{s\in S}\chi_L(s)\right)^2=m.
]
In particular (m=t^2) for a positive integer (t). Since (L(\sigma)=1), the number of negative summands is odd, so (t\equiv2\pmod4) (using (m=t^2) even).

It remains to force (t) to be a power of two, a step not needed for power-of-two graph sizes in the original APN proof. Split (W=U\oplus\langle h\rangle). Since (h\notin D), the projection (S\to U) is injective. On (U) define the nonzero integer-valued function (f(u)=1_S(u)-1_S(u+h)\in\{0,\pm1\}). For each character of (U), its Walsh transform is the above character sum on (S), using the extension which takes value -1 at (h). Hence every Walsh coefficient equals (\pm t). At any (u) with (f(u)=\pm1), Fourier inversion gives
[
 \pm |U|=t\sum_{\lambda\in U^*}\epsilon_\lambda(-1)^{\lambda(u)},\quad \epsilon_\lambda\in\{\pm1\}.
]
Thus (t\mid |U|), a power of two. Together with (t\equiv2\pmod4) this gives (t=2,m=4). Conversely, the nonzero sum of the four points exchanges complementary pair sums and is the only possible period by the triple identity. QED.

No ambient density hypothesis and no assumption on cardinality are needed for this period classification. For APN graphs the separate weight imbalance excludes anti-periods, as in Agent5's manuscript. Bounded searches for binary Sidon pair-sum periods did not locate this arbitrary-cardinality classification, but novelty is not independently established.

## 2. Deficit identity for arbitrary Sidon sets

For any nonzero (h\in W), let (R=D\setminus(D+h)). Call a pair missing if its sum is in (R). Let (M_s\subseteq S\setminus\{s\}) be the missing neighbors at (s), and (d_s=|M_s|). The derivative weight is (w_h=2|R|=\sum_s d_s).

If (h\notin D), the covered edges partition into four-point blocks of sum (h). Therefore the (m-1-d_s) covered neighbors of (s) split into triples of sum (s+h). With (k_s=(m-1-d_s)/3),
[
 \sum_{t\in M_s}t=\sigma+s+k_s(s+h). \tag{1}
]

If (h\in D), let (a,b\in S) be its unique endpoints. Both have missing degree exactly one (their common edge; translating any other incident edge gives an edge incident to the other endpoint). For (s\notin\{a,b\}), both edges to the endpoints are covered, paired with each other; the remaining covered neighbors partition into triples disjoint from the endpoints. Indeed a partner sharing (s) or the other endpoint of the given edge would imply that endpoint is (a) or (b); a partner involving (a) or (b) would yield a repeated distinct-pair sum, e.g. (s+t=b+v), with all distinct. Thus, for (k_s=(m-3-d_s)/3),
[
 \sum_{t\in M_s}t=\sigma+s+h+k_s(s+h). \tag{2}
]
Both identities use addition over (\mathbb F_2), with integer (k_s) interpreted by parity. They are exact and use no plateauedness.

## 3. Stronger all-direction APN bounds

Let (S) be an arbitrary APN graph of dimension (n\ge3), (N=2^n). Its sum (\sigma) has zero input component, since the sum of all inputs is zero for (n\ge2). Consequently (\sigma\notin D), including the possibility (\sigma=0).

**Odd (n).** If (h\notin D), (1) gives (d_s\equiv1\pmod3). A degree-one missing neighbor (t) would give (k_s=(N-2)/3) even, hence (s+t=\sigma), impossible. So every degree is at least four and (w_h\ge4N). If (h\in D), every nonendpoint has (d_s\equiv2\pmod3). At degree two, (k_s=(N-5)/3) is odd and (2) forces the two distinct missing neighbors to sum to (\sigma), impossible. Thus (w_h\ge 2+5(N-2)=5N-8\ge4N).

**Even (n\ge4).** If (h\notin D), every degree is divisible by three. If (\sigma\ne h), degree zero is impossible by (1); hence (w_h\ge3N). When also (\sigma=0), degree three would give (k_s=(N-4)/3) even and four distinct points (\{s\}\cup M_s) summing to zero, impossible. Therefore (w_h\ge6N) if (\sigma=0).

If (\sigma=h), use the cut Fourier argument with a stronger mean-zero bound. For (L(h)=1) put (A_L=((N-2q_L)^2-N)/2). Because (q_L) is odd and (t=\sqrt N) is divisible by four, each (A_L) is either at most (-2t+2) or at least (2t+2). Moreover (\mathbb E A_L=0): the average of each character value on (D) is zero except possibly at 0 or (h), neither of which lies in (D). The inequality ((A_L+2t-2)(A_L-2t-2)\ge0), averaged, gives (\mathbb E A_L^2\ge4N-4). Parseval for (1_D-1_{D+h}) yields (w_h=2\mathbb E A_L^2\ge8N-8).

Finally if (h\in D), each nonendpoint has (d_s\equiv1\pmod3). Degree one would give (k_s=(N-4)/3) even in (2), and the unique missing neighbor (t') must satisfy (s+t'=\sigma+h). There is at most one unordered pair of this sum, so at most two nonendpoints of degree one; all others have degree at least four. Thus (w_h\ge4N-12\ge3N). If (\sigma=0), the only possible pair is (\{a,b\}), so no nonendpoint has degree one and (w_h\ge4N-6).

In summary, for **every** direction (including nonvertical directions), (w_h\ge4\cdot2^n) for odd (n\ge3) and (w_h\ge3\cdot2^n) for even (n\ge4). The displayed casewise bounds are stronger. For (n=3) the odd bound is sharp for AB functions (all nonzero derivatives of a bent indicator are balanced), and this can also be directly checked for the Gold cube. No general sharpness is asserted.

## 4. Strictness of the even 3N bound for directions outside D

Suppose (n\ge4) is even, (h\notin D), (\sigma\ne h), and equality (w_h=3N) holds. The preceding argument excludes (\sigma=0); every missing vertex has degree three. Its closed neighborhood (B_s=\{s\}\cup M_s) is a four-set of sum (\sigma). Two distinct such four-sets cannot share two or more elements: intersection two would give four distinct elements summing to zero, intersection three would give two equal elements. For adjacent missing vertices their neighborhoods contain both endpoints and hence coincide. The missing graph is thus a union of disjoint K4s, each with point-sum (\sigma). Complementary edge sums in each such block differ by (\sigma), so (R+\sigma=R).

Choose (L) with (L(h)=L(\sigma)=1); the two nonzero distinct vectors are independent. The covered part (D\setminus R) is paired by (h) and (R) is paired by (\sigma), forcing (A_L=0). But (q_L) is odd by (L(\sigma)=1); the same cut-square congruence as the original theorem makes (A_L=0) impossible. Hence (w_h>3N). Each (d_s) is a multiple of three, and (w_h) even, so (w_h\ge3N+6) for all these directions; the other (h\notin D) cases already have stronger bounds. This strictness proof is independent of the Fourier mean-zero refinement.

The finite diagnostic in [sims/sidon_deficit_agent1.py](../sims/sidon_deficit_agent1.py) checks identities and bounds against actual XOR pair-sum supports. The general theorems above are analytic and do not depend on the finite test. A further open direction is a sharp bound in the nonzero graph-sum case, or a proof that all APN graphs of (n\ge3) have graph sum zero (a substantially stronger algebraic-degree question not proved here).
