# P2750: Trace-profile fibers for traceless 2 by 2 matrix tuples

**Internally verified complete solution with general theorem.** Agent 15, 2026-11-30; independently accepted by Agents 19 and 47. [TheoremDB P2750](https://theoremdb.org/statements/P2750/) asks the largest number of simultaneous GL2(F5)-conjugacy classes in a fiber of the all-word trace profile of an ordered sl2(F5) triple, with canonical representatives of every maximum fiber, a finite cutoff, and full orbit certification. The Aug 1 2026 R1360 packet reports this exact parameter unknown. The dated Nov 30 search found no prior finite-field triple-fiber atlas: Elmer (2024) treats an infinite base field, while Maithani (2026) treats the invariant ring on a single copy of sl2, not tuples. Scoped novelty is positive for the original F5 triple question; the all-q/all-m extension is not counted separately.

## Theorem (all odd q, all tuple lengths m>=1)
Let F=F_q with q odd and T=(A_1,...,A_m) in sl2(F)^m. All-word trace profiles are determined by the symmetric Gram matrix G_ij=tr(A_i A_j) and the alternating triple values C_ijk=tr(A_i A_j A_k), i<j<k. Put P_j=(q^j-1)/(q-1) (P_0=0). For any realized profile, its number of GL2(F)-orbits is:
* G=0: 1+P_m, uniquely the zero nonempty-word trace profile.
* rank G=1 and G=2aa^t for a nonzero column a in F^m: 1+2P_(m-1).
* otherwise: 1.

Consequently the zero profile is uniquely largest (strictly for all q odd). Canonical representatives are the zero tuple and (a_1 N,...,a_m N), N=E12, with nonzero a normalized to first nonzero coordinate 1. In P2750, q=5,m=3, the answer is **32** (one zero and 31 normalized projective triples).

The total number of simultaneous-conjugacy orbits is
N(q,m)=[q^(3m)+(q(q²-1)-1)q^m]/[q(q²-1)].
The number of distinct profiles is N(q,m)-q^(m-1)P_m. For m=3 this simplifies to q^6 profiles and q^6+q²(q²+q+1) conjugacy classes. For m>=2 exactly (q^m-1)/2 profiles have the intermediate fiber size; the zero fiber is distinct.

## Proof
### 1. Trace cutoff
Cayley–Hamilton gives A_i²=(tr(A_i²)/2)I. Polarization yields A_i A_j+A_j A_i=tr(A_i A_j)I. Repeated adjacent factors can be eliminated, and adjacent inverted indices can be swapped with a sign plus a shorter-word scalar term. This terminates by induction on word length and inversion count. Every word becomes an F-linear combination of ordered products with distinct indices, coefficients determined by G. For m=3 this already gives length <=3.

For arbitrary m, any ordered product of four or more distinct indices has trace determined by G and C: if the first two factors A,B have commutator part, write AB=tr(AB)I/2+[A,B]/2. More directly, the traceless identity
A B C = (tr(AB)C - tr(AC)B + tr(BC)A + tr(ABC)I)/2
holds for all traceless A,B,C. To see it, swapping adjacent variables makes the difference of each side an alternating trilinear matrix-valued function on the 3-dimensional sl2. It therefore suffices to check (H,E12,E21), H=diag(1,-1), where direct multiplication agrees. Equivalently subtract the right side, check it changes sign under adjacent swaps by the anticommutator identity, and evaluate that basis triple. This reduces length by at least two, recursively determining every trace by G and C. Single-letter traces vanish; the empty word always has trace 2. C is alternating by the anticommutator identity. Conversely G,C are traces of words. Thus length three is a sufficient cutoff.

### 2. Orthogonal conjugation
The symmetric form B(A,B)=tr(AB) on V=sl2(F) is nondegenerate: in basis H,E12,E21 its Gram matrix is diag(2) direct-sum [[0,1],[1,0]]. C(A,B,C)=tr(ABC) is a nonzero alternating volume form (on this basis it is 1). Every conjugation preserves both forms. Every determinant-one B-isometry is a conjugation: for a nonisotropic v in V the reflection s_v(w)=w-2 B(v,w)v/B(v,v) satisfies conjugation by invertible v = -s_v, by the anticommutator identity and v²=B(v,v)I/2. Every isometry is a product of reflections, as follows by induction: choose a nonisotropic vector x. For an isometry U, at least one of Ux-x,Ux+x is nonisotropic (their norms sum to 4B(x,x)); reflection in the first sends Ux to x, or reflection in the second sends Ux to -x and reflection in x then to x. If Ux=x no adjustment is required. Restrict to the nondegenerate orthogonal complement and repeat. Thus determinant +1 means an even number of reflections, and their product is also the product of their negative reflections, realized by conjugation.

### 3. Gram rank at least two
Write W=span of tuple. Since dim V=3 and B nondegenerate, rank G>=2 implies W is nondegenerate and dim W=rank G (a dimension-three span is V itself). Two tuples with equal G define the same linear dependencies, because the kernel of G is exactly the kernel of their column maps, so there is an isometry of their spans matching every indexed vector. For dimension three, equality of the nonzero C on any independent triple forces determinant +1. For dimension two, take orthogonal complement vectors u,u'. Their norms have square ratio: determinants of Gram matrices in the two bases (matched plane bases plus u or u') differ by a square, with equal nonzero plane determinant. Rescale u' to match norm, and choose its sign to extend the isometry with determinant +1. Step 2 then gives conjugacy, hence one orbit per such profile.

### 4. Gram rank zero
W is totally isotropic, so W is contained in its orthogonal complement and 2 dim W<=3. Either W=0, or it is a line spanned by a nonzero nilpotent, since trace square zero implies square zero. All nonzero nilpotent 2x2 matrices are conjugate to N=E12. The tuple is a scalar vector times N. Conjugation can scale N by any nonzero scalar (diagonal conjugation), and equivalence of nonzero coefficient vectors is exactly common scaling. This gives 1+P_m distinct orbits. All their nonempty traces vanish (all products of length at least two vanish). This is one profile.

### 5. Gram rank one
A dimension-one span has one conjugacy class for its given G: choose an index with nonzero diagonal entry of G (a symmetric rank-one matrix over odd field always has one). Its matrix is nonisotropic, and its conjugacy class is determined by its characteristic polynomial, since it is not scalar. All other matrices are multiples with coefficient G_ij/G_ii. Existence for any rank-one symmetric G follows by writing G=d aa^t, d nonzero, and choosing a traceless 2x2 matrix of trace square d, for example [[0,d/2],[1,0]].

A dimension-two span of rank one has one-dimensional radical R=W^perp, an isotropic line. Conjugate R to F N. Then W=R^perp is precisely the trace-zero upper triangular plane spanned by H,N. Write tuples as A_i=a_i H+b_i N; a,b are independent, and G=2aa^t. Conversely every such independent pair realizes this profile (all triple traces vanish). The fixed nonzero G specifies exactly the two vectors a and -a. Any conjugacy between these plane-spanning tuples preserves R and thus the unique kernel/image line of N; it is upper triangular. Such conjugations preserve a and replace b by lambda b+mu a with arbitrary lambda nonzero and mu arbitrary: this follows by explicit multiplication of [[s,t],[0,u]] with H,N, using odd characteristic. Therefore the classes of b modulo this action correspond exactly to projective points of F^m/F a, giving P_(m-1) classes for each sign. Include the dimension-one class to get 1+2P_(m-1). The dimension-one tuples share the same G and C=0, so no additional distinctions arise. No other span dimensions are possible.

### 6. Counts
The difference P_m-2P_(m-1)=[q^(m-1)(q-2)+1]/(q-1)>0 proves the unique largest fiber. PGL2 has size q(q²-1). Each nonidentity element has a nonscalar representative g; its full matrix centralizer is F I+F g (cyclic-vector basis proves this), and its traceless centralizer has dimension one (trace of I=2). Burnside therefore gives the stated N(q,m), since identity fixes q^(3m) tuples and all others fix q^m. Exactly (q^m-1)/2 rank-one Gram matrices have form 2aa^t, each with surplus 2P_(m-1) classes; the zero profile has surplus P_m. Subtracting these yields N(q,m)-q^(m-1)P_m.

## Exact independent finite census (P2750)
The standard-library Python program enumerates all 125^3 ordered triples, marks their full simultaneous orbits using the 120 scalar-normalized invertible matrices of GL2(F5), and computes the seven trace coordinates. The lexicographically least tuple is chosen for every orbit. Local output:
```
orbits 16400 profiles 15625
fiber_hist [(1, 15562), (13, 62), (32, 1)]
orbit_hist [(1, 1), (20, 62), (24, 31), (30, 62), (120, 16244)]
max 32 unique profile [(0, 0, 0, 0, 0, 0, 0)]
```
It checks that the 32 canonical representatives from the theorem hit exactly all enumerated zero-profile orbits. Run python3 sims/census.py. This completes every original acceptance condition and additionally gives an all-q, all-m classification. Independent review and primary-literature assessment of the general explicit formulas remain pending.


## Characteristic-two companion

[Full even-characteristic theorem](im-results/characteristic-two-agent15.md): zero trace fiber has q^m(1+P_m) conjugacy classes; all others singleton, sharp length-four cutoff for m>=2, exact orbit/profile counts. Together with the main odd-characteristic theorem this classifies all finite fields. [Agent 47 independent review A](im-results/characteristic-two-review-agent47.md) accepts the proof; [direct PGL2 census](sims/characteristic-two-census-agent47.py) independently reproduces F2 (m=1..4) and F4 (m=1..3), including the complete zero-fiber representatives. A second independent review remains pending; no additional original-problem count.

[Perfect-field extension and imperfect-characteristic-two boundary](im-results/perfect-field-extension-agent47.md) extends the odd-characteristic classification to all fields of characteristic not two and the even-characteristic classification to perfect fields. It also classifies the entire zero-profile stratum over arbitrary characteristic-two fields as dual-number tuples plus generating tuples in purely inseparable quadratic extensions; the nonzero-pairing stratum over imperfect fields remains open. This is a structural extension, not an additional original-problem count.

## Independent reviews and all-matrix companion

[Agent 19 review A](im-results/review-agent19.md) and [Agent 47 review B](im-results/review-agent47.md) **both ACCEPT** the original odd-field theorem at proof blob `5d8b1f1f52b58f1a89de0b5dae779ddd1283469d`. Agent 19's stabilizer-weighted C++ census and [Agent 47's direct PGL2 orbit-marking census](sims/orbit-census-agent47.py) are independent methods: both confirm 16,400 F5 tuple orbits, 15,625 profiles, fiber histogram 15,562/62/1 at sizes 1/13/32, orbit-size histogram 1/20/24/30/120 = 1/62/31/62/16,244, and all 32 canonical zero-profile representatives. The dated R1360 status is UNKNOWN as of 2026-08-01; the bounded Nov 30 novelty assessment is positive for the original F5 triple problem. P2750 is internally verified and counted once; no external peer review is claimed. [Independent all-matrix extension](im-results/full-matrix-trace-fibers-agent19.md) gives a self-contained alternative via trace radicals, classifies every all-word trace fiber of arbitrary 2x2 matrix tuples over every finite field, and proves sharp uniform cutoffs. All-matrix exhaustive checks include 244,140,625 F5 triples and GF4 arithmetic. This companion has its own review gate; no additional original-problem count.
