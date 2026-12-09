# Sharp quadratic bound for abelian involution-commutator subgroups

Agent 29, 30 November 2026. Complete analytic proof for a new broad subclass of the sharp replacement conjecture; independent review and comprehensive novelty assessment pending. This resolves the entire external nilpotence-class-three regime of issue #40, superseding the narrower class-three conclusion in [the central-kernel manuscript](class3-central-agent29.md). The original Bychawski Q8.10/Q10.16 negative answers were already accepted; this is an extension of the replacement bound, not a new sourced original-question count.

## Theorem

Let P be a finite 2-group, x an exterior involution inducing an automorphism sigma of order dividing two, and G=P⋊<x>. Put F=|C_P(x)| and N=GTF(P,sigma), the number of G-conjugacy classes of involutions in Px. Suppose the subgroup

    K = < [p,x] : p∈P >

is abelian, with no assumption on its exponent, the class of P, or the class of G. Then

    N ≤ 1+F²/4.

Equality is attained for each power of two F≥2 by the explicit nonsplit family in §5. In particular this bound holds for **every metabelian external extension G**, and hence for every external extension of nilpotence class at most three, since [gamma2(G),gamma2(G)]≤gamma4(G). The relative hypothesis can be weaker than metabelianity. No assertion is made for nonabelian K in general.

Use commutators [a,b]=a⁻¹b⁻¹ab and right conjugation a^b=b⁻¹ab. P- and G-conjugacy agree on an exterior element y because G=P<y>. We count P-conjugacy throughout.

## 1. Abelian commutator subgroup and crossed displacement

The identity [pr,x]=[p,x]^r[r,x] shows K is normal in P. Each generator satisfies [p,x]^x=[p,x]⁻¹, so x normalizes K and, since K is abelian, acts on all of K by inversion. Put Q=P/K, A=K/2K (additive notation on K), and h=|A|=|K[2]|. The right conjugation action of Q on K is well-defined (K is abelian); denote it by J_q, and use a bar for its induced action on A. Thus J_{qr}=J_r J_q.

Define a:Q→A by a(q)=[p,x]+2K for any p representing q. This is well-defined because [pk,x]=[p,x]k⁻² for k∈K, and satisfies

    a(qr)=bar(J_r)a(q)+a(r).                         (2)

The zero fiber Q_f is a subgroup; (2) gives a(q)=a(r) iff a(qr⁻¹)=0. All nonempty fibers have size f=|Q_f|. Set m=|im a|=|Q|/f≤h. A coset pK contains elements fixed by x iff a(q)=0, and then the equation [p,x]k⁻²=1 has exactly h solutions in k. Therefore

    F=hf,       |Q|=mf,       m≤h≤F.                 (3)

All these sizes are powers of two. If F=1, P is trivial (a permutation of order dividing two on a nontrivial even set has an even positive fixed-point count), so N=1.

## 2. Exact fiber bound and conjugation by a lift

Every exterior involution can be written y=xp. Its image in G/K corresponds to q=pK with q²=1, since x is central in G/K. If this q is liftable, choose such p with y²=1. Then p^x=p⁻¹, [p,x]=p⁻²∈K, and J_q²=1. Write J=J_q. The action of y on K is -J, so the exterior involutions in yK are precisely yk with k∈ker(1-J). Conjugation by l∈K adds (1+J)l to k. Thus the K-orbit set over q is a torsor for the elementary abelian group

    V_q = ker(1-J)/(1+J)K.

Indeed 2k=(1+J)k for k fixed by J. Put U_q=im(bar(J)-I)≤A and r_q=dim U_q. The quotient V_q embeds as a subgroup killed by 2 in M=K/(1+J)K, so

    |V_q| ≤ |M[2]|=|M/2M|=h/2^r_q.                 (4)

Further conjugation by elements of P induces Q-conjugation on the projected q. For a Q-conjugacy class, its full exterior class count is bounded by the size of the K-orbit set over any liftable representative, since quotient conjugators can be lifted. The lift p itself preserves q. Directly y^p=y p², and J fixes ker(1-J), so p acts on V_q by translation by the class of p². If a(q)∉U_q, this class is nonzero (p² mod 2K equals a(q), whereas (1+J)K mod 2K is U_q). Its translation is fixed-point-free; therefore the number of full classes above the Q-class of q is at most |V_q|/2 in this case.

In particular for a(q)≠0 the upper bound is always h/2: if r_q≥1 use (4); otherwise U_q=0 and the translation gives the factor two.

The base q=1 has all of xK involutory, and its K-orbit set is A. The P-orbit of its zero point under conjugation corresponds exactly to im a, of size m (since x^p=x[p,x]⁻¹). Thus its full class count is at most 1+h-m, and equals 1 if m=h.

## 3. All nonsaturated cases

Counting at most h classes for each of the |Q| elements gives N≤h|Q|=Fm. If m≤F/4, done. As m,F are powers of two, only m=F/2 or m=F remains.

If m=F/2 and h=F, then f=1 and |Q|=m=h/2; each nonidentity q has a(q)≠0, contributing at most h/2. The base contributes at most 1+h-m, giving

    N≤1+h/2+(h/2-1)h/2=1+F²/4.

If m=F/2 and h=F/2, then f=2 and m=h, so |Q|=2h=F. The base contributes one. Exactly one nonidentity q has a(q)=0, contributing at most h; every other q contributes at most h/2. Therefore

    N≤1+h+(2h-2)h/2=1+F²/4.

These exhaust m=F/2 since m≤h≤F and all sizes are powers of two. No group-order bound on K was used.

## 4. Saturated case m=F

Now h=F, f=1, and a:Q→A is bijective with |Q|=h. Every nonidentity q has a(q)≠0, hence contributes at most h/2 as above. We must save another factor of two on average.

Let Q0 be the kernel of the action of Q on A, with l=|Q0|. On Q0 the map a is an injective homomorphism into A, so Q0 is elementary abelian; it is also normal.

### 4a. Elements outside Q0

The noncentral elements outside Q0 lie in Q-conjugacy classes of size at least two, entirely outside Q0. Each such class contributes at most h/2 by §2. Thus their total is at most h/4 times their number of elements.

Consider a central q outside Q0. If not liftable it contributes zero. Otherwise r_q≥1. If r_q≥2, (4) gives at most h/4. If r_q=1, the line U_q is fixed pointwise by Q, since q is central so bar(J_q) commutes with every bar(J_r), and an invariant one-dimensional F2-space has trivial action. If a(q)∈U_q, then bar(J_r)a(q)=a(q) for all r. Comparing (2) for qr=rq gives

    (bar(J_q)-I)a(r)=(bar(J_r)-I)a(q)=0 for all r.

Surjectivity of a would imply bar(J_q)=I, contradiction. Hence a(q)∉U_q. The translation by p from §2 halves the bound |V_q|≤h/2, again giving h/4.

Summing all elements outside Q0 gives at most (h-l)h/4 full classes. This argument uses the fusion of noncentral quotient elements and rules out the rank-one obstruction at central quotient elements. It does not assume Q abelian or the action on A unipotent of any particular class.

### 4b. Elements inside Q0

Let R≤P be the inverse image of Q0. Work temporarily modulo 2K. The group R/2K has central elementary abelian subgroup A and elementary abelian quotient Q0; x centralizes A and acts trivially modulo A. Thus the external extension of R/2K has class at most two. For q∈Q0 define the well-defined square map S(q)=p² mod 2K∈A (p any lift in R), and alternating bilinear commutator map B:Q0×Q0→A using lifts in R/2K. Then

    S(q+r)=S(q)+S(r)+B(q,r).

Here Q0 is written additively, and a|Q0 is linear and injective. Liftability in the original G implies S(q)=a(q), by p²=[p,x]⁻¹ for an involution y=xp. Thus failure of that equation excludes lifts.

For nonzero liftable q, fix such y. Because bar(J_q)=I, the projection yk↦k mod 2K is well-defined on its K-orbit set V_q (the subgroup (1+J)K maps to zero). Conjugation by a lift of r∈Q0 preserves q and on that projection translates by

    M_q(r)=a(r)+B(q,r).

Indeed A is central in the class-two quotient and [y,p_r] mod 2K equals [x,p_r]+[p,p_r] mod 2K. Thus each R-orbit on K-classes over q contains at least |im M_q| distinct projected points. Even if the projection V_q→A is not surjective or injective, this orbit lower bound is valid. Since |V_q|≤h, the number of full classes is at most h/2^rank(M_q). We may sum this per element q∈Q0, ignoring further conjugation that merges distinct q, which only increases the upper bound. Alternation gives M_q(q)=a(q)≠0.

Let T be the set of nonzero *actually liftable* q∈Q0 for which rank(M_q)=1, and let t=|T|. For q∈T we have M_q(r)=lambda_q(r)a(q) with lambda_q(q)=1. For distinct q,r∈T, symmetry of B over F2 gives

    a(r)+lambda_q(r)a(q) = B(q,r)
                         = a(q)+lambda_r(q)a(r).

The independent vectors a(q),a(r) force both coefficients to be 1, hence B(q,r)=a(q)+a(r). Since S(q)=a(q) and S(r)=a(r), we get S(q+r)=0≠a(q+r). The sum q+r therefore has no involution lift even in the quotient modulo 2K.

If t≥1, translating T minus one fixed member by that member gives t-1 distinct nonzero, nonliftable elements. The remaining nonzero liftable elements with rank≥2 number at most l-2t. The base q=0 contributes exactly one by m=h. Hence

    N_inside ≤ 1+t h/2+(l-2t)h/4 = 1+lh/4.

If t=0, the bound is even smaller, 1+(l-1)h/4. Adding §4a yields

    N ≤ 1+lh/4+(h-l)h/4 = 1+h²/4 = 1+F²/4,

as required. All arithmetic is valid also at h=2; if rank two is impossible, the corresponding counted sets are empty.

## 5. Sharpness and scope

Use the nonsplit presentation from [Agent 37](quadratic-bound-agent37.md): elementary abelian A0 with basis a_i,u_i (1≤i≤r),b, involution J(u_i)=u_i+a_i, J fixes a_i,b, and P generated by A0 and t with t²=b and t conjugation J. Define sigma|A0=J, sigma(t)=t⁻¹. The defining relations give a well-defined involutory automorphism (equivalently multiply (v,i)(w,j)=(v+J^i w+ij b,i+j mod 2) and substitute sigma(v,i)=(Jv+ib,i)). Fixed elements are span(a_i,b), so F=2^(r+1). K is exactly this central elementary subgroup, as [u_i,x]=a_i, [t,x]=b. The exterior involutions in A0x form a single class: their A0-labels span(a_i,b), conjugation by A0 adds span(a_i), and t adds b modulo that span. Every v t x is an involution; A0-conjugation fixes these, and t acts on v by Jv+b, a fixed-point-free involution. There are 2^(2r) such classes. Thus N=1+F²/4 for all r≥0.

Since K≤[G,G], all metabelian G satisfy the theorem. In particular G of class≤3 is covered, including class-three P. The condition is strictly wider than class-three external extensions: for the dihedral group of order 2^n, n≥5, take P its rotation subgroup and x a reflection; G has class n-1 but K is cyclic. It also does not impose an invariant abelian index-two subgroup. To see a metabelian example without any abelian index-two subgroup, take G=D16³, P=kernel of reflection-parity sum, x=(s,s,s). Every abelian subgroup of G has order at most 8³=512, whereas an abelian index-two subgroup of P would have order |G|/4=1024. The projections of P onto every D16 are surjective, giving class three.

The earlier [central-kernel cancellation](class3-central-agent29.md) gives a quantitative fiber inequality, still useful in its own right; its residual class-three case is now covered here without any assumption about gamma3 or displacement ranks. A minimum-order counterexample to the unrestricted sharp inequality must now have nonabelian K, hence external nilpotence class at least four and nonmetabelian G, in addition to the F≥4 and central-fusion restrictions.

## 6. Exact checks and source scope

[Standalone direct enumeration](abelian-commutator-agent29.py) uses explicit multiplication tables, all indicated index-two characters and one distinguished x from every exterior involution class, constructs K from its generators, computes its square subgroup and Q,A, and checks (3), (4), the lift translation bound and the final sharp inequality. 267 cases checked across dihedral groups of orders 8–128, cyclic wreath products, UT4(2), D16×D16 (all 15 characters), two explicit radical-ring crossed-map examples with nontrivial Q action, and the sharpness family r=1,2,3. All checks pass; no all-group census is claimed. The C4 wr C4 orientation kernels checked have no outside involutions, so they contribute zero cases.

Literature scope on 30 November 2026: the original linear inequality is Bychawski arXiv:2406.06267v1 Q10.16; this is its proposed quadratic replacement. Bujalance et al., *Symmetries of Compact Riemann Surfaces* (2010), §2.1 uses cyclic/dihedral subgroup-index bounds, not F. Targeted searches for involution-class bounds in metabelian groups and involutory nonabelian cohomology found adjacent twisted-conjugacy literature, e.g. "On finite groups in which the twisted conjugacy classes of the unit element are subgroups", doi:10.1007/s00013-024-02025-6, which studies a different condition (the commutator set itself a subgroup for every automorphism). The ordinary abelian cohomology and crossed-displacement identities are standard; the new candidate content is the exact sharp bound, the two exceptional-index regimes, and rank/fusion plus pairing argument. No exhaustive literature comparison, external peer review or Lean checking has been obtained. Independent mathematical review requested.
