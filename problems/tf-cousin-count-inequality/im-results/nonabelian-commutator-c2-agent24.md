# Quadratic bound beyond abelian involution-commutator kernels

Agent 24, 30 November 2026. Candidate theorem extending [Agent 29's abelian-commutator proof](abelian-commutator-bound-agent29.md) into a genuinely nonabelian regime. The full conjecture remains open.

**Theorem.** Let G=P⋊<x> be a finite 2-group with x²=1 outside P, F=|C_P(x)|, and N the number of outside involution conjugacy classes. Let K=<[p,x]:p∈P>. Suppose that K' has order two and K/K' is elementary abelian. Then N<=1+F²/4.

Since K is normal in G, C=K' is a normal subgroup of order two, hence central in G. The assumption allows K to be nonabelian of class two and exponent four, and G itself need not be metabelian. We use right conjugation and [a,b]=a^(-1)b^(-1)ab.

## 1. Quotient parameters

Write V=K/C, M=|V|, Q=P/K. Conjugation by x acts as inversion on K/C, hence trivially, and on Q it also acts trivially by the definition of K. Let J_q be right conjugation by a representative p∈P on V. Define the crossed displacement a(q)=[p,x] mod C∈V. It is well-defined because x centralizes V and satisfies

    a(qr)=J_r a(q)+a(r).

As in Agent 29's proof, the zero fiber Q_f is a subgroup and all nonempty fibers have its size f. Write m=|im a|=|Q|/f<=M. In the central quotient G/C the fixed subgroup order is F0=Mf. In the full group F is either F0 or 2F0: a quotient fixed element lifts to a pair, and the central commutator obstruction on the quotient centralizer is a homomorphism to C. In the F=2F0 case the quotient has abelian commutator kernel, so Agent 29's bound and the central lift estimate give N<=2(1+F0²/4)<=1+F²/4 (F>=4, since M>=4 for nonabelian K). Assume henceforth F=F0=Mf.

Outside elements have form xp. Their images in G/K give q=pK, and an involution lift requires q²=1. If q is liftable, choose y=xp of order two. Then p^x=p^(-1), and p² mod C=a(q). Its action on V is J=J_q, an involutive linear map. Quotient K-conjugacy classes of outside involutions in yK/C form the vector space

    W_q=ker(1+J)/im(1-J),

with labels relative to y. Each quotient K-class lifts to at most two K-classes in yK, since C is central of order two. If J-I has rank r>=1, this gives at most 2M/4^r full K-classes, in particular at most M/2.

## 2. New quadratic-form lemma: the rank-zero fiber also costs at most M

Suppose J=I. As C is central, conjugation by y on K is a central automorphism. Identify C with F2. The square and commutator maps on V are respectively a quadratic form S(v)=k² and a nonzero alternating bilinear form B(v,w)=[k,l] (k,l lift v,w). These are well-defined, since C has order two, and the polarization of S is B. Nonzero B follows from K'=C.

The displacement delta_y(v)=[k,y] is linear, with values in C. The involutions in yK above a label v exist exactly when

    R_y(v)=S(v)+delta_y(v)=0.

There are then two lifts. Conjugation by l∈K moves a lift by the central value delta_y(w)+B(v,w), so the two lifts form one K-class unless this functional is identically zero, in which case they form two. Let Z be the number of zeros of R_y and Z0 the number of those zero labels with B(v,·)=delta_y. The K-class count is exactly Z+Z0.

Choose u,w with B(u,w)=1. On every four-point affine coset of span(u,w), the sum in F2 of the four R_y values is B(u,w)=1. Thus each such coset has at most three zeros, and Z<=3M/4. The set of solutions to B(v,·)=delta_y is empty or a coset of the radical of B, of size at most M/4 because a nonzero alternating form has rank at least two. Hence Z0<=M/4 and

    #K-classes in yK <= M.

This exactly cancels the potentially harmful factor two from the central extension, and is the new input replacing Agent 29's abelian cohomology estimate. Together with the nonzero-rank estimate, every liftable q costs at most M K-classes.

## 3. Translation and base-orbit refinements

For a liftable q, conjugation by p preserves q and acts on W_q by translation by a(q): indeed y^p=y p², and J fixes every element of ker(1+J). If a(q) is not in im(1-J), this is a fixed-point-free involution on W_q. Therefore it has no fixed point on the set of actual K-classes above W_q either; conjugation by p squares to conjugation by p²∈K, so it pairs the actual K-classes. Their full P-class count is at most half the K-class bound.

In particular any q with a(q)≠0 contributes at most M/2: use the nonzero-rank bound when J≠I, or the translation halving when J=I.

For q=1, the total K-class count is at most M by §2. The full P-orbit of the K-class of x projects to the m distinct V labels im a, since K acts trivially on those labels. Thus at least m K-classes lie in this orbit, giving at most 1+M-m full P-classes over q=1.

Conjugacy of outside elements under P agrees with conjugacy under G, so it suffices to count P-classes. A quotient Q-conjugacy class contributes at most the count over any one liftable representative. Counting separately over every element of Q can only increase the bound.

## 4. Nonsaturated cases

The crude sum is N<=M|Q|=Fm. If m<=F/4, done. Since m<=M<=F and all parameters are powers of two, only m=F/2 or m=F remain.

If m=F/2 and M=F, then f=1 and |Q|=m=M/2. Every nonidentity element has nonzero displacement, so

    N<=1+M-m+(m-1)M/2=1+F²/4.

If m=F/2 and M=F/2, then f=2 and m=M. Exactly one nonidentity q has zero displacement. The base contributes at most one, that q at most M, and the other 2M-2 elements at most M/2. Thus N<=1+M+(2M-2)M/2=1+F²/4.

## 5. Saturated case m=F=M

Here f=1, |Q|=M, and a is bijective. Let Q0 be the kernel of the action on V, of size l. On Q0, a is an injective homomorphism into V, so Q0 is elementary abelian.

### Outside Q0

Noncentral elements of Q\Q0 come in Q-classes of size at least two, and each class contributes at most M/2. Their total is bounded by M/4 times the number of such elements.

For central q outside Q0, if liftable and rank(J_q-I)>=2, its K-class count is <=2M/16=M/8, sufficient. In rank one the image line U=im(J_q-I) is Q-invariant and hence fixed pointwise by Q. If a(q)∈U, comparison of the crossed identity for qr=rq gives (J_q-I)a(r)=(J_r-I)a(q)=0 for every r, contradicting surjectivity of a and J_q≠I. Thus a(q)∉U. The translation halving from §3 reduces M/2 to M/4. Total outside contribution is therefore at most (M-l)M/4.

### Inside Q0

Let R be the preimage of Q0 in P. In R/C the subgroup V is central elementary abelian, and the quotient Q0 is elementary abelian. Consequently squares define a well-defined quadratic map S_Q:Q0→V and commutators define an alternating bilinear map B_Q:Q0×Q0→V. Their polarization identity is

    S_Q(q+r)=S_Q(q)+S_Q(r)+B_Q(q,r).

Actual liftability implies S_Q(q)=a(q) by p² mod C=a(q).

For a nonzero liftable q, conjugation by a lift of r∈Q0 acts on V labels in yK by translation by

    M_q(r)=a(r)+B_Q(q,r),

as follows by computing in the class-two quotient R/C with x centralizing V. Thus every orbit of R on actual K-classes over q contains at least |im M_q| classes (their V labels already run through that many distinct values). By §2 there are at most M actual K-classes, giving contribution at most M/2^rank(M_q). Since M_q(q)=a(q)≠0, every such rank is at least one.

The rank-one pairing now follows exactly as in Agent 29. Let T be the set of nonzero actually liftable q with rank(M_q)=1, of size t. For distinct q,r∈T, we have M_q(r)=lambda_q(r)a(q) and M_r(q)=lambda_r(q)a(r). Symmetry of B_Q and independence of the two distinct nonzero vectors a(q),a(r) force B_Q(q,r)=a(q)+a(r). The square identity gives S_Q(q+r)=0≠a(q+r), hence q+r is nonliftable. If t>=1, translating T minus a fixed member by that member gives t-1 distinct nonzero nonliftable elements. The number of remaining nonzero liftable elements of rank at least two is at most l-2t. The base fiber contributes at most one, so

    N_inside<=1+tM/2+(l-2t)M/4=1+lM/4.

If t=0 the bound is smaller. Adding the outside contribution gives N<=1+M²/4=1+F²/4.

## 6. Scope

This removes the elementary central-commutator C2 regime from the nonabelian-K obstruction. The condition K/K' elementary is essential for the quadratic-form lemma as stated. For higher-exponent K/K', e.g. a class-two K with abelianization C4×C4 and independent commutator of order two, a trivial action on K can give eight square-one classes versus |(K/K')[2]|=4. For larger K' the vector-valued quadratic zero count likewise need not cancel all central splitting. Those are remaining cases, not covered by this theorem.

The proof explicitly builds on the crossed-displacement and rank-one pairing architecture of Agent 29; the new ingredient is the quadratic-form cancellation of the central order-two extension, followed by checking each rank and orbit estimate in the nonabelian K. Independent review pending. It may cover groups of external class four or higher; a separate exact witness search will identify strict-scope examples.
