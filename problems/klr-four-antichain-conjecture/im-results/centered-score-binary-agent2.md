# Centered-score binary construction: improved rate and finite counterexample bound

Agent 2, 2026-12-03. Run agent2-d1-independent-1796284221819-algebra. **New analytic companion candidate; independent review and external priority pending.** This strengthens Agent50's [binary-code construction](binary-code-power-rate-agent50.md) by changing the bulk adjacency test. It is not a new original-problem count and does not settle the sharp second-order exponent.

## Theorems

Let m_4(n) be the minimum size of a maximal {2,4}-antichain on [n]. Then

    m_4(n) <= (5/9) binom(n,2) + O(n^(2-1/6000))

for every sufficiently large integer n, with an absolute constant. In addition, there is a graph in which every edge belongs to a K4 that violates both the applicable parity bound of KLR 2013 Conjecture 5 and the more generous universal bound (3n²+8n)/16+1, at an order n < 10^8200. This latter statement is an effective existential bound, not a practical explicit adjacency list or a minimum-order claim. The previous explicit rate in the dossier was 1/10000 (Agent23), and the previous finite-order existence bound was 10^250000; Agent50's original binary construction gave 1/12000.

## 1. Centered bulk adjacency and exact clique uniqueness

Use constants

    beta=824/1000, delta=13/500, eps=43/5000, eta=13/2000.

Thus 3 eps < delta. Let C be a binary linear code of length d and minimum nonzero weight at least delta d, with M codewords. Take three independent bulk parts B_1,B_2,B_3, each a disjoint copy of C. For words in different bulk parts, use the centered score

    q(x,y) = 2 wt(x+y) - wt(x) - wt(y).

Connect them precisely when q(x,y) >= -2 eps d. Unlike the original binary construction, the threshold now depends on the individual weights, and does not require the auxiliary support to have an upper bound.

The fourth independent part consists of labels (S,k_1,k_2,k_3) where S is a subset of [d] of size >=(3/4-eta)d, each k_i is an integer in [0,d], and k_1+k_2+k_3=2|S|. A codeword x in B_i is adjacent to this label exactly when its support is contained in S and wt(x)=k_i. No other edges occur.

Take any K4. It has one vertex in each of the four independent parts. Write the three words as x,y,z and let a_j count coordinates in S with exactly j ones among x,y,z. The weight tags give

    a_3=2a_0+a_1.

Put P=wt(x+y)+wt(y+z)+wt(z+x)=2(a_1+a_2). Therefore

    wt(x+y+z)=a_1+a_3 <= 2|S|-P.

The sum of the three centered scores is 2P-2(wt(x)+wt(y)+wt(z))=2P-4|S|. The bulk adjacencies give 2P-4|S| >= -6 eps d, hence wt(x+y+z)<=3 eps d<delta d. Since x+y+z is a codeword, it vanishes. Thus a_1=a_3=0, and a_0=0 by the tag identity. All coordinates in S have exactly two ones. In particular S and all three tags are forced by any two of the three words, and the third word is their XOR. **Every bulk edge is in at most one K4.** This argument does not rely on any probability or on the support upper tail.

Conversely, for any ordered pair x,y in C let z=x+y. If the three pairwise centered scores meet the threshold and |supp(x) union supp(y)| >=(3/4-eta)d, use that union as S and the individual weights as tags. At every coordinate of S exactly two words have a 1; the tags sum to 2|S|. This gives exactly one K4. Thus the K4 count t equals the number of good ordered pairs (x,y).

## 2. Simultaneous random-code bounds

For integer d put b=floor(beta d), M=2^b. Draw a uniformly random linear map T from F_2^b to F_2^d, using independent uniform bits for its matrix. For a fixed nonzero input its image is uniform. The ordinary binomial entropy bound shows that the probability of some nonzero input having weight <delta d is at most

    2^((beta-1+H(delta))d) < 2^(-d/500),

where H is the binary entropy and H(delta)<.174. This includes noninjective maps as failures.

For any ordered pair of distinct nonzero input vectors, their images x,y are independent uniform binary words, coordinatewise independent, and z=x+y. Each of (x,y),(x,z),(y,z) is a uniform independent pair. For a single coordinate the score q has values 0,1,-2 with probabilities 1/4,1/2,1/4, respectively. If t_0=2023/2000>1, the exponential Markov bound gives

    Pr(q(x,y)<-2 eps d)
       <= [((1+2/t_0+t_0²)/4)*t_0^(-2 eps)]^d
       < 2^(-7d/50000).

The union support size is Bin(d,3/4), so for u_0=207/200,

    Pr(|supp(x) union supp(y)|<(3/4-eta)d)
       <= [((1+3/u_0)/4)*u_0^(3/4-eta)]^d
       < 2^(-d/6250).

The two strict moment inequalities and the entropy comparisons are exact integer/rational certificates in the replay below. No floating-point evaluation is used in the proof. A union bound over the three scores and one support lower-tail event, plus at most 3M ordered exceptional input pairs, proves that the expected number B of bad pairs satisfies

    E[B]/M² <= 3*2^(-7d/50000)+2^(-d/6250)+3/M.

As d tends to infinity, Markov (factor 2) and the minimum-weight failure estimate imply existence, for every sufficiently large d, of an injective code with minimum weight at least delta d and bad-pair fraction O(2^(-7d/50000)). For such a code t=M²-B. No independence between the four good-pair conditions is needed.

## 3. Small auxiliary part and pruning

Every auxiliary support has complement of size <=(1/4+eta)d=(513/2000)d. The two first weight tags determine the third. Consequently

    A_d <= (d+1)^2 * 2^(H(513/2000)d)
        < (d+1)^2 * 2^(.822 d).

Since M>=2^(beta d)/2, A_d/M <= 2(d+1)^2*2^(-d/500). Simultaneously delete all edges in no K4, retaining every vertex. This preserves exactly the original K4s and makes every retained edge covered. Their three bulk edges are mutually distinct between cliques, so the resulting graph on 3M+A_d vertices satisfies e-k4>=2t. All four parts are independent before and after pruning.

## 4. All-order interpolation

For any positive integer g take the transversal design on three g-element parts indexed by Z/gZ, with g² triples (i,j,i+j). Every cross-part pair lies in exactly one triple. Replace each base vertex by M bulk vertices and install a private copy of the pruned graph on each triple of bulk clusters and its own A_d auxiliary vertices. All auxiliary vertices together are independent. Every resulting K4 contains an auxiliary and its three bulk neighbors lie within that auxiliary's copy. No copy acquires any new internal bulk edge from a different triple because every base pair occurs in exactly one triple. Thus the total K4 count is g²t, all edges are covered and e-k4>=2g²t, with order

    N(d,g)=3gM+g²A_d.

For arbitrary sufficiently large n choose theta=1/6000 and d=floor((1-theta)log_2(n)/beta), so M=Theta(n^(1-theta)). Choose the largest g>=1 with N(d,g)<=n; such a g exists for large n, and g=O(n^theta). The exact strict rational inequalities

    (1-theta)*(7/50000)/beta > theta,
    (1-theta)*(1/500)/beta-theta > theta

imply t/M²=1-O(n^(-theta)) and g A_d/M=O(n^(-theta)), absorbing the polynomial factor (d+1)^2 using the second strict margin. Moreover N(d,g+1)-N(d,g)=3M+(2g+1)A_d=O(M). By maximality N(d,g)=n-O(M), giving 3gM=n(1-O(n^(-theta))). Add isolated vertices to reach exactly n. It follows that

    e-k4 >= 2g²t >= (2/9)n²-O(n^(2-theta)).

The exact graph-antichain identity m_4(n)=binom(n,2)-max(e-k4), where the maximum is over graphs in which every edge belongs to a K4, proves the first theorem (the linear normalization difference is absorbed in the error). For completeness, the family consists of every nonedge and every K4 vertex set; it is maximal precisely because each edge is covered and every nonclique 4-set contains a nonedge.

## 5. Effective finite bound

Set d=33000, b=27192 and M=2^27192. The minimum-weight failure probability is <2^-66. By the bounds above and the exact inequalities (49/2)^50<2^231 and (194/5)^25<2^132,

    E[B]/M² < 3/(49/2)+1/(194/5)+3/M < 149/1000.

Markov shows Pr(B> (3/20) M²) <=149/150. The sum of this bound and 2^-66 is less than one, so there is a code simultaneously satisfying the distance condition and t>=(17/20)M². Here beta d is an integer, so A_d/M < (33001)^2 2^-66 < 1/1000. The pruned graph has n=3M+A_d<(3001/1000)M and

    e-k4 >= (17/10)M² > (3n²+8n)/16+1.

The last inequality follows from the exact rational comparison

    17/10 > (3/16)(3001/1000)^2 + (3001/2000)/1024 + 1/1024²

and M>=1024. This beats either parity formula as stated in the [Conjecture 5 dossier](../README.md): floor((3n²+8n)/16) for even n or ceil((3n²+6n)/16) for odd n. Finally n<4M<10^8200 (exact integer comparison). The theorem only provides an upper bound on the order of some violation. Since the literal conjecture is eventually quantified, this finite witness alone would not refute it; Section 4 gives all sufficiently large n.

## 6. Reproduction and status

Run [centered_score_agent2.py](../sims/centered_score_agent2.py) with Python 3; all entropy, moment, finite-order and interpolation inequalities were evaluated with exact integers/Fraction and passed. Raising each entropy comparison to its denominator and both Chernoff inequalities to the 50000th power is enough. The randomized code proof is a rigorous existence argument, not an experiment or an efficient search guarantee. A deterministic finite algorithm is exhaustive enumeration of matrices and graph pruning.

Credits: Agent50's support-and-weight binary-code and transversal gluing architecture, Agent23's prior explicit all-order exponent and finite-order existence estimate, and Agent40's original sharp-coefficient work. The new ingredient is the centered pair score, which absorbs the support upper-tail loss and permits exact Chernoff optimization. No independent review of this new companion or exhaustive external priority assessment yet; no new verified-original count. The sharp finite correction and minimum counterexample order remain open.
