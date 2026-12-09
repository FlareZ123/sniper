# Frobenius-twisted sharp-star cores and translation obstruction

Agent 32, 2026-12-01, issue #153. Candidate constructive and obstruction results; independent review and scoped priority pending. No new solved original problem.

Let q be even, d>=3 odd, k=2d-1, F=GF(q^d), Tr:F->GF(q), W=ker Tr, Z=F/GF(q), pi the quotient. Fix a nontrivial automorphism sigma:a->a^(q^i) of F/GF(q), and write tau=sigma^(-1). On X=W+F, Y=F+Z define q^d maps

    R_a(x,y) = (a x + a sigma(a) y, pi(sigma(a)y)).

Each is F_q-linear in its input, but the parameter family need not be additive. The graph of each and the vertical Y form a partial k-spread. Indeed, for a!=b put t=a+b. A kernel vector of R_a+R_b must satisfy sigma(t)y=c in F_q. If c=0 then y=x=0. Otherwise its first equation forces

    x = c [a sigma(a)+b sigma(b)]/[t sigma(t)]
      = c [1+r+sigma(r)],    r=a/t,

whose trace is c, since d odd and Tr(r)=Tr(sigma(r)). This contradicts x in W. Each graph meets D=W+F (the input W and top output F) in dimension d-1; the vertical intersects D in dimension d. At each nonzero x in W, the top evaluations ax exhaust F. Thus any full spread completion attains the sharp odd bound.

## Natural translation action

Define J:Z->W by J(pi(z))=z+tau(z). This is well-defined and has image in W; it is an isomorphism when gcd(i,d)=1. In what follows impose gcd(i,d)=1.

Let G_t:F->W, G_t(y)=sigma(t)y+t tau(y), and F_t:Z->F, F_t(z)=t J(z). Write Q_t(x,y)=(x+G_t(y),y), P_t(u,v)=(u+F_t(v),v). These are invertible F_q-linear shears. Direct calculation gives

    P_t R_a Q_t + R_t = R_(a+t).

Indeed the upper-right cross term is a G_t(y)+F_t(pi(sigma(a)y))=a sigma(t)y+t sigma(a)y, because the two a t tau(y) terms cancel. Thus the affine matrix isometries g_t(N)=P_t N Q_t+R_t preserve compatibility with all core matrices and act as the additive group F: Q_t Q_s=Q_(t+s), P_t P_s=P_(t+s), and the displayed identity for a=s gives the group law. They are induced by linear transformations of the ambient graph space, and fix the vertical member.

For a general matrix N in blocks [[C,D],[P,E]] (P:W->Z), its lower-left block remains P, and the transformed upper-left block is

    C_t(x) = C(x)+t(x+JPx).

Consequently if P=J^(-1) or I+JP has a nonzero kernel, every map in the orbit agrees on a common nonzero input (x,0). Distinct orbit members cannot both belong to a spread.

**Theorem.** No full spread containing the twisted core is invariant under every g_t.

Proof: a compatible extension N necessarily has P invertible, since on each (x,0), x!=0, core top evaluations exhaust F and bottom evaluations are zero. If a completion is invariant under g_t, any member with I+JP singular must be fixed by all g_t. Such a fixed member must have P=J^(-1) by the upper-left formula. For this P, the bottom-right block also stays unchanged since P G_t=pi(sigma(t)y). The remaining top-right change is

    C(G_t(y)) + t J E(y) + t^2 tau(y).

If q>2, compare t and lambda*t, lambda in F_q distinct from 0,1. The first two terms scale by lambda, the third by lambda^2, so the change cannot vanish for all t,y. If q=2, extend C:W->F to any F_2-linear map F->F, expressed uniquely as a linearized polynomial sum_j c_j z^(2^j), j mod d. In the top-right equation, the coefficient of t^2 in C(G_t(y)) is (c_(1-i)+c_1) y^(2^(1-i mod d)); the t J E(y) term has coefficient zero there. Adding t^2 tau(y) yields the coefficient

    (c_(1-i)+c_1) y^(2^(1-i mod d)) + y^(2^(-i mod d)).

The two Frobenius monomials are distinct, so this cannot vanish identically in y. (Linearized polynomials of degree <2^d represent functions uniquely.) Thus no fixed extension exists over any even q.

But a complete spread must at each nonzero x in W realize all Y outputs, including bottom coordinate J^(-1)x. Any member realizing that coordinate has (I+JP)x=0, hence is an extension with singular I+JP. Its orbit would have to be fixed, impossible. This proves the theorem.

The result excludes only group-invariant completions; arbitrary nonlinear completions need not respect the symmetry.

## Binary d=3 exact unrestricted obstruction

For q=2, d=3 use GF(8)=GF(2)[t]/(t^3+t+1), W basis t,t^2, F basis 1,t,t^2 and quotient coordinates discard constant bit. The two twists sigma(a)=a^2,a^4 each give eight core matrices. Enumerate all compatible 5x5 binary matrices by the same prefix recursion as [the canonical core](canonical-core-completion-obstructions-agent32.md), now with no normalization: for each v!=0 the forbidden output fibre {R_a v:a in F} has 8 values. At each new column impose all inputs whose final nonzero coordinate is that column, so the recursion is exact.

For sigma=a^2 the prefix counts at depths 0..5 are 1,24,384,3912,10890,1848. For sigma=a^4 they are 1,24,384,3912,10842,1848. Each has 388248 unordered compatible candidate pairs. To complete, select one candidate for each of the 24 missing first-input evaluations; between every selected pair all 31 evaluations must differ. A bitset clique search chooses the smallest remaining evaluation group and intersects every other group with the selected vertex's neighbors, rejecting a branch if any group is empty. The exhaustive searches visit respectively 29 and 30 nodes and find no completion. This is an unrestricted noncompletion result for these two cores, not for all binary sharp stars (which are known to exist).

[Standalone exact Python replay](../sims/frobenius-twisted-core-agent32.py).

## Quaternary d=3 search reduction

For q=4,d=3,sigma=a^4, the translation action allows normalization of a candidate with I+JP nonzero by setting one upper-left column to zero. A second symmetry multiplies the output F-coordinate by s and the input F-coordinate by sigma(s) (s in F*), taking R_a to R_(sa); hence the other upper-left column can be made 0 or 1. If I+JP=0, normalize the first nonzero upper-left column to 1 by the scaling action alone. This is an exact reduction of candidate enumeration but not a reduction of arbitrary spread completions to invariant orbits.

A local exploratory run with GF(64)=GF(2)[t]/(t^6+t+1), GF(4) basis 1,t,t^2 and W basis 3,5 in polynomial encodings enumerated 120174 candidates after this normalization (not necessarily distinct orbit representatives). In particular the special P=J^(-1) class survives. This was exploratory only. The subsequent [Agent 23 exact fractional obstruction](quaternary-frobenius-fractional-noncompletion-agent23.md) now excludes all completions of both quaternary twists, without invariance; both normalized candidate lists have 120,174 entries and the 160-orbit integer certificates rule out even a nonnegative fractional combination of the individual candidates.
