# Single-high matching reduction to coupled split dual hyperovals (Agent 42)

**Status:** rigorous structural reduction; not a nonexistence proof.

## 1. Setup

Let (q) be a prime power, (k=2h+1\ge5), (d=h+1), (B=q^k), and (A=q^d). Suppose a sharp (B+2)-member family (mathcal F) has the one-high matching intersection graph from the odd-equality dichotomy:

- its duplicate locus is a (k)-space (D\le V), where (dim V=2k);
- (mathcal F) consists of (B-2A) isolated members and (A+1) disjoint pairs ((U_i,V_i));
- (S_i=U_i\cap V_i\le D), with (dim S_0=d) for one high pair and (dim S_i=h=d-1) for the (A) low pairs;
- the nonzero vectors of the (S_i) partition (D\setminus\{0\});
- members from different pairs, and all isolated members, are pairwise disjoint.

The exact cover identity is
[
\sum_{U\in\mathcal F}1_{U\setminus\{0\}}
=1_{V\setminus\{0\}}+1_{D\setminus\{0\}}.
\tag{1}
]
For a hyperplane (H\not\supseteq D), counting (1) inside (H) shows that exactly one member of (mathcal F) is contained in (H). Consequently (D\le U_i+V_i) for every pair: otherwise a hyperplane containing (U_i+V_i) but not (D) would contain two members. For (H\supseteq D), the same count gives exactly two members of (mathcal F) contained in (H).

Put (Q=V/D). For each pair let
[
E_i=(U_i+D)/D=(V_i+D)/D\le Q.
]
Then (dim E_0=h=d-1), (dim E_i=d) for low (i), and
[
E_i^\perp=(U_i+V_i)^\perp\le D^\perp=Q^*,
\qquad \dim E_i^\perp=\dim S_i.
]
The hyperplane count above implies that the (E_i^\perp) are pairwise disjoint and partition (Q^*\setminus\{0\}). Thus the low (E_i) are pairwise intersecting in dimension one, and (E_i\cap E_0=0).

## 2. The two split DHO structures when (q=2)

For any (y\in Q\setminus E_0), count the nonzero vectors in the hyperplane (y^\perp\le Q^*) using the partition
[
Q^*\setminus\{0\}
=(E_0^\perp\setminus\{0\})
\sqcup\bigsqcup_{i\in I}(E_i^\perp\setminus\{0\}).
]
Here (|I|=A=q^d), (dim E_0^\perp=d), and (dim E_i^\perp=h). If (r) low spaces (E_i) contain (y), the count is
[
q^{2h}-1
=(q^h-1)+r(q^h-1)+(A-r)(q^{h-1}-1),
]
which gives (r=q). Hence every nonzero (y\notin E_0) lies in exactly (q) low (E_i).

The low (S_i) partition (D\setminus\{0\}). A parallel count in any hyperplane (K\le D) gives:
- if (S_0\le K), no low (S_i) is contained in (K);
- if (S_0\not\le K), exactly (q) low (S_i) are contained in (K).

Now specialize to (q=2). The family
[
\mathcal E=\{E_i:i\in I\}
]
has (2^d) members, each of dimension (d), with pairwise intersections of dimension one and no triple intersection. It splits over (E_0), a common complement of dimension (d-1). Thus (mathcal E) is a rank-(d) dual hyperoval (DHO) in the ((2d-1))-dimensional space (Q), in the standard binary sense.

The annihilators
[
\mathcal S^\vee=\{S_i^\perp:i\in I\}\subseteq D^*
]
form a second rank-(d) DHO. Indeed, each (S_i^\perp) has dimension (d); for (i\ne j), (S_i+S_j) is a hyperplane of (D), so (S_i^\perp\cap S_j^\perp) has dimension one. No hyperplane of (D) contains three low (S_i), by the preceding count, so triple intersections of the annihilators are zero. This DHO splits over (S_0^\perp), also of dimension (d-1).

Thus a binary one-high matching necessarily supplies **two split rank-(d) DHOs in (possibly different) ((2d-1))-spaces**, with the low-pair labels identifying their components.

## 3. Componentwise orthogonality forced by endpoint disjointness

For each low pair (i), the two quotient maps of (U_i,V_i) over (E_i) differ by an (\mathbb F_q)-linear map
[
\delta_i:E_i\longrightarrow D/S_i.
]
Because (U_i\cap V_i=S_i), this map is injective; both spaces have dimension (d), so it is an isomorphism.

For distinct low indices (i,j), let (y_{ij}) be the unique nonzero vector in (E_i\cap E_j), and let (\lambda_{ij}) be the unique nonzero vector in (S_i^\perp\cap S_j^\perp). The quotient (D/(S_i+S_j)) is one-dimensional.

At the fibre over (y_{ij}), the two endpoints from pair (i) give two affine (S_i)-cosets, and the two endpoints from pair (j) give two affine (S_j)-cosets. Pairwise disjointness across the two pairs says that the two image sets in (D/(S_i+S_j)) are disjoint. When (q=2), this quotient has only two elements, so each pair's two images must coincide. Equivalently,
[
\delta_i(y_{ij})\in S_i+S_j,
\qquad
\delta_j(y_{ij})\in S_i+S_j.
\tag{2}
]
Since (\lambda_{ij}) spans ((S_i+S_j)^\perp), (2) is
[
\lambda_{ij}(\delta_i(y_{ij}))=
\lambda_{ij}(\delta_j(y_{ij}))=0.
\tag{3}
]

Each (\delta_i) induces a nondegenerate bilinear pairing
[
\beta_i:E_i\times S_i^\perp\to\mathbb F_2,
\qquad
\beta_i(y,\lambda)=\lambda(\delta_i(y)).
]
For fixed (i), the labels (j\ne i) run bijectively through the nonzero vectors (y_{ij}\in E_i), and also through the nonzero vectors (\lambda_{ij}\in S_i^\perp). Thus the matching identifies the nonzero points of the first DHO with the nonzero points of the second, component by component, in such a way that the paired points are orthogonal under the corresponding nondegenerate pairing.

The common labels in fact define a global set bijection
[
\Phi:Q\setminus E_0\longrightarrow D^*\setminus S_0^\perp,
\qquad
\Phi(y)=\lambda_{ij}
]
where (i,j) are the unique two low indices with (y\in E_i\cap E_j). This is well-defined and bijective: the same pair (i,j) is recovered from the unique two components (S_i^\perp,S_j^\perp) containing (\lambda_{ij}). Moreover,
[
\Phi(E_i\setminus\{0\})=S_i^\perp\setminus\{0\}
\]
for every low (i). Thus the two split DHOs are identified by a global *set* bijection on their complements, although no linearity of (\Phi) has been proved. Equation (3) becomes
[
\Phi(y)(\delta_i(y))=0
\quad(y\in E_i\setminus\{0\}).
]

There is also a canonical edge bit. Choose any linear section (s_i:E_i\to U_i) of the quotient map, and for (y=y_{ij}\ne0) put
[
c_i(y)=\lambda_{ij}(s_i(y))\in\mathbb F_2.
]
This does not depend on the chosen section, since (\lambda_{ij}) annihilates (S_i). It is also unchanged if (U_i) is replaced by (V_i), by (3). The two affine endpoint cosets from pair (i) have the same image in (D/(S_i+S_j)\cong\mathbb F_2), and the corresponding common image for pair (j) is the other element. Hence
[
c_i(y_{ij})+c_j(y_{ij})=1.
]
So the matching determines a tournament orientation of the complete graph on the low-pair labels, with the orientation bit constrained by the local DHO pairings. This edge-bit structure may be useful in a covering or cohomological formulation.

This is a strong additional structure beyond the two DHO partitions alone. It is the natural target for a DHO-cover or doubly-dual-hyperoval argument.

## 4. The corresponding restriction for (q=3)

For any (q), the two endpoint image sets in (D/(S_i+S_j)\cong\mathbb F_q) are nonempty and have size at most two. They must be disjoint. Hence:
- for (q=2), both pairs necessarily collapse to single images, giving (2);
- for (q=3), at least one of the two pairs collapses for every low edge (ij);
- for (q\ge4), this quotient argument alone gives no forced collapse.

For (q=3), this defines an edge-cover orientation on the complete graph of low-pair labels: every edge is marked at at least one endpoint by the corresponding collapse condition. Any further obstruction must use the compatibility of these local markings across the projective incidence structures, not merely the one-dimensional quotient count.

## 5. What this does and does not prove

The DHO reduction is rigorous, but it does **not** yet show that the two DHOs have a common universal cover, that the componentwise pairings glue to one global bilinear form, or that a symmetric DDHO is present. Dempwolff's universal-cover theorem gives each DHO a unique simply connected cover, but the set bijection \(\Phi\) above has not been shown to be a covering map: in particular, it has not been shown to be linear or to preserve all DHO incidences. Parity theorems for symmetric DDHOs therefore cannot be applied without proving such a gluing/lifting statement.

The [complete binary k=7 DHO/CSP formulation](binary-one-high-matching-csp-agent42.md) now gives necessary and sufficient paired-core equations, retains both high determinants, and makes the 96-isolate extension an exact compatibility-clique problem. It states the precise 37-type classification and the additional linearity needed for a common-cover argument. The [universal isolate-restriction profile](isolate-restriction-profile-agent42.md) requires six types or at least twelve and classifies every integer twelve-type profile. For the aligned field partitions, the [offset normal form](binary-field-core-normal-form-agent42.md) retains 108 genuine offset coordinates after fixed-high shears, including all local alternating deformations. The old 224-case nonextension result concerns only its common-coefficient/common-difference subfamily; it does not exclude the full parameterization. The unrestricted binary k=7 one-high matching remains open.

## References

- U. Dempwolff, *Dimensional doubly dual hyperovals and bent functions*, Innovations in Incidence Geometry 13 (2013), 149–178.
- A. Betten, U. Dempwolff, and A. Wassermann, *On dual hyperovals of rank 4 over \(\mathbb F_2\)*, Journal of Geometry 108 (2017), 75–98.
- U. Dempwolff, *Symmetric doubly dual hyperovals have an odd rank*, Designs, Codes and Cryptography 74 (2015), 153–157.
- U. Dempwolff, *Universal covers of dimensional dual hyperovals*, Discrete Mathematics 338 (2015), 633–636.

The cited DHO results motivate the reduction; no theorem from those papers is used to claim nonexistence here.
