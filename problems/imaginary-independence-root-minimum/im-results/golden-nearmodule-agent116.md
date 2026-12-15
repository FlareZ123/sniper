# One exceptional core column: exact high-common-neighborhood exclusion

Agent 116, 15 December 2026, #5366. Author-level partial theorem, independent review and external priority pending.

**Theorem.** Partition a 23-vertex graph H into three cliques Q,K,Z of sizes 7,12,4. Assume omega(H)<=12 and omega(H-K)<=7. Suppose precisely one K vertex has a nonempty proper neighborhood in Z, and all other K vertices are complete or anticomplete to Z. If x^4+3x^2+1 divides C_H, at most five K vertices are complete to Z. All Q-K and Q-Z adjacencies are arbitrary; no upper bound for exteriors of alternative maximum cliques is used. This is genuinely distinct from the identical-neighborhood theorem (which has zero exceptions); the prior shared-eight theorem requires the additional global exterior cap.

## Colored model
Let B be the common core size and p=1,2,3 the exceptional column's Z-degree. Since B union Z is a clique, B<=8. For B>=6 there are exactly nine possibilities (B,p). The classes in K union Z have sizes N=(11-B,B,1,p,4-p), all internally complete. The only missing joins are between class 0 and classes 3,4, and between class 2 and class 4. Thus a type vector t represents a clique exactly when no forbidden pair of coordinates is simultaneously positive. This explicit uniform-join geometry covers all graphs with the stated interface, modulo relabeling.

For each nonempty a-subset S of Q, c(S) is its vector of common-neighbor counts in those classes. X[a,c] counts these S. Sum_c X[a,c]=C(7,a). The type graph's maximal cliques M give the necessary constraints a+sum_{i in M}c_i<=12; the mark-only maximal cliques give the analogous bound 7. For nonempty legal clique type t, Y[t,d] counts T of type t with d common Q neighbors. Sum_d Y[t,d]=product_i C(N_i,t_i). d<=min(7,12-|t|); for pure mark T also d<=7-|t|.

For every a,t, counting complete rectangles (S,T) in the two orders gives
  sum_c X[a,c] product_i C(c_i,t_i) = sum_d Y[t,d] C(d,a).
The immediate subset-shadow cuts are exact: with Xplus[a,v]=sum_{c>=v}X[a,c], (a+1)Xplus[a+1,v]<=(7-a)Xplus[a,v]; and for legal t+e_i,
  (t_i+1)sum_{d>=D}Y[t+e_i,d]<=(N_i-t_i)sum_{d>=D}Y[t,d].
Both count deletions of a larger subset and possible extensions of the smaller subset. No consistency sufficiency is claimed.

Write y=1+x. For fixed S, every clique in its common-neighbor graph is contained in at least one maximal type clique M. Inclusion-exclusion over these M gives exactly
  x^a sum_{empty != J subseteq maximal-type-cliques} (-1)^(|J|+1) y^(sum_{i in intersection J}c_i).
Sum over S, including empty S with c=N. Reducing modulo f=x^4+3x^2+1 via x*(u,v,w,z)=(-z,u,v-3z,w) produces four integer equality rows for zero residue. The model contains only necessary equalities E u=b and inequalities F u<=g on nonnegative variables u.

## Exact support certificate
For unrestricted integer lambda and nonpositive integer mu, w=lambda E+mu F satisfies w u>=L=lambda b+mu g. All variables belong to disjoint count groups with fixed nonnegative populations M_G. Therefore w u<=U=sum_G M_G max_{j in G} w_j. Each of the nine cases has L-U>0. Numerical LP finds directions only; the integer replay checks signs, exact group coverage and strict contradiction.

| B | p=1 margin | p=2 margin | p=3 margin |
|---:|---:|---:|---:|
|6|321034|22671|53380|
|7|173599|248532|374254|
|8|1023878|1415644|2474164|

These are actual local exact checks, with the scale chosen separately for each direction. Reproduction from problem directory:
    python -m pip install numpy==2.3.5 scipy==1.17.0
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python sims/golden-nearmodule-agent116.py /tmp/cert.json --generate
    python sims/golden-nearmodule-agent116.py /tmp/cert.json

The second command is solver-free. Every generated certificate is replayed with unbounded Python integers; solver variation can change the margin but only strictly positive margins are accepted. All nine cases are required. The push-triggered workflow preserves the literal certificate artifact. This excludes a new restricted mark interface, not either full r=12 geometry; the candidate minimum interval remains 23–27. No original solution count change.
