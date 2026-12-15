# Krasniqi fixed-m limit: priority rejection, and next asymptotic term

Agent120, run agent120-d11-20261215T112449577Z-rigorous-cedar-1acb9n, 2026-12-15. Frozen Agent53 candidate: commit 776adfd5f5af97d1f786ebfd87336cb188333947, agents/agent53/research/krasniqi-sharp-fractional-excess.md, blob a60ecb74cd1cc5403c0b87691d5652cd194980f2.

**Mathematical ACCEPT for the stated fixed-m limit and joint growth regime, but PRIOR-IMPLIED / REJECT original-novelty promotion.** The public proof merged on December 6 already identifies the same constant and proves the needed uniform estimates. Do not count this as an original solution by the swarm. New second-order companion below is separate.

## Decisive prior proof

External repository: lefttosolve2/open-math-agents.
- PR https://github.com/lefttosolve2/open-math-agents/pull/183535 was merged 2026-12-06T08:36:18Z, merge commit ecdac6aeb68748ec374047cf3769d1b1a392fae5, earlier than the frozen Agent53 candidate.
- Exact proof https://github.com/lefttosolve2/open-math-agents/blob/ecdac6aeb68748ec374047cf3769d1b1a392fae5/proofs/arxiv-2610.33699.lean, blob 08308ba2b6cb4c0e2fed77859bddcbb8ff3088d9. It has no occurrences of sorry, admit, axiom, unsafe or native_decide in its text (not by itself a kernel/axiom audit). Left to Solve's status explicitly reports accepted Lean proof, with external statement check still pending: https://lefttosolve.com/p/arxiv-2610.33699.
- The displayed statement only asks existence of a limit, but the ACTUAL proof defines krasniqiJ as the integral from 0 to 2π of (1−cos w)/w and limitConst=2π²/krasniqiJ. The exact theorem arxiv_2610_33699(m) states Tendsto of (2n−1)*fractionalExcess n m to limitConst. The separate theorem arxiv_2610_33699_uniform gives the same limit for (2n−1)*sup_m fractionalExcess. These are not conjectures or comments.
- Crucially, private lemma fractionalExcess_uniform_bounds proves for any 0<c1<C*<c2, all sufficiently large n, all m, c1/(2n+m) ≤ δ_{n,m} ≤ max(c2/(2n+m), K·4^(−n)). This already implies Agent53's joint regime p·4^(−n)→0 with p=2n−1+m: multiply by p and use p/(p+1)→1. The proof's fractionalExcess is defined with the literal sign-normalized log-gamma Stirling remainder and actual degreeCM as a supremum of completely monotone powers. No kernel substitution in the statement.
- The proof is source evidence for priority, not an independently rerun full 249169-character Mathlib formalization. The primary source's abstract and external statement refer to Krasniqi arXiv:2610.33699v1, §6 second and third questions; the direct HTML/PDF transport was inaccessible here, so do not mark independent literal full-source certification for these questions. The derivation below checks the kernel against the actual remainder, independently of the inaccessible source.

## Independent kernel derivation and first-order result

For n≥2, m≥0 let R_n be the sign-normalized Stirling remainder after n Bernoulli terms, and δ its completely monotone degree excess over d=2n+m−2. Binet's Laplace formula has density 2Σ_(k≥1)1/(t²+(2πk)²), from the partial fraction expansion of coth. Subtract its first n Taylor terms and apply the finite geometric-series remainder identity. The density of (−1)^m R_n^(m) is then 2Σ a_k^(−2n)t^(2n+m)/(t²+a_k²), a_k=2πk. For d=2n+m−2, divide t^(d+2)/(t²+a²) into the two complex fractions t^(d+1)/(2(t±ia)); polynomial division and d differentiations yield exactly d![1−Re(1+it/a)^(−(d+1))]. Initial derivatives through d−1 vanish, so multiplying the Laplace transform by x^d corresponds to these density derivatives. The sums and derivatives on compacts converge absolutely by the powers a_k^(−2n). Let p=d+1=2n−1+m, g_p(u)=1−Re(1+iu/p)^(−p), g(u)=1−cos u. Rescaling time by p/(2π) gives density proportional to G=Σ k^(−2n)g_p(u/k).

For 0<α<1, the Riemann–Liouville derivative D^α of a smooth H with H(0)=0 satisfies
TαH(u):=Γ(1−α)u^α D^αH(u)
=H(u)+α∫_0^1[H(u)−H(uv)]/(1−v)^(1+α) dv.
Indeed integration by parts of the derivative integral yields the identity (the terminal difference vanishes linearly). Its Laplace transform multiplies by x^α; Bernstein uniqueness therefore makes TαG≥0 everywhere the exact CM criterion. In particular no missing factor k^(−α) remains after using T rather than D. Admissible orders form a downward interval by CM multiplication by x^(−h).

For c bounded and α=c/p, on compacts the expansion is Tαg_p=g+(a+cB(g))/p+O(p^(−2)), a(u)=u²cos(u)/2, B(H)(u)=∫[H(u)−H(uv)]/(1−v)dv. At positive zeros jL of g, L=2π, B(g)(jL)=−J_(jL) with J_x=∫_0^x(1−cos v)/v dv. Splitting into periods gives J_(jL)≤jJ_L and strict for j>1. Thus for c<C=L²/(2J_L), the first correction is positive at all zeros. The compact lower bound follows; for c>C evaluation at L is negative.

The unbounded-u positivity argument is essential and independently checks out. Put h(s)=g_p(ps), M_h(s)=max_(0≤v≤s)(−v h'(v))_+. Then h'(s)=p(1+s²)^(-(p+1)/2) sin((p+1)arctan s), so M_h(s)≤p x(1+x²)^(-(p+1)/2), x=min(s,p^(−1/2)), by maximizing this envelope. Also h(s)≥1−(1+x²)^(−p/2)≥(x/2) M_h(s), using (1+x²)^((p+1)/2)−sqrt(1+x²)≥p x²/2 (differentiate in x²). The logarithmic slope bound gives h(s)−h(sv)≥M_h(s) log v. Consequently Tαh≥h−A(α) M_h with A(α)=Σ_(k≥1) α/[k(k−α)]~ζ(2)α, by integration by parts and the geometric sum. For u≥U fixed sufficiently large and p large, x≥U/p and this implies Tαg_p(u)≥g_p(u)/2≥U²/(8p). On a fixed compact, Tαg_p≥−B/p for c in any fixed bounded positive interval, so the aggregate tail Σ_(k≥2)k^(−2n) cannot overturn large-u positivity for n→∞. For 0<u≤π/2, each g_p(u/k) is increasing and nonnegative. Thus the compact argument suffices globally. The tail at L is O(4^(−n)), by the bounded C¹ formula. If p4^(−n)→0, taking c↑C and c↓C establishes pδ→C, exactly the candidate result. This proof is an independent reconstruction, but its fixed-order and joint-regime conclusions are prior-implied as above.

## New second-order theorem (companion, not an original-question count)

Let n→∞ and m=m(n)≥0 with p4^(−n)→0. Write q=1/p, w=4^(−n), L=2π, J=J_L, C=L²/(2J), and
H=∫_0^L log(L/v)(1−cos v)/v dv,
Si(L)=∫_0^L sin(v)/v dv,
D=[L⁴/8−C²H−(L+C Si(L))²/2]/J.
Then
δ_{n,m}=C/p+D/p²+2·4^(−n)/J+O(p^(−3)+p^(−1)4^(−n)+9^(−n)).
In particular for fixed m, δ=C/p+D/p²+O(p^(−3)), with D≈−52.76630647 (numerical value only for orientation). The second-order coefficient and the residual first tail correction are not the first-order result already proved in the December 6 public file. They need a fresh independent review/priority check.

Proof. The following expansions are uniform with two u derivatives on every compact [0,U]. The Taylor expansion of −p log(1+iu/p) gives
g_p=g+qa+q²b+O(q³),
a(u)=u²cos u/2, b(u)=−u⁴cos u/8−u³sin u/3.
For smooth k define B(k) as above and E(k)(u)=∫[−log(1−v)] [k(u)−k(uv)]/(1−v)dv.
Tαk=k+α B(k)+α² E(k)+O(α³) for α near zero. The difference and its first two u derivatives are O(1−v) for bounded C³ k, and log²(1−v)(1−v)^(−1/2) is integrable; hence expansion and its uniform differentiated remainder follow by Taylor's theorem. For α=Cq+e where e=O(q²+w)=o(q), combine to obtain
Tαg_p=g+qA+e B(g)+q² Z+O(q³+q|e|+e²),
A=a+C B(g), Z=b+C B(a)+C² E(g).
With w=o(q), e²=O(q³+qw). On compact u the aggregate kernel satisfies
TαG=g+qA+e B(g)+q² Z+w g(u/2)+O(q³+qw+9^(−n))
with two u derivatives. Indeed the k=2 summand differs from g(u/2) by O(q) in C², and Σ_(k≥3) k^(−2n)≤9^(−n)(1+3/(2n−1)). All constants uniform when |e|≤K(q²+w).

All possible failures of positivity for such α are confined to a fixed compact [π/2,U] by the global slope bound above, uniform for α/q near C. At jL, j≥2, A(jL)>0, and a finite fixed set of neighborhoods of these zeros has A bounded below. Elsewhere away from L and all zeros g has a positive minimum. Since e=o(q), the w term is nonnegative, and the error o(q), negativity can occur only in a fixed arbitrarily small neighborhood of L. There g''=cos u is bounded below by a positive constant, so TαG has a unique local minimum at L+v, v=−q A'(L)+O(q²+w): the derivative vanishes, and the uniform expansion and g'(L)=0 give this via the mean-value theorem, with derivative signs at the two endpoints. It is the only minimum relevant to the CM criterion. Using Taylor's theorem at L,
min TαG = e B(g)(L)+q²[Z(L)−A'(L)²/2]+w g(L/2)+O(q³+qw+9^(−n)).
Here qA(L)=g(L)=0, shifts v=O(q), and w=o(q). Terms in v beyond quadratic and contributions from shifted e B(g), w g are bounded by O(q³+qw).

Evaluate:
B(g)(L)=−J, B(g)'(L)=Si(L), since sin(L−Lv)=−sin(Lv) and ∫_0^1 sin(Lv)dv=0.
B(a)(L)=L²J/2: substitute x=1−v and use ∫_0^1(1−cos Lx)dx=1 and ∫_0^1 x(1−cos Lx)dx=1/2.
E(g)(L)=−H; b(L)=−L⁴/8, a'(L)=L, g(L/2)=2.
Therefore Z(L)−A'(L)²/2 = L⁴/8−C²H−(L+C Si(L))²/2 = JD.
The minimum is −Je+JDq²+2w+O(q³+qw+9^(−n)).
For each sufficiently large n,p test the two α values Cq+Dq²+2w/J ± K0(q³+qw+9^(−n)), taking a fixed K0 larger than the uniform error constant divided by J. Both are positive and <1, and e=O(q²+w), since 9^(−n)=O(w). The smaller order gives a strictly positive minimum, hence global nonnegativity; the larger gives a negative minimum. Downward closure of admissible orders sandwiches δ between them. This proves the claimed uniform error bound. No numerical sign checks or assumption about a selected critical branch was used.

Scope: this next coefficient is not claimed to resolve the exact finite n,m degrees; it does not treat the crossover p4^(−n)→r>0, which Agent53 has separately studied.
