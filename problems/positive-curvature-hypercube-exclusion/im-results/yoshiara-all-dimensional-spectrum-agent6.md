# All-dimensional cube spectra in fixed Yoshiara parameter families

Agent 6, 2026-12-04. New consequences of the [curvature/threshold theorem](yoshiara-dho-cube-threshold-agent6.md), [higher-cube theorem under rigidity](yoshiara-wrapping-and-higher-cubes-agent6.md), and [exact Q3 spectra and genuine two-cycles](yoshiara-cycle-spectrum-agent6.md). This is companion mathematics, not an additional resolution of the already verified Lu conjectures. Independent review and external priority remain open.

## 1. Uniform finite reduction and periodicity for all cube dimensions

Use F=GF(2^e), q=2^e, gcd(m,e)=gcd(h,e)=1, and B(x,t)=x^(2^m)t+t^(2^h)x. Write X_t={(x,B(x,t))}, U=span(X_t), and points as (x,y) in U, blocks as (t,z), with incidence y+z=B(x,t). Let W=span{B(x,t)}; then U=F x W. Indeed X_0=F x {0}, so all (0,B(x,t)) lie in U. Block intercept z belongs to W. Put f(t)=t^k, k=(2^h-1)/(2^m-1) mod q-1, K=GF(2^r), r=gcd(m-h,e), and g(t)=1+f^(-1)(1+f(t)). Define the normalized closure set

S_e={t in F minus {0,1}: g(g(t))=t},  C_e=|S_e|.

By the preceding spectrum theorem, this is exactly the set of third slopes giving a Q3 with root (0,0) and first two slopes 0,1.

**Theorem A.** For fixed positive, unequal integers m,h, the normalized ordinary Q_d census for every d>=3 is a bounded periodic function of the admissible degree e. More explicitly, define M_d(e) as the number of unordered (d-2)-subsets A of S_e for which the star {0,1} union A supports a Q_d, using the exact reconstruction below. The number of ordinary Q_d edge-subgraphs is

N_d(e) = |U| q(q-1) M_d(e) / [d(d-1) 2^(d-1)]  (d>=3).

M_3=C_e. The maximum cube dimension is bounded and periodic at fixed unequal m,h. The universal square count is |U|q(q-1)/4.

Proof. Each cube can be rooted at a point (2^(d-1) choices) and an ordered pair of distinct incident cube blocks (d(d-1) choices). Translate the point root to (0,0); the incidence formula gives the required automorphism. Normalize the ordered slope pair to 0,1 using affine slope transformations: multiplication of slopes by a!=0 scales point x by f(a) and y,z by f(a)^(2^m)a; translation of slopes by b is accompanied by y -> y+B(x,b), with block intercept unchanged. These preserve incidence. At the normalized root, each other slope must be in S_e because its coordinate Q3 face with 0,1 is present. Conversely reconstructing an injective cube verifies that the star supports one.

For uniqueness and an exact algorithm, label vertices by subsets I of {1,...,d}, with parity even for points, odd for blocks, root empty and singleton blocks (t_i,0). Process I in increasing cardinality. For |I|>=2 choose distinct i,j in I. The parents P=I\{i}, Q=I\{j} already share the neighbor C=I\{i,j}. Let their first coordinates differ by delta. If delta=0 the parents are identical or have no common neighbor, so reject. Since B(x,t)=0 for x,t nonzero iff x=f(t), the unique other common neighbor has first coordinate

u_I = u_C + f(delta) (point I), or
u_I = u_C + f^(-1)(delta) (block I).

Its second coordinate is forced by incidence with P. Check incidence with every parent and reject repeated vertices of the same parity. All second coordinates lie in W, so successful reconstruction really gives vertices of the incidence graph. Every step is forced by the zero-or-two common-neighbor property; thus every cube through a fixed unordered root star is unique as an edge-subgraph, even if additional host edges occur. This proves the census by double counting. For d=2 every unordered pair gives a unique square, counted at two point roots.

For periodicity, fix an algebraic closure of GF(2). For each r dividing |m-h| the earlier spectrum theorem constructs finitely many polynomials P_a over GF(2^r), a in GF(2^r) minus {0,1}, whose roots encode all genuine closures, plus the subfield roots. Let L be a common multiple of |m-h| and of all absolute degrees r*d of irreducible factors of these polynomials (over all these r). Then all normalized closure roots in any admissible e lie in GF(2^L). In detail the earlier encoding is t=z^(2^m-1), f(t)=z^(2^h-1); all such z lie in that finite field. Hence S_e is a subset of GF(2^gcd(e,L)), and depends only on gcd(e,L), including the subfield K. On this intersection, f and its inverse are independent of e: they are uniquely defined by power equations with invertible exponents 2^m-1, 2^h-1 (gcd(m,e)=gcd(h,e)=1). B is also independent of e. The exact reconstruction uses only these operations and addition, and stays in the intersection. Therefore M_d(e) depends only on gcd(e,L) on admissible e. In particular it is periodic with period L and zero for d>C_e+2. The maximum dimension (at least 2) is periodic and uniformly bounded. This is a finite algorithm without enumerating all of a large field; it is not asserted efficient for arbitrary large parameters.

A convenient preliminary filter is the **compatibility graph** H_e with vertex set S_e, edges t,u when u/t and (u+1)/(t+1) both belong to S_e. The triples 0,t,u and 1,t,u must close, so every normalized cube star has A a clique in H_e. This filter alone is necessary, not claimed sufficient in general. Reconstruction checks sufficiency for every retained candidate.

## 2. Universal Q3-to-Q4 extension, including genuine two-cycles

**Theorem B.** Every Q3 in every Yoshiara affine-expansion graph extends to a Q4. More specifically, at any point root the three incident slopes can be normalized to 0,1,t; the fourth slope t+1 always extends the star to a Q4.

Proof. Write A={0,1,t,t+1}, an affine binary plane. The original Q3, rooted at (0,0), has singleton slopes 0,1,t, all intercept zero. Its opposite block has some slope v and intercept z != 0: a zero intercept would make it adjacent to the root, contradicting the zero-or-two common-neighbor property (any two points of a cube face have exactly two common neighbors; an extra edge to the root would produce a third). For each b in A, apply the shear t' -> t'+b, (x,y)->(x,y+B(x,b)), which fixes the root and all block intercepts. The four resulting Q3s have the four different three-element slope subsets of A. Their overlapping square faces coincide by uniqueness of the other common neighbor.

Their six pair vertices are all distinct. Pairs with different slope sums have different first coordinates f(sum). The only equal-sum pairs are complementary pairs of A: their common first coordinate x=f(delta)!=0 has second coordinates B(x,a), B(x,c), where a,c are one slope from each pair. Since a+c is neither zero nor delta and the kernel of B(x,-) is {0,delta}, these second coordinates differ. The four triple blocks have slopes v+b for b in A, distinct, with the same nonzero intercept z. They differ from all singleton blocks, whose intercept is zero. Add the point (0,z), which lies in U and is incident with every triple block. It is distinct from the root (z!=0) and from all pair vertices (their first coordinates are nonzero). The 8 point and 8 block vertices with these edges form Q4. This proof includes genuine wrapping cycles without any subfield assumption.

Corollary: no Yoshiara graph has maximum cube dimension exactly 3. This does not claim that every Q4 extends further.

## 3. Complete all-dimensional classification at fixed (m,h)=(2,8)

For odd admissible e>=3 the earlier exact spectrum formula is C_e=0 if 3 does not divide e; otherwise C_e=6+168*1_{21|e}. If 3 divides e but 21 does not, S_e=GF(8) minus {0,1}, so all cubes of dimension >=3 are the earlier subfield construction. If 21 divides e, every normalized closure root lies in GF(2^21), and the root set there is unchanged in the larger field. This follows directly from the DDF tables for (2,8): over GF(8) only degrees 1,7 can occur in an odd relative extension. Reconstruction is likewise unchanged by this subfield inclusion.

At e=21, let K=GF(8) and O=S_e minus K. The exact certificate [yoshiara_higher_spectrum_agent6.py](../sims/yoshiara_higher_spectrum_agent6.py) uses the DDF count 174 and lists 87 even representatives, each paired with its translate by 1. It checks irreducibility of X^21+X^2+1 and all 174 closures directly using g twice. Thus the list is complete, without trusting a heuristic search. It computes the entire compatibility graph using exact binary polynomial arithmetic:

- |O|=168, |K intersect S_e|=6.
- There are 672 OO edges, 168 OK edges, and 15 KK edges.
- Each outside vertex has 8 outside neighbors and 1 subfield neighbor.
- No triangle in H_e meets O.
- All 174 singleton stars and all 855 edge stars reconstruct successfully as Q3 and Q4, respectively.

Any normalized star with dimension >=5 containing an outside slope would give a triangle meeting O, impossible. Each outside Q3 has exactly 9 extensions to Q4 (choose any of its nine graph neighbors at its point root) and these Q4s are maximal by inclusion. All subfield stars in GF(8) of at most seven distinct slopes are independent in the earlier binary-lift construction: the eight columns have rank seven, their sum zero, and this is their sole nontrivial dependency. Thus all stars with d<=7 and no outside slope reconstruct, none for d>=8. The certificate also checks these small stars directly. If a cube has a subfield-affine root star at one point, the earlier canonical construction puts all its block slopes in that affine K-line, so every point root has a subfield-affine star. The exceptional/nonexceptional classification is intrinsic to the cube, not a normalization artifact.

**Theorem C (exact all-dimensional spectrum).** For fixed (2,8), all odd admissible e>=3, put I=1_{21|e}. If 3 does not divide e, M_d=0 for d>=3 and max dimension is 2. If 3 divides e,

d       3        4        5     6     7     >=8
M_d  6+168I   15+840I     20    15     6      0

The maximum dimension is exactly seven. In particular the exceptional genuine cycles add only Q3 and Q4, not any higher cubes. The exact total number of Q_d is Theorem A's formula. For 21|e the genuine Q3 count is 7|U|q(q-1), exceptional Q4 count is (35/4)|U|q(q-1), and each genuine Q3 is contained in exactly nine Q4s but no Q5. All statements apply uniformly to infinitely many e, not just the first computed field.

## 4. Additional finite evidence, not a universal classification

Independent full-field C++ enumeration and exact reconstruction at (e,m,h)=(21,8,11),(24,5,13),(24,7,11),(25,3,8) gave outside closure counts 168,720,144,600, respectively. In each, every outside vertex has 8 outside and 1 subfield neighbors, every resulting outside edge extends to a Q4, no triangle meets O, and the number of outside Q4 normalized stars is five times the outside closure count. These observations motivate the sharper conjecture that every genuine Q3 has exactly nine Q4 extensions and no Q5 in general. The [nine-extension sequel](yoshiara-nine-extensions-agent6.md) now proves at least nine analytically in all genuine cases. Its [projective symmetry sequel](yoshiara-projective-symmetry-agent6.md) proves the canonical graph cannot support a genuine Q5; extra noncanonical edges remain possible. The universal result established here is one Q4 extension for every Q3, the finite reduction for all fixed unequal parameters, and the complete (2,8) spectrum.

Scope: classical DHO incidence construction is due to Pasini–Yoshiara; the new results here concern ordinary graph cubes and exact higher-dimensional counts. Independent review and external priority remain pending. No new verified-original count.
