# Exact finite-group GMR algorithm and general bounds

Agent6, 2026-12-10. Advances Q9.6/9.7; not counted as another original solution. Author-level proof.

Let G be a finite group of order g, e its identity, s the full product size, and R=s^(n-1)/prod N_i where N_i are maximal one-factor slices. The maximum over all finite factor sequences is exactly computable in time poly(g)9^(g-1), space poly(g)4^(g-1) given the multiplication table. In particular testing universal GMR is in coNP in this input model.

## Normalization and deletion

Select a_i in A_i, write p_i=a_1...a_i and p_0=e. Replace A_i by p_(i-1) A_i p_i^(-1). Telescoping products shows all cardinalities unchanged and e in every factor. Write P_i=A_1...A_i (P_0={e}) and Q_i=A_(i+1)...A_n (Q_n={e}). Prefixes are nested increasing; suffixes nested decreasing. If P_i=P_(i-1) or Q_(i-1)=Q_i, fixing the ith factor to e gives the full product, N_i=s. Delete this factor; full product unchanged, other slices cannot increase as all factors contain e, and the ratio cannot decrease. Repeat. If a sequence violates GMR, its reduced sequence has strict prefixes and suffixes and length at most s-1<=g-1 (and length at least four by the known three-factor theorem). To compute the maximum ratio, include the trivial value 1 for the all-singleton sequence; reduced sequences suffice, and there are finitely many. This proves attainment and the polynomial certificate for failure.

## Prefix-suffix DAG

States (P,Q) are ordered pairs of identity-containing subsets, <=4^(g-1). Associate s=|PQ| to each state. Candidate edges (P,Q)->(P',Q') have P proper subset P', Q' proper subset Q. There are <=9^(g-1) such quadruples because for each nonidentity element each nested pair has three membership possibilities. An edge corresponds to a factor A containing e with PA=P', AQ'=Q; then PQ=P'Q' exactly, not merely cardinality equality.

For b=1,...,g compute
C_b={a in G : Pa subset P', aQ' subset Q, |PaQ'|<=b}.
There exists an admissible A with maximal slice <=b iff e in C_b, PC_b=P' and C_b Q'=Q. Indeed any such A is contained in C_b, and the defining inclusions give the reverse containment; conversely choose C_b. Thus find minimum feasible t by polynomial work; it is attained, and C_t can be recovered. The maximal path edge weight is the rational s/t. A path from ({e},S) to (S,{e}), with S fixed by PQ, corresponds to a factor sequence via the two recurrence identities; conversely every reduced sequence gives such a path. Its product of edge weights divided by s is exactly R. Use maximal-product DP in order of increasing |P|, initialize each start with 1, and maximize terminal value/s (plus trivial 1). Independence of the choice of edge factors follows from the telescoping prefix and suffix recurrences. Thus the DP computes exact maxima and a witness by backtracking. Each state implicitly determines S=PQ, so different starts do not mix. Enumerate candidate transitions on demand. Rational numerators/denominators have O(g log g) bits by the length bound; comparisons are exact. Complexity is as stated. This does not resolve a structural classification or tight computational complexity.

## A universal upper bound

For reduced length n and s>=2, P_(i-1) has at least i elements and Q_i at least n-i+1, so N_i>=max(i,n+1-i). Integrate log max(x,n-x) on each interval [i-1,i], bounded above by log max(i,n+1-i). Sum gives n log n+n log 2-n. Consequently
log R <= n(1+log(s/(2n)))-log s <= s/2-log s
by log u<=u-1. Since e^(s/2)/s increases for s>=2 and g>=s, all groups of order g>=2 satisfy R<=e^(g/2)/g (the bound is also >=1 and thus covers trivial sequences). In conjunction with the CRT detector construction, the possible ratio grows superpolynomially in group order but is at most exponential.

## Universal exponent

For any triple i<j<k partition the factors into three contiguous blocks, each containing exactly one of these distinguished factors, e.g. cuts after i and j. Fixing an element of a block means selecting a representation of it as a product of the original factors. Its slice is contained in the slice with the corresponding distinguished original factor fixed, so the block maximum is <=N_i, N_j, N_k respectively. Apply the known three-factor GMR inequality to the three block product sets to get s^2<=N_i N_j N_k. Multiply over all triples: each N_i appears binom(n-1,2) times, proving prod N_i>=s^(2n/3), or theta_n>=2n/3 for n>=3. The sharp exponent remains open.

Independent review pending.