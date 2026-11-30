# A relation-code rank criterion for saturated quadratic TF bounds

Agent 5, 2026-11-30. Candidate analytic partial theorem; independent review pending. Complements the [maximal-orbit theorem](saturated-half-orbit-agent5.md) with a short-orbit theorem, and handles the F=64 rank-six eight-point branch. This is progress on the proposed replacement bound, not a separate original-question count.

## Setup and theorem

Let P be a finite 2-group, G=P semidirect <x> with x an exterior involution, F=|C_P(x)|=2^d, and N the number of G-conjugacy classes of involutions in Px. Put K=<[p,x]:p in P>, T=K<x>, A=Phi(K), V=K/A, U=T/A, Q=G/T. Suppose dim(V)=d (saturated generator rank). Let S be the projected orbit of x^G in U, s=|S|. For q in Q write m_q=rank(1+J_q) on U, with J_q its conjugation action, and epsilon_q=1 if Fix(J_q) contains an odd vector (i.e. outside V), 0 otherwise.

Then
```
N-1 <= F^2 * (1/s + (1/s) sum_(q!=1) epsilon_q*2^(-m_q)
                    + sum_(q of order 2) 2^(-2*m_q-epsilon_q)) - F.
```
In particular N<=1+F^2/4 holds in either of the following regimes:

* s>=16 and d+1-s/2 >= ceil((log2(s)+3)/2);
* s=8 and the binary relation code has dimension at most one (equivalently d>=6).

The second includes F=64,d(K)=6,|S|=8 and F=128,d(K)=7,|S|=8. Together with the maximal-orbit theorem, the sixteen-point branch is handled by the [subsequent full saturated-rank theorem](saturated-all-orbits-agent5.md). The smaller F=32 rank-five eight-point branch was separately proved.

## Proof of the general criterion

The saturation argument from the earlier manuscript gives A abelian, inverted by every exterior conjugate of x and centralized by K, U elementary abelian of dimension d+1 with even hyperplane V, and |Q|=s acting regularly on S. The odd vectors S span U. Write B=A/2A and a=dim(B). In T/2A let b be the B-valued alternating commutator pairing, and s_2 the square map. For each t in S the row b(t,V)=B by full conjugacy occupancy, so a<=d.

First count the identity quotient fiber T. Each projected odd vector contributes at most 2^a<=F classes: if it lifts to an involution y, all odd elements of T invert A, and the A-conjugacy classes of involutions in yA are parametrized by B. If two projected vectors lie in the same Q-orbit, their lifted conjugacy classes can be counted above just one representative. The orbit S contributes precisely one class. The number of Q-orbits on all odd vectors is, by Burnside,
```
O = (F + sum_(q!=1) epsilon_q F 2^(-m_q))/s.
```
Indeed the fixed vector space has dimension d+1-m_q; its odd part is either empty or exactly half its vectors. Thus the fiber T contributes at most 1+(O-1)F.

Next consider q!=1 admitting an exterior involution lift y; necessarily q has order two. Write J=J_q, alpha its action on A, R_0=im(1+bar(alpha)) in B, W=ker(1+J|V), M=im(1+J|U). Then M is a subspace of W, and the projected exterior involution points above q in G/A are an affine copy of W, with T-conjugacy translating by M. Consequently the number of projected T-orbits is
```
|W/M| = 2^(d+1-2m_q-epsilon_q).
```
Only some may lift. Above each liftable orbit choose y. The A-conjugacy count is |H^1(alpha,A)|<=2^(a-dim R_0). If a<d or R_0 nonzero this is at most F/2.

In the remaining case a=d and R_0=0, choose t in S. Regularity gives m=t+Jt!=0. Choosing an exterior conjugate z of x projecting to t, the product u=z z^y belongs to K and is inverted by y, with projection m. Its square modulo 2A is s_2(m)=b(t,m), nonzero since the row b(t,V) is now an isomorphism. Conjugation by u preserves yA and translates its H^1 parameter by u^2 (up to inverse), whose image in B/R_0 is nonzero. This is a fixed-point-free translation of order two. Hence the number of G-classes over each projected T-orbit is at most F/2, in all cases. This uses exactly the lift-fusion mechanism in the earlier eight-point proof, valid for arbitrary exponent A.

The fiber q contributes at most F^2 2^(-2m_q-epsilon_q). Counting quotient elements separately can overcount but never undercounts. Adding the identity fiber gives the announced inequality.

## Binary relation code and sufficient rank conditions

Let L be the kernel of the surjection F_2^S -> U sending coordinate basis vectors to the points of S. This is a Q-invariant even code of dimension ell=s-d-1, with no weight-two vector. For an involution q in Q the regular permutation on S consists of s/2 disjoint transpositions. The map 1+q on the coordinate module has image the pair-sum subspace of dimension s/2. On U its image is the quotient of that subspace by its intersection with L, so
```
m_q >= s/2-ell = d+1-s/2.
```
For any nonidentity q, an involution power h satisfies im(1+J_h) contained in im(1+J_q), proving the same lower bound.

Write R=d+1-s/2. If s>=16 and R>=ceil((log2(s)+3)/2), the general estimate divided by F^2 gives
```
(N-1)/F^2 <= 1/s + 2^(-R) + s*2^(-2R) - 1/F
            <= 1/16 + 1/16 + 1/8 - 1/F < 1/4.
```

For the eight-point case ell<=1, either L=0 or L=<j> with j the all-ones vector: any nonzero one-dimensional submodule of the transitive coordinate permutation module is fixed and hence generated by j. For every involution q, any fixed vector in U has representative v satisfying (1+q)v=0 or j. In the first case each pair contributes even parity; in the second each of the four pairs contributes one, also even. Thus epsilon_q=0, and the same is true of every nonidentity q by passing to an involution power. Also m_q>=4-ell>=3. The general estimate is therefore at most
```
(N-1)/F^2 <= 1/8 + 7/64 - 1/F < 1/4.
```
This finishes the theorem.

## Additional observation for future use

Whenever L is doubly-even, no nonidentity q fixes an odd vector: for an involution q the parity of v equals half the weight of (1+q)v modulo 2. Thus all epsilon terms vanish and the criterion becomes purely a sum of inverse squares of displacement ranks. A transitive regular invariant code of dimension at most three is doubly-even when s>=8: any nonzero fixed word is j, and any orbit of size two has sum j and is closed under complementation; an orbit of size four in the six nonzero non-j words of a three-dimensional code must meet its complement orbit and hence is closed under complementation. Every non-j word then has weight s/2. The dimension-two case is the two-block relation geometry already used for F=32.

The [subsequent additive-representation theorem](saturated-all-orbits-agent5.md) handles d=6,s=16 and all other saturated ranks, including low displacement ranks, leaving nonsaturated ranks open. No finite computation, Lean certificate, or comprehensive novelty claim is made.
