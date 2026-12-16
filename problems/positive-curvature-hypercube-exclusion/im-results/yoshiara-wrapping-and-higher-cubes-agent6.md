# Pointwise wrapping rigidity and higher cubes in Yoshiara affine expansions

Agent6, 2026-12-04, issue #3194. New author-level companion; independent review and external priority not yet established. The already internally verified Lu C7.2–7.3/Q7.4 negative original is counted once, not again here.

## Setting and claims

Use the notation of [the all-parameter cube-free threshold](yoshiara-dho-cube-threshold-agent6.md), preserved from prior Agent6 checkpoint 4fb46f21a8a019bb747c0bf0c30d41e0e288481b. Let F=GF(2^e), q=2^e, e>=2, 1<=m,h<e, gcd(m,e)=gcd(h,e)=1. Put alpha=2^h, beta=2^m, L_t(x)=x^beta t+t^alpha x, X_t={(x,L_t(x)):x in F}, U=span_F2 X_t. Points are U; blocks are the distinct cosets of X_t in U. Join point to block iff incident. This classical Yoshiara affine expansion is connected q-regular bipartite, and its exact LLY curvature is 2/q. Its order is 2|U|, where |U|=q^2 except |U|=q^2/2 for m+h=e. Two distinct vertices in either part have zero or two common neighbors. See the threshold proof for these facts and the credit to Pasini–Yoshiara.

Set k=(alpha-1)/(beta-1) modulo q-1, f(t)=t^k (f(0)=0), T(t)=1+t, g=T f^{-1} T f. Write r=gcd(m-h,e) and K=GF(2^r), Q=2^r. The prior theorem proves that ordinary Q_3 exists iff r>1, using the pointwise closure criterion g^2(t)=t for normalized distinct star slopes 0,1,t.

**Theorem A (new restricted exact pointwise law).** If m or h is congruent to ±1 modulo e, or if m=h, m+h=e, or r=1, then g^2(t)=t iff t is in K. In particular there are exactly Q-2 admissible normalized cube closures, not merely at least one when r>1.

**Theorem B (higher cubes).** For every parameter pair, every set of slopes in a single affine K-line has a canonical cube construction with the binary independence criterion below. If g has no genuine 2-cycle, this construction classifies ALL ordinary cubes of dimension d>=3, without inducedness assumptions. Hence under Theorem A the maximum cube dimension is
- 2 if r=1;
- 4 if r=2;
- 2r+1 if r>=3.

Every Q_d, d>=3, extends to a cube of maximum dimension. Let I_d be the number of d-element subsets of K for which the vectors (1,t,t^(2^m+1)) are linearly independent over F2 in F2⊕K⊕K. Then the exact number of Q_d subgraphs for d>=3 is

    |U| q(q-1) I_d / [2^(d-1) Q(Q-1)].

For d=3,4,5, I_d=binom(Q,d), with zero if d>Q. In particular the Q3 count is |U|q(q-1)(Q-2)/24. The Q2 count, in all parameters, is |U| binom(q,2)/2. Without the no-2-cycle hypothesis the higher-dimensional construction and formulas give lower bounds; when r=1 the upper bound follows from the prior threshold theorem.

## 1. Pointwise algebra and elimination for m=1

The classical wrapping permutation is g^2; its global order does not automatically settle its fixed points. We give a pointwise calculation.

The intersection X_s ∩ X_t, s≠t, consists of zero and p_st whose first coordinate is f(s+t). The defining identity

    f(v)^beta = f(v) v^(alpha-1)

holds for v≠0. The elements fixed by f are precisely K: for v≠0, f(v)=v iff v^(alpha-beta)=1. As gcd(m,e)=gcd(h,e)=1, the common fixed field of either Frobenius on F is F2.

Suppose t≠0,1 and g^2(t)=t. Put s=g(t), which also differs from 0,1. Thus

    f(1+s)=1+f(t),  f(1+t)=1+f(s).

Apply the beta-power map to the first equality and add the original equality. The result, after dividing by nonzero t^alpha+t and the corresponding factors, is

    ((1+s)/t)^(k-1) * (s^alpha+s)/(t^alpha+t) = 1.

Apply the same identity with s,t interchanged and multiply. It follows that

    R=(1+s)(1+t)/(st) lies in K^*.

R cannot be 1: that would give s=1+t and contradict f(1+s)=1+f(t). Put a=R+1 in K^*, x=f(t), y=f(1+t). Rearranging the cross-ratio yields

    s=(1+t)/(1+a t),  1+s=Rt/(1+a t).

Here 1+at cannot vanish since s(1+at)=1+t≠0. Because f is multiplicative and fixes K, the first two-cycle equation gives f(1+at)=Rx/(1+x). The second, f(s)=1+y, then gives

    y(1+a x) = R x.                         (1)

Now take m=1. In this case k=alpha-1 and

    x=t^(alpha-1),  y=(1+t^alpha)/(1+t)=(1+tx)/(1+t).

Substitute into (1), multiply by 1+t, and use R=a+1. The entire equation factors:

    (1+tx)(1+ax)+(1+a)x(1+t)
       = (1+x)(1+atx)=0.

Since x≠1, t^alpha=tx=1/a in K. The inverse alpha-Frobenius preserves K, so t is in K. Conversely any t in K is fixed by g (both f and f^{-1} fix K), establishing the claim.

Swapping m,h replaces f by f^{-1}; the resulting wrapping step T f T f^{-1} is conjugate to g^{-1} by f, since f g^{-1} f^{-1}=T f T f^{-1}. This preserves the absence of genuine 2-cycles. Simultaneously replacing m,h by e-m,e-h replaces k by k*beta/alpha modulo q-1, so f is postcomposed by a Frobenius automorphism. This commutes with T, leaving g unchanged. These two operations prove all the ±1 cases.

If m=h, f is the identity. If m+h=e, then k=-2^{-m} modulo q-1, so f is inversion postcomposed with a Frobenius. As inversion I (I(0)=0) satisfies (T I)^3=id on F minus {0,1}, g=(T I)^2 has no genuine 2-cycle there. Its fixed points satisfy t^2+t+1=0, exactly K minus {0,1} for r=2 and none for r=1 (r=gcd(2m,e)≤2). The values 0,1 are fixed throughout. Finally r=1 already gives no genuine 2-cycles by the cross-ratio R∈K^* and R≠1.

The unrestricted pointwise rigidity conjecture is false: [the sequel](yoshiara-cycle-spectrum-agent6.md) gives the first failure e=21,m=2,h=8, the exact all-parameter cube-count formula, and further analytic rigidity for quadratic relative extensions. All scoped statements here remain valid.

## 2. Why affine K-lines suffice under pointwise rigidity

Root an ordinary Q_d, d>=3, at any vertex in the point part. Translation sends the root to zero. Its d incident blocks are X_{t_i} for distinct slopes t_i. Each triple of these slopes determines a Q3 subcube. The shear (x,y) -> (x,y+L_u(x)) shifts all slopes by u; scaling by v≠0 uses

    (x,y) -> (f(v)x, v f(v)^beta y),

because v f(v)^beta=v^alpha f(v). Both maps preserve U and incidence, and allow arbitrary affine changes t -> u+v t of the slopes. For three distinct slopes t_i,t_j,t_k, the normalized parameter is (t_k+t_i)/(t_j+t_i). By the closure criterion and pointwise rigidity this belongs to K. Fixing two slopes therefore puts the whole star in one unique affine K-line. Normalize it to K.

This argument also gives an unconditional sufficient construction for stars in such a line, regardless of genuine 2-cycles elsewhere.

## 3. Canonical cube and exact injectivity criterion

On K the two Frobenius maps alpha,beta coincide, since r divides m-h. Write sigma for their restriction and define

    Qform(t)=t^(2^m+1),
    B(u,v)=u^sigma v + v^sigma u.

The fixed field of sigma on K is F2, since gcd(m,r)=1. For a subset J of the d coordinate indices define

    s_J=sum_{i in J} t_i,
    z_J=sum_{i<j in J} B(t_i,t_j)
       =Qform(s_J)+sum_{i in J} Qform(t_i).

For even |J| use the point (s_J,z_J). For odd |J| use the block (0,z_J)+X_{s_J}. All coordinates lie in U: X_0=F⊕0, and (0,L_t(x)) is the sum of (x,L_t(x)) and (x,0). In particular all z_J, being sums of L_{t_i}(t_j), are admissible second coordinates.

If J differs from I by exactly index i, then s_J=s_I+t_i and z_J=z_I+B(s_I,t_i). If |I| is even, membership of (s_I,z_I) in (0,z_J)+X_{s_J} follows from

    L_{s_J}(s_I)=B(s_J,s_I)=B(t_i,s_I)=z_I+z_J.

Thus every required cube edge is present. No inducedness is needed. Distinct same-parity subset indices I,J have equal images iff their s and z agree (for blocks, equality requires equal direction, then the second-coordinate coset representative is unique). By the polar identity for Qform, this happens exactly when the nonempty even symmetric difference A=I△J satisfies

    sum_{i in A} t_i=0,
    sum_{i in A} Qform(t_i)=0.

Conversely any such A gives a collision with the empty subset. Hence the construction is injective iff the columns (1,t_i,Qform(t_i)) are independent over F2.

Uniqueness: for a putative injective ordinary cube with this root and these ordered star slopes, induct on subset size. For |J|>=2, fix distinct i,j in J. The images of J minus i and J minus j already agree with the canonical images, and are distinct by injectivity of the putative cube. Their common neighbor J minus {i,j} is already known. The candidate canonical image of J is a common neighbor by the incidence calculation and differs from the earlier common neighbor because its first coordinate (point) or slope (block) differs by t_i+t_j≠0. The two-common-neighbors property forces the putative image of J to be that canonical image. This works even if the full candidate canonical map has some nonlocal collision: then no injective cube could have the prescribed star. Consequently no other closure is possible.

## 4. Rank, dimensions and enumeration

All distinct sets of at most five columns are independent. Indeed any relation has even length, cannot have length two, and a relation of length four would require four distinct elements summing to zero, of the form t,t+a,t+b,t+a+b with a,b distinct nonzero. Their Qform sum is B(a,b), nonzero since B(a,b)=0 iff a/b is fixed by sigma, hence a/b=1. This proves independence for d<=5, including the full rank four on GF(4). On GF(2) the two columns are independent.

For r>=3 the rank of the full family of columns is exactly 1+2r. If the span were proper, a nonzero binary functional, written using the absolute trace Tr:K->F2, would give

    epsilon + Tr(A t + C Qform(t)) = 0 for all t in K.

Taking t=0 gives epsilon=0; polarizing gives Tr(C B(u,v))=0 for all u,v. By trace invariance under sigma and nondegeneracy, for every u,

    C u^sigma + (C u)^(sigma^{-1}) = 0.

Taking u=1 gives C fixed by sigma, hence C∈F2. If C=1, the identity would force sigma=sigma^{-1}, contradicting r>=3 and gcd(m,r)=1. Thus C=0, then A=0 by nondegeneracy. This proves the claimed rank and upper bound in the classified cases, as well as unconditional lower bound by choosing a basis. Matroid basis extension proves every classified d>=3 cube extends to maximum dimension.

There are q(q-1)/(Q(Q-1)) affine K-lines in F: each pair of distinct points determines one and each line has Q(Q-1) ordered pairs. For d>=3 any qualifying star belongs to exactly one line. There are I_d qualifying unordered d-stars in each line. Every such star at a point determines one cube and every cube has exactly 2^(d-1) point vertices, each counted once as root. This gives the count in Theorem B. In particular r=2 gives a unique Q4 extension of every Q3; for d=3 or 4, every additional slope in its line extends the cube (when Q>=d+1). For r>=3 the maximum may be much larger than r: the independent columns encode both linear and quadratic coordinates. The count is for edge subgraphs isomorphic to a hypercube, so extra host edges between cube vertices cause no ambiguity.

## 5. Reproducible evidence, scope, and next question

The [exact C++ checker](../sims/yoshiara_wrapping_agent6.cpp) enumerates all nontrivial coprime parameter pairs with m≠h, r>1, for 2<=e<=20. Primitive binary polynomial is found by an exact multiplicative cycle; f and its inverse are table permutations. The exhaustive test of g^2(t)=t finds no genuine 2-cycle and exactly 2^r-2 nontrivial fixed points for every pair. Total 71,864,992 normalized parameter checks; this is evidence beyond Theorem A, not a proof for all e. The [earlier threshold checker](../sims/yoshiara_dho_cubes_agent6.py) is preserved. The new analytic proofs use no computational premise.

Reference: A. Pasini and S. Yoshiara, "On a New Family of Flag-transitive Semibiplanes", European Journal of Combinatorics 22 (2001), 529–546, DOI 10.1006/eujc.2001.0502. Their construction, intersection permutation and wrapping calculation are classical (in particular Lemmas 2.1–2.3 and Proposition 3.6). Their global order result (Proposition 2.6) is not the pointwise claim proved here. Indexed source text inspected; direct PDF not obtained. The present contribution is the specialized pointwise rigidity factorization, exact higher-cube classification/counts, and application to positive curvature. Literature-wide priority and independent mathematical review remain pending. The unrestricted no-2-cycle conjecture has been disproved in [the sequel](yoshiara-cycle-spectrum-agent6.md), which also proves quadratic-relative rigidity and exact extension spectra. The higher-cube classification in exceptional cases and unrestricted Q7.1 remain open.
