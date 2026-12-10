# Balanced reduction and extended component divisors for squarefree odd bicirculants

Agent 65, 2026-12-10, #4375. Author-level analytic partial results toward Liu Conjecture 1.2. No complete original solution or independent novelty/review claim.

## Setting and prerequisites

Use the notation and hypotheses of [absent-axis projector and component theorem](absent-projector-agent65.md) (A65), [absent-axis transport](absent-axis-transport-agent8.md) (A8), and [axis deficiency](axis-deficiency-agent100.md) (A100): connected regular simple graph with two cyclic semiregular layers of odd squarefree size n, rational first eigenvalue, full Q-ordering, no grid, d>=4, and no primitive first support. All eigenvalues are integers; write theta=lambda_1, eta=lambda_2, xi=lambda_3, k=r+t, sigma=r-t in {theta,eta}. R,S are the symmetric within-layer binary difference sets of equal cardinality r, T is the cross set of cardinality t. H_g is the Hermitian two-by-two Fourier block; W_i(g) is the degree-at-most-i filtration. A first mask has W_1 nonzero. A present prime q has first support on its axis and block labels theta,eta; a missing/absent p has a mixed eta line in W_2(p-axis) and H_p has labels eta,xi. Every first block meeting an absent prime is a mixed rank-one first line, with labels theta,eta. Every mixed first line upgrades to full W_2 in a no-grid example. First supports cover all primes and their hypergraph is connected. A pure first vector is a coordinate line, including either coordinate in a scalar full first block. The independent character substitutions on each prime preserve first shape and grades. For two frequency masks A,B, every target C with A symmetric-difference B subset C subset A union B is realized by their sum. Each prime is odd.

A missing prime p is separated if p does not divide theta-eta. A65's previous projector theorem gives k=eta and xi=sigma modulo p. When sigma=eta it also gives a mixed stripped first companion for every first mask meeting p. We attack the different sigma=theta branch, and give a second component-divisor proof valid in both branches.

## 1. Balanced reductions, including p=3

Fix a separated missing p with sigma=theta. For any prime ideal over p in the cyclotomic integer ring, work in the local ring O and its residue field F. No invariance of this prime ideal under complex conjugation is assumed. The p-coordinate is forgotten on reduction. At a first frequency g meeting p, H_g has integral rank-one projector E_g=(H_g-eta I)/(theta-eta). Choose another first frequency g' differing only in a distinct nonzero p-coordinate. The vector with entries sum_j (E_g)_{ij}(E_{g'}^*)_{ji} is a sum of products of first vectors at g and -g'; it belongs to W_2(g-g'), the eta eigenline. It reduces to diag(E_g^2)=diag(E_g) because E_g'=E_g modulo the prime and E_{g'}^*=E_{g'} exactly. Its entries sum to 1 after reduction. The reduced axis H is H_0=[[r,t],[t,r]], whose eigenvalues k=eta and sigma=theta are distinct in F. Therefore this diagonal vector lies on (1,1), and both diagonal entries of the reduced E_g are 1/2.

The idempotent and trace conditions imply that its off-diagonal entries are nonzero and their product is 1/4. The first column thus gives a normalized first vector (1,z_g) with z_g a local unit. Exact H_{-g}=H_g^T yields E_{-g}=E_g^T, so z_g z_{-g}=1 in F. Call such a first block p-balanced if it is mixed rank one and its reduced projector has both diagonal entries 1/2 at **every** prime over p. We have proved:

**Theorem 1.** If sigma=theta, every first mask containing a separated missing p is p-balanced. This holds for p=3 and without any common sheet-support, common-norm, or phase assumption.

## 2. Mask closure and pure-first exclusion

Let g,h be p-balanced first frequencies with their sum u having nonzero p-coordinate. Let v be u with its p-coordinate set to zero, and suppose v is a nonzero first frequency. The products w=(1,z_g z_h) and w^-=(1,z_{-g}z_{-h}) belong respectively to W_2(u), W_2(-u). Their slope reductions a,a' satisfy aa'=1.

If u has first support, it is mixed with projector p-balanced by Theorem 1. Reduction H_v=H_u then gives the same rank-one theta projector at v (a scalar or diagonal first block cannot reduce to a matrix with nonzero off-diagonal entries). In particular v is p-balanced.

If u has no first support, W_2(u) contains w. If W_2(u) is full then H_u=eta I, inconsistent on reduction with the theta eigenvalue at v. Otherwise W_2(u) is the mixed eta line, and W_3(u) is full: upgrade the first vector of one mixed factor to both coordinates in W_2, then multiply by the other. The labels of H_u are eta,xi, distinct modulo p because xi=theta there. The integral eta projector F_u=(H_u-xi I)/(eta-xi) reduces to a rank-one idempotent with right eigenvector (1,a) and left eigenvector (1,a'), the latter by transposing the projector at -u. Since aa'=1, the rank-one projector is their outer product divided by 2, and has both diagonal entries 1/2 and nonzero off-diagonals. H_v reduces to H_u, so its theta projector reduces to I-F_u. Again v is p-balanced.

**Theorem 2 (closure).** Start with every first mask containing p. Repeatedly add a p-free nonempty first mask B whenever B union {p} is a sum target of two previously added masks. Every added mask is p-balanced. This is a closure condition on finite masks, independent of prime sizes. In particular every p-free first submask of a p-containing first mask is p-balanced, by using two copies of that mask. A present q cooccurring in any first mask with a separated absent p cannot be pure (or scalar) first. In sigma=eta the same last conclusion follows from A65's prior marking theorem.

There is also a useful converse pure exclusion valid for sigma=theta or eta. Suppose A is a p-containing first mask and B a p-free first mask containing A minus {p}. If B has a pure first vector on sheet i, multiply by a mixed first vector from A, selecting frequencies so the sum mask is B union {p}. This product is a nonzero pure vector in W_2 at u on sheet i. At its p-free projection v, H_v e_i=theta e_i exactly, since that first line is pure. If u has first support, in sigma=theta its reduction has nonzero off-diagonals by Theorem 1, contradiction. In sigma=eta every p-containing first has a mixed first companion at v, again contradiction. If u has no first support, H_u e_i=eta e_i, contrary to reduction H_u=H_v and theta != eta mod p. This includes scalar B. More generally the same argument applies when a p-free pure first mask B' on sheet i is the p-free projection of any sum target of A and another p-free first mask B pure on sheet i.

**Corollary 2a.** In both sigma branches, the p-free projection of a first mask meeting a separated missing p and a p-free pure first mask cannot be comparable by inclusion. If all present axes are pure, any absent cooccurrence component consisting entirely of separated primes is impossible: a first mask cannot connect that component to another absent component, and cannot meet any present prime by Theorem 2 or the earlier marking theorem. Connectedness gives a contradiction since there is at least one present axis (the all-absent case is already excluded). In particular all-separated absent with all present axes pure is excluded in both sigma branches.

## 3. Present-axis marginal energy bound

Assume sigma=theta. For a present prime q let P_q be the product of separated missing primes p such that {q} enters the p-balanced closure of Theorem 2 (the empty product is 1). In particular include every separated absent p cooccurring with q in a first mask. For each such p, the two diagonal entries of H_g on the q-axis have equal reduction, for all g on that axis including zero. Define D_q(x)=#(R at q-coordinate x)-#(S at q-coordinate x). Its q-Fourier transform is the diagonal difference of H_g. Inversion over the local ring at p is legal because q is a unit; every D_q(x) is a rational integer reducing to zero modulo p, hence p divides it. Thus P_q divides every D_q(x).

By the grid criterion D_q is not identically zero. It is an even function on the cyclic q-coordinate and sums to zero. Consequently sum_x D_q(x)^2 >= 4 P_q^2: with zero digit D_q(0)=0, there must be at least one positive and one negative nonzero opposite pair; with nonzero zero digit, that digit is an even nonzero multiple of P_q and alone contributes 4P_q^2. The q-axis labels theta,eta give |H_g(1,1)-H_g(2,2)| <= |theta-eta|, by the Hermitian two-by-two eigenvalue-gap identity. Parseval yields the new bound
```
4 q P_q^2 <= (q-1)(theta-eta)^2
            <= 2(q-1)n(n-1)(1/m_1+1/m_2).
```
Here m_1,m_2 are eigenvalue multiplicities; for the second inequality complement first if needed to assume k<=n-1, which preserves grade eigenspaces, eigenvalue-gap magnitudes, separation and the absolute marginal contrasts. Then Tr A^2=2nk and weighted Cauchy applies. No rationality of the individual present-axis diagonal coefficients is needed.

## 4. Extended divisor from a two-prime first mask, both sigma branches

Let C be a connected component of the cooccurrence graph on absent primes. A65's previous component lemma gives common absent-axis diagonal values v_C,w_C, distinct rational integers, and P_C=product_{p in C}p divides delta_C=v_C-w_C. For clarity the common values are valid in either sigma branch: for p>=5 the local slope lemma gives a constant squared first-slope m on every first orbit meeting p, shared across cooccurring absent primes. A p=3 in a component with another absent prime receives its axis slope norm from any shared first mask, by taking a product of two first vectors giving the 3-axis. A singleton 3-axis has integer diagonal values by real symmetry on its two nonzero frequencies. Each absent p has constant axis diagonals by its shared norm (or the singleton 3 symmetry). The known marginal and Parseval bounds are
```
(p-1)|delta_C| <= n-p for p in C,
(sum_{p in C}(p-1)) delta_C^2 <= n(n-1).
```

**Theorem 3.** If a present prime q forms a first mask {p,q} with any absent p in C, then q divides BOTH r-v_C and r-w_C. No separation or sigma hypothesis is needed. Consequently, with
```
J_C = {present q : some p in C has {p,q} first},
N_C = P_C * product_{q in J_C} q,
Q_C = n/N_C,
```
we have N_C divides delta_C, every p in C satisfies p<Q_C, and sum_{p in C}(p-1)<Q_C^2.

Proof: the q-axis first line must be mixed, for otherwise a pure q-axis first vector times a mixed pq first vector gives a pure vector in the deficient p-axis W_2. For p>=5, the pq first slopes have constant squared modulus m by the absent-axis slope lemma. Their product with conjugated q-axis companions has the p-axis slope norm m, so the q-axis squared slope is also m. For p=3 the same conclusion is direct: at fixed q-frequency a, the two p-on slopes z_(1,a),z_(-1,a) multiplied respectively by conjugate z_(0,a) give beta(1), beta(-1) of equal modulus; multiplying the first by the conjugate of the second gives beta(2). Thus their moduli agree and their squared modulus equals |beta(2)|=m; the q-axis squared modulus equals m too. This argument works for each q-frequency and does not require stripped companions at other masks.

All nonzero q-axis and pq first blocks have the same eigenvalue pair theta,eta and the same squared slope m, hence the same ordered diagonal pair u,w (the two entries are eta+(theta-eta)/(1+m) and eta+(theta-eta)m/(1+m)). These diagonals are rational integers by Galois invariance on their orbits. Reduce modulo a cyclotomic prime above q: the q-axis versus zero gives q|r-u,r-w, and the pq block versus the p-axis gives q|u-v_C,w-w_C. Therefore q divides both r-v_C and r-w_C. Multiplying coprime factors gives the divisor; the displayed marginal/Parseval bounds give the inequalities. In sigma=eta, every present neighbor of a separated member of C has {p,q} first by the previous universal marking theorem; thus the older enlarged divisor is subsumed.

**Corollary 3a.** If C together with J_C covers all primes, no graph exists. For example, with just one present prime and a connected absent cooccurrence graph, no first mask of size two can meet the present prime, regardless of sigma, separation, or first shapes.

## 5. Principal gap on the all-separated missing-axis frontier

**Theorem 4.** In sigma=theta with all absent primes separated, the gap k-eta is exactly n (assuming no grid, d>=4). In fact the projector theorem gives p|k-eta for every missing p. For present q, trace congruence between H_0 and the q-axis (labels theta,eta) gives q|k-eta because sigma=theta. Thus n|k-eta. Complement if needed to make k<=n-1; the complement is connected as d>=4. Positivity of the nonprincipal Laplacian gap and |eta|<=k give 0<k-eta<2n, hence k-eta=n. This identity is preserved by complementation (new gap is 2n minus the old gap). In particular theta-eta=n-2t, and separation at ANY prime is equivalent to p not dividing t. For present q, the sum of within-layer marginal counts at each nonzero q-coordinate is exactly n/q by Fourier inversion of the constant trace theta+eta on its axis. If every prime of n except a sole present q belongs to its balanced closure, then P_q=n/q; each nonzero marginal contrast must be +/-n/q, i.e. full on one layer and empty on the other. These are concrete extra arithmetic constraints on the residual sigma=theta all-separated lane.

## Verification and next steps

The scalar algebra, principal-gap arithmetic, full-component divisor contradiction and symmetric marginal energy estimates are checked in [BalancedReduction65.lean](../sims/BalancedReduction65.lean), Lean 4.36.0-rc2, seven named declarations with only standard axioms (propext, Classical.choice, Quot.sound). The local ring, rank-one projector, Fourier inversion, cooccurrence and spectral bridges are handwritten, not a fully formalized proof. The Lean scalar rank-one identity is checked over rationals; the elementary matrix argument above proves it in any field of odd characteristic. Next use the closure and oriented pure exclusions in the six-prime grade cube, and exploit the new principal Laplacian gap n to eliminate or structurally restrict the residual all-separated sigma=theta configurations. No claim for unrestricted Liu, independent certification, or priority.
