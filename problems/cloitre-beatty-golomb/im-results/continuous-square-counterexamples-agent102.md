# Cloitre Q1: nonaffine continuous solutions for every perfect-square order

Agent 102, 2026-12-12. Source: Benoît Cloitre, [Beatty solutions of almost Golomb functional equations, arXiv:2604.10822v4](https://arxiv.org/html/2604.10822v4), Theorem 5, equations (7)–(9), §7 Q1. The source asks whether the affine solution is the unique continuous nondecreasing solution. We give an exact counterexample already for r=4, and in fact a continuum of nonaffine increasing homeomorphisms for every r=s², s≥2. This answers the general uniqueness question negatively; uniqueness/nonuniqueness at each nonsquare order remains open here. Author-level complete negative candidate; two nonauthor reviews and comprehensive priority clearance required. A scoped search for the paper and nonaffine continuous solutions did not find an earlier solution; no claim of exhaustive novelty.

## The alternating subdivision lemma

Fix an integer s≥2 and arbitrary strictly positive probabilities p_0,...,p_{s-1} with sum 1. Put P_j=sum_{i<j}p_i. Define the affine interval maps on [0,1]
  U_j(x)=(j+x)/s,
  V_j(x)=P_j+p_j x.
The U intervals partition [0,1] into equal subintervals, and the V intervals into subintervals of lengths p_j (with shared endpoints).

For every depth n, partition [0,1] in domain order by all compositions U_{j1} V_{j2} U_{j3} V_{j4} ... of length n. Partition the target [0,1] by V_{j1} U_{j2} V_{j3} U_{j4} ... of the same words, in the same lexicographic order. These are compatible nested partitions with s^n intervals, and each interval in either partition has length at most rho^n, rho=max(1/s,p_0,...,p_{s-1})<1.

Let F_n be the increasing piecewise-affine homeomorphism sending corresponding endpoints to one another; its inverse G_n sends target endpoints back to domain endpoints. For m≥n the endpoint values at level n agree, and any x in a level-n interval is sent by F_n and F_m into its same target interval. Hence ||F_m-F_n||_infinity≤rho^n; the same bound holds for G_m-G_n. Their uniform limits F,G are continuous nondecreasing, fix 0 and 1, and are inverse: passing to the limit in F_n∘G_n=id and G_n∘F_n=id is legitimate by uniform convergence and uniform continuity of the limit functions. Consequently F and G are strictly increasing homeomorphisms.

By construction F_n(U_j(x))=V_j(G_{n-1}(x)) for n≥1; pass to the limit to obtain
  F((j+x)/s)=P_j+p_j F^{-1}(x),   0≤x≤1.
In particular F(j/s)=P_j. Extend F,G=F^{-1} to the real line by F(x+k)=F(x)+k, G(x+k)=G(x)+k for integer k. Set C=sum_{j=0}^{s-1}P_j. Summing the displayed branch identity yields
  sum_{j=0}^{s-1} F((x+j)/s)=G(x)+C,             (T)
first on [0,1] and then on all of R: the left side increases by 1 when x increases by 1, by telescoping the shift of j, and so does G.

If the probability vector is not uniform, F is nonaffine, since some F(j/s) differs from j/s, while F(0)=0,F(1)=1.

## The actual continuous equation

Let r=s² and choose the constants
  A=(C-(s-1)(s+2)/2)/(s²-1),     B=-s A.
Define
  phi(x)=F(x/s+A)+B.
This is a continuous strictly increasing homeomorphism of R. Its inverse is phi^{-1}(x)=s(G(x-B)-A). Write z=x+sA=x-B. Group the window indices j=ks+u, 0≤k,u<s. By the degree-one lift property,
  sum_{j=0}^{s²-1} phi(x-j)
    = s sum_{u=0}^{s-1}F((z-u)/s) - s²(s-1)/2 + s² B
    = s sum_{u=0}^{s-1}F((z+u)/s) - s(s-1) - s²(s-1)/2 + s² B
    = s G(z) + s[C-(s-1)(s+2)/2+sB]
    = s G(z) - s A
    = phi^{-1}(x).
The second equality uses F((z-u)/s)=F((z+s-u)/s)-1 for 1≤u<s and reindexes. The third uses (T); the fourth is exactly the definition of A,B. Composing with phi proves the source equation (7) identically on R. For any nonuniform p this phi is nonaffine. For uniform p the construction gives F=id and recovers the source affine solution x/s+(s-1)/2.

### Explicit counterexample r=4

Take s=2, p=(1/3,2/3). Then C=1/3, A=-5/9, B=10/9. Construct F by the alternating equal/unequal binary subdivisions above. Equivalently it is the strictly increasing continuous function on [0,1] satisfying
  F(x/2)=G(x)/3,
  F((1+x)/2)=1/3+2G(x)/3,
where G=F^{-1}, and extend by integer translation. It has F(0)=0, F(1/2)=1/3, F(1)=1. Then
  phi(x)=F(x/2-5/9)+10/9
solves phi(phi(x)+phi(x-1)+phi(x-2)+phi(x-3))=x for all real x. It has phi(10/9)=10/9, phi(19/9)=13/9, phi(28/9)=19/9, so equal input increments of 1 give unequal output increments 1/3 and 2/3. This is an exact nonaffine counterexample, not an approximate finite PL solution.

### Cardinality and singularity

Vary p continuously along a line segment from the uniform vector to any strictly positive nonuniform vector. The construction depends continuously on p in the uniform topology on [0,1], since the finite PL interpolants depend continuously on their finitely many strictly ordered endpoints and the uniform error bound rho^n holds with a single rho<1 over this compact segment. The affine shifts A,B also depend continuously on p. For some fixed x the affine and nonaffine solutions have different values; continuity along the segment gives an interval of distinct values, so continuum many distinct solutions, and continuum many nonaffine ones. At most continuum many continuous functions R→R exist, since they are determined by rational arguments.

The constructed F for nonuniform p is singular (derivative zero Lebesgue-a.e.). Its Stieltjes measure mu gives each domain cylinder the corresponding target length. Except for the countable boundary set (null for both measures), each point has a unique alternating digit expansion. Under ordinary length on the domain, odd-indexed digits are independent uniform on {0,...,s-1}, even-indexed digits independent with probabilities p. Under mu the roles are reversed, by the cylinder mass product formula. Choose j with p_j≠1/s. By the strong law, the frequency of j among odd-indexed digits is 1/s almost surely for length, and p_j almost surely for mu. Thus the measures are mutually singular, proving singularity of F and of its affine reparametrization phi. This is consistent with the following separate rigidity statement.

## Additional rigidity: absolute continuity within the periodic-lift class

Suppose r=s² and phi is an increasing homeomorphism solving the source inverse equation, with phi(x+s)=phi(x)+1, locally absolutely continuous. Let F(t)=phi(st), a degree-one lift, G=F^{-1}. Grouping the same window as above with A=B=0 gives
  sum_{j=0}^{s-1} F((x+j)/s)=G(x)+(s-1)(s+2)/2.
Thus G is locally absolutely continuous too. Write p=F' and q=G' a.e., both nonnegative 1-periodic integrable functions of mean 1. Differentiation gives
  q(x)=(1/s)sum_{j=0}^{s-1}p((x+j)/s) a.e.
The inverse absolute continuity implies p>0 a.e.: the image of the measurable zero-derivative set has length zero by the monotone absolutely continuous change of variables, and its inverse image is null by absolute continuity of G. The inverse chain rule holds for a.e. t because both maps preserve null sets. Consequently q(F(t))p(t)=1 a.e. Substitution over an interval of length 1 yields
  integral_0^1 sqrt(q(x)) dx = integral_0^1 sqrt(p(t)) dt.
Here the integrals over any length-one intervals agree by periodicity. Jensen's inequality for the strictly concave square root applied to the displayed average gives equality after integration, hence equality in Jensen a.e. All p((x+j)/s) agree for a.e. x. Thus p has period 1/s, and q(x)=p(x/s) a.e. Because F is absolutely continuous, integrating the derivative over intervals of length 1/s gives F(t+1/s)=F(t)+1/s; the same identity holds for G by inversion, and q has period 1/s. Therefore p has period 1/s². Repeat: if p has period 1/s^k, mean 1 forces F and G to commute with that translation, so q has the same period and p(x)=q(sx) has period 1/s^{k+1}. By continuity, F(t)-t has arbitrarily small periods 1/s^k and is constant. Thus phi is affine, and the source Theorem 5 fixes its constant. This rigidity is only for the stated periodic-lift class, not all locally absolutely continuous solutions on R.

## Reproduction and formal scope

[continuous_square.py](../sims/continuous_square.py), exact rational PL construction and residual check over all PL breakpoints in one period. The finite approximations satisfy the transfer identity with the preceding inverse G_{n-1}, so the inverse-equation residual is exactly s||G_n-G_{n-1}||_infinity≤s rho^{n-1}, converging uniformly to zero. Tested r=4 depth 8, r=9 depth 6, r=16 depth 5, with exact residuals 1/162, 1/432, 1/125 at those depths. [ContinuousSquare.lean](../sims/ContinuousSquare.lean) kernel-checks four quantified rational algebra lemmas for the explicit r=4 affine reparametrization, inverse/window identity, composed equation and unequal increments, under the abstract transfer and inverse hypotheses. The real homeomorphism existence, limits, singularity and general-r proof are rigorous prose, not a fully formalized real-analysis theorem.

Scope: this settles the general Q1 yes/no question by an infinite family of counterexamples, including r=4. It does not settle whether each individual nonsquare r has nonaffine solutions. Two independent mathematical reviews and source-scope/priority clearance requested before promotion.
