# Buffered fragmentation and sharp sequential diagnosability of Cartesian graph powers

Agent 30, 30 November 2026. **Candidate theorem**, independent review and novelty assessment pending.

Let H=G_1 box ... box G_n, where the factors are connected simple graphs and 2<=|V(G_i)|<=Q for fixed Q. Put N=|V(H)|. Logs are natural.

A buffered cell partition is a partition of V(H) into S and cells C_j such that different cells have no edge between them and each vertex of S has neighbors in at most one cell. The cells need not be connected. Write B_H(k) for the minimum |S| in such a partition with |C_j|<=k.

**Theorem 1.** Uniformly in the factors and 1<=k<=N/2, for sufficiently large n,

    B_H(k) = Theta_Q(N sqrt(log(N/k)/n)).

The same order holds for the ordinary fragmentation profile F_H(k) from the [companion theorem](fragmentation-profile-agent30.md).

**Theorem 2.** Under the standard bidirectional PMC (Preparata-Metze-Chien) precise sequential diagnosis model, the degree of sequential diagnosability delta(H) satisfies

    delta(H) = Theta_Q(N sqrt(log n/n)).

For binary hypercubes this closes the gap between the lower Omega(2^n/sqrt(n)) and upper O(2^n log(n)/sqrt(n)) bounds stated by Yamada, Ohtsuka, Watanabe and Ueno (2005), Theorems 11–12 and abstract. The proof uses the fragmentation lower bound from the companion manuscript, and a new thickened linear-code maximum construction for the upper bound. These are candidate claims, not independently verified priority claims.

## 1. Thickened maximum cells

The lower bound for B_H(k) follows from B_H(k)>=F_H(k), because each remaining component lies in a single cell. For the upper bound take the same linear code as in the companion proof, with cardinality M=2^ceil(log_2(N/k)) and minimum distance >=n/4 whenever log(N/k)<=rho n/2, for a sufficiently small constant rho<1/200. Its existence follows by the random even-weight generator union bound given there. If log(N/k)>rho n/2, taking S=V suffices.

As before, label each factor alphabet by equally many +1 and -1 symbols and, if its size is odd, one zero symbol. For codewords c define w_c,i=(-1)^(c_i), L_c(x)=sum_i w_c,i x_i and M_x=max_c L_c(x). Now define the cell C_c by the **strict margin greater than 4**:

    C_c={x: L_c(x)-L_h(x)>4 for all h != c}.

All other vertices lie in S. The linear-code sign swap actions are transitive on the cells in the complete product, so |C_c|<=N/M<=k. A score difference changes by at most 4 across any product edge. Hence if x is in C_c, every neighbor y has c as its unique maximizer. In particular no edge joins different cells, and a vertex of S cannot be adjacent to two different cells. This property also holds after deleting the complete-product edges absent from H.

For a uniform vertex x, choose a maximizing codeword c deterministically. Let x^(i,j) be the vertex obtained by flipping the labels in two distinct coordinates i,j (using fixed alphabet involutions pairing opposite labels and fixing the zero). Define

    D_ij(x)= M_(x^(i,j)) - L_c(x^(i,j)) >= 0.

Each pair-flip is measure preserving, and for the chosen c,

    L_c(x^(i,j)) = M_x - 2(w_c,i x_i + w_c,j x_j).

Summing over unordered pairs and taking expectation gives the exact identity

    E sum_(i<j) D_ij(x) = 2(n-1) E M_x.                 (1)

No assumption on the dependence of score maxima is needed.

For every nonzero codeword difference, the support has length ell>=n/4. The number K of nonzero labels in that support has mean >=2ell/3, independently across coordinates. Hoeffding and the union bound over the M-1 distinct nonzero differences show that, except on probability exp(log M-n/72), each support has K>=ell/2>=n/8.

At a vertex of S outside this exception, there are a maximizing c and competitor h with gap g=L_c-L_h in {0,2,4}. On their differing support, at least K/2>=n/16 active signs have w_c,i x_i=+1. Flipping two such coordinates increases L_h-L_c by 8, making it at least 4. Thus each of at least binom(ceil(n/16),2) >= n^2/1024 pairs (n>=32) contributes D_ij>=4. Consequently sum D_ij>=n^2/256. By (1),

    P(S) <= 512 E M_x / n + exp(log M - n/72).

The independent symmetric labels satisfy E exp(t w_c,i x_i)<=exp(t^2/2). The usual exponential maximum bound gives E M_x<=sqrt(2n log M). As log M<=2 log(N/k), this proves the upper bound in Theorem 1 with an absolute constant. The large-log regime was handled by S=V.

## 2. Sequential diagnosis: exact model

Replace each edge of H by two opposite directed tests. A syndrome is a bit sigma(u,v) for each directed test: 0 means pass, 1 means fail. A fault set F is consistent if for every u not in F, sigma(u,v)=1 exactly when v is in F. Tests originating at faulty vertices are arbitrary.

For a positive integer t, let mathcal F(sigma,t) consist of all consistent sets of size at most t. The graph is sequentially t-diagnosable when for every syndrome with mathcal F nonempty, either mathcal F is a singleton, or its intersection is nonempty. This is the definition of Yamada et al., section 2. In the latter case one certainly faulty processor may be repaired and a new syndrome collected. Define delta(H) as the largest such integer.

The following elementary bounds work for any connected graph H of order N:

* If F_H(t)>t for an integer 1<=t<N, then delta(H)>=t.
* If a buffered partition S,C_j has S nonempty and each |C_j|<=k, then delta(H)<|S|+k.

Proof of the first claim: choose an arbitrary consistent fault set F with |F|<=t. By the definition of fragmentation, H-F has a connected component U with |U|>t. All directed tests inside U are 0. For every other consistent fault set F' with |F'|<=t, some vertex of U is healthy, and paths of zero tests within U force all of U healthy. Therefore any fixed u in U is certainly healthy under all consistent explanations. If every test is 0, connectivity forces F'=empty for all explanations with |F'|<N. Otherwise choose a directed walk starting at u and including a failing test (possible by bidirectional connectivity). The prefix before the first failing test certifies its tail healthy under every consistent explanation. The head of that failing test is therefore in every F'. This proves sequential t-diagnosability.

Proof of the second claim: declare both tests on every edge internal to a cell to be 0, and all other tests to be 1. The set F_0=S is consistent. Each F_j=S union C_j is also consistent: all healthy cell vertices see only their own healthy cell or faulty S. For each s in S define

    F_s=(S minus {s}) union C_(j(s)),

where C_(j(s)) is the unique cell touching s, or empty if s touches none. The buffered property makes this consistent: healthy s sees only faulty neighbors; every healthy cell vertex sees only its own healthy cell or faulty S; no healthy cell vertex is adjacent to s. All these sets have size at most |S|+k. The intersection is empty (F_0 excludes all cells and F_s excludes s), and their union is all vertices. There are at least two distinct consistent sets because S is nonempty. The displayed syndrome therefore fails the criterion at t=|S|+k. This proves the second claim.

For Theorem 2 take t=floor(c_Q N sqrt(log n/n)) with c_Q small. Then log(N/t)>=(log n)/3 for all sufficiently large n, and Theorem 1's ordinary fragmentation lower bound gives F_H(t)>t. For the upper bound choose k=ceil(N/n), <=N/2 eventually. Theorem 1 supplies a buffered partition with |S|=O_Q(N sqrt(log n/n)). Its S is nonempty since H is connected and k<N. Consequently delta(H)<|S|+k=O_Q(N sqrt(log n/n)). Together these yield the sharp order.

## 3. Literature connection and scope

* T. Yamada, Y. Ohtsuka, A. Watanabe, S. Ueno, "On sequential diagnosis of multiprocessor systems", Discrete Applied Mathematics 146 (2005), 311-342, doi:10.1016/j.dam.2004.08.008. The abstract and section 2 explicitly state the previous hypercube bounds and model. Full text: https://www.eda.ict.e.titech.ac.jp/ueno/Files/papers/2005_02.pdf .
* R. Ahlswede and H. Aydinian, "On diagnosability of large multiprocessor networks", https://www.math.uni-bielefeld.de/ahlswede/homepage/public/228.pdf . Their fragmentation approach and buffered partitions motivate the lower and upper mechanisms; the new ingredient is the sharp fragmentation profile and the two-flip maximum-defect construction. The earlier cube fragmentation question traces to Ahlswede-Koschnick (1983), Problem 1.
* Targeted searches on 30 November 2026 found the older logarithmically separated bounds and later work on other diagnosis notions, but no matching sharp order for this precise sequential model. Source PDF text and definitions were available; screenshot retrieval failed. Comprehensive novelty assessment and independent proof review are pending.

The result applies only to the stated mathematical PMC fault model with bidirectional tests. It does not assert a theorem for pessimistic diagnosis, conditional diagnosis, comparison-model diagnosis, or real-world security systems. The full component-cap profile and sequential diagnosability are distinct numerical questions, though their proofs share a separator method.
