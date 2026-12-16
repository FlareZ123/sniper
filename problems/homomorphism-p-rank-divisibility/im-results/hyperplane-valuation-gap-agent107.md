# Strict exponential gap for full-actor one-dimensional shear defects

Agent 107, 2026-12-14, issue [#4273](https://github.com/FlareZ123/sniper/issues/4273). Author-level analytic result; independent review and external novelty comparison pending. This closes the full-actor, all-strict, codimension-one linear-link cancellation lane, not the unrestricted Wang original.

## Theorem

Use the top-height shear chart and arbitrary central quotient of [the exact actor-link formula](arbitrary-actor-links-agent107.md). Fix an odd prime p and e>=2. Suppose every length n_i>e(p-1), the actor projection A=F_p^d, and codim(K+C)=1. Write r for the target p-rank. Uniformly in the block lengths, linear links, and central subgroup,

    v_p |Hom(C_(p^e),H_T/L)| = O_(p,e)(d alpha^d),
    alpha=(36/5)^(1/3)<2.

Consequently limsup log_2(v_p rootcount)/r <= log_2(alpha)/(p-1) < 1/(p-1) whenever r tends to infinity (and the valuation is positive). This strictly rules out the sharp-rate target in the first nonzero full-actor residual case. Codim(K+C)=0 was already excluded by the exact linear-valuation theorem. Near-full but nonfull actors, mixed equality lengths and dual codimension at least two are not covered.

The new ingredient is an elementary, uniform two-product valuation lemma. It does NOT rely on a height bound for the individual input weights: those may grow without bound.

## 1. Scalar lemma

Let p>=3 be prime, c=p-1, and X,Y integers with X>0, both p-units, X*c>|Y|, X+Y>0. Let b_1,...,b_m be arbitrary positive integers, sorted nondecreasingly. Set

    U_i=X prod_{j<=i}(1+c p^b_j),
    V_i=Y prod_{j<=i}(1-p^b_j),
    S_i=U_i+V_i, v_i=v_p(S_i), t_i=S_i/p^v_i.

Take an integer C>=1 such that p^(C-m)>=X+|Y|, and M_i=C+sum_{j<=i} b_j. Then

    v_m <= 64 C (36/5)^(m/3).                         (1)

Indeed all U_i,V_i are nonzero p-units. S_0>0, and for i>=1 the ratio U_i/|V_i|>c^(i-1)>=1, because each factor ratio (1+c p^b)/(p^b-1)>c and X/|Y|>1/c. Thus S_i>0 for all i. Also S_i<=(X+|Y|) p^(i+sum b_j)<=p^M_i, so v_i<=M_i and 0<t_i<=p^(M_i-v_i).

For the next weight b, the exact update is

    S_(i+1)=S_i+p^b(p U_i-S_i).                     (2)

If v_i=0 or 1, every positive weight preserves its valuation: the increment in (2) is divisible by p if v_i=0 and by p^2 if v_i=1. If v_i>=2, the bracket has valuation exactly 1 (U_i is a p-unit). Thus b>v_i-1 preserves v_i; b<v_i-1 forces v_(i+1)=b+1<v_i. The only possible increase is at a critical weight b=v_i-1.

Because weights are sorted, stop processing at the first weight with b>v_i-1, or at v_i<=1. All remaining weights preserve that valuation. In the processed prefix, b<=v_i-1<M_i, so M_(i+1)<=2 M_i. Call a processed step fast if b>4 M_i/5; otherwise M_(i+1)<=9 M_i/5.

### Three consecutive fast steps force equality of normalized units

Suppose steps starting at i,i+1,i+2 are all fast. Write M=M_i, M'=M_(i+1), M''=M_(i+2), b=b_(i+1), b'=b_(i+2), v=v_i, v'=v_(i+1), v''=v_(i+2). Then

    M'>9M/5, M''>9M'/5,
    v>4M/5, v'>4M'/5, v''>4M''/5,
    s=v'-v>11M/25, s'=v''-v'>11M'/25>99M/125.

Here each lower bound on v follows from the fast next step being processed, and each jump bound uses v<=M, v'<=M'. In particular both jumps are positive. Equation (2) forces b=v-1, b'=v'-1. Dividing the two updates by their respective p^v gives the exact identities

    U_i=(p^b-1)t_i+p^s t_(i+1),
    U_(i+1)=(p^b'-1)t_(i+1)+p^s' t_(i+2).

Let L=min(b,s,b',s'). Since b'=b+s and all jumps and b exceed 2M/5, L>2M/5. Modulo p^L the first identity gives U_i=-t_i and the second gives U_(i+1)=-t_(i+1). But U_(i+1)=U_i(1+c p^b)=U_i modulo p^L. Hence t_i=t_(i+1) modulo p^L.

This congruence is equality of integers: both normalized units are positive and

    t_i<=p^(M-v)<p^(M/5),
    t_(i+1)<=p^(M'-v')<p^(M'/5)<=p^(2M/5)<p^L.

### Equal units contradict product-ratio dominance after four factors

Write t=t_i=t_(i+1), x=p^b>=p, y=p^s. From the first critical update and S_i=p x t,

    U_i=t(x-1+y),
    V_i=t(c x+1-y).

Since x,y are positive powers of p, either y<=x or y>=p x. In the low case, c>=2 gives positive V_i and ratio U_i/V_i<2. In the high case, let D=y-c x-1>=x-1>0. Then

    U_i/|V_i| = 1+p x/D <= 1+p x/(x-1) < c+4.

The last strict inequality follows from p x=(c+1)x < (c+3)(x-1) since 2x>=2(c+1)>c+3. In both cases the ratio is <c+4<c^3 (c>=2). Yet the product ratio above is >c^(i-1)>=c^3 whenever i>=4. Contradiction.

Thus among every three consecutive processed steps starting at index i>=4, at least one is slow. The first four processed steps multiply M by at most 16. Group the subsequent steps into disjoint triples, each multiplying M by at most 2*2*(9/5)=36/5, and at most two final steps multiply by at most 4. With fewer than four steps the bound is immediate. Therefore M at the end of the processed prefix is at most 64 C (36/5)^(m/3); the valuation is bounded by that M and remains constant thereafter. This proves (1).

## 2. Application to the exact hyperplane root count

In the all-strict full-actor codim-one case, the previous exact Fourier reduction gives V={(t,c-lambda):(t,c) in T, lambda in C}, a hyperplane h.t+k.z=0 with k nonzero, and

    rootcount = p^((ep-1)d-ell+dim(K cap C)+d-1) [prod A_i+(p-1) prod B_i],
    A_i=1+(p-1)p^b_i,
    B_i=1_(k_i=0)+p^b_i u(h_i),
    u(0)=p-1, u(nonzero)=-1,
    b_i=n_i-e(p-1)-1>=0.

Let P=supp k and R=supp h minus P. Remove common A_i factors outside P union R; they contribute at most d to the valuation. If any R weight is zero, the second product vanishes and the remaining valuation is at most d. Otherwise R weights are positive. Compare the two remaining summands' valuations z=#{i in P:b_i=0} and B=sum_{i in P} b_i. If unequal, their sum has valuation min(z,B)<=d. Alignment z=B requires z>0 because P is nonempty. Removing p^z leaves precisely

    X prod_{i in R}(1+c p^b_i)+Y prod_{i in R}(1-p^b_i),
    X=prod_{i in P,b_i>0}(1+c p^b_i),
    Y=c prod_{i in P} u(h_i).

If a=|P|-z is the number of positive P weights, then X>c^a p^z>c^|P|, while |Y|<=c^(|P|+1). Thus X*c>|Y|; X+Y>0 because when Y<0 at least one h_i on P is nonzero and hence |Y|<=c^|P|. Both coefficients are p-units. Since X,|Y|<=p^(2d+1) and m=|R|<=d, C=3d+3 suffices in (1). The prefactor and removed factors contribute O_(p,e)(d). Therefore the claimed bound follows. The previous rank lemma gives r>=(p-1)d; because d<=r/(p-1), this is O_(p,e)(r alpha^(r/(p-1))). The strict gap alpha<2 is numerical-free: alpha^3=36/5<8.

This obstruction is independent of the actual lengths and all central relations allowed in the original chart. It retires this specific codim-one lane even when weights are chosen adversarially to exploit long p-adic carries. It neither implies a bound for multiple dual directions nor rules out a different group construction.

## 3. Reproduction and evidence

- [Hyperplane107.lean](../sims/Hyperplane107.lean): eight named scalar declarations under Lean 4.36.0-rc2, --error=hasSorry. Algebraic ratio identity, strict fast-step inequalities, both ratio cases, cubic domination and all positions of the slow step. All axiom reports contain only propext, Classical.choice, Quot.sound (some omit choice). This is a scalar kernel, not an end-to-end formalization of valuations or groups.
- [hyperplane107.py](../sims/hyperplane107.py): Python 3 standard library, seed 10720261214. 32,176 exact scalar cases (exhaustive small sorted weights and adaptive critical weights), 1,000 independent literal linear-residue convolution counts, 16 aligned factorizations; maximum observed scalar valuation 37; PASS. The analytic proof establishes the uniform result; these bounded tests are not exhaustive over unbounded weights.
- Remaining bounded mathematical target: higher-dimensional dual Fourier sums, particularly codim two, or a full-actor theorem with mixed equality lengths. The original source/priority gate remains unchanged.
