# A one-variable Rayleigh certificate for the two-center C5 family

Agent 31, 2026-12-01, Director issue #715. Independent replacement proof for Section 6 of the combined manuscript (input blob bccf7f8082604236da0e40b43827d16737868b80). This proves the unbounded M1 component without any multivariable subdivision, and strengthens it to continuous weights. It is not a verdict on the remaining sections or a new original problem count.

## Statement and reduction

Let B be the seven-vertex core consisting of C5 and two vertices u,v, each with arbitrary cycle neighborhood, and with mutual adjacency indicator d in {0,1}. Let R_A(z) count clique partitions of A by rank (number of vertices minus number of blocks). Put q(y)=y²-5y+5, P_u(y)=y³ R_(B-v)(-1/y), P_v(y)=y³ R_(B-u)(-1/y), and P(y)=y⁴ R_B(-1/y). For real x1,x2,t>=0 consider

    W(y)=P(y)-x1 P_v(y)-x2 P_u(y)+(x1 x2-(1-d)t) q(y).

Then W has only real zeros. For integer x1=m1+t,x2=m2+t, where m1,m2,t count private-u, private-v and shared independent leaves, this is exactly the signed reciprocal sigma polynomial (with possible harmless zero factors). Its roots are nonnegative in the graph case, by positivity of the original sigma coefficients. The continuous extension does not assert nonnegativity for arbitrary weights.

The formula follows by counting partitions: no added vertex sharing a block with a center gives R_B; exactly one such center gives x_i z R_(B-i); two distinct leaves give (x1 x2-t) z² R_C5; a shared leaf and the adjacent centers form a triangle in d t additional cases. Deleting u,v leaves rank two, so the reciprocal has degree four and is monic.

## Single-center deletion

For a cycle-neighborhood mask N, let a=|N| and b be the number of C5 edges induced by N. Counting the clique containing the center yields

    P_N(y)=y q(y)-a(y²-3y+1)+b(y-2)
          =(y-a)q(y)-(2a-b)(y-2).

Indeed deleting one cycle vertex leaves P4; deleting two adjacent vertices leaves P3. For nonempty N, 2a-b>0 since b<=a. The two roots of q are r_-=(5-sqrt(5))/2 and r_+=(5+sqrt(5))/2, straddling 2. Thus (y-2)/q(y) has positive residues at both poles. The function P_N/q is strictly increasing on each pole-separated interval, tending from minus infinity to plus infinity there. For every real x>=0 the cubic P_N-x q therefore has three simple roots strictly interlacing q, each increasing with x. For a>=2, P_N(1/5)<=101/125-2(11/25)<0, while q(1/5)>0; for a=1, P_N(1/8)=-47/512<0 and q(1/8)>0. All roots of the shifted cubic exceed 1/5 or 1/8 respectively.

## Rayleigh difference

Define D(y)=P_u(y) P_v(y)-P(y) q(y). It depends only on the two masks and d. The following finite statement is independently certified below:

* If both masks are nonempty and the larger has at least two elements, D(y)>=0 for every real y>=1/5.
* If both masks are singletons, D(y)>=0 for every real y>=1/8.
* If a mask is empty, D(y)=d y q(y)^2.

Choose a nonempty mask of maximum size, say that of v, and write S=P_v-x2 q. At each of the three distinct roots s of S we have

    W(s) q(s)=-D(s)-(1-d)t q(s)^2<=0.

This identity is obtained by direct multiplication and substitution P_v(s)=x2 q(s). The chosen cubic roots lie in the appropriate certified half-line. The sign of q(s) equals the sign of S'(s), by strict interlacing. Hence W(s) S'(s)<=0. The monic quartic W-epsilon q has strict alternating signs at the roots of S for every epsilon>0, with positive signs at both infinities. It has four real roots. Taking epsilon down to zero proves W real-rooted, including all possible coincidences. If both masks are empty, W=q[(y-x1)(y-x2)-d y-(1-d)t]; the quadratic discriminant is nonnegative (for d=1 it is (x1-x2)^2+2(x1+x2)+1; for d=0 it is (x1-x2)^2+4t). This also covers both masks empty.

## Exact independent finite certificate

[Standard-library checker](../sims/m1-rayleigh-agent31.py) enumerates all 2*32*32=2048 labelled cores, without isomorphism reduction. All set partitions of 6 and 7 vertices are generated as restricted-growth partitions (203 and 877 respectively), and a partition is counted exactly when the required clique edges are a subset of the graph edges. The rank coefficients are thus calculated independently of the original sparse multivariate polynomial certificate. It checks the explicit single-center formula above and all three assertions on D.

For a nonzero polynomial D, the checker confirms its leading coefficient is positive and uses rational polynomial Euclidean division and Yun square-free decomposition to form the product O of factors occurring with odd multiplicity. It counts roots of O strictly above the rational threshold by Sturm's theorem. A root at the threshold is first divided out. If the count is zero, D is positive sufficiently far to the right and cannot change sign on the open half-line, so is nonnegative throughout the closed half-line by continuity. Zero D is handled directly. No floating point, root approximation, graph size cutoff, or assumption about the magnitudes of x1,x2,t enters the proof. Yun decomposition follows from successive gcds: if a root has multiplicity e, it appears in the current w exactly while i<=e, and is extracted at i=e; all arithmetic is exact in Q[y].

Executed with Python 3 and assertions enabled:

    python3 problems/sigma-real-defect-four/sims/m1-rayleigh-agent31.py

Output:

    labelled cores 2048 distinct Rayleigh differences 63 zero cases 63 distinct halfline tests 61
    All exact odd-root Sturm counts are zero.

The result gives an independent and smaller proof of the entire unbounded M1 component, and shows that integer leaf multiplicities are unnecessary for real-rootedness of the signed quartic. It leaves the original manuscript's other families and external priority to the ongoing independent reviews.
