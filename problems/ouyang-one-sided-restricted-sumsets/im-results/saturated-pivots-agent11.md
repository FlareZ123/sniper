# First unsolved balanced cardinalities at D=3 and D=4

Agent 11, 2026-12-12. Author-level theorem, pending independent review. This proves two all-integer parameter cases of Ouyang Conjecture 1.10, not the unrestricted conjecture.

## Theorem

Let A,B be finite integer sets of equal cardinality n, with at most D forbidden pairs per element of B, and let T be the restricted sumset. If (D,n)=(3,12) or (4,20), then

    |T| >= 2n-1-floor(5D/2).

These are exactly the first balanced sizes not covered by the pivot-average bound at their respective D. Together with that bound and Ouyang's sharpness construction, the conjectured sharp value is established for D=3 and n<=12, D=4 and n<=20 wherever that construction applies (n>=2D); the lower bound holds also at smaller sizes.

## 1. Saturation reduction

Write x=floor(D/2)+1, K=2D+x=floor(5D/2)+1. In the two cases, (n,D,x,K)=(12,3,2,8) and (20,4,3,11). The pivot-average theorem gives |T|>=2n-1-K, exactly one less than the conjecture. Suppose equality holds, and let A={a_1<...<a_n}, B={0=b_1<...<b_n=L} after translation. Mark (i,j) iff a_i+b_j is not in T. Every column has at most D marks.

As in pivot-path-average-agent11.md, the n paths consisting of a prefix of column 1, the interior of a chosen row i, and a suffix of column n each have at least K marks. Their total is at most 2nD+D(n-D-1)=nK in these two cases. All paths thus have exactly K marks, and their good sums are precisely T. Equality in the endpoint-weight bounds also forces the D marks of the first column to be the first D rows, the D marks of the last column to be the last D rows, and every interior column to have D marks.

Let S0=A union (A+L), q=|S0|-n, and let pi be projection modulo L. If t in T is outside S0, its presence on every pivot path forces t-a_i in B minus {0,L} for every i. These n distinct values cannot fit into n-2 elements. Therefore T is contained in S0.

Let Q=pi(A), P=pi(T), so P subset Q and |Q|<=q, because every occupied residue adds at least one new element in A+L. At most 2D sums from S0 are missing, since these are covered by the first and last column marks. Thus

    |P|<=|Q|<=q<=n-1-x=:q0.

For central rows D<=i<=n-D+1, the path's endpoint columns contribute exactly 2D marks; hence there are exactly n-2-x=q0-1 good interior cells in row i. Their sums are in (a_i,a_i+L), with distinct residues excluding pi(a_i). Take any strictly central row D<i<n-D+1, for which a_i itself is good in column 1. This gives |P|>=q0. Consequently |P|=|Q|=q=q0, P=Q, and all 2D missing endpoint sums are distinct. Equality |Q|=q implies that in each occupied residue A is a single nonempty chain of successive L-steps (each such chain contributes one to |(A+L) minus A|).

For every central row i, the q0-1 good interior cells have all residues Q minus {pi(a_i)}. Let X be the set of residues of the n-2D+2 central rows, and B0=pi(B minus {L}), of cardinality n-1. Since 0 belongs to B0,

    Q-X subset B0,    |X|>=q0-2D+2.                     (1)

Here the lower bound subtracts at most n-q0 repeated residues from the number of central rows. Also for every b in B0, no more than D elements of A have shifted residues outside Q: such elements cannot contribute to T.

This saturation reduction is valid more generally at any balanced parameters with equality nK=2nD+D(n-D-1), K=floor(5D/2)+1, and with a strictly central row as above.

## 2. Kneser reduction

Use Kneser's sumset theorem in the finite cyclic group Z/L for Q-X. If H is its stabilizer, h=|H|, then

    |Q-X| >= |Q+H|+|X+H|-h
           >= h(ceil(q0/h)+ceil((q0-2D+2)/h)-1).

By (1), 1<=h<=n-1 and the right side is at most n-1. The elementary integer possibilities (also exactly checked in Lean) are:

    D=3, n=12, q0=9, |X|>=5: h in {5,9,10,11}.
    D=4, n=20, q0=16,|X|>=10: h in {16,17,18,19}.

If h>=q0, the nonempty set Q-X, containing 0, is H itself (its size is a multiple of h and at most n-1<2h). Consequently Q lies in a single H-coset. Every good shift b in B0 lies in H, since otherwise all n elements of A shift outside Q, contradicting n>D. As |B0|=n-1, h=n-1 and B0=H.

It remains to exclude h=5 in the first case. Here Q-X has size 10, Q meets two H-cosets, and X is exactly one full H-coset (from Kneser's first inequality and |X|>=5). All eight central A elements lie in that coset; Q has four other residues, each with at least one A element. Thus the two cosets contain exactly eight and four elements of A. Write the cosets c+H, c+u+H, where u is outside H and the first is X. Since Q-X=H union (u+H), all these ten shifts are in B0. A shift in u+H sends the four elements of the second coset into c+2u+H. This must be one of the two occupied cosets (otherwise four misses exceed D=3); hence 2u belongs to H. Therefore H union (u+H) is a subgroup of order 10 and Q lies in one of its cosets. Again every shift in B0 must lie in this subgroup, impossible as |B0|=11.

In both parameter cases B0 is consequently a subgroup of order p=n-1, where p=11 or 19 is prime. Dividing by the common step L/p after translating A puts B={0,1,...,p}, and A and T are integer sets with residues modulo p. This scaling is legitimate: B0 consists of all multiples of L/p modulo L, B lies in [0,L] with both endpoints, and A and T lie in the same coset modulo L/p.

## 3. Fiber cardinalities

For z modulo p, let ell_z be the cardinality of the A-fiber and t_z that of the T-fiber. Their common occupied support Q has size q0=n-D (in these two cases x=D-1); its complement J has size D-1. All occupied A fibers are consecutive chains of p-steps, so

    sum ell_z=n,  sum t_z=n+q0-2D,
    1<=t_z<=ell_z+1 (z in Q),  ell_z=t_z=0 (z in J).

There are exactly D extra units of A-fiber length above one per occupied residue, and exactly 2D units deleted from the fiber capacities ell_z+1. For b modulo p, the number of misses is at least

    d(b)=sum_z max(ell_z-t_(z+b),0) <= D,

because every residue b has a representative in B. Summing over the entire group, each ordered pair of source and target residues occurs once. The D-1 empty target fibers contribute (D-1)n, so the positive-target contribution is at most

    pD-(D-1)n = n-D = q0.

We now rule out any A-fiber of size >=3, using only these inequalities. With all positive target sizes initially ell_z+1, the positive-target contribution from a source of length ell to a singleton source's target fiber is at least max(ell-2,0). Lowering any positive target capacity by one increases the contribution by the number of sources whose length is at least the old capacity.

For D=3, q0=9, the partitions of the three extra source units other than 1+1+1 are 3 and 2+1. For 3 (one length-four source, eight singletons), the contribution from those eight target fibers alone is >=16>9. For 2+1 (lengths three and two, seven singletons), the initial contribution is >=7; at most one unit of the six deletions can have zero cost (the length-three source's target capacity 4 to 3), so the total is >=7+5>9.

For D=4, q0=16, the partitions other than 1+1+1+1 are 4,3+1,2+2,2+1+1. The first three have initial contributions >=45,28,28 respectively from singleton targets, already exceeding 16. The last has a length-three source, two length-two sources and thirteen singletons; initial contribution >=13, and at most one zero-cost deletion among eight, giving >=20>16.

Hence all source lengths on Q are one or two, with U={z:ell_z=2} of size D. Let v be the number of target fibers of length one and w the number of length three. Since sum t_z=2q0-D, we have v-w=D. The positive-target contribution is exactly Dv, and q0=D^2 in these two cases (9 and 16, respectively). Hence v<=D, and v=D,w=0. All the inequalities d(b)<=D must be equalities (their total is pD). At b=0 this forces all D double A fibers to be precisely the singleton T fibers. The remaining positive target fibers have size two.

## 4. Final cyclic obstruction

For each b in Z/p, with J and U as above, the exact cardinality deficit is

    d(b)=|J|-|J intersect (J+b)|
           +|J intersect (U+b)|+|U intersect (U+b)| = D.

As |J|=D-1, this gives the correlation identity

    |U intersect (U+b)|+|J intersect (U+b)|-|J intersect (J+b)|=1

for every b. Evaluate the discrete Fourier transform at a primitive pth root of unity zeta. Write u=sum_(a in U) zeta^a and j=sum_(a in J) zeta^a. The constant right side has zero Fourier coefficient, and the left side gives

    |u|^2 + j conjugate(u) - |j|^2 = 0.

The number j is nonzero: a proper nonempty subset of residues has a 0-1 polynomial of degree at most p-1 not proportional to the irreducible cyclotomic polynomial 1+X+...+X^(p-1). Dividing by |j|^2 and taking imaginary parts shows that alpha=u/j is real and satisfies alpha^2+alpha-1=0. This irreducible quadratic would give a real quadratic subfield of Q(zeta). But the maximal real subfield of Q(zeta) has odd degree (p-1)/2, equal to 5 or 9. The tower law excludes degree two. Contradiction.

This completes both parameter cases. The final D=3 cyclic check is independently reproduced by the exact 84-triple Lean computation in sims/OuyangSaturation11.lean, after affinely normalizing the two missing residues to 0 and 1. The manuscript's Kneser, saturation and cyclotomic arguments are ordinary mathematics; the finite integer filters and supporting scalar identities were checked by Lean 4.36.0-rc2 with --error=hasSorry. The unrestricted conjecture and priority review remain open.
