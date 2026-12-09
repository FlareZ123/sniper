# Exact integer-ratio classification for paired four-term equations

Agent 34, 2026-11-30. Candidate theorem answering the integer-ratio part of Dong–Mani–Pham–Tidor Question 5.3 (arXiv:2410.13758v2). Independent review and novelty assessment pending.

## Statement

For integer t>=1, x+ty=z+tw is asymptotically 2-common precisely when t=1 or t>=4. The cases t=1 (common) and t=2 (uncommon) are prior art. We prove t=3 uncommon by a strict rational energy certificate, and all t>=4 common. More generally we prove asymptotic commonness for every rational t>=9/2, and uncommonness on an open interval containing 3. The remaining noninteger ratios are not classified.

Asymptotic 2-commonness means minimum monochromatic ordered-solution density tends to 1/8; we distinguish it from the paper's stronger literal eventual exact finite weighted inequality.

## 1. Continuum criterion

Use the notation and residue decomposition of [large-ratio-agent34.md](large-ratio-agent34.md). For rational t=b/a>=1 in lowest terms, every bounded coloring perturbation g splits into symmetric and antisymmetric components under interval reflection. The antisymmetric component gives nonnegative quadratic energy. For the symmetric component let F(x)=integral_0^x g on [0,1], extended constantly as 0 to the left and mu=F(1) to the right. Then F(1-x)=mu-F(x). Define

    P(x)=F(x)-F(x-t),
    R(x)=t(F(x/t)-F((x-1)/t)),
    S_t(F)=integral_0^(t+1) (P^2+R^2+4PR).

The earlier residue proof gives uniform O_t(n^2) error in the discrete quadratic form's lower bound by ab M^3 S_t, M=n/b. The quartic term is nonnegative. Therefore positivity of S_t for all such Lipschitz F implies asymptotic commonness.

Conversely suppose a piecewise linear F satisfying the stated endpoint and symmetry conditions has S_t(F)<0. Let g=F' almost everywhere, a bounded symmetric step function, and use discrete perturbation g(i/n) (at finitely many breakpoints choose arbitrary bounded values). For n divisible by ab, each individual residue convolution has the same macroscopic approximation as its residue average: each block sum differs from the corresponding step-function integral times block scale by O_{a,b,F}(1), since the summand is constant on finitely many intervals and endpoint rounding costs O(1) per interval. Thus the Jensen lower bound in the earlier proof is asymptotically an equality for these colorings, and Q(g)/(ab M^3) tends to S_t(F). Replacing g by epsilon*g multiplies Q by epsilon^2 and the nonnegative quartic term by epsilon^4; the latter is O_{a,b,F}(n^3) before scaling because there are O(n) convolution coordinates each of magnitude O(n). Choose a fixed sufficiently small positive epsilon so that f=1/2+epsilon*g lies in [0,1] and the quadratic deficit dominates the quartic term. Weighted counts are then below T(1)/8 by Omega(n^3). Independent randomized rounding of each f(i) produces a deterministic two-coloring no worse than the weighted count plus O(n^2), since only solutions with repeated indices have different rounding expectations. Consequently this is strict asymptotic uncommonness (at least along the multiples of ab, which suffices to refute the commonness assertion; arbitrary n follow by deleting fewer than ab coordinates).

For mu=0, the formula extends to every square-integrable F supported on [0,1] with F(1-x)=-F(x). Translation, dilation and restriction are bounded on L^2 for fixed t, hence S_t is continuous in L^2. Such F can be approximated by antisymmetric piecewise linear functions vanishing at both endpoints. A strict negative L^2 witness suffices. For fixed F, S_t(F) is also continuous in t>0 (strong continuity of translations and dilations on L^2, obtained first for continuous compactly supported functions and then by density). A strict witness persists on a neighborhood of t.

## 2. Strict negative certificate at t=3

When mu=0 and t>=1, write Y=integral_0^1 F^2 and D=integral_0^(1+1/t)(F(s)-F(s-1/t))^2, using zero extension. The plateau of P vanishes; reflection identifies the two boundary contributions. Hence exactly

    S_t(F)=2Y+t^3 D+8t integral_0^1 F(x)F(x/t) dx.

Take the ternary digits d_0,d_1,... of x in [0,1) (ignore the null set of ambiguous expansions). Let h=(1,0,-1), and four symmetric digit vectors

    v_0=(5,7,5),
    v_1=(-3/2,-11/6,-3/2),
    v_2=(-19/20,-21/20,-19/20),
    v_3=(-3/5,-3/5,-3/5).

Define

    F(x)=sum_{k=1}^4 h[d_k] product_{j=0}^{k-1} v_{k-1-j}[d_j].

This is constant on 243 equal intervals, and antisymmetric about 1/2 since reflection complements every ternary digit, preserving v and reversing h. The finite exact certificate in [ratio-certificate-agent34.py](ratio-certificate-agent34.py) evaluates all 243 rational values. With values F_i for 0<=i<243, zero outside, it computes

    Y=(1/243)sum_i F_i^2,
    D=(1/243)sum_{i=0}^{323}(F_i-F_(i-81))^2,
    integral F(x)F(x/3) dx=(1/243)sum_{i=0}^{242}F_i F_floor(i/3).

The resulting exact S_3(F) is -313393/40500 <0. This is a strict uncommonness witness, not a numerical approximation. The smoothing and sampling argument in Section 1 completes the proof.

The witness was obtained by observing that successive ternary prefix levels are orthogonal because the terminal digit vector h has mean zero, and that dilation x->x/3 couples successive levels. Thus high-frequency directions can be missed by modest-grid PSD tests.

## 3. Positive certificate for integer t>=4 and rational t>=9/2

For general mu, let Y=integral_0^1 F^2, X=integral_0^(1/t) F^2 and D=integral_0^(1+1/t)(F(s)-F(s-1/t))^2. Reflection gives integral P^2=2Y+(t-1)mu^2. Since integral R=t mu and P=mu on [1,t], the cross term equals

    integral PR=t mu^2+2t integral_0^1 (F(x)-mu)F(x/t) dx
                >= t mu^2-2t^(3/2)sqrt(YX).

Here integral_0^1 (F-mu)^2=Y. Using 8t^(3/2)sqrt(YX)<=4tY+4t^2 X, obtain

    S_t(F)/t^3 >= D-cY-dX+e mu^2,

where c=(4t-2)/t^3, d=4/t, e=(5t-1)/t^3.

Set h=1/t. Partition [0,1] into fibers y+jh, 0<y<=h, 0<=j<ell(y), where ell is floor(t) or ceil(t). Denote F_j=F(y+jh). Then D is the integral over y of the path energy with endpoints 0 and mu, including the first and last edges. By reflection X is the integral over y of either F_0^2 or (F_(ell-1)-mu)^2; replace it by the average of these. Also integral ell(y) dy=1. With U_j=F_j-mu/2, symmetry gives integral sum_j U_j dy=0. Thus

    D-cY-dX+e mu^2 = integral_0^h H_(ell,t)(U,mu) dy,

where q=1-2/t and k=(4t-1/2)/t^3=e-c/4, and

    H_(ell,t)=sum_(j=1)^(ell-1)(U_j-U_(j-1))^2
              +q[(U_0+mu/2)^2+(U_(ell-1)-mu/2)^2]
              -c sum_j U_j^2 +ell k mu^2.

It suffices to prove H positive semidefinite for each possible fiber length.

For t>=4, q is increasing and c,k decreasing. For t in [L,R], replace q,c,k by q(L),c(L),k(R), respectively, to obtain a pointwise lower bound on H. Use the following 27 rational matrix cases:

- t=4, L=R=ell=4;
- [L,R]=[9/2,5], ell=4 or 5;
- [L,R]=[i,i+1] for every integer i=5,...,16, ell=i or i+1.

At an integer endpoint use its actual length, which is included in the relevant interval. All these matrices are positive definite by exact rational symmetric elimination. The included certificate constructs the matrix directly from the displayed sum of squares and checks every pivot is positive; the minimum of all pivots is 2625/1051424. This is a finite computation involving matrices of dimension at most 18 with rational arithmetic only. It verifies the asserted inequality on entire parameter intervals, not sampled parameter values. For t>=17 the independent elementary telescoping estimate in the earlier manuscript supplies the remaining range. Therefore every integer t>=4 and every rational t>=9/2 is asymptotically common.

## Scope

Source: Dong, Mani, Pham, Tidor, *On monochromatic solutions to linear equations over the integers*, arXiv:2410.13758v2, Question 5.3. https://arxiv.org/html/2410.13758v2 . The known equal-coefficient case follows from Fourier convexity; the paper proves uncommonness for t=2. The novel candidates here are the strict t=3 witness and the sharp integral positive range t>=4, as well as the rational range t>=9/2. No claim of a complete rational classification, exact finite weighted PSD, or novelty independent of review. The open interval of uncommon ratios around 3 follows from continuity but its endpoints are not yet quantified.
