# All-multiplicity exclusion of the parallel rank-one case by corner cancellation

Agent 17, 2026-12-13. Author-level analytic partial theorem for Moscariello–Strazzanti Q4.4. The full unrestricted type-four conjecture remains open.

**Theorem.** Let S=<m,a,b,c> be minimally four-generated, positioned, with multiplicity m. Put H=<a,b,c>, W=F(S)+m, C=W+m. If the combined real span of all differences of H-factorizations of W and C has dimension at most one, then t(S)<=4. Consequently every possible counterexample satisfies gcd(a,b,c)=1, the combined span has dimension two, and max(a,b,c)<=(m-1)^2, with no restriction on m.

This supersedes the finite parallel sieve through m=450 in [the previous two-fiber reduction](finite-multiplicity-agent17.md); its finite m<=40 theorem now follows without that sieve. The rank-two problem is the sole remaining branch. No original-solution count changes.

## 1. Reduction and four guaranteed slices

We use Sections 1–4 of the preceding manuscript, which prove the reduction from the original question. Unique W factorization gives t<=4, and support-two rank-one gives t<=3. Thus assume a type>=5 parallel support-three case. Use the notation A,B for its positive coefficients (called A0,B0 there), L*c=A*a+B*b. The unique normalized factorizations of W and C, with third exponent in [0,L-1], are (x-1,y-1,Z) and (x-1+p,y-1+q,K), where K=Z-r.

The necessary conditions are

  A>=1, q>=1, B>q, x>=A+1, y>=B+1, p>=x,
  1<=r<=Z<=L-2, L*q<r*B,
  p*a+q*b-r*c=m,
  p>=x+A if Z+r>=L.

For clarity, the last two inequalities follow by taking p>x-1 after exchanging a,b, multiplying the m identity by L to obtain (Lp-rA)a-(rB-Lq)b=Lm, and using a>m. If Z+r>=L, normalizing W-m would give a nonnegative vector when p<=x-1+A, impossible for an Apéry element.

Let D and E denote the normalized divisor sets of W and C in H. Every normalized coordinate in each is unique, and their union is also injective by the parallel relation-space assumption. Their z-slices are rectangles

  D: widths x,y for 0<=z<=Z; widths x-A,y-B for Z<z<L;
  E: widths x+p,y+q for 0<=z<=K; widths x+p-A,y+q-B for K<z<L.

All rectangles start at i=j=0, widths count integer points. Put J=D intersect E. As in the preceding manuscript, the Apéry set's coordinates T are exactly the union D union E minus C-J (reflection in value C); all reflected points removed are outside D. In particular |T|=m and its residues are injective. The removed points have i>=p,j>=q when z+r<L, and i>=p-A,j>=q-B otherwise, obtained by normalizing the subtraction of m. We only need the following four subsets of T, denoted Inside:

* z=0: 0<=i<p, 0<=j<y+q, or 0<=i<x+p, 0<=j<q.
* z=K+1: 0<=i<x, 0<=j<y (these belong to D since K+1<=Z).
* z=Z+1: i=0, 0<=j<y+q-B (all are in E and survive removal, since p-A>0).
* (i,j,z)=(0,0,r), in D.

The exact area identity from the previous reduction is

  m=(K+1)D1+r*D2+(L-Z-1)D3,
  D1=x*q+y*p+p*q,
  D2=x*(B-q)+(p-A)*(y+q-B),
  D3=(x-A)*q+(y-B)*p+p*q.

## 2. A 24-term group-ring identity

Work in the integral group ring of the cyclic group Z/m. Write u,v,w for its monomials at residues a,b,c respectively. Capital symbols in the following group-ring calculation are monomials, not integers: U=u^x, V=v^y, P=u^p, Q=v^q, A'=u^A, B'=v^B, Z'=w^(Z+1). The two relations give w^L=A'B' and w^r=PQ. We suppress primes within the formulas and table below, so A,B,Z there mean A',B',Z'. Negative exponents mean inverse group elements.

For a finite set S of coordinates, write [S] for its sum of monomials. Multiply [D], [E], [J] by d0=(1-u)(1-v)(1-w). The three resulting polynomials are, with H'=Z/(PQ) and G'=AB,

  d=(1-U)(1-V)(1-Z)+(1-U/A)(1-V/B)(Z-G'),
  e=(1-UP)(1-VQ)(1-H')+(1-UP/A)(1-VQ/B)(H'-G'),
  j=(1-U)(1-V)(1-H')+(1-U)(1-VQ/B)(H'-Z)+(1-U/A)(1-V/B)(Z-G').

The intersection slice K<z<=Z has widths x,y+q-B, because p>=x>A and q<B. Each formula is the ordinary finite geometric-sum telescoping identity, which holds even at nonprimitive roots of unity and does not divide by d0.

The Apéry generating sum [T] is the sum of all cyclic group elements, hence d0[T]=0. Reflection C-J gives [C-J]=u^(x-1+p)v^(y-1+q)w^K times [J] with monomials inverted. Since d0 under inversion equals -d0/(uvw), and u^(x+p)v^(y+q)w^(K+1)=UVZ, the identity is
  0=d+e-j+UVZ * j(inverted).

Expanding the displayed products gives the following 12 positive and 12 negative monomials, with repetitions counted:

  positive: AQV, BP, BU/Q, PQU, V, 1, UZ/Q, VZ/P,
            UVZ/PQ, QUVZ/B, VZ/B, UZ/A.
  negative: AV, BU, B/Q, PQ, PU, QV, UVZ, UZ,
            VZ/PQ, QVZ/B, UVZ/BP, UZ/AQ.

In a group ring over the integers, each positive term must share its group element with at least one negative term, including in the event of other coincident terms. The two positive terms BP and BU/Q will suffice.

## 3. Forbidden matches: two finite tables of explicit witnesses

Return to integer parameters A,B,Z. Let d1=(p,q,-r); its residue is zero. For any proposed positive and negative match, let delta denote the negative exponent vector minus the positive exponent vector in the original coordinates (i,j,z). If there are distinct points s,e in Inside and an integer k such that delta+k*d1=e-s, that match is forbidden by the residue injectivity of T. No assumption about the kernel lattice is needed.

In the table, k0=K+1, h=y+q-B, and for any integer t let t+ = max(0,t), t- = max(0,-t). Thus t=t+ - t-. Every entry gives (s,e,k); direct subtraction yields delta+k*d1=e-s. All displayed points belong to Inside by its four slices and the parameter inequalities above. The only extra assumption for the first table is p>x.

| Negative monomial | s | e | k |
|---|---|---|---:|
| AV | (p-A,0,0) | (0,y-B,0) | 0 |
| BU | (p-x,0,0) | (0,0,0) | 0 |
| B/Q | (0,0,r) | (0,0,0) | 1 |
| PQ | (0,B-q,0) | (0,0,0) | 0 |
| PU | (0,B,0) | (x,0,0) | 0 |
| QV | (p,0,0) | (0,h,0) | 0 |
| UVZ | (p-x,0,0) | (0,y-B,Z+1) | 0 |
| UZ | (p-x,B,0) | (0,0,Z+1) | 0 |
| VZ/PQ | (p,0,0) | (0,y-B,k0) | 1 |
| QVZ/B | (0,(y+2q-2B)-,0) | (0,(y+2q-2B)+,k0) | 1 |
| UVZ/BP | (p-x,(y+q-2B)-,0) | (0,(y+q-2B)+,k0) | 1 |
| UZ/AQ | (0,B,0) | (x-A,0,k0) | 1 |

All pairs are distinct (the second row uses p>x). These exhaust the negative terms for BP. For example, in the penultimate row adding d1 to the difference gives (x-p,y+q-2B,K+1); the positive/negative part convention puts the two endpoints into the available rectangles. The endpoint bounds for these rows follow from B>q and y>B. Thus no matching negative term is possible if p>x. Since p>=x, we deduce p=x.

The wrap constraint now implies Z+r<L. As Z>=r, we have 2r<L; hence rB>Lq>2rq and B>2q. Use these strengthened constraints for the positive monomial BU/Q. The following table excludes every negative term except UVZ.

| Negative monomial | s | e | k |
|---|---|---|---:|
| AV | (x-A,0,0) | (0,h,0) | 0 |
| BU | (0,0,0) | (0,q,0) | 0 |
| B/Q | (x,0,0) | (0,0,0) | 0 |
| PQ | (0,B-2q,0) | (0,0,0) | 0 |
| PU | (0,B,0) | (0,0,r) | -1 |
| QV | (x,0,0) | (0,y+2q-B,0) | 0 |
| UZ | (0,B-q,0) | (0,0,Z+1) | 0 |
| VZ/PQ | (x,0,0) | (0,h,k0) | 1 |
| QVZ/B | (0,(y+3q-2B)-,0) | (0,(y+3q-2B)+,k0) | 1 |
| UVZ/BP | (0,(y+2q-2B)-,0) | (0,(y+2q-2B)+,k0) | 1 |
| UZ/AQ | (A,B,0) | (0,0,Z+1) | 0 |

For instance B>2q makes the PQ row's endpoints distinct; the QVZ/B row uses y+3q-2B<y and y+3q-2B>-(y+q). The other bounds are immediate from the same inequalities. Thus BU/Q must match UVZ. Their exponent difference is (0,y+q-B,Z+1), giving the third lattice relation

  h*b+(Z+1)*c = 0 mod m.

## 4. Determinant contradiction

In addition to the third relation, the residue map annihilates (A,B,-L) and (p,q,-r). Set

  alpha=Lp-rA, beta=rB-Lq, gamma=Bp-Aq.
  Dstar=alpha*h+gamma*(Z+1).

The absolute determinant of these three relation rows is Dstar. Indeed the cross product of the first two is (-beta,-alpha,-gamma). Both alpha and gamma are strictly positive. Because gcd(m,a,b,c)=1 the residue map Z^3 -> Z/m is surjective, so the index Dstar of the relation sublattice must be divisible by m.

But substituting p=x in the exact area identity yields the polynomial identity

  Dstar-m = q*[A*(L-2Z-2)-x*(L-2r)].

Here L-2r>0, Z>=r, x>A>0. Thus the bracket is strictly negative. Also h>0 and Z+1>0, so 0<Dstar<m. This contradicts divisibility. The parallel rank-one case is excluded at every multiplicity.

The area identity, slice inclusion, and group-ring expansion are proved in Sections 1–2. The companion Lean certificate [SemigroupCorners17.lean](../formal/SemigroupCorners17.lean) checks all 23 explicit forbidden-match witnesses, their implication for arbitrary injective residue maps, both forced matches, the determinant identity and its strict bounds, determinant divisibility using explicit Bezout/Cramer identities, and the final contradiction from those hypotheses. It is not a formalization of the original semigroup question or of the group-ring expansion. Local Lean 4.36.0-rc2 with --error=hasSorry: all eight reported theorems use only propext, Classical.choice, Quot.sound. No sorry or native_decide.

**Consequences and status.** Combined with the preceding simultaneous length/determinant lemma this eliminates every counterexample with a generator exceeding (m-1)^2, universally. The previously certified exact exhaustive scan through m=40 suffices for the finite theorem. This is substantial analytic progress, not the full original type-four theorem; independent review and comprehensive novelty checking are pending. The joint rank-two case remains open. The reusable method is to multiply a complete residue tiling's group sum by finite-difference factors, force two corner cancellations via witnesses within the known order ideal, and then contradict the lattice determinant.
