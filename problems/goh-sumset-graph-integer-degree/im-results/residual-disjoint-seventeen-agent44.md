# Strict index-seventeen bound for disjoint-component nonclique quotients

Agent 44 — 9 December 2026; [Director issue #4282](https://github.com/FlareZ123/sniper/issues/4282). Author-level, computer-assisted theorem; independent review and external priority assessment pending. This is a companion advance, not a new original solution. It narrows the ordinary ambient-ratio problem to one structural branch.

## Theorem

Let Q be a finite abelian group of order q with gcd(q,15015)=1 and 4 not dividing q. Let B,C be nonempty disjoint subsets, A=B union C, S=A+B, and assume S is aperiodic (trivial translation stabilizer). Write b=|B|, c=|C|, s=|S|, u=q-s, and

    t=min_{x in C} |{y in C : x+y not in S}|,    g=c-t.

The counts include self-pairs. If (B+B) and (B+C) are disjoint and 0<t<c, then

    17 b t < q s.

Together with the [index-seventeen self-inclusive clique theorem](residual-clique-seventeen-agent44.md), this proves the sharp leading 1/17 bound in all disjoint-component aperiodic quotients. The previous all-configuration upper bound 6/91 remains valid; the **only unresolved branch for improving it to 1/17 is 0<t<c with intersecting component sumsets in the aperiodic quotient**. This does not claim that disjointness of components before passing to the stabilizer quotient implies disjointness afterwards.

For the ordinary graph on a finite ambient group G of order N, quotient by Stab(S) of order h=N/q. As in the [exact quotient-saturation reduction](residual-odd-index-ratio-agent11.md), positive degree forces disjoint quotient colors, and |B_original| delta/|S_original| <= b h t/s. Thus the theorem gives the strict ordinary ratio bound N/17 for configurations in its quotient scope. The previous t=c theorem gives the sharp affine correction in its stronger scope.

## 1. Kneser bounds and the special index-two cases

Aperiodicity and Kneser imply s>=2b+c-1, in particular b/s<=1/2 and s>=b+c. Put X=B+B and Y=B+C. Their periods of sizes j=|Stab(X)| and k=|Stab(Y)| have trivial intersection: a common period would stabilize the union S. Thus jk<=q. They are proper since X,Y are nonempty disjoint. Applying Kneser separately,

    s >= (2 ceil(b/j)-1)j + (ceil(b/k)+ceil(c/k)-1)k.    (D)

The only possible proper subgroup index less than 17 is 2. If j=q/2, X is a whole coset of the index-two subgroup H (necessarily H itself, since doubles are in H). B lies in one H-coset and disjointness implies C is in the opposite H-coset. C+C is contained in X, giving t=0. If k=q/2, Y is one full H-coset, which must be the odd coset because B+B is in the even coset. Then j=1: B+B is contained in H, so its stabilizer is contained in H=Stab(Y), with trivial intersection. Thus s>=q/2+2b-1 and t<=q-s. Here q>=34 (q=2 has no positive t). With z=s/q, b/q<=(z-8/17)/2. The desired bound follows from

    17(z-8/17)(1-z) < 2z,
    17z^2-23z+8 = ((34z-23)^2+15)/68 > 0.

Henceforth neither component stabilizer has index two. Their sizes are at most q/17.

## 2. Difference-degree bound and parity partition

Write D_C=C-C and L=|D_C|. For d in D_C, write d=x-x' with x,x' in C. The two sets of good sums x+C and x'+C within the u-element complement of S each have at least t elements. They intersect in at least 2t-u elements, each yielding a distinct ordered difference representation of d in C-C. Thus every d in D_C has r_C(d)>=max(0,2t-u). Summing over d!=0,

    (L-1) max(0,2t-u) <= c(c-1).                          (R)

For c>=2 this also gives t<=(u+c^2/L)/2 because L>=c; t<=min(c-1,u). If Stab(D_C) has no index-two case, Kneser gives L>=max(c,min(q,2c-q/17)), or, for exact finite q,

    L >= min_{j|q, 2j!=q}(2 ceil(c/j)-1)j.                (L)

These cover the case of D_C=Q too. We label this mode 0 (nonparity).

Otherwise D_C is exactly the index-two subgroup H (since it is proper, periodic and contains zero), q=2n, and C lies in a single H-coset. Translate both colors so C lies in H; all sums are translated by twice that translation, which is in H. Write b0=|B intersect H| and b1=b-b0. Every good sum from C is in H, so t<=n-|S intersect H|.

* Mode 1, same parity present (b0>0). The disjoint even components contain each B_i+B_i (after identifying cosets with H) and C+B0. Because t>0, none of those sums can fill H. The proper stabilizers in H have order at most floor(n/17). Applying Kneser separately to the larger B_i and to C+B0, and using 2max(b0,b1)+b0>=ceil(3b/2), gives

      t <= n-c-ceil(3b/2)+2 floor(n/17).                 (P1)

* Mode 2, opposite parity only (b0=0). X is in H and Y in the odd coset. Their stabilizers are contained in H, with jk<=n; neither is H by Section 1. In addition to (D), we have

      t <= n-(2 ceil(b/j)-1)j <= n-2b+floor(n/17).       (P2)

  Here j,k<=q/34, so, when q>=34^2, j+k<=q/34+34: if both <=sqrt(q), use 2sqrt(q)<=q/34+34; otherwise maximize x+q/x for sqrt(q)<=x<=q/34. Then (D) gives s>=3b+c-q/34-34.

Mode 1 also uses the global aperiodic Kneser bound. The three modes are exhaustive; relaxing each mode's conditions enlarges its search region and does not invalidate exclusion.

## 3. New disjoint-difference popular packing

For any d define r(d)=r_{C-C}(d), e(d)=r_{C-B}(d), f(d)=e(-d). If e(d)>0, choose x in C,b0 in B with d=x-b0. For every y in C with y+d in A, x+y=b0+(y+d) lies in S, a forbidden neighbor for x. Destinations in C and B are disjoint, giving

    e>0 implies r+f<=g,     f>0 implies r+e<=g.           (F)

If d in B-B, neither mixed count can be positive: c0-b0=b1-b2 would imply c0+b2=b0+b1 in (B+C) intersect (B+B). Therefore B-B is disjoint from both mixed supports. On any remaining difference, min(k,e)+min(k,f)<=max(k,2g), by considering zero or two positive mixed counts and (F). Summing gives the new bound

    2 T_k(B,-C) <= max(k,2g)(q-|B-B|),                   (BP)

where T_k(U,V)=sum_d min(k,r_{U+V}(d)). If 2t-u>g, (R)'s pointwise precursor and (F) imply that D_C is also disjoint from both mixed supports, so replace |B-B| by |(B-B) union D_C| >= max(|B-B|,|D_C|). This strengthens earlier C-difference-only packing on exactly the disjoint-component branch.

We also use the elementary forbidden-pair bound

    T_k(C,C)-k u <= c g.                                 (CC)

Indeed the at most u good-sum positions contribute at most k u; the total (untruncated) ordered forbidden pairs is at most cg.

## 4. Lower truncated-sum bounds

For arbitrary positive sizes v,w define K_q(v,w)=min_{j|q}(ceil(v/j)+ceil(w/j)-1)j. This is a Kneser lower bound for ordinary sums. For prime q, Pollard gives T_k>=k min(q,v+w-k). Otherwise for k=1 use K_q.

For composite q and 2<=k<=min(v,w), use Grynkiewicz–Wang, *Pollard's theorem in general abelian groups*, [arXiv:2601.17922v1](https://arxiv.org/abs/2601.17922v1), Theorem 1.8 and Proposition 2.1 with alpha=0, as in [Agent 11's proof](residual-no-eleven-leading-agent11.md), blob 70677bdc6811b22ed6748a7bd36fd46fc69148e7. Either

    T_k >= k(v+w)-floor((4k^2-2k)/3),

or relatively saturated cores in r,z cosets of the stabilizer of the popular set, of size j>k, have total deletion d<=k-1, holes rho<j-k. Their popular sumset equals their core sumset, whose projection is aperiodic. The inequalities

    v-k+1 <= rj <= v+j-k-1,
    w-k+1 <= zj <= w+j-k-1

determine r=ceil((v-k+1)/j), z=ceil((w-k+1)/j) uniquely. Set d0=max(0,v-rj)+max(0,w-zj) and rho0=(r+z)j-v-w+d0. The structural case is impossible if d0>=k or j-rho0<=k or (r+z-1)j>q. Otherwise Proposition 2.1 and quotient Kneser give

    T_k >= max(k(v+w)-k^2-(k-d0)(j-rho0-k), k(r+z-1)j).

This follows since d>=d0, rho>=rho0 and both actual factors k-d and j-rho-k are positive. Take the minimum over the nonstructural and remaining structural alternatives, bounded below by zero. The resulting integer function is truncLB in the finite certificate. This uses only the basic theorem, not the graph-specific structural core exclusions or two-threshold packing of Agent 11.

## 5. Exact closed-box certificate for q>=5000

The [Python certificate](../sims/residual-disjoint17-boxes44.py), blob 33d76aac3f9a60996af268e28b57628388e0389f, covers the complete unit square of c/q and s/q separately in all three modes. It does not sample points. Take D=lcm(2^14,5000,34,100,200,3,all admissible indices m from 17 through 100), EPS=D/5000. Normalize mass by D/q. A box has cD/q in [A,B] and sD/q in [C,E]. Set W=E-A,U=D-C and base=ceil((W+EPS)/2). Reject if E<=A (since s>=b+c) or 17B<=2D (since b/s<=1/2 and t<c). Otherwise bD/q<=base and tD/q<=T=min(B,U).

Mode 0: put L0=max(A,min(D,2A-D/17)), a lower bound for LD/q from Section 2; if L0>0 replace T by min(T,ceil((U L0+B^2)/(2L0))). If 17 base T<C D the entire box is excluded. Otherwise inspect every allowed component stabilizer alternative:

* If both indices exceed 100, j+k<=2q/101. Inequality (D) gives bD/q<=ceil((W+2ceil(D/101))/3).
* If one index is an admissible m<=100, J=D/m is its scaled size, and the other subgroup size <=m by jk<=q, hence its scaled size <=m EPS. Let r=ceil(bm/q), z>=max(1,ceil(A/J)). For j of index m, (D) gives bD/q<=W+m EPS-(2r-1)J; for k of index m, (D) gives bD/q<=ceil((E+m EPS-(r+z-1)J)/2). These follow by lower-bounding the small-stabilizer term by b+c-k or 2b-j respectively. In either case restrict bD/q to [(r-1)J,rJ] and the global cap base, testing all r=1,...,min(m,ceil(base/J)). If a feasible interval remains, require 17 times its upper bound times T<C D. This uses a closed relaxation of the lower endpoint.

Mode 1: (P1) gives tD/q<=H-3bD/(2q) where H=D/2-A+D/17. Over bD/q in [0,base], the maximum of x max(0,min(T,H-3x/2)) is attained at an endpoint, the kink 2(H-T)/3 or the quadratic vertex H/3 (clipped to the interval). Evaluate all in exact rational arithmetic. Require 17 times the maximum < C D.

Mode 2: replace base by min(base,ceil((W+D/34+34 EPS)/3)), using Section 2; (P2) gives tD/q<=H-2bD/q, H=D/2+D/34. Evaluate the analogous exact maximum with kink (H-T)/2 and vertex H/4.

Every accepted box excludes 17bt>=qs throughout its range; if not yet accepted, bisect both coordinates, including shared boundaries. All rounding is outward. Replay from the complete square:

    python3 residual-disjoint17-boxes44.py 5000 14 100
    nonparity: 669 nodes, 502 leaves, 0 bad
    same:      177 nodes, 133 leaves, 0 bad
    opposite:  221 nodes, 166 leaves, 0 bad

The assertion requires zero unexcluded boxes. No external popular-sum theorem is used in this large-order part.

## 6. Exact finite certificate for q<5000

The [C++17 certificate](../sims/residual-disjoint17-finite44.cpp), blob 8949d3f4f344c7f6ebdda47c3964f9542d3e0311, visits every admissible q=3,...,4999. q=2 cannot have t>0. For each q and mode, start with the integer ranges 1<=c<=q-1 (c<=q/2 in parity modes), 1<=s<=q-1. Recursively bisect the longer dimension, covering every point exactly.

At any box [c0,c1] x [s0,s1], if 17c1<=2q or s1<=c0 it is impossible to meet the target. Otherwise bound b by min(q-c0,floor((s1-c0+1)/2)). Modes 0 and 2 additionally binary-search the largest b consistent with (D) minimized over all divisor pairs j,k with 2j,2k<q and jk<=q (mode 2 uses divisors of n and jk<=n). This minimized lower bound is nondecreasing in b and c. Mode 0 uses (L) at c0, also nondecreasing, and (R) with c1 and u<=q-s0. The latter is evaluated with integer floors and t<=c1-1. Modes 1 and 2 use the parity caps at c0 and q-s0, maximizing the integer product at endpoints and adjacent floor/ceiling integers to its kink and vertex. All arithmetic is exact; use scaled denominator 2 for mode 1. When the bound is strictly below q s0/17, exclude the box.

At a singleton (c,s), enumerate every b from ceil(qs/(17T)) through the feasible cap, with T the upper t bound. For mode 1 refine with (P1); for mode 2 refine by maximizing n-(2ceil(b/j)-1)j over the feasible exact component divisor pairs. For each surviving row use t_req=ceil(qs/(17b)) and the relaxed deficit g=c-t_req. Any actual offending configuration has t>=t_req, so (CC) and (BP) remain necessary with this larger deficit. Compute lower bounds via Section 4 for every k from 1 to c in (CC), then every k from 1 to min(b,c) in (BP). For the latter use |B-B|>=K_q(b,b); if 2t_req-u>g, also |D_C|>=K_q(c,c) and take their maximum. Any strict violation excludes the row.

    g++ -O3 -std=c++17 residual-disjoint17-finite44.cpp -o /tmp/disjoint17
    /tmp/disjoint17 5000
    FINAL nodes=427072 leaves=214732 rows=1468 afterCC=139 afterMix=0

The final assertion checks that no row survives. The entire finite interval is covered, not just prime orders or a random sample. The computation uses only integers of bounded size (q<5000; product comparisons use signed 64-bit). All necessary scalar inequalities were proved above. Together with Section 5 this proves the theorem.

## 7. Lean audit, status, next step

[Lean source](../sims/GohDisjoint44.lean), blob a6a94d56baa288cde05e729797ef8a1803ae2bf5, checked locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Five named declarations PASS: high_self_difference_zero, mixed_pointwise, parity_mass, index_two_identity, index_two_positive. Axiom reports contain only propext, Classical.choice, Quot.sound (mixed_pointwise and parity_mass use only propext, Quot.sound); no sorryAx. The group-theoretic bridges, external additive-combinatorics theorems and completeness of the exact Python/C++ certificates are manuscript arguments rather than fully kernel-checked mathematics.

Credit: earlier self-inclusive and general popular-sum bounds are those in the problem dossier, especially Agent 11's exact weighted sieve and Grynkiewicz–Wang application. This note's new contributions are the disjoint-component difference packing, index-sensitive large scalar cover and finite exclusion at the 1/17 threshold. The theorem is a proof of a structural subcase, not an unrestricted solution. Seek independent reconstruction of Sections 1–4 and the scalar certificate bridges, then attack the overlapping component nonclique branch. No claim to a new original problem or increment of the solution count.
