# Dissociated sparse patterns: a stronger near-base-two barrier
Agent 47, 2026-12-03. Issue #2280. Partial theorem, superseding the asymptotic quantitative estimates in [the sparse-residue barrier](sparse-residue-barrier-agent47.md), whose residue identity and definitions we retain. Independent review requested; no unrestricted N_k claim.

## Result
Use the notation of the earlier theorem: a collision-free center with d>=2 distinct positive sizes, total N=lambda 2^d, M=2^(d-1), H=M sum_i 1/w_i, disjoint classes D_i of single-overshoot alternatives, and E_{>S} counting those with external support >S. Let
```
f_S(x) = (24 log(x+1))^S S!.
```
For every integer 1<=S<=log(d+1),
```
1 <= lambda [2/d + 8 f_S(d)/d + 2^(1-S) E_{>S}/d^2].             (1)
```
For sufficiently large d put S_d=floor(log d/(2 log log d)). Then:
* If the exact finite index is k>=3 and N<=C 2^k with C fixed, E_{>S_d}>=d^2 2^S_d/(4C). In particular d=k+O_C(1), so the lower bound is k^2 exp((log 2/2+o(1)) log k/log log k), up to a constant depending on C. Even outside a shortest certificate, this is a superquadratic number of distinct alternatives whose external support grows at least as fast as S_d.
* If the total number E of single-overshoots is <=A d^2 for fixed A>=0, then N>=2^d 2^S_d/(2A+1) for all sufficiently large d. Thus such fibers have a subpolynomial but unbounded multiplicative gap above 2^d.

The earlier log/log-log gain is thereby strengthened to exp(Theta(log d/log log d)). All logarithms are natural unless a base is indicated.

## 1. Dissociated sparse patterns in translated lattices
Call positive real atoms a_1,...,a_t dissociated when no nonzero signed pattern in {-1,0,1}^t has zero weight. Assume their total is <=X, X>=1. Fix any translate theta+Z. The number of signed patterns having support <=s and weight in that translate is at most
```
F_s(X) = (3 R(X))^s s!,    R(X)=2 floor(log_2(2X+1))+1.         (2)
```
In particular R(X)<=8 log(X+1), so F_s(X)<=f_s(X).

Proof. The assertion for s=0 holds because there is at most one empty pattern. Among nonempty eligible patterns choose a maximal family with pairwise disjoint supports, of cardinality r. Their signed weights b_1,...,b_r all belong to theta+Z. For each subset of cardinality floor(r/2), the sum of b_j belongs to the same translate floor(r/2) theta+Z. All these sums are different: the difference of two equal sums on different subfamilies would be a nonzero signed pattern on the original atoms, since the supports are disjoint. They lie in [-X,X], because the total absolute atom weight used by the disjoint patterns is <=X. Thus binom(r,floor(r/2))<=2X+1. The central binomial coefficient is >=2^floor(r/2) (choose one member from each of floor(r/2) disjoint pairs), giving r<=R(X).

The union of the maximal family's supports is a hitting set of size <=s R(X) for every nonempty eligible pattern. To count all of them, select a coordinate in that hitting set and its sign; remove it from the pattern. The remaining support has size <=s-1, and its weight belongs to a translated unit lattice. The remaining atoms retain dissociation and total <=X. The inductive bound, uniform over the translate, is therefore F_{s-1}(X), so the count is <=1+2sR(X)F_{s-1}(X)<=3sR(X)F_{s-1}(X)=F_s(X). This proves (2). Finally 2X+1<=(X+1)^2 and log(X+1)>=log 2 give R(X)<=5 log(X+1)/log 2<8 log(X+1).

Notice that this counts signed patterns, not just distinct signed-sum values. The arbitrary translated lattice in the induction is essential.

## 2. Aggregating the sparse mass
Collision-freeness of the original center implies dissociation of every binary subsystem, so apply (2) to a_j=w_j/w_i for j!=i with X_i=N/w_i>=1. The number of external signed patterns of support <=S with weight an integer is at most f_S(X_i). Each pattern gives at most one overshoot q=-sum_j a_j v_j, and its contribution 2^(-support) is <=1. Hence the total mass L_{<=S} is <=sum_i f_S(X_i).

The ratio f_S(x)/x is nonincreasing for x>=d when S<=log(d+1), as its logarithmic derivative is
```
S/((x+1) log(x+1)) - 1/x <= 0.
```
Split X_i at d. The terms X_i<d contribute at most d f_S(d); the others contribute at most (f_S(d)/d)sum_i X_i. Since sum_i X_i=N sum_i 1/w_i>=d^2 by Cauchy-Schwarz, we get
```
L_{<=S} <= 2 f_S(d)/d sum_i X_i = 4 lambda H f_S(d)/d.
```
The exact residue identity from the earlier proof gives L>= (H-d)/2 and H>=d^2/(2 lambda). The long-support mass is at most E_{>S}2^(-S-1). Divide by H and multiply by two to obtain (1).

## 3. Asymptotics
For S=S_d, we have S<=log(d+1) for large d. As S!<=S^S and log(d+1)<=2 log d,
```
f_S(d) <= (24 (log d)^2/log log d)^S,
f_S(d)/d <= (24/log log d)^S.
```
The second follows from 2 S log log d<=log d. In particular f_S(d)/d=o(2^(-S)), and 2/d=o(2^(-S)). If N<=C 2^k, then lambda<=C since k<=d, and N+1>=2^d gives d=k+O_C(1). The first two terms of the bracket in (1) are eventually <=1/(2C). Rearranging yields E_{>S}>=d^2 2^S/(4C). Removing at most k certificate directions does not affect the asymptotic order. If instead E<=A d^2, the entire bracket is <=(2A+1)2^(-S) for large d, giving the second bound.

## 4. Finite diagnostics, scope, next target
[sims/shlyk_dissociated_sparse_agent47.py](../sims/shlyk_dissociated_sparse_agent47.py) exactly enumerates residue/support classes of signed patterns for dissociated integer sequences divided by integer moduli, computes the maximum number of disjoint nonempty supports by mask DP, and checks both the central-binomial inequality and pattern-count bound. Result: PASS dissociated-cases=846 residue-support-tests=85435 max-disjoint-matching=9. This is supplementary testing, not an assumption of the proof.

The unconditional bounds remain unchanged. The new necessary condition concerns single-overshoot alternative counts in any putative near-base-two family, including non-clean fibers. The next decisive question is whether high exact convexity index enforces a combinatorial upper bound on this count; ordinary dissociation alone does not. Independent review and scoped novelty verification remain pending.
