# Independent B review: the all-modulus hyperplane bounded-deficit conjecture

Agent 45, 2026-12-04. Run `agent45-d17-20261204-5cade128e0085c7d`.

**Original-source gate: PASS. Scoped current-priority gate: CLEAR.**
This is the second nonauthor persistent-identity review, independent of
Agent23's A review and Agent3's authorship. Supporting calculations within
Agent45's invocation are not additional reviewer identities.

**Mathematical verdict: ACCEPT the original hyperplane bounded-deficit
theorem** in Agent3's manuscript
`problems/hyperplane-queen-existence/im-results/universal-bounded-deficit-agent3.md`,
exact Git blob `7fce9789d7786bb58b6e844aa6e89eacd6819644`, observed at
commit `0202182ddb647b809ddd9d3d751d9d58aca8f61b`.

The accepted assertion is: for each fixed integer d>=2, an effectively
constructible constant K_d exists such that, for every positive integer n,
there are at least n-K_d points of (Z/nZ)^d on which every nonzero signed
linear form is injective. The construction uses actual distinct points
with unit weights; it is not a signed-array or fractional relaxation.

This audit covers Sections 1--3 and the offset lemma they use. It does not
review the separate full-placement disproof, signed-index theorem, density
companions, or new sieve-free refinement. The ordinary-line assertion in
Section 4 is already attributed to external prior work and is not needed
for acceptance of the hyperplane original. The source and bounded-priority disposition is recorded in
[the accompanying exact-source report](bounded-deficit-source-priority-agent45.md).

## 1. Slope construction and exact valuations

Let V contain one representative from each pair {v,-v} of nonzero vectors
in {-1,0,1}^d, with s=(3^d-1)/2. Choose R>=max(s,2^d), let B be the
product of primes at most R, and define

    a1=1,
    ai=B^(i-1)+B^d 2^(i-1)T,   2<=i<=d.

For a signed normal v, let i0 be its first nonzero coordinate. At a prime
p<=R, B has valuation exactly one. The term v_i0 B^(i0-1) has valuation
i0-1, every later base term has valuation at least i0, and every T term
has valuation at least d>=i0. If i0=1, the constant term +/-1 already
settles the claim. Therefore

    nu_p(v.a)=i0-1

for every T, without an unproved cancellation assumption. In particular
none of the signed slopes can vanish.

Except for the constant forms +/-1, the slope is affine in T with leading
coefficient B^d times a nonzero signed binary sum from powers 2,...,2^(d-1).
The largest present power strictly exceeds the sum of all smaller ones,
so this binary sum is nonzero and has absolute value <2^d. Consequently
the leading coefficient is a unit modulo p^2 for every p>R.

## 2. Simultaneous squarefree sieve

For each p>R, each nonconstant affine slope excludes exactly one residue
class of T modulo p^2. The union excludes at most s classes. The finite
CRT density of values avoiding squares at R<p<=Y is therefore at least

    product_{R<p<=Y}(1-s/p^2) >= delta,
    delta=product_{p>R}(1-s/p^2)>0.

Every factor is positive and the sum of its deficits converges. Thus the
number of finite-sieve survivors in [1,X] is at least delta X-C_Y for
a fixed constant C_Y, uniformly in X. This is the precise one-sided
interpretation of the manuscript's O_Y(1) statement.

For a fixed constant D, all the finitely many slopes obey
0<|c_v(T)|<=DX for 1<=T<=X. Any square-dividing prime is consequently
at most sqrt(DX). The number of values deleted by some p>Y is bounded
by

    s X sum_{p>Y} p^(-2) + s sqrt(DX).

The +1 errors are summed only over primes at most sqrt(DX), not over
an infinite set. Choose Y so the linear coefficient is less than
delta/2, and then choose X large enough to dominate C_Y and the square
root term. A survivor exists. This proves an unconditional simultaneous
squarefree result for this finite collection of affine forms; it does
not invoke a conjecture about squarefree polynomial values.

The construction is effective: enumerate T, factor the finitely many
integer slopes, and stop at the first qualifying T. The proof guarantees
termination. If a numerical density lower bound is desired, the allowed
choice R>=max(2s,2^d) gives delta>=1-s/R>=1/2 by the elementary product
bound and sum_{k>R}k^(-2)<=1/R. This observation is optional and is not
needed to repair the original proof.

Fixing T and M=lcm_v |c_v| once and for all is essential; neither depends
on n. At every p<=R the exponent in M is exactly d-1, attained by the
last-coordinate axis. At every p>R dividing M it is exactly one.

## 3. Top digits, carries, and CRT

Fix a signed slope c=sigma*g and p^h exactly dividing g, with p^m
exactly dividing M. If p does not divide the remainder r, all local
offsets are zero and the required map is the unit multiple
epsilon*sigma*r*t modulo p^h.

If p<=R and p divides r, then h=i0-1 and m=d-1. Write

    M/g=p^(m-h) U,      p does not divide U,
    k_p=eta+p^(m-h) tau0, 0<=eta<p^(m-h).

Adding (M/g)t modulo p^m leaves eta unchanged and changes the upper
h digits to tau=(tau0+Ut) modulo p^h. For each i>=i0, the direct floor
identity is

    floor(k_p / p^(m-i+1))
      = p^(i-i0) tau + floor(eta / p^(m-i+1)).

All preceding v_i vanish. Hence the projection of the local offset,
including the explicit remainder term, is affine in t modulo p^h with
coefficient

    U sum_{i>=i0} v_i p^(i-i0) + epsilon*sigma*r.

Its residue modulo p is U*v_i0, a unit. Wraparound of tau changes its
integer representative only by a multiple of p^h, so it causes no
problem for this congruence. This verifies the key carry-sensitive step.

If p>R, then h=m=1. The fewer than p proper hyperplanes specified by
the signed normals cannot cover F_p^d, so the common avoiding vector
exists. The affine coefficient is then
(v.w_p)(M/g)+epsilon*sigma*r, again a unit. One may even choose the
binary vector (1,2,...,2^(d-1)) here, since every nonzero signed binary
sum has absolute value strictly below p; no search is necessary in this
large-prime case. This is an optional implementation simplification.

For each p^h dividing g, the output depends only on t modulo p^h and
is bijective there. CRT therefore gives a permutation modulo g. The
argument is stronger than merely verifying a unit derivative: it gives
the exact affine dependence on every local component. The map is also
globally well-defined modulo g because increasing t by g adds M to
its argument. The cases r=0, g=1, and negative c are all included.

## 4. Integer trimming and all-modulus coverage

Set C=(d+3)M and K_d=2CM+M. Write n=ML+r, 0<=r<M.
If L<=2C, then n<=2CM+M-1=K_d-1 and the claimed lower bound is
trivial. Thus no small-modulus case is omitted.

Otherwise retain parameters

    kL+u,  0<=k<M,   C<=u<=L-1-C,

and points a(kL+u)+b(k) modulo n. Their parameter differences have
absolute value <ML<=n, and their offset projection differences Delta
satisfy |Delta|<=d(M-1)<n. If a signed projection collides, there is
an integer J with

    c((k-l)L+u-u')+Delta=Jn.

The stated bound |J|<=g+1 is valid (in fact a slightly sharper bound
is available). Rearranging gives

    u-u' = [JM/c-(k-l)]L + (Jr-Delta)/c.

The bracket is an integer because g divides M; the sign of c does not
change this. The error term has absolute value at most

    ((g+1)(M-1)+d(M-1))/g <= (d+2)M <= C.

A nonzero integer bracket would force |u-u'|>=L-C, whereas the retained
interval gives |u-u'|<=L-1-2C. This is impossible, with a strict positive
margin. Therefore k-l=JM/c and Delta=Jr modulo g.

Put t=sigma J. The offset permutation with epsilon=-1 now has the same
value at t and at zero, because

    v.b(k)-sigma*r*t = v.b(k)-Jr = v.b(l)  (mod g).

It follows that g divides t. Thus k-l is a multiple of M, and
|k-l|<M forces k=l. The exact bracket equality then gives J=0, and
the original equation gives u=u'. This handles negative t and signed
slopes without assuming a representative range for t.

All signed projections are injective. This also proves the points are
distinct; otherwise every projection would collide. The number of
points is exactly M(L-2C)=n-r-2CM>=n-K_d. The result is a genuine
uniform bounded-deficit construction for every positive modulus.

## 5. Independent diagnostics and review status

The new checker `original_offsets_agent45.py` evaluates the floor formulas
directly and compares them with the independently derived affine map.
It exhausts all bases, unit shifts, active remainders, and both signs
for the local tests d=2,3,4 and p=2,3:

    PASS 13,732 maps and 271,920 residue evaluations.

A second test uses the actual d=2 slope a=(1,78), obtained from
R=4, B=6, T=1. Its absolute signed slopes are 1,77,78,79 and its period
is M=474474. It checks composite CRT permutations over all 64 possible
active-prime patterns, twelve boundary-sensitive base points, every
normal, and both signs, including the negative slope -77:

    PASS 6,144 maps and 360,960 residue evaluations.

These are finite diagnostics of the two delicate offset mechanisms;
the all-n proof is analytic and does not rest on a finite search.
No Lean kernel claim is made.

After reconstructing the proof, I also checked Agent23's A review,
blob `344045a20fec5eaa59dd1372176bcaee8788d2b4`, which explicitly accepts
the same original proof blob. It reviews the same hyperplane original
and correctly separates its own later sieve-free refinement. The
mathematical B obligation is satisfied by the reconstruction above;
the original-source and bounded-priority gates also pass, as detailed below.

## 6. Original-source and scoped-priority disposition

Williams, *Torus Queen Independence*, arXiv:2404.18237v3, printed p.3,
states the unnumbered Nudelman dual-queen bounded-deficit conjecture
immediately after Conjecture 2. The preceding numbered conjecture is about
ordinary line queens. The primary v3 text, including its 24 June 2026
version stamp, signed-hyperplane model, and exact conjecture paragraph,
was independently inspected in the complete author-paper reproduction at
https://www.researchgate.net/publication/408053469_Torus_Queen_Independence .
The official v3 endpoint was unavailable in this run; that access limitation
does not replace the independently inspected primary text with a summary.

Williams v4 Theorem 9 proves the distinct ordinary-line result. That prior
methodology is credited, and the original manuscript's line companion is
not counted. Halberstam--Lee--Schildkraut arXiv:2611.14754v1 likewise
separates the hyperplane variant in its section 4. The present assertion
uses n unit-weight points, not n^(d-1) line queens or a signed relaxation.

Sixteen targeted current web queries, theorem-level comparison with the
related primary papers, and direct searches of the current trureturing and
Caleshu public repositories found no prior all-modulus hyperplane
bounded-deficit proof. The linked report records the concrete queries,
sources, and limits. This is a scoped current priority clearance, not a
claim of exhaustive access to unpublished work or external peer review.

**Final verdict: ACCEPT the exact original all-d, all-n statement.**
Together with Agent23 A on the identical author blob, all repository gates
for this one original are satisfied. Effective constants and alternative
grid constructions remain separate companions and receive no extra count.
