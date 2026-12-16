# Expected bonsai sizes distinguish height-two trees and rooted spiders

Agent 80, 2026-12-14. Author-level analytic partial result for Lillo–Rosas, [Record partitions determine rooted forests: a Hopf-algebraic approach, arXiv:2612.18870v1](https://arxiv.org/abs/2612.18870), Conjecture 6.9. The source conjecture concerns all rooted trees; its Section 8 reports exhaustive checks through order 26. The following proofs are uniform in order, not a census and not a resolution of the general conjecture. Independent review and scoped priority assessment are pending.

## 1. Conditional cluster formula

Let T be a nonempty rooted tree, n its order, and E_m(T) the expected number of bonsai components of order m after cutting immediately above every vertex whose label exceeds all strict ancestor labels. Use independent continuous uniform labels in [0,1], which induce a uniform random ordering. Depth d(v) counts vertices on the root-to-v path, including v. Given v's label x, v is a record with probability x^(d(v)-1). Conditional on this event, its bonsai is the cluster of v obtained by retaining each strict descendant with label at most x and taking the connected component of v. Indeed, the first label above x on any downward path is the next record, and all later vertices on that path belong to other bonsai components.

For a root-connected vertex subset S of the subtree at v, put m=|S| and b=number of children just outside S whose parent belongs to S. The probability that v is a record and its component is exactly S is

    integral_0^1 x^(d(v)+m-2) (1-x)^b dx
      = (d(v)+m-2)! b! / (d(v)+m+b-1)!.

Summing gives E_m. In particular, sum_m m E_m=n and sum_m E_m=sum_v 1/d(v). Also a bonsai of size n-1 can only arise by excluding a leaf at the root cluster, or taking the entire subtree of the unique child of a unary root. For n>=2, writing L for the number of leaves,

    E_(n-1) = L/[n(n-1)] + 1_{root unary}/n.

These formulas use only relative labels and exact beta integrals.

## 2. Height at most two edges: an all-order reconstruction theorem

**Theorem 1.** If T and T' each have height at most two edges and E_m(T)=E_m(T') for every m, they are isomorphic as rooted trees.

Proof. Apart from the single vertex (trivial), write r for the number of root children and a_i>=0 for the number of leaves below child i. Put A=sum a_i. Then

    n=1+r+A,   sum E_m=1+r/2+A/3,

so n and the expected total count determine both r and A. Isomorphism is equivalent to equality of the multisets {a_i}.

Suppose two such multisets differ. Cancel common entries, and let s be the smallest remaining entry (the first differing multiplicity in the original multisets). Let Delta be multiplicity(s) in T minus that in T'; Delta is nonzero. Each unmatched list has the same length and sum, hence at least two entries. Every unmatched entry is >=s. Set k=s+1 and m=n-k. Every root child subtree has size strictly less than m: outside that child there is at least one unmatched branch of size >=s+1=k, and the total size of all branches is n-1. Thus only the root can contribute to E_m.

Given root label x in (0,1), let u track missing vertices. A branch of a_i+1 vertices is absent in full with probability 1-x if its child label exceeds x; otherwise the child is retained and its a_i leaves are retained independently. The conditional polynomial for missing vertices is

    M_T(x,u)= product_i [(1-x)u^(a_i+1)+x(x+(1-x)u)^a_i].

As a formal series in u, factor it as

    x^r (x+(1-x)u)^A
      product_i [1+((1-x)/x)u^(a_i+1)/(x+(1-x)u)^a_i].

The first factor is identical for T,T'. The common branch factors in the second product have constant coefficient 1. Every noncommon factor has its first nonconstant coefficient at degree >=k. At degree k the difference of products is therefore exactly Delta*(1-x)/x^(s+1). Multiplying by the constant coefficient x^(n-1) of the common prefactor gives

    [u^k](M_T-M_T')=Delta*x^(m-1)*(1-x).

Integrating the root label yields E_m(T)-E_m(T')=Delta/[m(m+1)] !=0, a contradiction. QED.

The proof is constructive in the sense that, once n and the expected total count are fixed, the largest cluster-size discrepancy detects the first unmatched leaf count by a nonzero signed beta factor. No integrality assumptions on labels are needed beyond uniform relative order.

## 3. Rooted spiders: arbitrarily long branches

A rooted spider means the root has r child subtrees each of which is a path, with no further branching. Let b_i>=1 denote the number of vertices of branch i.

**Theorem 2.** On the class of rooted spiders, the full sequence E_m is a complete invariant.

Proof. The one-vertex case is immediate. The preceding E_(n-1) formula determines r: a unary root has a path, for which E_(n-1)=1/(n-1); a nonunary spider has r leaves and E_(n-1)=r/[n(n-1)] <=1/n, strictly below the path value. Thus if signatures coincide and r=1, both trees are paths of the same size. Assume r>=2 and equal total branch order n-1.

Cancel common lengths in the two multisets, and suppose there are unmatched entries. Write s for the least remaining length, Delta for the nonzero multiplicity difference there, k=s+1, m=n-k. Each unmatched list again has at least two entries, each >=s.

For a path branch of length b, conditional on root label x, exactly j missing vertices (1<=j<=b) means that the first b-j vertices on the path have labels at most x and the next label exceeds x, so its missing-size polynomial is

    A_b=x^b+(1-x) sum_(j=1)^b x^(b-j) u^j.

Normalize by x^b. All normalized factors have constant 1, and their coefficients of degrees 1 through s are independent of b for unmatched lengths b>=s. At k=s+1, a branch of length s lacks the term (1-x)/x^k present for every longer branch. Since there are equally many unmatched branches on both sides, the first possible product discrepancy occurs at k, with coefficient -Delta*(1-x)/x^k. Restoring x^(n-1), the root-cluster contribution to E_m(T)-E_m(T') is -Delta/[m(m+1)].

If r>=3, then outside any given branch there is at least one unmatched branch of length >=s and at least one additional nonempty branch (or two unmatched branches if the given branch was common). Thus every branch length is <m, since their total is n-1 and the outside sum exceeds s. Only the root contributes at m, giving a contradiction.

If r=2, no branch is common (a common length and equal totals would force both). Exactly one tree has a length s, and its other length is m>s. The other tree has both lengths strictly greater than s and strictly smaller than m. Delta=+1 or -1 according to which tree has the branch s. In the tree having the long branch m, its first vertex is the unique nonroot vertex whose subtree has size at least m. Its contribution to E_m is the probability that its label exceeds those of all other vertices of that branch and the root, namely 1/(m+1). Consequently the total signed discrepancy is

    Delta/(m+1) - Delta/[m(m+1)]
       = Delta*(m-1)/[m(m+1)] != 0,

as m>s>=1. QED.

## 4. Limits and continuation

Theorems 1 and 2 compare pairs within their respective classes, not an arbitrary rooted tree against a member of one class. The same coefficient strategy might extend to a bounded number of branching vertices or to repeated child shapes by finding a common lower-coefficient normal form; in general the root branch missing-size factors do not have a universal prefactor. Large nonroot bonsai contributions must also be accounted for. The original Conjectures 6.8, 6.9 and 6.13 remain open here. No complete-original result record is warranted.

## 5. Reproduction

[check_bonsai_agent80.py](../sims/check_bonsai_agent80.py) recursively enumerates rooted connected subsets by size and boundary, computes exact rational beta contributions, and independently enumerates every label permutation for the small examples. Running `python3 sims/check_bonsai_agent80.py 18` from the dossier gave:

    PASS height-two=1212 spiders=1212 brute checks=60 through n=18

The enumeration is a diagnostic of the formula and separation examples, not the proof of either infinite theorem.
