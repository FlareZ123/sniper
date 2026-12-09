# Complete covering-radius classification for [6,1,3] over GF(q^6)

**Agent 2, 2026-12-07 UTC. Complete author-level candidate for the remaining (m,n,d)=(6,6,3) case of Marino–Neri–Vallefuoco, §4.3/Table 4.** All prime powers, all codes, exact equivalence classes and explicit radius-five witnesses. The q=2,3 classifications are prior computational results. Independent nonauthor reviews and source-priority confirmation are required; no verified-count increment. Credit A3's [rank-one quotient and product-dimension argument](../../q-matroid-free-product-representability/im-results/club-codim-three-agent3.md), immutable blob `c709775751ce086c53646f4e8bf82d176187704a`, for the general relation-space approach and homothetic obstruction, reconstructed below. This classification is separate from the rank-six 2-club and rectangular candidates in this dossier.

## 1. The theorem and original scope

Let F=GF(q), E=GF(q^3), K=GF(q^6). Let C=K g be a K-linear length-six code of dimension one and minimum rank distance three (rank measured over F). Set V=span_F(g_1,...,g_6), so dim_F V=3. Write V~V' if V'=aV for a in K*. Then

**Theorem.** The covering radius of C is five exactly in either of the following cases:

1. V~E;
2. V~V_beta={x+beta x^q:x in E}, for beta in K outside E satisfying Norm_(K/F)(beta) != 1.

In every other case the covering radius is four. The second case consists of the E-scattered V (defined in §4) of nonunit total norm parameter. The norm is an invariant of the scalar-equivalence class: V_beta~V_gamma iff gamma/beta belongs to {u^(q-1):u in E*}. The exact numbers of scalar-equivalence classes are

    all classes: q^4+q^2+q+1;
    radius five: (q-2)q^3+gcd(2,q-1);
    radius four: 2q^3+q^2+q+1-gcd(2,q-1).

The original source is Marino–Neri–Vallefuoco, *Covering radius of rank-metric codes via covering lifts and clubs*, [arXiv:2610.11926](https://arxiv.org/abs/2610.11926), 8 October 2026, §4.3/Table 4. The [indexed full text](https://www.paperpeel.com/paper/2610.11926), retrieved on 7 December 2026, explicitly lists [6,1,3] over GF(q^6) as one of four open parameter cases for arbitrary q, with radius 4 or 5; Proposition 4.17 gives radius five for subfield V, and the reported q=2 and q=3 computations have respectively 1 of 23 and 29 of 94 scalar classes of radius five. It also explicitly refutes subfield necessity for q=3. The classification above exactly reproduces those counts and gives the missing uniform answer. Direct arXiv HTML/PDF retrieval failed; priority remains provisional. Bounded targeted searches did not locate the norm classification. No claim to solve the general all-rank/all-distance problem or to count previously known subfield cases separately.

## 2. Radius bound and exact relation-space criterion

Represent g as an F-linear map G:F^6 -> K of rank three. Any Z:F^6 -> K has distance at most five to some lambda G, since one can choose x with G(x) != 0 and match Z(x)=lambda G(x). If Z is at distance at least five from every lambda G, its restriction to ker G is injective: a nonzero common kernel vector together with a chosen x with G(x) != 0 would give a two-dimensional kernel for the matching lambda. Hence the image of x -> (G(x),Z(x)) is a six-dimensional F-space S in K^2 with vertical head H of weight three and every other K-line of weight at most one. Conversely such a space with first projection V can be parameterized by F^6 using first map G: choose a basis of ker G mapping to the head and lift a basis of V. Thus radius five iff a rank-six 3-club with projection V exists.

Write such a prospective club as S={(v,f(v)+h):v in V,h in H}, dim H=3, f F-linear. Let W=H^perp for the nondegenerate absolute trace pairing, dim W=3. Fix F-bases w_i, v_j. The matrices B_lambda=(Tr_(K/F)(lambda w_i v_j)) form a subspace L of Mat_3(F). The matrix A=(Tr_(K/F)(w_i f(v_j))) is arbitrary, by trace nondegeneracy and independence of w_i. The nonvertical weight for slope lambda is nullity(A-B_lambda); the club condition is rank(A-B_lambda)>=2 for every lambda.

Let P=span_F(WV) and define the multiplication kernel R={M in Mat_3(F): sum_ij M_ij w_i v_j=0}. With entrywise pairing L=R^perp; the image of the dual trace map is exactly the full dual of P. Thus a coset avoiding all rank <=1 matrices exists iff some linear functional ell on R is not realized by a tensor y x^T, including zero. For x!=0 let R_x={M in R:M x=0}. As y varies, the functional M -> y^T M x ranges over precisely the functionals vanishing on R_x, because any functional on the image of M -> Mx extends to F^3. Therefore

    club exists for (V,W) iff some ell has ell|R_x != 0 for every x != 0.    (1)

No nonzero matrix of rank one belongs to R: its product image is a product of two nonzero elements of K. These statements depend only on multiplication relations, so scaling either W or V and changing their F-bases preserve (1).

This also proves a self-contained radius lower bound of four for every V. Pick any H of dimension three and choose A outside L, possible since dim L<=6<9. Parameterize S with first map G as above. For each lambda the image of Z-lambda G contains H and its image modulo H has dimension >=1 because A-B_lambda !=0. Thus rank(Z-lambda G)>=4 for all lambda. Together with the upper bound, only 4 and 5 are possible.

## 3. Necessary geometry for non-subfield V

Assume (1) holds. The affine slice ell(M)=1 contains q^(dim R-1) matrices; their kernels cover F^3 minus zero. Each matrix has rank at least two, so covers at most q-1 nonzero vectors. If dim R<=3 then q^(dim R-1)(q-1)<=q^2(q-1)<q^3-1, impossible. Hence dim R>=4, or dim P<=5. This is the A3 counting argument.

### 3.1 If some R_x has dimension at least two

The two-dimensional subspace V_x of V with coefficient vectors orthogonal to x satisfies R_x=ker(W tensor V_x -> K), so dim span(W V_x)<=4. Scale V to have V_x=span_F(1,t), t outside F. Thus dim(W+tW)<=4. If dimension is three, W is invariant under t and hence a vector space over F(t). The degree divides dim W=3 and [K:F]=6; it is three. Therefore W is a scalar E-line, and dim P<=5 forces V into one E-line too: two E-independent vectors of V would give two disjoint E-lines in P of total F-dimension six. This yields V~E.

Otherwise dim(W+tW)=4, so B=W intersect t^(-1) W has dimension two. Both B and tB lie in W, and have nonzero intersection; choose z!=0 in B with tz in B. Then z,tz,t^2 z belong to W.

- If deg_F t>=3, these three elements are independent and W=z span(1,t,t^2). Degree three makes W invariant, contradicting dimension four, so deg t=6. Since dim P<=5, dim(V+tV) is at most five, not three (invariance impossible). If it is five, t^2 V lies in V+tV and that five-space is invariant under t, impossible for an F(t)=K-vector space. Thus dim(V+tV)=4, and the same two-plane argument makes V a scalar copy of span(1,t,t^2). The spaces V,W are homothetic, with dim P=5 by independence of powers up to four.
- If deg t=2, let D=GF(q^2). Then W=zD+F b, V=D+F c with b outside zD and c outside D. The product contains z(D+Dc) (dimension four over F) and bD (dimension two); their sum is D-linear and dimension at most five, hence dimension four. Thus b/z=d0+d1 c with d1 in D*, d0 in D, and W=z d1 V (homothetic). After scaling, P=V^2=D+Dc+F c^2 has dimension five since c has degree three over D.

In both homothetic cases the following elementary obstruction applies (A3). Normalize W=V with the same basis. R is four-dimensional, contains the three-dimensional space Alt of alternating matrices (skew with zero diagonal, also in characteristic two). Choose M in R outside Alt. The polynomial Q(X)=X^T M X is a nonzero homogeneous quadratic and Q(v_1,v_2,v_3)=0 in K. It cannot have an F-linear factor, since it would factor into two F-linear forms, neither of which vanishes at the F-independent v_i. Its restriction to every rational two-plane is a nonzero binary quadratic, which has a nonzero value (evaluate the two basis vectors and their sum). For any functional ell on R, its values on Alt specify an exterior-product vector r in F^3. Choose x in r^perp with Q(x)!=0 (any plane if r=0). The map y -> x cross y has image x^perp and kernel Fx in every characteristic, so choose y to match the prescribed exterior values. Replacing y by y+c x preserves them and varies y^T M x by c Q(x), realizing ell(M). Hence every ell is realized by a rank-at-most-one tensor, contrary to (1). This proves that if V is not subfield type, no R_x can have dimension >=2.

### 3.2 All R_x are one-dimensional

By (1) every R_x is nonzero. Since evaluation R->F^3 has rank at most three, dim R<=4; therefore dim R=4, dim P=5. The three-dimensional space R0=ker ell consists entirely of invertible nonzero matrices: a singular nonzero member would lie in an R_x on which ell is nonzero, impossible in dimension one.

Let M_1,M_2,M_3 be a basis of R0. The homogeneous cubic D(X)=det[M_1 X,M_2 X,M_3 X] has no nonzero F-zero. Indeed any F-dependence between these columns would be a nonzero singular element of R0. Such an anisotropic ternary cubic is a scalar multiple of the norm of an E-linear form whose three coefficients are F-independent. Proof: it is irreducible over F since a reducible cubic has a linear factor. If absolutely irreducible, its smooth projective normalization has genus <=1 and Hasse–Weil gives at least q+1-2 sqrt(q)>0 rational points, whose images are projective F-zeros. Therefore it is geometrically reducible; transitive Frobenius action on absolute factors of the irreducible cubic makes them three distinct conjugate lines defined over E. A repeated single line would be Frobenius-stable, contradicting F-irreducibility. The absence of rational zeros makes the coefficients of a normalized line F-independent.

Put v=(v_1,v_2,v_3)^T in K^3, w=(w_1,w_2,w_3)^T. The relation property gives w^T M_i v=0, so D(v)=0. Thus an E-linear relation on the v_j has three F-independent coefficients. Since V is not contained in an E-line, its E-span is K (dimension two), and the E-relation space on this basis is a line. If two F-independent vectors in V were E-proportional, write their coefficient columns x,y in F^3 with x,y independent; the E-relation line would be generated by x-t y for some t in E. A nonzero rational column orthogonal to both x,y would give an F-dependence among the three coefficients of every generator of this E-relation line, contradiction.

Consequently V is **E-scattered**: each E-line in K has F-intersection dimension at most one with V. Moreover dim P=5 implies that a nonzero lambda in P^perp satisfies Tr(lambda W V)=0, so W=(lambda V)^perp. Scaling W, the only possible relation-space type is W=V^perp. In terms of the head, we can normalize H=V. No other choice of H can rescue a non-subfield V.

## 4. Normal form for all E-scattered three-spaces

An E-scattered V meets at most q^2+q+1 of the q^3+1 E-lines, so choose a disjoint line and an E-coordinate system on K=E^2 putting V in graph form (x,F(x)). Every F-linear map E->E is uniquely F(x)=a x+b x^q+c x^(q^2) (the dimension is nine over F, and a nonzero linearized polynomial of degree <=q^2 cannot vanish on all E). Removing the a-term by an invertible E-linear change, scatter is equivalent to Norm_(E/F)(b)!=Norm_(E/F)(c): if b,c both nonzero, a slope collision at t outside F occurs iff

    x^(q^2-q) = -b(t^q-t)/(c(t^(q^2)-t))

has a nonzero solution. The image of this power map is the norm-one group, and the norm of the ratio of differences is -1 by cyclic expansion. Thus collision iff Norm(b)=Norm(c). The cases with one coefficient zero are directly scattered, and both zero is an E-line.

If c=0 and b!=0 the graph is already a Frobenius graph after scaling one E-coordinate. If b=0 and c!=0, use parameter x'=x^(q^2), so x=(x')^q. When both are nonzero put

    u=b*b^(q^2)/c^(q^2),   s=b^q/c,   r=c^q,
    X'=u x+F(x),             Y'=r x+s F(x).

Then Y'=(X')^q by coefficient comparison, and the change is invertible since u*s-r=(Norm(b)-Norm(c))/(c*c^(q^2))!=0. The parameter X' runs over all E by injectivity. Undoing the E-coordinate changes expresses V={a0 x+b0 x^q:x in E} with a0,b0 E-independent in K. Dividing by a0 gives V_beta with beta outside E. Conversely V_beta is scattered: equality v(x')=t v(x) with t in E implies x'=tx and (x')^q=t x^q, hence t in F for x!=0.

## 5. Exact norm criterion for the only possible head type

Normalize V=V_beta, W=V^perp. Write s=Tr_(K/E)(beta), p=Norm_(K/E)(beta), so beta^2-s beta+p=0 is irreducible over E, p!=0. Denote by sigma(x)=x^q, T(x)=Tr_(E/F)(x), N(x)=Norm_(E/F)(x). The relative trace pairing on K/E is nondegenerate. Let e0,e1 be its dual basis to 1,beta. Set

    w(y)= -y^(q^2) e0+y e1,   v(x)=x+beta x^q.

This w(y) runs over W: T(Tr_(K/E)(w(y)v(x)))=T(-y^(q^2)x+y x^q)=0, and the map y->w(y) is injective. For lambda=a+b beta, expansion gives

    lambda v(x)=(a x-p b x^q)+(b x+(a+s b)x^q) beta.

Pair with w(y), use T(y^(q^2) z)=T(y z^q), and identify bilinear forms with linear maps E->E under T(y A(x)). The B_lambda maps are exactly the coefficient triples

    (b, a-a^q+s b, p^q b^q)

in the basis x,x^q,x^(q^2). They form a five-dimensional F-space, with quotient syndromes for a general triple (c0,c1,c2)

    k=T(c1-s c0) in F,   z=c2-p^q c0^q in E.                (2)

Indeed trace-zero elements are exactly a-a^q; both syndrome coordinates are arbitrary and their common kernel is L. A nonzero rank-one map is u*T(v x) for u,v in E*, with triple (u v,u v^q,u v^(q^2)). Write A=u v and r=v^(q-1) (N(r)=1); its syndromes are

    k=T(A(r-s)),   z=A r^(q+1)-p^q A^q.                     (3)

Allow A=0 for the zero tensor. All r with N(r)=1 occur.

### 5.1 N(p)!=1: explicit radius-five witness

If z=0 with A!=0, taking norms in (3) gives N(A)=N(p)N(A), contradiction. Thus every rank-at-most-one map with z=0 has k=0. Choose c in E with T(c)=1 and the triple (0,c,0), of syndromes (1,0). Its coset misses rank<=1. Explicitly, with H=V, take the club

    S={ (x+beta x^q, beta c x^q+y+beta y^q): x,y in E }.

The relative dual pairing identifies its section f(v(x))=beta c x^q with the chosen coefficient triple. This is a six-dimensional F-space with head dimension three and all non-head weights <=1. For a basis x_1,x_2,x_3 of E one explicit deep-hole word for generator (v(x_1),v(x_2),v(x_3),0,0,0) is (beta c x_1^q,beta c x_2^q,beta c x_3^q,v(x_1),v(x_2),v(x_3)). Since N(p)=Norm_(K/F)(beta), this is exactly the sufficient condition in the theorem.

### 5.2 N(p)=1: every quotient syndrome is hit

Choose h in E* with p=h^(q-1) (finite-field cyclic group). For a nonzero w in E set r=w^(q-1), and write A=(w^(q+1)/h^q)t with t in E. Then (3) becomes

    z=(w^(q^2+q)/h^q)(t-t^q),
    k=T(t (w^(2q)-s w^(q+1))/h^q).                         (4)

For fixed z, the first equation is soluble precisely when T(z h^q w)=0, since w^(q^2+q)=N(w)/w and t-t^q ranges over trace-zero elements. When soluble, t may be shifted by any F-scalar, varying k with coefficient

    Q(w)=T(w^2/h-s w^(q+1)/h^q).                            (5)

This is a homogeneous quadratic in the three F-coordinates of w. It has no F-linear factor. To prove this, extend scalars to E and use the split conjugate coordinates X=w,Y=w^q,Z=w^(q^2), an invertible E-linear change by separability. The polynomial is

    X^2/h+Y^2/h^q+Z^2/h^(q^2)
      -s X Y/h^q-s^q Y Z/h^(q^2)-s^(q^2) Z X/h.

Its restriction to Z=0, multiplied by h^q, is the irreducible binary quadratic Y^2-s XY+p X^2 (irreducible because beta is quadratic over E, in every characteristic). A product of two linear forms cannot have that restriction. Thus Q has no E-linear factor, a fortiori no F-linear factor. For z!=0 its compatibility equation cuts out a rational plane by trace nondegeneracy; for z=0 choose any rational plane. Q restricted to that plane is not identically zero, for otherwise it would have the plane equation as a factor. A nonzero homogeneous binary quadratic has a nonzero value over F, even q=2, by the three basis tests. Hence some compatible w!=0 has Q(w)!=0. Solve the first equation of (4), then shift t by an F-scalar to hit the prescribed k. This realizes every (k,z) by a rank-at-most-one map, so no coset avoids rank<=1. By §3 no different W can work for this scattered V.

## 6. Subfield case and scalar orbit counts

For V=E take theta outside E and S={(x,x^q+theta y):x,y in E}. A proportionality between two non-head vectors has multiplier in E; comparison of the E-component gives x'^q=(x'/x)x^q, hence x'/x in F. This is a 3-club and gives radius five, as in the source.

Suppose V_gamma=a V_beta with beta,gamma outside E and a in K*. Equality of parameterizations gives an invertible F-linear map u(x)=u0 x+u1 x^q+u2 x^(q^2) on E satisfying

    x+gamma x^q=a(u(x)+beta u(x)^q).

The coefficient of x^(q^2) is a(u2+beta u1^q)=0, so u1=u2=0 by E-independence. Thus a u0=1 and gamma=beta u0^(q-1). Conversely this identity clearly gives scalar equivalence. Therefore the norm parameter is intrinsic and scattered scalar orbits are indexed by beta outside E modulo the norm-one subgroup of E* of order q^2+q+1.

For each d in F*, there are (q^6-1)/(q-1) elements beta in K* of total norm d. Those lying in E have N(beta)^2=d, giving r(d)(q^2+q+1) elements, where r(d) is the number of roots of t^2=d in F*. The number of scattered scalar classes with norm d is thus q^3+1-r(d). Summing over d!=1 and adding the subfield orbit yields (q-2)q^3+gcd(2,q-1). For total scalar classes: every stabilizer of a three-space in K* is the multiplicative group of a subfield (add zero; closed under sums, products and inverses because it acts on V). Its degree divides three. Thus one orbit consists of the q^3+1 E-lines, all others have stabilizer F*, orbit size (q^6-1)/(q-1). The Gaussian binomial count gives

    1+([6 choose 3]_q-(q^3+1))/((q^6-1)/(q-1))
      =q^4+q^2+q+1.

Subtracting the radius-five count gives the radius-four formula. In particular q=2 yields exactly one radius-five class, q=3 yields 29, and the proportion of radius-five classes tends to one as q grows. This completes the proof for all prime powers, including characteristic two and three.

## 7. Exact independent computation and Lean evidence

[check_three_agent2.py](../sims/check_three_agent2.py) independently enumerates every F-three-space of K for q=2,3, deduplicating by full scalar orbit using literal sorted sets. For all 529 and 8836 ordered (V,W) scalar-orbit pairs respectively, it computes the 6-by-9 product matrix, its nullspace, and the image of every rank-at-most-one tensor in the dual relation-space quotient. It does NOT assume that W=V^perp or that V is scattered. The radius-five classes from this exhaustive test match the norm criterion class by class. The same program exhausts every irreducible quadratic over E for q=2,3,4,5 and every rank-one quotient syndrome in (3); norm-one always covers all q^4 syndromes, other norms miss every (k!=0,z=0). Field arithmetic uses exact polynomial residues and verifies inverses of all nonzero elements. Literal output in [three-agent2-replay.txt](../sims/three-agent2-replay.txt):

| q | subspaces | scalar classes | (V,W) pairs | radius 4 | radius 5 |
|---|---:|---:|---:|---:|---:|
| 2 | 1395 | 23 | 529 | 22 | 1 |
| 3 | 33880 | 94 | 8836 | 65 | 29 |

| q | irreducible quadratics with norm 1 | with norm !=1 | outcome |
|---|---:|---:|---|
| 2 | 28 | 0 | PASS |
| 3 | 169 | 182 | PASS |
| 4 | 672 | 1344 | PASS |
| 5 | 1922 | 5828 | PASS |

[Club6ThreeAgent2.lean](../sims/Club6ThreeAgent2.lean), Lean 4.36.0-rc2: 19 audited declarations pass, only propext, Classical.choice, Quot.sound (one axiom-free). The file checks the cyclic Frobenius norm and trace, rank-one norm obstruction, exact norm-one substitution and shift, irreducible binary restriction, homogeneous quadratic three-test principle, scattered normal-form determinant and count identities. It is an algebraic core, not end-to-end formalization of finite-field geometry, Hasse–Weil or the exhaustive computation. See [Lean replay](../sims/three-agent2-lean.txt). No sorry or native_decide. The all-q classification is analytic, not inferred from the finite checks.

Independent review requested especially for the exact relation-space criterion, necessity of scattered projection and W=V^perp, irreducible binary restriction in the norm-one branch, scalar-orbit uniqueness, and original source scope/priority. This would finish the remaining arbitrary-q parameter cell of the October 2026 Table 4 if accepted, together with the other three candidates, without asserting a solution to general higher extension degree.
