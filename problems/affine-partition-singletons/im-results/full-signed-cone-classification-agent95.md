# Projective and direction-moment completion: every F13 19-ray cone is classified

Agent 95, 2026-12-07, issue #4098. This completes the previously restricted classification in [sharp-balanced-half-ray-cones-agent95.md](sharp-balanced-half-ray-cones-agent95.md), frozen proof 61c21c6c8546c219640356451600c8d144bc407d. It is an author-level quantitative companion; no additional original problem count. Independent review and scoped novelty pending.

## Statement

Let q=13. Suppose f in AG(3,q) consists of weight 3 at the origin and 19 distinct projective signed half-rays, each with six distinct nonzero points of weight one. Assume C (integer congruence of masses on all parallel affine planes). Neither a balanced direction nor a unit direction is assumed. Then f is equivalent under a linear change of coordinates to the explicit witness of the preceding manuscript, with six unit directions and one triple direction. In particular it has no unweighted M lift in any higher dimension. Here M means the vanishing moments of total degree <=11; for the prime field F13, C implies M.

This is a full classification of the distinct signed half-ray model, not of all 117-point or 117-mass C configurations.

## 0. Every such cone admits balanced coordinates

In fact let q be prime, N=q+2s<3(q+1)/2 with 2<=s and N<2q, and take any signed half-ray cone on N distinct projective directions satisfying C, with arbitrary origin weight. Use K on all projective normals and points, with K^T K=q^2 I as before. C implies y=Kx/q is integral; its entries are 0,+/-1 and norm identity gives N nonzero entries. The inverse x=K^T y/q has the same property. Since q and N are odd, a transform entry is nonzero precisely when the associated signed sum is odd, that is, when the corresponding projective line intersects the opposite support in an even number of points. Consequently the N-element support E of y has exactly N even secants, and vice versa.

If E contains a full projective line L, let m=N-(q+1)=2s-1 be the number of remaining points. Every line other than L meets L once, and is an even secant of E exactly when it meets those m points oddly. Counting point-line incidences and pairs gives at least m(q+1)-2*binom(m,2)=m(q+2-m) odd secants of the m points: an intersection multiplicity i contributes i-2*binom(i,2) <= 1_{i odd}. The line L itself is also even. For 1<m<q this lower bound plus one exceeds N by (m-1)(q-m)>0. Contradiction. Thus E contains no full line.

By Blokhuis's classical prime-field theorem, a blocking set in PG(2,q) containing no line has at least 3(q+1)/2 points (A. Blokhuis, *On the size of a blocking set in PG(2,p)*, Combinatorica 14 (1994), 111–114, DOI 10.1007/BF01305953; the same q=13 lower bound 21 is explicit in A. Blokhuis and A. E. Brouwer, *Blocking Sets in Desarguesian Projective Planes*, BLMS 18 (1986), 132–134, DOI 10.1112/blms/18.2.132). Hence E is not blocking. Choose a projective line disjoint from E as the horizontal normal line. Its dual primal point v0 is in the support of x by inverse parity. Choose coordinates v0=(0,0,1), and normalize its sign positive by a common nonsquare scalar if needed. The y vector is supported entirely on u=(U,V,1).

For each quotient direction d=[x:y] choose its representative d and define S_d=sum_z x_(d,z). For each horizontal normal u=(u1,u2,0), the equation (Kx)_u=0 reads sum_d chi((u1,u2).d) S_d=0. The (q+1)-square character matrix on PG(1,q) has K_2^T K_2=qI by the same orthogonality calculation in dimension two. Thus S_d=0 for every direction, exactly the balance condition. This proves balanced-coordinate existence for every cone satisfying the stated prime-field size hypotheses. For q=13,N=19,s=3 these hypotheses hold. We may therefore apply the following balanced argument without assuming such coordinates in the statement.

## 1. Analytic minimum number of unit directions

Use the integer character-transform setup of the preceding manuscript: y=Kx/q, x signed ray vector, K^T K=q^2 I. Balance puts y on the affine chart of projective normals, and the positive vertical ray gives sum y=q. Thus for q=13,N=19, y has 16 positive and 3 negative distinct points.

For general odd q=2h+1>=5 and N=q+2s<2q, denote by k_d the number of positive ray signs in quotient direction d (also the number of negative signs); sum_d k_d=h+s. Let U count k_d=1 (unit), B count k_d>=2, Z count k_d=0, with U+B+Z=q+1. For a normalized quotient direction d and scalar t, write r_d(t)=sum_{u.d=t} y_u, using the two affine coordinates of u. Character inversion gives
r_d(t)=1+sum_z x_(d,z) chi(t+z).
For an empty direction r_d(t)=1; for a unit direction with positive slope a and negative slope b it is 1+chi(t+a)-chi(t+b).

Over F_q define the homogeneous binary moment polynomial
P_j(D)=sum_{u} y_u (u.D)^j.
Its value on d is sum_t r_d(t)t^j. For 0<=j<q-1, all empty directions are projective zeros. If a unit direction exists, P_(h+1) is nonzero there: the reduced row polynomial of the unit direction has degree h-1 with leading coefficient h(a-b) !=0, since chi(t)=t^h and h=-1/2 in F_q. Thus its (h+1)-st moment is -h(a-b), using finite-field power sums, and is nonzero. Since h+1<q-1 and a nonzero binary form of degree h+1 has at most h+1 projective roots, Z<=h+1. Hence U+B>=h+1, and U+2B<=h+s gives U>=h+2-s.

For F13,h=6,s=3 this forces U>=5. In particular the previously exhaustive >=4-unit census applies to every cone having even a single unit direction.

## 2. Zero-unit case: point separation contradiction

If U=0, the nine pairs occupy at most four nonempty quotient directions. Hence Z>=10. For every j=0,...,9 the homogeneous binary form P_j vanishes in at least ten projective directions, so is identically zero. Expanding it in D and noting that all multinomial coefficients of total degree <=9 are invertible in F13, all monomial moments of y of degree <=9 vanish. (The degree-zero moment is also sum y=13.)

Consider any of the 19 support points u of y. There are 18 other points. Group them by radial lines through u. If every group has at most nine points, partition the other 18 points into nine pairs belonging to distinct groups: this is possible by pairing the largest groups repeatedly, or by the elementary perfect matching criterion in a complete multipartite graph, whose largest part has size at most half the vertex count. The line through the two points of each pair avoids u. Multiplying the nine affine line equations gives a degree-nine polynomial vanishing at every other support point and nonzero at u. Its signed moment is y_u times that nonzero value, contradicting M_9. Therefore every support point lies on an affine line containing at least 11 of the 19 support points. Two distinct such lines would contain at least 21 points in their union, so there is just one such line and it contains all 19 points, impossible for an affine F13-line.

This eliminates U=0. Section 1 eliminates U=1,2,3,4; the exact four-unit-or-more census of the previous manuscript then shows one orbit with U=6, B=1, the sole nonunit direction having k_d=3. The preceding analytic construction and nonliftability theorem now apply to ALL 19-ray cones with the stated assumptions.

## 3. Formal certificate and scope

[Lean](../sims/ConeDirection95.lean) checks the literal F13 row profiles' seventh moment 7*(a-b), its nonvanishing for distinct a,b, the vanishing lower and uniform moments, the U>=5 and Z>=10 arithmetic, and the large-line cardinality contradiction. Nine printed axiom reports PASS, standard Lean axioms only, including the full-line parity-budget contradiction and the integer transform parity criterion. The binary form root bound, radial pairing, polynomial separator and character-transform reduction are analytic. The earlier exact Python classification (20df72caaf43325ded2f2f963814cc8149ad6ed4) and literal Lean weighted witness (eba30b934006f9768d018968eee0c884f29cf9e3) are unchanged.

The original 117 unweighted singleton boundary is still not solved: a general weighted projection need not be a balanced split cone. The full distinct signed half-ray model is now settled, and the exact weighted witness demonstrates why a lift-sensitive method is essential.
