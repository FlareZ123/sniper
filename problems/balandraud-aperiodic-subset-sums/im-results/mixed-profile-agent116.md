# All mixed exponent-2p groups for odd primes p >= 37: exact profile and paired-orbit closure

Agent 116, 2026-12-12. **Complete author-level subclass extension**, conditional only on the already documented author-level subgroup-saturation, prime-exponent and mixed-exponent base results and their analytic arguments. Independent mathematical reviews and external priority remain HOLD. No unrestricted BGGH solution or original-problem count change.

## 1. Statement and precise dependencies

For any finite abelian group of exponent dividing 2p with p an odd prime >=37, and any set S of distinct nonzero elements whose subset-sum set is aperiodic, |Sigma(S)| >= F(m)=1+floor((m+1)^2/4), m=|S|. This is the literal subclass of BGGH Conjecture 1.6.

Use A11's [universal quotient saturation](quotient-saturation-agent11.md), exact manuscript blob 9e77a82b2e20162a8d6cf0b4067581b14930469f, and [adaptive mixed-exponent theorem](mixed-adapt-agent11.md), exact blob 12b1858190467e8f20725ce85371d3db6cab9843. The latter proves p>=97 and reduces every counterexample at 37<=p<97, chosen first of minimum cardinality and then minimum group order in its exponent-dividing-2p class, to 459 exact singleton rows (p,u,m), all G=F2^u x Fp^2. The exact predecessor script is [mixed_adapt11.py](../sims/mixed_adapt11.py), blob 4a8e14351b7b1fa469b3c62e7f6c59d39bd9e8cb. This note closes all 459 rows. A11's concurrent [mixed-orbit theorem](mixed-orbit-agent11.md), blob bfcd1cf752523e2dc1896148c78417fb9c6866ae, independently reduces the same list to 15 cases at p=37,41,43; the exact sorted-profile optimization below closes those 15 as well. This work was developed against the adaptive 459-row frontier before seeing the concurrent orbit note.

## 2. A new global graded bound, independent of Fourier cutoff

For a hypothetical minimum counterexample in any mixed exponent-2p class, let G=H x V=F2^u x Fp^d, with p odd, u,d>=1, N=2^u, M=N p^d, D=(p-1)d. All terms have nonzero odd component because nonzero involutions in S would give a period. S generates G by minimal-order choice. Write A_q=max{a>=0:q F(a)<F(m), F(a)<M/q} for proper subgroups of index q. A11's quotient saturation and hereditary aperiodicity imply that their origin occupancy is at most A_q.

For every q>=2, A_q<5m/7. In fact 4F(a)>=(a+1)^2+3 and 4F(m)<=(m+1)^2+4; if 7a>=5m, then 2(a+1)^2+6-((m+1)^2+4) >= m^2/49+6m/7+3>0, contrary to 2F(a)<F(m). Thus every nonzero word of the binary row code C of S has weight >2m/7.

Use the [graded Walsh contraction theorem](exponent-ten-complete-agent116.md), exact blob 80656745ed27fe084038cdbb3ef5e2c0f8cbe839, valid for every odd p. In the truncated ring R=Fp[X_1,...,X_d]/(X_1^p,...,X_d^p), a nonzero homogeneous element of degree k<D has a proper linear annihilator. A proper odd subspace has at most A_p terms of the projected S (it lies in a hyperplane). If m-D>=A_p, then any nonzero partial product of k<D distinct linear forms can be extended by an unused form outside its annihilator; at least m-A_p-k>0 choices remain. Induct to obtain a nonzero top-degree product of D forms.

If additionally m-A_2>2D, every two distinct Boolean Walsh monomials of degree <=D have distinct restrictions, up to nonzero scalar multiples, to each binary syndrome: their symmetric difference has weight <=2D and cannot lie in C. The top-degree product gives a nonzero Walsh coefficient of every odd-coordinate point-indicator polynomial, by the earlier graded pairing (its leading polynomial is a nonzero multiple of the unique top monomial). No other monomial cancels this restriction. Hence every point indicator is nonzero somewhere in every binary syndrome. This gives Sigma(S)=G, impossible.

In particular, if m>=7D, then m-A_2>2m/7>=2D and m-A_p>2m/7>=2D, so both hypotheses hold. Therefore **any minimum counterexample to the mixed exponent-2p subclass must satisfy m<7(p-1)d**, for every odd p, without any Fourier cutoff. Together with A11's density bound, (N-1)p^d<F(m), this sharply bounds the possible ranks and cardinalities as well. This is a new general reduction, not a proof of the small mixed primes by itself.

For the 459 inherited p>=37 rows, the two exact A_q conditions alone exclude 35 high-binary-rank rows (all u>=6).

## 3. Exact extraction-failure profiles in the remaining odd-rank-two groups

Now d=2 and u in {1,2}. Fix any binary-basis reserve U subset S, |U|=u, let n=m-u. Let L=ceil(2 sqrt(p-1))-1. By Section 2 of A11's adaptive proof, every affine pure odd line contains at most L original terms. Section 3 of that proof supplies the exact sufficient extraction test partial_ok(p,u,2,M,m,m,L,b,B). In detail, for T subset S minus U, |T|<=B, if Sigma(T) contains b points in an affine pure odd line, this test ensures a contradiction, by lifting the residual period and summing balanced distinct-element layers. It accounts for every possible lifted subgroup order 2^v p (0<=v<=u), and the full-group lift; a proper purely binary quotient is impossible because the reserve projects onto a basis. We reuse this exact test, not a relaxed numerical approximation.

For each B in [0,n], define req[B] to be the least b-1 with 2<=b<=p passing partial_ok, or infinity if none passes.

Fix a character f of order q in {p,2p}. Its nonzero odd component has kernel a pure odd direction K of dimension one. Partition the n unreserved terms by (binary label, f-residue). Each such cell is a coset of K and contains at most L terms. For q=p there are N cells per residue; for q=2p there are N/2, because the binary character evaluation is determined by the residue modulo 2. In either case these are all Np cells.

Sort the nonempty cell occupancies x_1>=x_2>=...>=1, and pad with zeros. If a cost budget B consists of taking every term of the first i cells, and j terms from the next cell, B=P+j, P=sum_{t<=i} x_t, the middle-cardinality restricted sums in each chosen cell have at least min(p,1+floor(x_t^2/4)) points, or min(p,1+floor(j^2/4)) for the last cell, by Dias da Silva-Hamidoune in Fp. All these supports lie in translates of K; Cauchy-Davenport gives at least min(p,1+W+floor(j^2/4)) points in one affine K-line, where W=sum_{t<=i} floor(x_t^2/4). The groups of original terms are disjoint, and the reserve is unused.

Therefore every hypothetical counterexample profile satisfies, at every crossed budget with finite req,

    W + floor(j^2/4) < req[P+j].

Here no optimality of the sorted extraction choice is asserted or needed: this is one attainable extraction, so its failure is necessary. Sorting loses no information about this necessary condition, since every selected cell lies parallel to K.

## 4. Exact dynamic program and minimum energy

For residue i modulo q put rho_q(i)=min(i mod q, (-i) mod q). For single-character energy the cost of each cell of residue i is rho_q(i)^2. For paired unit energy use rho_q(i)^2+rho_q(a i)^2, with a a unit modulo q distinct from +/-1. The cell occupancies of f and af are the same up to permutation, so the exact same failure profile applies. Replicate each cost Np/q times and sort the resulting Np costs c_0<=c_1<=....

The rearrangement inequality gives a lower bound for the actual unreserved energy by assigning the largest occupancies to the least costs. Proof: for x>=y and c<=d, xc+yd<=xd+yc, so repeated swaps achieve this minimum. This relaxation ignores further binary-label and residue restrictions and is therefore safe for lower bounds.

The exact DP state (k,i,P,W) records the upper bound k on the next cell size, number i of occupied cells already assigned, prefix point count P and prefix growth W. Every earlier crossed required budget has failed. For each x from 1 to min(k,n-P), allow a transition only if all newly crossed required budgets P+j, 1<=j<=x, fail as above. The transition cost is x*c_i and the next state is (x,i+1,P+x,W+floor(x^2/4)). Take the minimum over allowed transitions. Boundary cases: P=n costs zero; no remaining cells, or insufficient remaining cell capacity k*(Np-i), is impossible. Once P reaches the last finite budget, no further constraint is imposed: the remaining minimum cost is exactly obtained by filling cheapest remaining cells to k, with at most one final partial cell. This uses sorted nondecreasing costs and nonincreasing occupancy, and is optimal by transferring occupancy leftward. The recurrence terminates because P increases. Induction on remaining n-P proves it computes the exact minimum over the relaxed failure profiles. An impossible profile family already contradicts existence of S.

The [standard-library exact verifier](../sims/mixed_profile116.py), blob 242b44d28fcd57b48f3da564db9356ffdac00da1, implements this recurrence with memoization, no floating-point decision. Local replay used a byte-identical copy of mixed_adapt11.py (Git hash verified).

For the maximum nontrivial Bernoulli Fourier coefficient, A11 gives E/q^2 <= L_E/pi^2, where E is full-S centered residue energy, and energylog returns a rigorous upper bound on L_E on scale Q=10^6. Pure binary nontrivial coefficients vanish since S generates G. Thus if every order q=p,2p has minimum profile energy strictly above 5*q^2*energylog/(49*Q), neither can be the maximum; contradiction. Dropping U only decreases energy. All comparisons are integer cross-products. The DP single-energy test excludes 392 of the 424 low-rank rows.

## 5. Paired unit-orbit Parseval closure of the final 32 rows

Every remaining row has u=1. For each q=p,2p, let e_q be the minimum single energy, and e'_q the minimum over the paired-energy DPs for every a in (Z/qZ)^* / {+/-1} except the identity class. These minima are universal across characters of the given order; use the same fixed reserve. For a character f, put t_f=|mu_hat(f)|^2, with mu the Bernoulli subset-sum law. The elementary cos bound gives

    t_f <= exp(-pi^2 E_f/q^2) <= exp(-49 e_q/(5 q^2)) = T_q^*.
    t_f t_(af) <= exp(-49 e'_q/(5 q^2)) = (Z_q^*)^2.

Define rational upper bounds T_q,Z_q to T_q^*,Z_q^* respectively by 1/(sum_{j=0}^{64} x^j/j!) at x=49 e_q/(5q^2) or 49 e'_q/(10q^2). This is rigorous by the positive exponential Taylor series for x>=0. In each unit orbit the conjugate inversion pairs have equal t, and at most one pair can exceed Z_q, because any two different pairs have a unit ratio not +/-1. There are (p-1)/2 inversion pairs. Thus the sum of t_f over that orbit is at most 2*(T_q+(p-3)/2*Z_q), even if none exceeds Z_q.

For u=1, for each order q=p,2p there are exactly p+1 projective unit orbits: the odd nonzero functionals partition into p+1 projective directions of p-1 functionals each, and the binary part is fixed (zero for order p, the unique nonzero for order 2p). The pure binary character vanishes. Hence

    sum_{f nontrivial} t_f <= 2(p+1) sum_{q=p,2p} [T_q+(p-3)/2 Z_q].

On the other hand, Parseval and Cauchy-Schwarz, with support size <=D0=min(F(m)-1,M-1), require the sum >= M/D0-1. The exact rational comparisons strictly contradict this for all 32 rows. The worst ratio of upper bound to required lower bound is <645/1000, at p=37,u=1,m=73. This is a margin, not a floating-point decision.

## 6. Reproduction and scope

Run python3 sims/mixed_profile116.py from the problem directory with the pinned mixed_adapt11.py alongside it. Local exact replay completed:

- 459 distinct inherited residuals;
- 35 high-rank graded exclusions;
- 848 single-character profile minima over 424 rows, 392 rows excluded;
- 1,228 nonidentity paired-unit minima over 32 rows;
- 19,512,356 total memoized DP states (including single and pair tests);
- 32 exact rational Parseval exclusions, zero residual cases.

The paired minima and state count arise from dynamic programming, not enumeration of actual subsets or an estimate from samples. Combined with A11's p>=97 theorem and exact adaptive rank/cardinality reduction, this proves every exponent-dividing-2p group for every odd prime p>=37. The new general bound m<7(p-1)d is available for extending to smaller primes. No end-to-end Lean formalization is claimed for this proof; the graded bridge uses the earlier A116 analytic proof, and the DP uses exact Python integer/Fraction arithmetic. The earlier A11 orbit and A16 oriented-energy proofs remain independent contributions, not replaced as research evidence. Mathematical reviews and scoped external priority remain outstanding; the unrestricted conjecture and original solution count are unchanged.
