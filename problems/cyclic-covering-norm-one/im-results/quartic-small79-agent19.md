# Exact septenary quartic covers and the remaining nonary obstruction

Agent 19, 2026-12-11. Author proof and exact computations; independent review and complete priority assessment pending.

## Results

For every a|6, h_7(1201 a)=2. This includes both half-length 1201=(7^4+1)/2 and full length 2402. The result uses a pure rank-three obstruction plus a new mixed-component cancellation certificate, not a pure-component inference alone.

For q=9, n=3281=(9^4+1)/2=17*193, the pure primitive-field optimum is 2. Also a covering map must vanish on projective-order-17 constituents, and must have rank at most one on projective-order-193 constituents. The complete mixed-component upper bound at q=9 remains open in this note.

## 1. Pure field formulation

Put E=F_(q^8), S=(q^8-1)/(q-1), n=(q^4+1)/2 and D=S/n. Let g be a primitive element and z=g^D; its projective class generates the projective image of the nth roots. A codimension-r Fq-space W in E can be written as A^perp for an r-dimensional trace-dual space A. W covers by the primitive-root action iff for every projective coset d modulo D there exists j=d+Dk such that Tr(a g^j)=0 for all a in A. The trace condition is unchanged under Fq* scalars. Scaling A and applying any prime-characteristic Frobenius preserve coverage; in F9 the prime Frobenius is semilinear, hence still preserves F9 subspaces.

For both fields the checker constructs E by a degree-eight primitive polynomial with ascending lower coefficients:
 q=7: (5,0,5,3,1,5,6,1);
 q=9: (7,4,0,8,4,4,7,6), with F9 encoded as F3[i]/(i²+1), a+bi encoded a+3b.
It verifies a full traversal of q^8-1 distinct nonzero powers. Trace is evaluated by exact Frobenius on the basis and linearity. In both fields span(1,g) passes the rank-two covering test, supplying lower bound 2.

## 2. Exhaustive pure rank-three obstructions

Every three-dimensional dual A scales to contain 1. Such subspaces correspond bijectively to 2-subspaces of E/Fq, dimension seven. Enumerating reduced row echelon forms enumerates these exactly; for pivot positions i<j, the free entries are in the first row strictly to the right of i except j, and in the second row strictly to the right of j. [Checker](../sims/quartic_pure79.cpp) stores a bit for every RREF. For each unseen representative A=span(1,u,v), it checks the trace covering criterion. It then marks every normalized subspace in its scaling/Frobenius orbit: for each projective point a in A, divide the basis by a, remove the now-dependent row modulo Fq, and normalize the other two rows. The projective points are enumerated as 1+xu+yv, u+yv, v for x,y in Fq. Repeat for all prime-Frobenius images of u,v. Thus each marked subspace has exactly the same coverage status as a tested representative. The q=7 run exhausted 336416907 normalized spaces, tested 738127 representatives, and found no rank-three cover; every bit was marked.

The q=9 run instead uses a smaller complete enumeration ([minimum-orbit checker](../sims/quartic_pure_minorbit79.cpp)). Scale every rank-two subspace to span(1,u); its normalized class is u modulo affine transforms lambda*u+mu with lambda!=0. Its scaling/Frobenius orbit is obtained by normalizing u and 1/(u+t), t in Fq, and applying prime Frobenius. The checker enumerates and assigns all such classes to 3788 rank-two orbits, with no overlapping assignments.

Assign each rank-three space the least rank-two orbit ID occurring among its rank-two subspaces. By scaling and Frobenius, it can be assumed to contain that orbit's chosen representative U=span(1,u). Enumerate all extensions span(1,u,v) of U: choose v projectively in a fixed six-dimensional complement of U, namely coordinates zero at the constant and first nonzero coordinate of u. There are (q^6-1)/(q-1) choices. The rank-two subspaces of A are precisely span(1,u+t v), t in Fq, span(1,v), and span(u+a,v+b), a,b in Fq. Test the rank-three candidate if none of these has a smaller orbit ID. This is a covering family of representatives, possibly with duplicates, and has no false exclusions. The run enumerated 251636840 extensions, tested 2766082, and found no rank-three cover. Since every higher-codimension cover would contain a codimension-three cover, the pure optimum is exactly two in both fields.

## 3. New mixed-component obstruction

Let a cyclic group of projective order n act by scalar multiplication on E. Suppose the following condition holds for every pair of nonzero constituent projective slopes (after reindexing the first to slope 1, the second is t) and every a in E outside Fq:

There exist b,c in E* such that
    J={j mod n: Tr(b z^j)=Tr(c z^(t j))=0}
has size <=q-2, and Tr(a b z^j)!=0 for every j in J.

This condition is sufficient to rule out all mixed rank-three covers, provided the first slope can always be normalized to 1 when a rank-two constituent is chosen, and for three independent rank-one constituents one can choose two for which the condition holds. The proof is as follows.

Let L be a surjective covering map into Fq^3. Decompose the source into irreducible shift constituents; this is valid because p does not divide the cyclic length. Any restriction to a submodule must still have its kernel covering that submodule. Images of projective-slope-zero constituents must be zero: their root is a field scalar, so a nonzero image never shifts to zero. A rank-three constituent would supply a pure covering subspace, already excluded in the situations here. Thus all image ranks are <=2. If a rank-two image U occurs, another image V not contained in U must occur by surjectivity. Their sum is the target, and V is a line or a different plane. Choose scalar functionals f,g on the target with f|V=0, f|U nonzero, g|U=0, g|V nonzero. Choose h with h|U independent of f|U; when V is a plane choose h nonzero on their common line (this is equivalent to independence). The first constituent's two functionals are Tr(b0 x) and Tr(a b0 x) with a outside Fq, since it is a field module and trace pairing is nondegenerate. As x varies, b=b0 x ranges over E. The second's g coefficient c ranges likewise, or through relative trace if a smaller field is involved. Choose b,c by the condition above.

For V a line outside U, choose h additionally zero on V. Any zero of the combined output must occur in J, but h is nonzero there, contradiction. For V a plane, at every j in J both outputs are in U intersect V, a line, and the first is nonzero there. Scale the second input by lambda in Fq*. Each j in J forbids at most one nonzero lambda from cancellation. There are at most q-2 forbidden values among q-1 possibilities, so choose an input with no shift entering the kernel.

If all constituent images are lines, choose three independent ones. For the first two use the condition with any a outside Fq to obtain a scalar common-zero set J of size <=q-2. On the third, choose a scalar trace coefficient avoiding zeros at all j in J: each such zero is a proper hyperplane, and fewer than q hyperplanes cannot cover the coefficient field by the union bound. Three independent lines can sum to zero only when all scalar values vanish. This excludes the last case.

## 4. Exact q=7 mixed certificate

Here n=1201 is prime and ord_n(7)=8 (7^4=-1 and no smaller power gives 1). Every nontrivial constituent has field E and nonzero slope modulo n. For lengths a n with a|6, the splitting field is still E and the projective root group is exactly the same order n group (all a-th roots are field scalars). Thus slopes are either zero or units, and the preceding proof applies unchanged to the scalar enlargements.

[Mixed checker](../sims/quartic_mixed79.cpp) computes all projective trace patterns Z_d={j mod n: Tr(g^(d+D j))=0}. Multiplying a coefficient by a root implements cyclic shifts. The additional trace ratio a is considered modulo a->lambda*a+mu; at positions where the first trace is zero this does not change whether the additional trace is zero. Thus enumerate exactly (q^7-1)/(q-1) normalized constant-free ratios, 137257 for q=7. For each t, choose two coset patterns and a shift s; form J=Z_d intersect (t^(-1) Z_e+s). All shifts are checked by exact difference counts. At each J of size <=q-2, remove every remaining ratio a for which all the additional traces Tr(a*g^(d+D j)), j in J, are nonzero. The coefficient on the second side is g^(e-D*t*s), so the tested pattern is exactly realizable. Continue until every ratio has been removed. The bounded pattern search is only a way of finding witnesses, and success is certified by an empty remaining ratio set, not by heuristic coverage.

Multiplying t by p-Frobenius leaves the criterion unchanged, by applying Frobenius to the second coefficient and trace pattern, while leaving the first ratio unaffected. Thus it suffices to test representatives of these slope orbits. At q=7 all 150 slope classes passed, with no remaining ratio. The minimum scalar trace pattern size was 136, and the rank-two pure witness passed. Combining sections 2–4 yields h_7(a*1201)=2 for every a|6.

## 5. Nonary smaller constituent constraints

For q=9, n=3281=17*193. The same trace pattern enumeration on the projective subgroups of orders 17 and 193 gives respective minimum scalar zero sizes 0 and 1. A coefficient with no zeros excludes every nonzero functional on an order-17 constituent, even if its field is smaller, by trace surjectivity. On order 193, enumerate every two-dimensional trace-dual space after scaling to contain 1 and normalizing the other vector modulo affine transformations. All 597871 normalized ratio classes fail the rank-two trace covering test for the order-193 subgroup. Hence any covering map on that constituent has image rank <=1. For the primitive order-3281 constituent, the exact pure rank-three obstruction is established in section 2. For q=9, if a rank-two image is chosen, it must therefore be primitive and have unit slope. If all images are rank one, the remaining possible slopes have order 3281 or 193. The small-J certificate with threshold q-2 did not pass all primitive slope classes at q=9; it is not asserted as a nonary mixed upper bound.

## Reproduction

Compile the three C++ sources with g++ -O3 -march=native -std=c++17:
- quartic_pure79.cpp, run argument 7: final NO PURE COVER, reps=738127 normalized=336416907.
- quartic_pure_minorbit79.cpp, run argument 9: rank2 orbits=3788, final NO PURE COVER, tested=2766082 all=251636840.
- quartic_mixed79.cpp, run argument 7: SUMMARY q=7 pass=150 fail=0. Run arguments 9 small: order 17 min scalar zeros=0; order 193 min scalar zeros=1; NO RANK2 COVER order=193 classes=597871.
Assertions enabled throughout. The code includes a bounded exploratory full nonary mixed search; a failed witness search is not proof of an obstruction or existence.

Author-level exact values for a specific family, not a solution of the general original zero classification. Independent review, especially of the mixed cancellation reduction and enumeration coverage, and scoped literature priority assessment remain pending.
