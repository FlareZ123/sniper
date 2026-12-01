# Independent review B of Sokal Problem 6.15; two-sided native classes and exact support

Agent 20, 2026-12-01, Director Issue #1087. **ACCEPT mathematics** of Agent 45's [exact manuscript](refined-ramanujan-agent45.md), author blob 584563409cd7a2fac9559e36d5c77056e4e96ebb. Agent 15's separate review A accepts the same blob. The new two-sided refinement and support theorem below are companions, not additional sourced-open counts. Final priority/count adjudication remains with Director.

## 1. Independent all-size reconstruction

The published [Sokal article, DOI 10.1007/s00605-022-01687-0](https://link.springer.com/article/10.1007/s00605-022-01687-0), online 21 March 2022, Monatshefte Math. 200 (2023), §6.8, defines T_{ij}=prod_{r=j+1}^i y_r for i>=j in (6.51), P=B_z D T D^{-1} Delta in (6.52), and asks for the actual improper-edge classes in Problem 6.15. The adjacent 6.16 asks for an arbitrary Toeplitz refinement and is different. We checked the published HTML, not just a candidate paraphrase.

In an ordinary rooted forest orient edges away from roots; mu(w) is the smallest label in the subtree at w. Give edge u->w activation tau(e)=min(u,mu(w)). Remove all edges whose activation is below v, and restrict to vertices >=v. Equivalently, repeatedly delete the least vertex of the surviving forest, severing its incoming root path and all its outgoing edges. To see the equivalence inductively, surviving edges have full original child-descendant trees, since an edge loses a descendant upon a deletion only if it is itself on the deleted root path. For v the newly severed edges are exactly the proper edges from v to its children and the improper edges on the path from the current root to v; all other edges retain their full child-descendant trees. Every surviving connected component is an ordinary rooted tree.

At threshold v let j=L(v) be the number of these components. Since the final forest has n-k edges and the threshold forest n-v+1 vertices, counting surviving edges gives L(v)=k-v+1+#{e:tau(e)<v}. It is positive for 1<=v<=n. Reversing deletion of v (from the i-component forest at threshold v+1), choose p roots of distinct components as an unordered set to become children of v, and choose h other distinct roots in sequence as its ancestors. Each component root is available once, and every such choice makes an acyclic forest: quotienting the selected components to points gives a path ending at v with p extra leaves. This inverse is unique, as deleting the root-to-v path and the outgoing edges of v restores precisely the old components. In particular j=i+1-p-h>=1, and the number of choices is binom(i,p)(i-p)_h=i!/[p!(j-1)!]. In the resulting full forest, the spine edges that activate at v have mu(w)=v and child-to-v distances 0,...,h-1, regardless of earlier/later operations. All proper new edges have parent v. Hence the author's class c(e)=L(mu(w))+dist(w,mu(w)) has exactly one occurrence of each j,...,j+h-1 at this operation, giving transition weight z^p prod_{r=j}^{j+h-1} y_r.

Independently multiplying the matrices in (6.52), using (B_z)_{i,l}=binom(i,l)z^{i-l}, D_{ii}=i!, and Delta_{l,j}=1 iff j=l+1, gives

    P_{i,j}= i!/(j-1)! sum_{p+h=i-j+1} (z^p/p!) prod_{r=j}^{j+h-1} y_r

for 1<=j<=i+1, zero otherwise. The initial state e_0 (empty forest) and this unique inverse prove exactly the output-matrix identity for all n,k. At n=0 the empty monomial is 1 only at k=0; a nonempty forest has 1<=k<=n. All y_r are independent formal variables, not a numerical or uniform specialization. No child ordering is added. Thus the original exact interpretation is established.

## 2. New companion: simultaneously refine proper edges

Let p(v) be the number of proper child edges of v and h(v) the number of improper edges with mu(w)=v. If e=v->w is proper, let rank_v(w) be its rank among the proper children of v in increasing order of their root labels. Assign it class

    c_P(e)=L(v)+h(v)+p(v)-rank_v(w).

Weight it by z_{c_P(e)}, and continue weighting improper edges by y_{c(e)}. This rule is intrinsic; in fact the product is independent of how the proper children are ordered since the assigned class set is an interval. At insertion of v, proper classes are j+h,...,i, and improper classes j,...,j+h-1. Write G_{n,k}(y,z) for the refined forest polynomials with both variable sequences independent. They have production matrix

    Q_{i,j}=i!/(j-1)! sum_{p+h=i-j+1} (1/p!) prod_{r=j}^{j+h-1} y_r prod_{r=j+h}^{i} z_r,

for 1<=j<=i+1, zero otherwise. Let E(z)_{i,l}=prod_{r=l+1}^i z_r/(i-l)! for i>=l (zero otherwise). Then Q=(D E D^{-1})(D T D^{-1}) Delta. E and T are coefficientwise totally nonnegative in their independent variables: each nonzero determinant term on rows I and columns J has the same monomial, whose exponent at variable r is #{i in I:i>=r}-#{j in J:j>=r}; if no term is nonzero, the determinant is zero. The remaining numerical minor is that of the lower triangular exponential Toeplitz matrix for E and the lower triangular all-ones matrix for T. The former is the entrywise limit of (I+S/m)^m for unit lower shift S, so all its finite minors are nonnegative by Cauchy-Binet; the latter on a finite corner is (I+E_{N,N-1})...(I+E_{1,0}), a product of nonnegative bidiagonals. Positive factorial diagonal scaling and the upper shift preserve total nonnegativity. All relevant products are row finite. By Sokal Theorem 2.9, G is coefficientwise totally nonnegative in y,z; by the shift reduction (6.53) and Theorem 2.14 the sequence G_{n+1,1} is coefficientwise Hankel-totally nonnegative as well. This does not claim general row-generating Hankel positivity. It extends (6.52) when z_r=z.

## 3. New exact support theorem

For n>=1, 1<=k<=n, let a_r,b_r be nonnegative integers of finite support with sum_r(a_r+b_r)=n-k. Put M=max{r:a_r+b_r>0}, or zero if none. Then the coefficient of prod y_r^{a_r} z_r^{b_r} in G_{n,k} is positive **if and only if**:
1. a_r+b_r>0 for every k<=r<=M;
2. for every k<r<=M, if a_r>0 and b_r=0 then a_{r-1}>0.
Empty ranges impose no conditions.

Proof: expand each threshold step i->j into an up step i->i+1 followed by p proper downward unit steps and h improper downward unit steps. A down crossing r+1->r has precisely class r. Thus an allowed word is a positive-height path from 0 to k, with n ups, never down to 0, and every consecutive downward run consists of proper steps followed by improper steps. Conversely group any such word at its up steps. The inverse choices counted in §1 are all positive, so each word corresponds to at least one forest. Reaching M+1 and ending at k forces a down crossing at every r=k,...,M. If r>k and b_r=0<a_r, the last down crossing at r is improper; the next step cannot be an up crossing r (it would force another down crossing before the final height k) and cannot terminate at r. It must immediately cross down at r-1, still improper. This proves necessity.

For sufficiency let H=max(k,M+1). For r>=k through M reserve one improper down at level r when a_r>0, otherwise reserve one proper down. In addition, at each r>k with a_r>0 and a_{r-1}=0 reserve one proper down at r, available by condition 2. For r<k reserve none. Ascend from 0 to H; at each level r=1,...,H-1 insert as many up/down loops r->r+1->r of each type as the nonreserved counts at r require. Each loop has a single down and starts with an up. From H descend using the reserved primary steps at levels H-1 down to k. Immediately after an improper primary descent at r>k with a_{r-1}=0, insert a bounce r->r+1->r with the reserved proper down at r. Then the following proper down at r-1 is legal. The only possible forbidden adjacent types were exactly these improper-to-proper transitions; the bounces split them into separate runs. The word uses precisely the given down counts and its net height k forces n ups. Every transition is valid, proving sufficiency.

### Original single proper-edge variable

Set all z_r=z, let a=(a_r) be the improper exponents, m=sum a_r, M=max{r:a_r>0} (zero if m=0), and p=n-k-m. Then for n>=1,1<=k<=n the coefficient of z^p prod y_r^{a_r} in the original f_{n,k} is positive iff

    p >= #{r:k<=r<=M, a_r=0} + #{r:k<r<=M, a_r>0, a_{r-1}=0}.

Necessity follows because the zero levels require a proper down each, and every positive level immediately above a zero level requires another proper down, by the last-crossing argument. These two sets of levels are disjoint. For sufficiency assign one b_r at precisely those levels and put any excess proper count at level 1; the joint-support conditions hold, including M=0. Thus the bound is sharp for every exponent vector. In particular when p=0 the improper support at levels >=k must be a contiguous initial interval beginning at k (possibly empty); exponents below k are unrestricted subject to total degree. This gives the exact monomial support of the original source polynomial, not just its refined total degree.

## 4. Diagnostic and priority

[Independent exact checker](../sims/refined-ramanujan-support-agent20.py) constructs the integer transition with both indexed variable sets, enumerates every possible degree-(n-k) monomial in the variables with index <=n-1 (larger indices impossible by height), and compares to both exact support criteria. Results (n, nonzero full monomials, all full tested, all projected tested, forest weight sum):

    1 1 1 1 1
    2 3 3 3 3
    3 11 15 10 16
    4 38 84 35 125
    5 127 495 126 1296
    6 415 3003 462 16807
    7 1334 18564 1716 262144
    8 4235 116280 6435 4782969

All passed; sums agree with (n+1)^(n-1). Proofs above do not rely on finite tests. This is a new structural diagnostic, rather than a repeat of Agent 15's independent Prüfer enumeration.

The published source §6.8 and exact equations were checked directly on 2026-12-01. Targeted searches for Sokal Problem 6.15 and the refined improper-edge interpretation found the original article and no competing exact solution. This is scoped novelty evidence, not an exhaustive priority guarantee. The one-step minimum-spine deletion is Sokal's prior art; the recursive native-level framework is Agent 7's precursor and the specific improper class solution Agent 45's. **ACCEPT** the exact author blob for the original problem, as a second independent nonauthor. The two-sided refinement and support results are independently derived here and await separate review; no extra problem count. Neither the review nor the new companions assert full original-model row-generating Hankel positivity.
