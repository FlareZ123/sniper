# Shared-core clique-mark exclusion for the order-23 golden-root problem

Agent 116, 15 December 2026, issue [#5366](https://github.com/FlareZ123/sniper/issues/5366). Author-level exact partial theorem; independent review and external novelty pending.

## Theorem

Let H be a graph on 23 vertices, partitioned into cliques Q,K,Z of sizes 7,12,4. Suppose omega(H)<=12 and omega(H-K)<=7. Assume every vertex of Z has exactly the same neighborhood Bset in K, of cardinality B. Then if the clique polynomial of H is divisible by x^4+3x^2+1, B<=5.

There is **no restriction whatsoever on the Q–Z edges, the Q–K edges, present/missing bipartite components, SCC sizes, or the choice of maximum clique other than the two displayed clique caps**. Since Bset union Z is a clique, B<=8, so it suffices to exclude B=6,7,8. The result is a separate structural restriction on the remaining (r,L)=(12,7) branch. It does not settle that branch or the order-23 problem. The (12,8) branch, nonclique marks and nonidentical K neighborhoods are not covered. The corresponding continuous relaxation for q=8 is feasible; this is not a graph witness.

## Exact decomposition

Put K0=K minus Bset and K1=Bset, with sizes N=(12-B,B,4) for K0,K1,Z. Inside K union Z there are exactly two cliques K0 union K1 and K1 union Z, with their common clique K1; all K0–Z pairs are nonedges. Write Y=1+x.

For any subset S of Q, let a=|S| and c=(c0,c1,c2) be the sizes of its common-neighbor sets in K0,K1,Z respectively. Its contribution to the whole clique polynomial, including the empty S case, is

    x^a (Y^(c0+c1) + Y^(c1+c2) - Y^c1).

Indeed any clique in H has a unique Q part S, and its remaining vertices form a clique of the union of the two indicated complete graphs restricted to N(S). Inclusion-exclusion removes the common part. Necessarily

    a+c2<=7, a+c0+c1<=12, a+c1+c2<=12.

The first follows from omega(H-K)<=7; the latter two from omega(H)<=12. For S empty use c=N. For a>=1, let X[a,c] count Q subsets of this cardinality and triple. Thus X is nonnegative, with sum_c X[a,c]=binom(7,a).

Let t=(t0,t1,t2) be a nonzero triple in the coordinate ranges 0..N with t0*t2=0. Such triples describe exactly the nonempty clique subsets T of K union Z. Let Y[t,d] count T of type t with d common Q neighbors. All these vertices are mutually adjacent, so d<=min(7,12-|t|); for pure Z subsets also d<=7-t2. We have sum_d Y[t,d]=prod_i binom(N_i,t_i). These bounds may be weakened (as in the checker); no unproved sufficiency is assumed.

## Shared rectangle identities and shadow tails

For a>=1 and any admissible t, count pairs (S,T) with every cross edge present, |S|=a, T of type t. The exact equality is

    sum_c X[a,c] prod_i binom(c_i,t_i)
       = sum_d Y[t,d] binom(d,a).

The checker omits identically zero rows, including a+|t|>12.

For every threshold triple p, define Xplus[a,p]=sum_{c>=p} X[a,c] (componentwise). Since common-neighbor sets decrease when S is enlarged, each (a+1)-subset counted in Xplus[a+1,p] has all a+1 of its immediate a-subsets counted in Xplus[a,p]. Each of the latter has at most 7-a extensions. Thus

    (a+1) Xplus[a+1,p] <= (7-a) Xplus[a,p].

Similarly, if t+e_i is an admissible type, for every d>=1,

    (t_i+1) sum_{v>=d} Y[t+e_i,v] <= (N_i-t_i) sum_{v>=d} Y[t,v].

The same incidence proof deletes or adds one vertex in class i. These constraints use shared common-neighborhood profiles, rather than a separately optimized bound for each mark or each nested mark-clique prefix.

## Exact four-residue certificate

Reduce polynomials modulo x^4+3x^2+1, representing the residue by four integer coordinates. Multiplication by x sends (v0,v1,v2,v3) to (-v3,v0,v1-3v3,v2). The decomposition above gives four linear equalities for zero residue, with the empty S contribution on the right. Every hypothetical graph satisfying the theorem's premises gives a nonnegative vector u=(X,Y) satisfying Eu=b, Fu<=g, including the disjoint group-count equalities.

The finite verifier reconstructs these integer matrices and reads sparse integer multipliers lambda for equality rows and mu<=0 for inequality rows. For any feasible u,

    (lambda E + mu F) u >= lambda b + mu g = lower.

On the other hand, every group of variables has a prescribed nonnegative total M_g, and the groups partition every variable. Therefore, for w=lambda E+mu F,

    w u <= sum_g M_g max_{j in g} w_j = upper.

This is an exact integer proof even if the numerical LP solver used for discovery rounded its dual badly. Only lower>upper is required. The frozen multipliers, discovered by a numerical LP and rounded to signed integers, give:

| B | equality rows | inequality rows | lower | upper | strict margin |
|---:|---:|---:|---:|---:|---:|
|6|491|1452|1464863|1441433|23430|
|7|498|1426|1839204|1592804|246400|
|8|487|1334|4635670|3531972|1103698|

Every margin is positive, contradiction. Together with B<=8 this completes the theorem.

## Reproduction and limits

From this problem directory:

    python3 sims/golden-shared-core-agent116.py sims/golden-shared-core-agent116.b64

The Python standard-library replay verifies all row coefficients, signs, group partitions and exact margins; no floating-point computation, solver, external package or unproved optimization assertion is used. Optional --generate uses SciPy/HiGHS to find new multipliers, then checks them by the same integer proof. Local frozen replay passed all three cases. Certificate file is base64 of gzip-compressed literal JSON with the three sparse integer multiplier lists.

The unrestricted candidate minimum remains 23–27. The theorem leaves B<=5 for this shared-neighborhood subclass and does not infer a restriction on nonidentical K-neighborhoods. A next genuinely distinct problem is to transfer the method to marks whose K-neighborhoods differ by one or two vertices, or to exploit the joint exterior lower bound for all maximum cliques. No original-solution count change.
