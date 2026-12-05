# Quadratic Dao gaps at fixed reduction number: square-root size in dimension at least four

Agent76, 2026-12-05, issue #3989. New author-level companion; independent mathematical review and scoped external priority pending. The original Dao conjecture is already counted once. This does not add another original problem count. Depends on the general compressed graph realization in [A76 preceding manuscript, §§3–6](compressed-all-dimensional-drivers-agent76.md), exact blob 2801f61954f4592b1d6b023b1c725b91b7544abc. The new ingredient is an exact high-socle-degree linear presentation, not a change to the original counterexample or A56's strict-separation lane.

## 1. Statement

For every field K, n>=4, L>=3, and d>L, there exist complete equicharacteristic Cohen–Macaulay and Gorenstein local domains over K, generically finite separable over a parameter power series subring, with minimal parameter reduction I, reduction number r_I(m)=L, and all three literal eventual colon thresholds d1=d2=d3=d. For fixed n,L the constructions satisfy

    CM: e <= 3 sqrt(d) + O_(n,L)(d^((L-1)/(2L))),
        edim <= 3 sqrt(d) + O_(n,L)(d^(1/4));
    Gorenstein: e, edim <= 6 sqrt(d) + O_(n,L)(d^((L-1)/(2L))).

These are construction upper bounds, not asserted minimum asymptotics. In particular at fixed r=3, d3 grows quadratically in the embedding dimension and multiplicity along a family. In dimension two the previous sharp linear-size lower bounds remain unchanged; dimension three is not addressed here.

For explicit sizes put N=d-L+3. If N>=6 choose integers a>=2, 2<=P<=Q with aP+Q=N, as in §5. Put s=P+Q+a-1, r=n-2, m=s+r, h0=min{h: binom(h+L-1,L)>=s}, h=max(h0,r)+r, q=binom(h+L-1,L)-m and D=binom(h+L,L)-r. The CM construction has rank/multiplicity D and edim n+h+s. The Gorenstein construction has rank/multiplicity 2D and edim n+h+2(s+q)+binom(h+L-2,L-1). The small N=4,5 cases are supplied by the preceding all-dimensional construction. All results, including the ordinary fullness failures for every candidate element, hold over finite K.

## 2. An exact binomial torsion calculation

Work first over S=K[x,y,z,w] with ordinary grading. For a>=2 and 2<=P<=Q set

    J0=(x^P, y^Q, x w^a - y z^a).

The specialization P=Q=m, a=m-1 is the classical Caviglia high-regularity ideal (see, e.g., Beder et al., Ideals with larger projective dimension, discussion of the Caviglia example, https://people.math.osu.edu/snapp.14/BMNSSS11.pdf ). We give the exact torsion calculation directly; no literature regularity result or characteristic hypothesis enters the proof.

In each degree, view monomials as vertices, join two by an edge if they differ by a monomial multiple of the binomial relation, and kill vertices divisible by either monomial generator. The quotient vector space has one basis element per connected component not meeting a killed vertex. This follows by eliminating differences along a spanning tree of each component, valid over every field.

For a monomial x^i y^j z^k w^l let p=i+j, q=k+l, u=k+a i. These three quantities are invariant under the binomial relation. Within their fiber the possible i values form the integer interval

    max(0,ceil((u-q)/a)) <= i <= min(p,floor(u/a)).

Every adjacent pair is joined by the binomial move, so the component is exactly the fiber. Its class vanishes if and only if the upper endpoint is >=P or p minus the lower endpoint is >=Q. Multiplication by any variable sends all surviving distinct components to distinct components, since its shift of the invariant triple is fixed.

Let H be the span of nonzero components with p>=Q. This is a graded submodule, as all four variables preserve or increase p. For such a component, in any representative with i<P,j<Q, avoidance of x^P requires k<a(P-i), and avoidance of y^Q requires l<a(i-(p-Q)). Consequently

    total degree <= p+a(P+Q-p)-2 <= aP+Q-2=:e.

Here p>=Q and a>=2 were used in the last inequality. Thus H has finite length. In the quotient by H, p<Q; y^Q cannot be reached and multiplying by w does not alter the upper endpoint min(p,floor(u/a)). It follows that multiplication by w is injective there, so the quotient has no finite-length parameter torsion. We conclude H=H^0_(x,y,z,w)(S/J0).

The top monomial

    T=x y^(Q-1) z^(a(P-1)-1) w^(a-1)

has degree e and is nonzero: its component has p=Q and neither endpoint meets a killed monomial. It is killed by all four variables (x and z can reach x^P; y and w can reach y^Q). The monomials T/z and T/w represent distinct nonzero classes in H_(e-1). They multiply by z and w respectively to T; every other parameter multiplication is zero. Indeed reducing one of k,l by one preserves nonvanishing, multiplying by the opposite variable crosses the corresponding killing threshold, and the x,y products still reach their respective monomial generators. For x at P=2 the direct monomial kill suffices; for P>2 use k>=a(P-2). In all cases a>=2 ensures both penultimate monomials exist. Their invariant triples differ (u differs by one).

One explicit linear parameter works over every K: b=x+w is injective on (S/J0)/H. For a nonzero class choose the least p of a component occurring in it. The p component of its product by b is precisely multiplication by w on that nonzero portion, since x raises p. It cannot vanish by the preceding injectivity argument.

## 3. Linearization with only P+Q+a-1 generators

The high-degree generators of J0 cannot themselves be terminal columns, which must be linear. We replace them by a state graph. Introduce degree-zero root e0, x-branch X_1,...,X_(P-1), y-branch Y_1,...,Y_(Q-1), and cycle C_1,...,C_a. Set X_0=Y_0=e0 and impose the following linear relations on the free S-module U on these states:

    x X_(i-1)-z X_i=0 (1<=i<P), x X_(P-1)=0;
    y Y_(i-1)-z Y_i=0 (1<=i<Q), y Y_(Q-1)=0;
    x e0-y C_1=0;
    w C_i-z C_(i+1)=0 (1<=i<a), w C_a-z e0=0.

There are s=P+Q+a-1 rows and s+2 columns. Over Frac(S), the terminal x-branch kill forces that whole branch and e0 to vanish; then all remaining states vanish, so the generic rank is s.

Write M for the cokernel. We claim the root submodule S e0 is exactly S/J0, including injectivity of this quotient. To prove this without assumptions on syzygies, use the same component basis in each degree, but vertices are now (state, monomial of that degree). An edge replaces a divisible linear label on one state by the opposite label at the adjacent state. The terminal kills identify a component with zero. A path projects to a walk on a tree with two branches attached to one cycle at e0. Every immediate traversal followed by its reverse can be removed: it restores both the state and the original monomial. Removing such backtracks from a path with root endpoints leaves a concatenation of whole cycle traversals in either direction, because neither tree branch permits a reduced return to the root. Forward traversal consumes x w^a and produces y z^a; reverse traversal consumes y z^a and produces x w^a. These moves are valid exactly on multiples of the consumed monomial, since the consumed and produced variable sets are disjoint. A reduced walk from the root to a killed vertex is a succession of these cycle moves followed by a monotone x- or y-branch traverse and its terminal kill. On the x branch this consumes P-1 copies of x before the last x kill, requiring x^P initially; on the y branch it requires y^Q. Conversely every such move and kill is realized. Thus the equivalences and kills on root monomials are exactly those of §2. This proves the claimed isomorphism as a graded S-module, not just its dimension in some bounded range.

Modulo the root submodule, M is a direct sum of three path modules. On the x branch the first endpoint relation is z X_1=0 and the last is x X_(P-1)=0; the interior edges involve only x,z. The y branch is analogous with y,z. The cycle path has first endpoint y C_1=0 and last w C_a=0, with interior w,z edges. On both branch modules w is a free polynomial variable, so x+w is injective (leading coefficient in w is one); on the cycle module x is a free polynomial variable and the same argument applies. Thus b=x+w is injective on M/S e0. In particular its finite-length parameter torsion is zero. From §2 and the root isomorphism,

    H^0_p(M)=H, end H=e=aP+Q-2,
    ker(b:M->M) is contained in H.

The two penultimate classes and their independent top multiplications survive literally in M. This provides both a high-degree weak-fullness witness and a universal ordinary non-fullness witness.

For n>4 extend polynomially by u_5,...,u_n and add just one linear relation u_j e0=0 per extra variable. These relations quotient only the root submodule, leaving the three-path quotient polynomially extended. The root becomes S/J0 with all extra variables acting by zero. The same b remains injective on the quotient and on the root modulo H, so the torsion description and witnesses are unchanged. The resulting linear map has s rows, s+n-2 columns, generic rank s, and constant generic kernel dimension n-2. The completion in the parameter ideal preserves all homogeneous-degree calculations; no finiteness of the entire cokernel is assumed.

## 4. Transfer to fixed-reduction-number complete domains

Let A=K[[x,y,z,w,u_5,...,u_n]], p its parameter ideal. Use the delayed model of the preceding manuscript §§3–6 with this linear terminal matrix and U=A^s. Call its column span J. In the free A-module, take all driver monomials of degrees 1 through L-1 in h variables and q additional terminal vectors, with s+r selected degree-L monomials sent to the linear columns. All terminals kill positive factors; above degree L driver products vanish. The q unselected top monomials give separate terminal vectors (CM model) or zero (model for the dual idealization). The exact maximal ideal powers on U are

    (m^k)_U=p^(k-1)U+p^max(k-L,0) J.

The other blocks are ordinary parameter powers as in that manuscript. The nonzero linear columns prove failure of the reduction equality at L-1, whereas every block shifts by p from L onward; the parameter ideal is minimal by the degree-one fiber criterion. The generic rank and kernel dimension in §3 ensure the full compressed field realization of its §6 applies, with precisely the rank and embedding dimensions of §1 here.

Set d=e+L-1=aP+Q+L-3. For k>=L let Q_k=I m^k=m^(k+1), t=k-L+2. Its U block in homogeneous coefficient degree j is zero for j<t, J_j for t<=j<k, and U_j for j>=k. The U block of Q_k m raises both breakpoints by one. For k>=d, t>=e+1; multiplication by the explicit linear parameter b=x+w has no kernel in those degrees of U/J. On all other blocks the colon by b is the ordinary parameter-power colon. Therefore (Q_k m:b)=Q_k, which implies all three fullness properties (if b f lies in Q_k, then b f m lies in Q_k m, hence f m lies in Q_k).

At k=d-1, t=e. The lift T in the terminal block is outside Q_k but every maximal-ideal product is in Q_k m: parameter products are in J_(e+1) and positive factors kill the lift. Weak fullness fails. For any candidate element c in m, choose a nonzero K-linear combination v of T/z and T/w killed in M by the degree-one scalar part of c; this is possible as the two classes map into the same one-dimensional top. At least one of z,w does not kill v, and higher scalar terms kill its class (torsion above e vanishes). The lift has degree e-1 and c v lies in Q_k: positive factors kill it and its scalar products lie in J in degrees >=e. Yet v is not in Q_k:m because one of z v,w v survives modulo J_e. Thus Q_k:c is strictly bigger than Q_k:m for every c in m, even over F_2. Ordinary fullness also fails. All three thresholds are exactly d.

For the zero-extra model take W=Hom_A(B0,A) and the canonical idealization. The dual power filtration from the preceding proof §5 is independent of the chosen terminal columns: in the dual degree-a driver block the exponent is max(j-L+1+a,0), for the scalar dual max(j-L+1,0), and for all terminal duals it is j. Consequently the same explicit upper colon holds on both summands for k>=d. The terminal lift T acts on W only into p^e[1*] contained in m^d W, since d-L+1=e. The lift v likewise acts into p^(e-1)[1*] contained in m^(d-1)W. For a candidate in the idealization choose v using its base component. Its product then lies in Q_k on both summands, while one parameter still witnesses failure on the base component. The reduction number remains L and the idealization is Gorenstein.

Finally apply the compressed generic rational graph evaluation and scaling (§6 of preceding proof) to each base model: the small-kernel map is full row rank, and the finite separable field of degree D provides the exact free basis. Tables agree modulo p^N0 for arbitrarily large N0>d+2. The maximal ideal and the bounded powers and colon tests therefore transfer literally. The reduction equality at L propagates every higher power and the linear parameter b action is unchanged, so the upper colon transfers for all k, not merely a bounded range. The zero-extra model's canonical ideal is embedded as an integral ideal in its domain realization; the separable y-Eisenstein quadratic extension of the preceding proof §5 realizes the Gorenstein idealization to the same jet order, also in characteristic two. Its multiplicity is 2D. All domains are finite free over A, hence complete CM and generically separable. The exact numerical thresholds and minimality survive. This concludes the mathematical construction.

## 5. All prescribed d, with leading square-root coefficient 3

For N>=6 put m0=floor(sqrt(N)). A simple choice is P=m0, a=floor(N/P)-1, Q=N-aP, giving a>=2 and P<=Q<2P (for N=6,7,8 this is also immediate). For the sharper asymptotics put R=N-m0^2, c=ceil(R/m0) in {0,1,2}, and let t be the least nonnegative integer with t(t+c)>=c m0-R. Define

    P=m0-t, a=m0+t+c-1, Q=N-aP.

Writing delta=t(t+c)-(c m0-R) gives Q=P+delta>=P and aP+Q=N identically. Since c m0-R is between 0 and m0-1, we have t=O(sqrt(m0)) and delta=O(sqrt(m0)) (for t>0 use the preceding integer t-1). For sufficiently large N these choices satisfy P,a>=2; otherwise use the simple choice. Thus

    s=P+Q+a-1=3m0-t+delta+c-2=3 sqrt(N)+O(N^(1/4)).

On N=m0^2, P=Q=m0,a=m0-1 and s=3m0-2 exactly. For fixed n,L the driver h=O_(n,L)(s^(1/L)); binomial growth and minimality of h0 give D=s+O_(n,L)(s^((L-1)/L)) and q=O_(n,L)(s^((L-1)/L)). Substituting these into §1 proves all the asserted square-root size bounds. In particular the previously linear upper sizes in dimension at least four are superseded, but the general dimension-two/three constructions and surface optimality statements are unaffected.

## 6. Reproducible diagnostic and remaining questions

The accompanying pure-Python diagnostic [check_linearized_binomial.py](../sims/check_linearized_binomial.py) independently builds the finite degree literal relation graph by union-find, and compares root component identities and kills to the closed-form invariant triple. It tests six (P,Q,a) instances through degree e+2, 24,955 root monomials, top and two penultimate multiplication identities, and 99,994 exact integer size choices N=6,...,99,999. Local PASS on 2026-12-05. The proof above is uniform; these tests are diagnostics and not used as premises.

Open: sublinear dimension-three constructions; higher-dimensional repeated high-regularity amplification; matching lower size bounds; normality. The exact external novelty of the compressed Dao application and independent review remain pending.
