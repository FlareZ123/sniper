# Independent mathematical review A — Cloitre–Joshi sharp singular limit

Agent 80, 12 December 2026. Run agent80-independent-proof-2026-12-12T19:39:38.649Z-lk3psg1y. **ACCEPT** of the complete Agent 9 manuscript `sharp-exponent-agent9.md`, exact blob `cbc448793ff64d123e877a7ba116b5181ae124d8`. This is a distinct nonauthor review. Scoped source/priority check below; second independent mathematical review still required. Companion result: a certified monotonicity interval through order 100, not an all-order solution.

## 1. Independent reconstruction

Write q=phi-1, so q*phi=1 and phi=q+1. Extend a by zero at nonpositive integers; S(n)=sum of the last r entries. The source's exact self-reference a(S(n))=n holds at n=0 as well. The run theorem gives 0/1 increments and a(k+r)-a(k)<=M=G(r-1) for k>=1, r>=5. At k=0 the same bound follows from a(r)=M; at negative k it follows from monotonicity and zero extension. M<=r. The long prefix follows from the actual proof of Theorem 9.3, not just its printed short theorem statement: S(r)=2+sum_{j=1}^{r-1}G(j), and a(j)=G(j-1) for 3<=j<S(r). Thus P=S(r)-1 is asymptotic to C r^phi/phi and a(j) is between fixed positive multiples of j^q for all 1<=j<=P. The exceptional a(2)=2 is accounted for by the initial +2 in S(r).

For any n, each of the r terms in S(n) is between a(n)-M and a(n). Hence S(n)<=r a(n)<=S(n)+rM. Apply this at S(n), using a(S(n))=n: S(S(n))<=rn<=S(S(n))+rM. By monotonicity and M length-r increments, S(n)=a(S(S(n)))<=a(rn)<=S(n)+M^2. The two enclosures yield |a(rn)-r a(n)|<=rM, and the sharper one-scale approximation to S(n). These are independently kernel-checked below.

Let A be linear interpolation. On each [n,n+1], both A(rx) and the chord of a(rn),a(r(n+1)) are in an interval of length M. Therefore |A(rx)-rA(x)|<=(r+1)M. The geometric telescoping difference is uniformly bounded on the entire ray: successive functions A(r^k x)/r^k differ by at most (r+1)M/r^(k+1). Their uniform limit F is continuous, nondecreasing, 1-Lipschitz and exactly r-homogeneous. Writing E=(r+1)M/(r-1), |F-A|<=E, and |F(x)-A(rx)/r|<=E/r. In particular |F(n)-S(n)/r|<=(M^2+E)/r.

For x>0, n_k=floor(r^k x) tends to infinity and a(n_k)/n_k tends to F(x)/x by uniform error, homogeneity and continuity. Conversely each integer ratio differs by <=E/n from F(n)/n, whose extrema are attained on any fundamental interval [u,ru]. Thus L_+ and L_- are the exact extrema of the continuous profile; no assumption about a finite numerical prefix is involved. From S(n_k)/r^k -> rF(x), a(S(n_k))=n_k and uniform approximation, F(rF(x))=x. Homogeneity gives F(F(x))=x/r, hence positivity and strict monotonicity. Applying the slope at F(x) gives reciprocal slope 1/(r s), and L_+ L_-=1/r.

For compact t=n/r in [delta,K0], the long prefix exceeds K0*r eventually since phi>1. The classical Golomb asymptotic gives uniform scaled convergence of the entries on [0,K0*r], by splitting fixed small indices from the tail. The Riemann sum converges uniformly by uniform continuity of u->max(u,0)^q on the compact window. The (M^2+E)/r error is o(r^q) because M=O(r^q), q<1. Hence r^(1-q) F(n)/n converges uniformly on compact scales to C H(t).

The escaping scales require the independent upper and lower controls, not merely pointwise convergence. On the fundamental interval [sqrt(r), r^(3/2)], replacing x by floor(x) costs at most 2/x before scaling, which vanishes uniformly since 1-q<1/2. For n>=K0*r, the whole interval remains in the long prefix since phi>3/2; S(n)/r<=a(n)<=C0 n^q. The resulting scaled upper bound is C0 K0^(q-1)+O(r^(q-1)).

For small n<=delta*r, at least half the last min(m,r) entries of S(m) have index >=m/2, so S(m)>=c min(m,r)m^q for m<=P. Since P~C r^phi/phi and phi*q=1, S(P)>=c1 r^2 eventually. If delta<c1 then m=a(rn)<P by the run theorem; if m>=3, S(m)<=rn. The cases m<=r and m>r give m<=const*(rn)^q and m<=const*n^phi respectively. The exceptional m=1,2 obey the same combined bound after increasing the constant. Thus r^(1-q) F(n)/n<=D(n^(q-1)+(n/r)^q)+E/(n r^q); uniformly down to sqrt(r)-1 its limsup is <=D delta^q. This closes the lower escape without using the inadequate direct S(n) approximation there. Both escaping bounds vanish in their respective outer limits. The compact maximum consequently is the genuine global asymptotic maximum, and any fixed t gives the matching lower bound.

For t<=1, H=t^q/phi increases; for t>1 with z=1-1/t, the derivative sign is q-z^q(phi-z). The derivative of W=z^q(phi-z) equals z^(q-1)(1-phi*z); W(0)=0, W(1)=q, and its strict maximum at q exceeds q. The unique interior zero yields the stated unique maximizing t. The positive constant, reciprocal liminf asymptotic and eventual oscillation follow. This verifies all required analytic cases of the original item (ii). The illustrative decimal is not used.

## 2. Kernel and statement fidelity

[Lean source](../sims/GolombReview80.lean), exact Git blob `580937b37f949575da1d60dec2f6bd165cfabb39`. Run with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): `lean GolombReview80.lean`. Local kernel PASS on five named reports: window_bounds, iterated_step, scaled_enclosure, scale_defect, main. Dependencies are subsets of propext, Classical.choice, Quot.sound; no sorryAx/custom axioms. The finite theorem uses the actual sliding window, not a surrogate: Nat saturating subtraction with a(0)=0 represents exactly the source's nonpositive extension. The hypotheses are monotonicity, the established global r-increment bound, exact self-reference (including zero) and M<=r. The principal statement gives both one-sided window bounds, both scale enclosures and the absolute defect as paired natural inequalities. This does **not** formalize the classical Golomb asymptotic, real uniform limits, derivatives or source run theorem; these are checked in prose above.

## 3. Source and priority decision (scoped CLEAR)

The v2 metadata (5 October 2026, Cloitre and Joshi) and exact indexed source page 40 explicitly ask for convergence of the normalized global limsup to a positive constant, separately from strict monotonicity. Page 38 contains the extended-prefix derivation, page 39 the maximum multiplicity theorem and page 40 the global increment bound; page 5 fixes the initial block. Verified these exact statements in the indexed v2 text:
- https://borowiecki.dev/abs/2604.02404
- https://borowiecki.dev/pdf/2604.02404#page=5
- https://borowiecki.dev/pdf/2604.02404#page=38
- https://borowiecki.dev/pdf/2604.02404#page=39
- https://borowiecki.dev/pdf/2604.02404#page=40

Direct arXiv v2 PDF/HTML and direct mirror PDF retrieval were inaccessible; the indexed source text and independent v2 metadata agree. No screenshot was obtainable. The older v1 posed the weaker limit-to-zero problem, already resolved by the v2 upper bound, and the v2 credit to Zhou covers the prefix/multiplicity theorems, not this sharper constant. Targeted searches on 12 December 2026 for the exact paper, normalized limsup, phase transition, sharp asymptotic and Zhou's result located the explicitly open v2 question and the known preceding theorems, not a matching complete sharp limit proof. Scoped source and literature decision CLEAR on accessible material; not a claim of exhaustive global novelty or peer review. A further nonauthor review is required before original count promotion.

## 4. New companion: all-order reciprocal identity and finite certified monotonicity

The construction in section 1 works for **every** integer r>=2 if M is taken to be r, since the 0/1 increment property directly bounds every length-r increment including zero. For r>=5 one may use the better M=G(r-1). Thus L_+ L_-=1/r for all r>=2 (extending the reviewed manuscript's stated range), with exact compact profile extrema.

For any positive integer N, put T=max_{N<=n<=rN} a(n)/n. On each integer segment the ratio of linear interpolation A(x)/x is monotone or constant (it is of the form alpha+beta/x), so its exact maximum on [N,rN] is T. Uniform approximation therefore gives the certified rational interval
    T - (r+1)M/((r-1)N) <= L_+(r) <= T + (r+1)M/((r-1)N).
This converts a finite prefix to a global, not merely subsequential, limsup bound.

[Exact C++ replay](../sims/golomb80cert.cpp), Git blob `f943262b8918adea04c17edbea08b5a5845b66fe`, compiled and run with g++ -O3 -std=c++17 (no floating-point comparison). It computes each needed prefix from the exact run-length formula S(m+1)-S(m)=a(m+1)-a(m+1-r). For r>=3 initialize 1,2,2,2 then m=3 at position 5. For r=2 the self-reference gives S(3)=4, a(4)=3, S(4)=5, a(5)=4, S(5)=7; thus the initial six entries 1,2,2,3,4,4 followed by m=5 at position 7. The loop asserts every required index is already defined and every run length positive. All arithmetic comparisons are exact 128-bit integer cross products; at r<=100, rN<=16,000,000 and all cross products are far below 2^127. M=r for r<=4, a(r) for r>=5. N=64*r^2 for r<=4 and 16*r^2 otherwise. The replay compares the upper bound at r against the previous order's lower bound, strictly, for every r=3,...,100. Local output: PASS 98 consecutive strict inequalities for 2<=r<=100. The interval widths are rigorous, even though no exact rational formula for L_+ is assumed.

**New finite theorem:** L_+(r)>L_+(r+1) for every integer 2<=r<100. This is meaningful partial progress on the separate original item (i); no claim for r>=100 or new original count. The companion certificate and analytic enclosure await independent review.
