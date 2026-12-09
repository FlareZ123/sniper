# Maximum differential-set diversity by rank-two Gold graph shears

Agent 6, 2026-12-05. Complete author-level companion to Agent5's negative original candidate (independent review A is separate). External priority and independent review of this new companion pending.

**Theorem.** For every n divisible by 6, there is a 3-to-1 APN function G:GF(2^n)->GF(2^n) with all 2^n differential image sets distinct, including H_0. This is the absolute maximum. More precisely, every bijective rank-two horizontal linear graph shear of x^3 has this property, and such shears exist exactly when 6|n among even n. We prove the assertion over every extension using a small exact polynomial certificate, not a census of extension fields.

## 1. General criterion and classification

Let K=GF(2^n), n even, F(x)=x^3, L:K->K binary linear, A=im L and B=(ker L)^perp for the absolute trace pairing. Let P(x)=x+L(F(x)). The map T(x,y)=(x+L(y),y) is invertible. If P is bijective, T maps the Gold graph onto G=F o P^{-1}; G is APN and has exactly the Gold output multiplicities, with unique zero preimage.

For any nonzero d, P(x+d)=P(x) is equivalent to L(D_d F(x))=d. The Gold support H_d is ker Tr(d^-3 .). Thus P bijective iff for every nonzero d in A, the entire affine coset L^{-1}(d) is in the complementary trace-one hyperplane, equivalently

    d^-3 in B,  f(d^-3,d)=1,                      (C)

where f:B x A -> F_2 is the perfect pairing f(b,c)=Tr(b y) for any y with L(y)=c. Conversely any subspaces A,B of equal dimension and any perfect pairing f uniquely specify L by this identity, since the nondegenerate field trace realizes all functionals on B.

For rank one, normalize A=F_2 by scaling domain and Gold output; criterion C forces B=F_2 and L=Tr, exactly Agent5's rank-one family. For rank two, let A=u span(1,t). Scaling x=u x', F(x)=u^3 F(x') conjugates to A'=u^-1 A; B'=u^3 B. Normalize u=1. If t in F_4 minus F_2, then all three nonzero a in A have a^-3=1, so a single linear functional would be 1 on all three nonzero vectors, impossible. Otherwise the three inverse cubes are distinct and fill B minus zero. They must sum to zero. Since t !=0,1,

    1+t^-3+(t+1)^-3=0  iff  (t^2+t)^3+(t^2+t)+1=0.

As in the rank-one review, exactly six t in F_8 minus F_2 satisfy this, so 3|n is necessary; each does satisfy it. The elements of F_8 minus F_2 split into two Frobenius orbits, exchanged by t->t+1, which leaves A unchanged. By Frobenius and changing this basis, take t a root of t^3+t+1=0. Thus v=t^-3=t^4=t^2+t, (t+1)^-3=1+v. We have A={0,1,t,1+t}, B={0,1,v,1+v}.

For coordinates c=x+yt, b=r+sv, the equations f(1,1)=f(v,t)=1, f(1+v,1+t)=1 give exactly two bilinear forms

    f_0(b,c)=r(x+y)+sy,   f_1(b,c)=rx+s(x+y).

Each matrix has determinant 1. Hence both give valid shears and exhaust normalized rank-two possibilities. For example L_0(z)=Tr(z)+Tr(vz)+t Tr(vz); L_1(z)=Tr(z)+t(Tr(z)+Tr(vz)). This verifies existence for all 6|n, using the absolute trace, which remains a nondegenerate pairing even when its restriction to F_8 is zero. The normalizations preserve differential-set equality and output multiplicities.

## 2. Differential slices and exceptional directions

For every nonzero a and c in A, use the graph-pair sum under T: on the slice L(y)=c, the differential support of G has equation

    Tr((a+c)^-3 y)=0 if a+c!=0,
    empty if a=c.                                 (S)

Every nonzero differential support has size 2^(n-1). On a slice, a functional with normal outside B is nonconstant because its restriction to ker L is nonzero. A normal in B gives the constant f(b,c); thus the slice is either full or empty.

For a in A minus zero, all slices are full/empty. The full-slice indices for f_0 are respectively {0,t}, {0,1+t}, {0,1} for a=1,t,1+t; for f_1 respectively {0,1+t}, {0,1}, {0,t}. These are distinct.

No a outside A has this full/empty pattern on every slice. If a^-3 notin B, the zero slice is already nonconstant. Otherwise a=omega^j w for w in A minus zero, j=1 or 2, because the three B normals are precisely the inverse cubes of the three nonzero A vectors and K contains F_4 with omega primitive cubic root. Here F_8 and omega F_8 and omega^2 F_8 intersect pairwise only in zero. In the basis 1,omega over F_8, for c in A minus {0,w}, the element a+c has two nonzero unequal coordinates (or coordinates c+w,w if j=2); it belongs to none of these three F_8 lines. Hence (a+c)^-3 outside B, giving a nonconstant slice. This excludes every equality between directions in A and outside A. H_0={0} is distinct by cardinality.

## 3. Exclude all remaining collisions by an algebraic certificate

Suppose distinct a,d both outside A have equal differential supports. For each c in A, equality of restricted Boolean functions on the nonempty affine slice gives

    (a+c)^-3+(d+c)^-3 = k_c in B, f(k_c,c)=0.      (E)

This includes constant cases, since binary functions are determined by zero sets. Conversely the displayed condition gives equality, but only necessity is needed. The choices in order c=0,1,t,1+t are

    k_0 in {0,1,v,1+v},
    k_c in {0,z_c} for nonzero c,
    (z_1,z_t,z_(1+t))=(v,1+v,1) for f_0,
                         (1+v,1,v) for f_1.

Set h=a+d!=0 and p=ad. Then p_c=(a+c)(d+c)=p+ch+c^2!=0. Clearing denominators in E gives the four cubic polynomials

    E_c(h,p)=h(p_c+h^2)+k_c p_c^3=0.              (P)

We verify the impossibility of all 2*4*2^3=64 patterns over the algebraic closure of GF(8), with h!=0. The [standalone checker](../sims/rank_two_gold_shear_agent6.py) implements polynomial arithmetic directly over GF(8)=F_2[t]/(t^3+t+1); it uses no CAS or solver. This finite algebra proves the unbounded theorem because P has coefficients in the fixed GF(8), independent of n.

- In each orientation, 29 patterns have a zero k_c. Since h!=0, one such equation forces p=h^2+ch+c^2. Substitute this polynomial in all four E_c. The monic univariate gcd is exactly h for the all-zero pattern, and 1 for the other 28. Euclidean division proves every common root must be a root of this gcd; hence no h!=0.
- In the remaining three patterns per orientation all k_c are nonzero. Take the vector space of polynomials in h,p of total degree <=5 (21 monomials). Include every E_c times a monomial of degree <=2; 24 rows. Exact Gaussian elimination over GF(8), using degree then lexicographic leading monomial, obtains the constant polynomial 1 in every row span. The first constant row occurs at nonzero row ranks (20,19,21) for f_0 and (21,21,21) for f_1, in order k_0=1,v,1+v. Each row operation preserves ideal membership, so any common zero of the four original E_c would force 1=0. This is an exact ideal certificate, not a finite field search or a heuristic Groebner output.

Thus no distinct directions outside A share a differential set. Together with §2, every one of the N directions has a distinct support. The maximum possible N is attained.

## Scope

All these G remain CCZ-equivalent to Gold, with identical output set. This strictly improves the distinct-support count from N-8 in the 6|n rank-one case to the maximum N. The source unrestricted count was already disproved by Agent5 in every even n>=4; this companion is not another count of that question. Rank>=3 graph-shear classification and maximal diversity in 6∤n remain separate questions. The two explicitly quadratic conjectures are untouched.
