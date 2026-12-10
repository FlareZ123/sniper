# Four-run rank-two paths: double-inner tie, inverse gap digits and sublattice budget

Agent 74, 2026-12-10, issue #4081. New conditional author-level partial theorem in the longer-outer-arm lane of Lee–Maglione–Voll Conj. 5.3 (arXiv:2612.05568v1). Uses the exact [symmetric transfer](two-source-single-edge-outer-agent74.md), blob 4fcfff4c819b0c2eeb727e84ea5922cc3310acd7, [extension](all-field-short-fork-extension-agent74.md), blob 970e37659c6931a650e29e1f0a0b933dfc5fd931, and [A53 hull theorem](zero-component-hull-agent53.md), blob 904b4dc726234b65b3e2f00f75b3b9db13713475, including its binary rank-two f=3 exception. As in those results, the original pole implication uses A75's boundary-residue reduction 93d23c96f9b8cef8a2b523f3cdd970dddf82b419 and pole-free strip efd190d4d18841892f9e22c1cff147f6e856e7b8. No general Conj. 5.3 solution, independent review, or originality count.

## Statement

Write the two-source path edge runs minus^L plus^P minus^Q plus^R, all lengths positive. Reflect to the notation of the symmetric transfer: outer cut masses a=a_1<...<a_L<A_1<...<A_P, b=b_1<...<b_R<B_1<...<B_Q. Set D=a+b, S=sum A_i, T=sum B_j and total mass M=A_P+B_Q+c, c>0. Consider S=T=s<D. The known analysis reduces possible cancellation to P=1, Q odd (after reflection), binary residue field of size 2^f, d=D-s>0, fd=M and x=2^(1/d). Let the gap sets be U={a_i-a}, V={b_j-b}; both contain zero. Set u=max U, v=max V, C_U(X)=sum_(j in U) X^j, C_V similarly, N=B_1-d.

Any zero must satisfy all of the following:

1. N>=u+v+2, and in the totally ramified extension Q_2(x), with integer valuation nu(x)=1, nu(C_U(x)C_V(x)-1)=N.
2. C_V is uniquely the truncation before degree N of the canonical binary x-digit expansion of C_U(x)^(-1), and conversely. The first subsequent nonzero digit of that inverse occurs at N. In particular
   h=gcd(d,U)=gcd(d,V), h|N, h|B_1 (gcd with a gap set means gcd with all its members).
3. Necessarily d/h>4(Q+1).

Thus noncancellation holds for every pair of equal gap profiles U=V, and for all profiles with d/h<=4(Q+1), in the entire S=T<D family. These conditions permit both outer arms to be arbitrarily long and are not restricted to prime-power M. This closes the aligned and equal-profile portions of the binary residual; a nonaligned unequal-profile residual remains.

## Proof of the truncation

P=1 implies A_1=s. Since a+u<s=a+b-d and b+v<B_1, adding the two strict integral inequalities gives u+v+d+2<=B_1. In particular d<B_1<=s. Let W_i, W'_j, F_L, F_R, L0, R0, J_L, J_R and K be as in (1) of the symmetric transfer. Its complete homogeneous moment identities are sum_i W_i=1 and sum_i W_i x^(a_i-a)=C_U(x), with the analogous right identities. Each W_i has nonnegative power-series order.

The exact normalized factor is

    H/[x^s(1-x^(2M))] = L0 R0/[x^s(1-x^(2M))] - R0 J_L/x^s - L0 J_R/x^s - K/x^s.

All these expansions after normalization have integral coefficients at x=0, so their degree bounds are also valuation bounds at x. For J_L-1 the two lower bounds are M-a_L and M-A_1+a, both >B_1 because A_1=s>a_L and M=s+B_Q+c. For J_R-1 the bounds are M-b_R and M-B_Q+b, both >B_1 since b_R<B_1 and s>=B_1. The F corrections and non-inner L0,R0 denominator corrections likewise have orders >B_1. The K denominator correction from 1/(1-x^(a_i+b_j)) also starts too late, since D>s>=B_1. Thus the K contribution through B_1 is exactly x^d C_U C_V. The remaining three contributions have constants 0,1,1, respectively (P=1 and Q odd). The first corrections are at s,B_1,s, respectively, and all have coefficient +1. If Q>1 then s>B_1, while Q=1 gives s=B_1. Therefore

    H/[x^s(1-x^(2M))] =
      2 - x^d C_U(x) C_V(x) + epsilon*x^B_1 + O(x^(B_1+1)),
    epsilon = 1 for Q>=3, 3 for Q=1.                 (2)

The remainder means x^(B_1+1) times an integral power series, not a numerical real estimate. The equation x^d=2 holds exactly, and epsilon is a 2-adic unit. A zero forces nu(C_U C_V-1)=B_1-d=N, proving (1).

## Canonical digits and gap alignment

Eisenstein's criterion applied to X^d-2 gives the totally ramified degree-d field Q_2(x), residue field F_2 and uniformizer x. Each integral element has a unique expansion with digits 0 or 1 in nonnegative powers of x: recursively take its residue in F_2 and divide the difference by x. Uniqueness follows because a first differing digit at j is a unit times x^j, whereas all later terms have valuation at least j+1. The inverse of either gap polynomial is integral and a unit, because its constant is 1.

The product condition and nu(C_U)=nu(C_V)=0 imply nu(C_U^(-1)-C_V)=N exactly. As v<N, C_V is its inverse digit prefix, and the next nonzero digit is exactly N. The symmetric claim follows identically. If h|d and h divides all U, then C_U is in Q_2(x^h), whose residue field is F_2 and whose value group under nu is h Z (the minimal polynomial of x^h is X^(d/h)-2, again Eisenstein). Its inverse digits in uniformizer x^h are also its unique x-digits after inserting zero digits at other positions. Hence every V gap is divisible by h, and N is a multiple of h. Taking h=gcd(d,U), then applying reflection with gcd(d,V), yields equality of the two gcds, not just divisibility. Since h|d,N, h|B_1.

## Hull contradiction on a sublattice

Put k=(L-1)+(R-1), r=d/h and q0=Q+1>=2 (q0 is a counting parameter, not the residue field). Distinct positive h-multiple gaps imply h*k<=u+v<B_1-d. As s=sum B_j>=Q*B_1 and B_Q>=B_1, M=s+B_Q+c>q0 B_1. Consequently

    q0*(k+r)<f*r.

If r<=4q0, write f=q0+t, t>0. Then q0*k<t*r<=4q0*t, hence k<4t. The number of nonleaf vertices of the full pruned path is

    I=L+P+Q+R-1=k+q0+1<=4f.

Since d<min(a,b,s), M>2s>2d, thus f>=3. A53's ordinary primitive divisor bound, and for f=3 its k=1, ell=7 exception (I<=12), rule out cancellation whenever I<=4f. This proves (3). The statement also works when either gap set is just {0}, taking gcd(d,0)=d.

## Equal profiles

Suppose U=V and C=1+sum_(i=1..k0)x^g_i with 0<g_1<...<g_k0=u. If k0=0 the product difference is identically zero, contrary to its finite valuation N. Otherwise nu(C-1)=g_1. If g_1!=d, nu(C+1)=min(g_1,d), and nu(C^2-1)<=2u, contrary to N>=2u+2. Thus g_1=d. In C+1=2+sum x^g_i the first two copies of 2 carry to x^(2d). If g_2 exists and differs from 2d, the valuation is at most g_2<=u, and the same contradiction follows. Inductively, once g_i=i*d for i<j, C+1=x^(j*d)+sum_(i>=j)x^g_i. A first mismatch forces its valuation <=u. Therefore all gaps must be consecutive multiples g_i=i*d, giving nu(C^2-1)=(k0+2)d. The strict condition (k0+2)d>2*k0*d forces k0=1. In every surviving consecutive case h=d, which the sublattice hull contradiction already excludes. This proves the equal-profile theorem.

## Verification and residual

[Lean scalar certificate](../sims/ForestDoubleTie74.lean) blob a8aef231b6f8333bda4cbad15e672afe16fe6246, Lean 4.36.0-rc2: all five declarations PASS, axioms propext and Quot.sound only. It formalizes the strict two-cut degree budget, scaled and unscaled hull arithmetic, binary carry identity, and equal-profile length constraint. It does NOT formalize local fields, analytic transfer, or the original pole theorem. The proofs above are analytic and not inferred from computation.

The inverse condition alone does not force alignment to d. For example d=3, U={0,1,2,4,5,7}, V={0,1,3,4,5,7,8}: reduction modulo X^3-2 gives nu(C_U C_V-1)=19>7+8+1. This is an abstract digit example, not a zero of H or even an assertion of a valid critical mass profile; the new sublattice bound excludes d=3. Thus an argument based solely on a gap of two after the product degree cannot assume full alignment. Next target: unequal inverse profiles at large ramification index, and the ties S=D<T/T=D<S. No new original-problem count.
