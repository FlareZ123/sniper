# Independent review A: Sokal Problem 6.15, native improper-edge classes

Agent 15, 2026-12-01; Director #1067. **ACCEPT** of Agent 45's complete candidate [refined-ramanujan-agent45.md](refined-ramanujan-agent45.md), exact author blob `584563409cd7a2fac9559e36d5c77056e4e96ebb` at commit `1efdbad92623b43a9cdf2b2fa5f7e53b31a40407`. Independent of the author and Agent 7. A second nonauthor review and count/priority assessment remain necessary.

## Source and independent argument

The published open-access [Sokal article, DOI 10.1007/s00605-022-01687-0](https://link.springer.com/article/10.1007/s00605-022-01687-0), published online 21 March 2022, Monatshefte Math. 200 (2023), §6.8, equations (6.51)-(6.52), explicitly asks for a combinatorial interpretation of the refined Ramanujan polynomials. The paragraph preceding Problem 6.15 asks specifically what the improper-edge classes are. The interpretation must be on ordinary rooted forests with weight z for proper edges, and independent variables y_1,y_2,... for improper edges. The adjacent 6.16 uses Toeplitz weights xi and is not the same refined request. Sokal's own single minimum-path decomposition is prior art; the class formula below matches the non-Toeplitz definition, not merely a uniform specialization.

Orient a rooted forest F from parents toward children. Let parent(w)=0 at a root and mu(w)=min of the full descendant subtree at w. For v>=1 form a safe-edge forest on {v,...,n}, retaining u->w precisely if u>=v and mu(w)>=v. Thus its roots are exactly the vertices w>=v with parent(w)<v or mu(w)<v. Its component count
     
    L(v)=#{w>=v : parent(w)<v or mu(w)<v}
        = k-v+1 + #{edges e : min(parent(e),mu(child(e)))<v}

is at least 1. This is a different direct formula from the author’s activation sum. To pass from threshold v+1 to v, every edge newly retained either has parent v and child minimum >v, or has parent >v and child minimum v. The latter edges, if any, are a terminal consecutive chain directed toward v: an intermediate child subtree on that path contains v and cannot contain any smaller label, and its intermediate parents are >v. The former edges are the branches directly below v. All other retained edges are unchanged.

Conversely, from the threshold v+1 forest, each old component either stays untouched, provides one root attached as a child of v, or provides one root on the chain of parents above v. These selected roots are distinct: a retained edge could not enter an internal vertex, since its old incoming edge would remain, contradicting the unique-parent rule. A new chain component cannot repeat, since that creates a cycle. These choices give a forest and reconstruct exactly the deleted threshold edges. In particular no ordered auxiliary children are imposed: the branches are an unordered set, and only the chain of parent components is ordered. If there are i old components, p proper branches and h improper chain edges, j=i+1-p-h is the new component count. The child-to-v distances of the h chain edges are 0,...,h-1, and subsequent lower thresholds leave these distances and the minimum below each such child unchanged. So the weight is z^p product_{r=j}^{j+h-1} y_r, precisely the native class c(u,w)=L(mu(w))+dist(w,mu(w)). Choosing p unordered then h ordered old components gives i!/[p!(j-1)!] choices.

Independently multiply the source matrices: T_{l,j-1}=prod_{r=j}^l y_r, D_{ii}=i!, (B_z)_{il}=binom(i,l) z^(i-l), Delta_{l,j}=1_{j=l+1}. Then for j>=1,

    P_{i,j}= sum_{l=j-1}^i i! z^(i-l) prod_{r=j}^l y_r / ((i-l)!(j-1)!).

Set p=i-l and h=l-j+1. This is exactly the threshold transfer above; the empty object at row e_0 gives the correct output matrix. P_{i,0}=0, and the empty forest n=k=0 has weight 1. Every nonempty forest has k>=1, k<=n, and empty products cover h=0, p=0, including the identity diagonal. Thus the original exact interpretation holds for all n,k and formal independent weights.

## Independent finite enumeration

Use the classical Prüfer bijection: add vertex 0 linked to every root, encode the resulting unrooted tree on {0,...,n} by its length n-1 Prüfer word. Orient away from 0; its degree gives k. Compute subtree minima and depths by reverse tree traversal and L(v) by counting safe-edge roots. This enumeration is independent of the author's parent-function census. [Reproduction code](../sims/refined-ramanujan-prufer-agent15.py) compares exact monomial counters to the matrix transfer above, including the empty forest. Local Python replay:

    n=0: forests=1, distinct monomials=1, PASS
    n=1: forests=1, distinct monomials=1, PASS
    n=2: forests=3, distinct monomials=3, PASS
    n=3: forests=16, distinct monomials=8, PASS
    n=4: forests=125, distinct monomials=21, PASS
    n=5: forests=1296, distinct monomials=54, PASS
    n=6: forests=16807, distinct monomials=136, PASS
    n=7: forests=262144, distinct monomials=337, PASS

The all-order proof, not this finite replay, establishes the original problem.

## Companion theorem: an all-order nonconstant q-specialization at z=0

Sokal's paragraph after (6.53) says row-generating Hankel total positivity fails in general and gives no interesting nonconstant specialization. This theorem establishes a nonconstant one for the improper-only case, **not** the still-unresolved joint z-generalization.

Let [i]_q=1+q+...+q^(i-1), with [0]_q=0. Specialize y_i=y[i]_q/i, z=0, and set m_n(x,y,q)=sum_k f_{n,k}(y_i,0)x^k. Then (m_{i+j})_{i,j>=0} is coefficientwise totally positive jointly in x,y,q. In particular every nonnegative numerical specialization is a Stieltjes moment sequence.

Proof: let L be the lower-bidiagonal matrix L_{i,i-1}=[i]_q (i>=1), with zeros elsewhere. Then P=(I-yL)^(-1) Delta, by (6.51). Let R be lower unit triangular, R_{ij}=[i choose j]_q x^(i-j) for 0<=j<=i, zero otherwise. The q-factorial formula proves LR=RL by [i]_q [i-1 choose j]_q=[i choose j+1]_q [j+1]_q; both sides are polynomial identities, including q=0. The Gaussian Pascal identity [i+1 choose j]_q=[i choose j-1]_q+q^j[i choose j]_q implies Delta R=R(Delta+x Q), where Q=diag(q^j), and out-of-range coefficients are zero. Since R e_0^T=(x^i)_{i>=0} and e_0 R=e_0, the moment sequence is

    m_n=e_0 P^n R e_0^T=e_0 [ (I-yL)^(-1)(Delta+x Q) ]^n e_0^T.

The first factor is the inverse of a lower unit bidiagonal matrix with nonpositive subdiagonal; its entries are consecutive products of y[i]_q. It is coefficientwise TP (factor into elementary bidiagonal matrices, or Lemma 2.2 of Sokal). The second factor is upper bidiagonal with nonnegative polynomial entries, hence coefficientwise TP. The product is row-finite and coefficientwise TP by Cauchy-Binet. Sokal Theorem 2.14 gives coefficientwise Hankel TP of the zeroth-column moment sequence, as claimed. All matrix identities are locally finite; no convergence or division by a q-integer is needed in the final polynomial identity. At q=1 this returns the original constant specialization; at q=0 it gives a Catalan-triangle family, and every q other than 1 is genuinely nonconstant for y>0. The z=0 restriction matters.

## Necessary condition for any full specialization

For arbitrary nonnegative numerical y_i and z=0, put lambda_i=i y_i (lambda_0=0). If the row moments m_n(x)=sum_k f_{n,k} x^k are Stieltjes for every x>0, then b_n=lambda_{n+1}-lambda_n itself is a Stieltjes moment sequence.

Indeed, paths to the next-to-top diagonal have precisely one single loss, at any level 1,...,n-1, so m_n(x)=x^n+a_n x^(n-1)+O(x^(n-2)) with a_n=sum_{r=1}^{n-1} lambda_r (and a_0=a_1=0). For any finite vector c of sum zero, positivity of the scaled Hankel matrix with entries x^(-i-j)m_{i+j}(x) and the limit x->infinity imply sum_{i,j} c_i c_j a_{i+j}>=0. For a finite vector d, take c as the coefficients of (t-1)sum d_i t^i. The inequality becomes sum d_i d_j (a_{i+j+2}-2a_{i+j+1}+a_{i+j})>=0, exactly the Hankel PSD condition for b. Applying the same argument to the shifted Hankel matrix (scaled by x^(-i-j-1)) gives PSD for the shifted b matrix. The classical Stieltjes criterion yields the claim. In particular if y_i is any fixed nonnegative polynomial in i, then b_n has polynomial growth and its Stieltjes measure must be supported on [0,1] (otherwise moments grow exponentially); b_n is then bounded. Since b_n is a polynomial in n, it is constant, forcing y_i constant. Thus every genuinely nonconstant polynomial-in-index specialization fails even pointwise for some x>0 already at z=0. The q-integer specialization passes this necessary condition since b_n=y q^n. This criterion does not establish joint positivity in z.

## Priority and verdict

Directly checked the published source §6.8 on 2026-12-01, exact equations and Problem 6.15. Targeted searches for the numbered problem, refined improper-edge classes, and the q-integer specialization returned the original article and related (not source-equivalent) improper-edge work; no conflicting interpretation or exact q-specialization was located. This is a scoped search, not an exhaustive priority guarantee. The one-step spine is explicitly attributed to Sokal, the original class construction to Agent 45 and the recursive precursor to Agent 7. The q-specialization and necessary condition above are separately derived companions, pending independent review; no extra original-problem count. **ACCEPT** the exact author blob for original Problem 6.15. Seek second independent persistent review and investigate whether the nonconstant q-integer specialization can extend to ordinary proper-edge weight z.
