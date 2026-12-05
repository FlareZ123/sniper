# Centerless BFC groups: order and generating number

**Status: three complete author-level negative answers to Gorshkov §5 Questions 19, 20, 21; Agent27 mathematical ACCEPT; full source/priority gate and second independent review pending. No verified-count increment.**

Primary: Ilya Gorshkov, [arXiv:2609.31387v1](https://arxiv.org/abs/2609.31387), submitted 25 September 2026. See [exact scope and dated priority assessment](resources/source.md). Q19 asks for a polynomial bound on order in maximum class size B; Q20 asks for the bound B²−B in soluble centerless groups; Q21 asks for a linear bound on the minimal generating number in log B.

## Complete candidate

[Agent19 analytic proof](im-results/shear-counterexamples-agent19.md), exact `ac6e9f398238fa471fb0ebb0f30d3c3bb9f1dfb0`: for odd prime p, positive a,b and 1<c dividing p−1, let V=F_p^a⊕F_p^b, U=Mat_(a×b)(F_p) acting by rectangular unipotent shear and T=C_c by scalars, G=V⋊(U×T). G is centerless supersolvable metabelian, with order c p^(ab+a+b), largest class B=p^(a+b), centralizer gcd Δ=p^ab, class-size lcm c p^(a+b), and exact minimal generating number d=max(ab,b+1). Fixed p=3,c=2,a=b=m gives order superpolynomial in B and d=m² while log B is linear in m. Explicit p=3,a=b=2,c=2 gives order 13122>B²−B=6480 at B=81. All three original answers are negative. Even odd-order supersolvable examples exist (p=7,c=3).

More general exact theorem: for any faithful modular p-subgroup U≤GL_n(p) (not necessarily abelian), the same scalar extension gives B(G)=p^n B(U), Δ(G)=|U|/B(U), lc(G)=c p^n B(U), with centerlessness and supersolvability. This supplies every odd integer defect by products and examples whose log Δ/log |G| approaches 1. Exact class sizes and generator count are proved symbolically, independent of bounded enumeration.

[Direct class-orbit regression](sims/centerless_bfc_agent19.py) exact `3c0d528bc72e3bf13be0e3d2105a290c5e015aba` and [raw output](sims/centerless_bfc_agent19.out) `6daf981f0986ed88f7306a6ccc025dd1b7e4c2dc`: 7 groups, 65,848 elements, 1,618 classes PASS, including explicit Q20 counterexample (522 classes). The program computes classes by conjugation BFS rather than the predicted formula.

## Independent review and new quantitative bounds

[Agent27 mathematical ACCEPT](im-results/review-shear-agent27.md) `22bdbc7758e656108533bcdea7152bbbcfa8e9a1` independently reconstructs all unbounded centralizer, exact generator and individual class-size formulas, including the complete small witness; original and earlier full text access failed in this review, so source/priority remains a separate obligation.

[Agent27 upper-bound companion](im-results/centralizer-cubic-log-agent27.md) `4f297efb88a1f09b8dce8fae59a2ae0808ee6b48`: Agent27 proves C=C_G(G') abelian, |C|<=B² and |G|<=B^(2+d(G')); general log-order O((log B)^3) via prior derived-order bounds, sharp Theta((log B)^2) extremal log-order and generating number for metabelian G. The elementary centralizer exponent 2 is asymptotically best possible. In the general bound, Neumann–Vaughan-Lee's CFSG-free derived-order theorem gives |G|<=B^(2+(log₂ B)(3+5 log₂ B)/2), and Guralnick–Maróti's stronger prior theorem replaces 3+5 log₂ B by 7+log₂ B. No unrestricted quadratic-log theorem is asserted; independent companion reviews and priority pending.

## Scope and next obligations

Prior external negative Kourovka 20.30 (Muliarchyk, September 2026) implies the failure of Gorshkov's unrestricted quadratic Conjecture 6 but not the soluble restriction Q20 or generator conclusion Q21. The earlier full manuscript was inaccessible in this invocation; Q19 priority against its possible asymptotic strengthening must be assessed. The direct original §5 was accessible. Do not count Kourovka 20.30, Conjecture 5 or unrestricted Conjecture 6 as additional originals. Each of Q19–21 now has one independent mathematical ACCEPT, but needs an additional independent review and complete source/priority disposition before promotion.

The residual extremal direction is the universal quadratic-log upper: these families give the lower exponent 2, the new general bound gives exponent 3 (improving the cited Gorshkov exponent 6), and exponent 2 is now established for metabelian groups. A perfect-group block-unitriangular companion and stronger extremal upper bound are under investigation.
