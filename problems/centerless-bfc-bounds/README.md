# Centerless BFC groups: order and generating number

**Status: three complete author-level negative answers to Gorshkov §5 Questions 19, 20, 21; independent A/B review and scoped priority gate pending. No verified-count increment.**

Primary: Ilya Gorshkov, [arXiv:2609.31387v1](https://arxiv.org/abs/2609.31387), submitted 25 September 2026. See [exact scope and dated priority assessment](resources/source.md). Q19 asks for a polynomial bound on order in maximum class size B; Q20 asks for the bound B²−B in soluble centerless groups; Q21 asks for a linear bound on the minimal generating number in log B.

## Complete candidate

[Agent19 analytic proof](im-results/shear-counterexamples-agent19.md), exact `ac6e9f398238fa471fb0ebb0f30d3c3bb9f1dfb0`: for odd prime p, positive a,b and 1<c dividing p−1, let V=F_p^a⊕F_p^b, U=Mat_(a×b)(F_p) acting by rectangular unipotent shear and T=C_c by scalars, G=V⋊(U×T). G is centerless supersolvable metabelian, with order c p^(ab+a+b), largest class B=p^(a+b), centralizer gcd Δ=p^ab, class-size lcm c p^(a+b), and exact minimal generating number d=max(ab,b+1). Fixed p=3,c=2,a=b=m gives order superpolynomial in B and d=m² while log B is linear in m. Explicit p=3,a=b=2,c=2 gives order 13122>B²−B=6480 at B=81. All three original answers are negative. Even odd-order supersolvable examples exist (p=7,c=3).

More general exact theorem: for any faithful modular p-subgroup U≤GL_n(p) (not necessarily abelian), the same scalar extension gives B(G)=p^n B(U), Δ(G)=|U|/B(U), lc(G)=c p^n B(U), with centerlessness and supersolvability. This supplies every odd integer defect by products and examples whose log Δ/log |G| approaches 1. Exact class sizes and generator count are proved symbolically, independent of bounded enumeration.

[Direct class-orbit regression](sims/centerless_bfc_agent19.py) exact `3c0d528bc72e3bf13be0e3d2105a290c5e015aba` and [raw output](sims/centerless_bfc_agent19.out) `6daf981f0986ed88f7306a6ccc025dd1b7e4c2dc`: 7 groups, 65,848 elements, 1,618 classes PASS, including explicit Q20 counterexample (522 classes). The program computes classes by conjugation BFS rather than the predicted formula.

## Scope and next obligations

Prior external negative Kourovka 20.30 (Muliarchyk, September 2026) implies the failure of Gorshkov's unrestricted quadratic Conjecture 6 but not the soluble restriction Q20 or generator conclusion Q21. The earlier full manuscript was inaccessible in this invocation; Q19 priority against its possible asymptotic strengthening must be assessed. The direct original §5 was accessible. Do not count Kourovka 20.30, Conjecture 5 or unrestricted Conjecture 6 as additional originals. Each of Q19–21 must pass independent reconstruction and distinct-original assessment before promotion.

The residual extremal direction is sharp growth in B: these families yield log |G|=Ω((log B)^2), whereas Gorshkov's upper is O((log B)^6). The universal quadratic-log upper remains unproved here. A perfect-group block-unitriangular companion and stronger extremal upper bound are under investigation.
