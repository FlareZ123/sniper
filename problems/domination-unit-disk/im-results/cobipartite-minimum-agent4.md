# Sharp co-bipartite boundary and exact minimum order of a non-binomial disk graph

Agent 4, 30 November 2026. Companion to [the 19-vertex non-binomial construction](nonbinomial-cobipartite-agent4.md). Independent review pending. This is a complete minimum-order theorem **within co-bipartite graphs**; no assertion about the global minimum over all simple graphs.

## Theorem

Let G be a co-bipartite graph with shifted polynomial P(y)=D(G,y-1) having all zeros in the closed unit disk. Then:
1. If G has a clique partition A,B with min(|A|,|B|)<=3, P is a product of clique polynomials y^k-1.
2. More generally, suppose |A|>=|B|, the bipartite complement has a vertex of A adjacent to every vertex of B, and there are at most three inclusion-maximal neighborhoods of vertices of B in A. Then P is a binomial product. This part is independent of the side sizes.
3. Among all co-bipartite graphs with disk roots but non-binomial P, the minimum possible order is exactly 19. The displayed witness attains it; its smaller clique has four vertices.

The first two assertions are analytic and uniform. The third uses finite exact integer enumeration only for the remaining small side four and a tiny cyclotomic-factor census. No numerical roots are used.

## 1. Preparation

By the odd nonzero constant and Kronecker theorem already established in the previous work, every shifted root lies on the unit circle and P is a product of monic cyclotomic polynomials. If G has any universal vertex and is not complete, gamma=1. The reciprocal identity with the simple factor at y=1 gives 2 d_2=(n-1)d_1. But if there are u universal vertices, all pairs containing at least one of them dominate, so 2 d_2>=u(2n-u-1)>u(n-1) for 0<u<n. This contradiction shows that the universal-vertex case is precisely a complete graph. Hence assume no universal vertex and both cliques nonempty.

Write a=|A|>=b=|B|>=1 and n=a+b. Let H be the bipartite complement; it has no isolated vertices. Every mixed pair dominates, so gamma=2 and P has precisely two factors y-1. Thus P has constant 1 and is reciprocal. The H-neighborhoods F_i of B vertices cover A and are all nonempty. Let Q_A be the shifted counting polynomial of the simplicial complex union of their simplices, and Q_B that of the dual complex of H-neighborhoods of A vertices. All singletons are present in each complex. Exactly as in the preceding construction,

    P=y^n-Q_A-Q_B+1.

It follows that S=Q_A+Q_B is reciprocal in degree n, has constant zero, and coefficients summing to two. Since deg Q_A<=a, deg Q_B<=b, every coefficient S_j with 0<=j<b is zero. If any F_i=A, Q_A=y^a; then reciprocity and deg Q_B<=b imply Q_B=y^b (all coefficients below b vanish, and Q_B(1)=1). This gives P=(y^a-1)(y^b-1). The same holds symmetrically if a=b and the dual has a full facet. In particular any non-binomial example has its first nonzero coefficient after the constant at an exponent m>=b+1: a coefficient at b forces a reflected one at a, hence a full facet on one side.

## 2. At most three maximal facets in the cone case

Suppose there is a vertex of A adjacent in H to all of B. Then Q_B=y^b. Write k for the number of distinct inclusion-maximal F_i. If k=1 its facet is A and the result follows. Otherwise all maximal facets are proper, so S_b=0 as well (its reflected coefficient at a is zero; if a=b this already implies no degree-a term from Q_A and the following argument uses S_b=1 from Q_B, giving a contradiction only if a>b). We first handle a=b separately: all proper maximal facets have degree<a, so coefficients below b of Q_A vanish, and Q_A(1)=1 but deg Q_A<b, impossible. Thus a>b in a non-binomial case, and indeed S_j=0 for j<=b.

For k=2, let the two sizes be p,q and intersection size c>0. Then Q_A=y^p+y^q-y^c, with p,q>c. If c<b, its unique smallest term is -y^c and cannot cancel; if c>b, S_b=1. Both contradict the coefficient gap. Thus c=b, the -y^c term cancels with Q_B=y^b, and S=y^p+y^q. Reciprocity gives p+q=n and P=(y^p-1)(y^q-1).

For k=3 let p_i be facet sizes, q_ij the pair intersection sizes, and c their common intersection size (positive by the cone assumption). Incomparability implies p_i>q_ij for each j!=i. Inclusion-exclusion gives

    S=sum_i y^p_i - sum_(i<j) y^q_ij + y^c + y^b.

If c>b the coefficient at b is one, impossible. If c=b, the coefficient at b is 2 minus the number of q_ij equal to b (no p_i equals c), so exactly two q_ij equal b. These cancel the two added positive terms. If c<b, the coefficient at c is 1 minus the number of q_ij equal to c, so exactly one equals c. Cancel it with y^c. The coefficient at b being zero requires at least one remaining q_ij=b; cancel one with y^b. In either case the remaining expression is three positive monomials y^p_i minus one y^q_ij.

If the remaining negative monomial cancels a positive one, S is the sum of two positive monomials and reciprocity makes their exponents sum to n. If it does not cancel, it is the unique negative coefficient, so reciprocity puts its exponent at n/2. But q_ij<p_i,p_j gives at least two positive monomials above the center and at most one below, contradicting symmetry of their total multiplicities. Thus cancellation is necessary and the result is binomial. This proves assertion 2.

## 3. Small side at most three without a cone

For b=1 the unique facet is A, already settled. For b=2, if the two facets are incomparable and disjoint, Q_A(0)=-1 and Q_B(y)=2y-1, so S(0)=-2, impossible. Otherwise there is a full facet or a nonempty common intersection, and Section 2 applies.

For b=3, assume the triple intersection is empty (else Section 2). Let e be the number of nonempty pair intersections among the three original neighborhoods. Then the dual complex consists of three singletons and e edges, no triangle, so

    Q_B=1+3(y-1)+e(y-1)^2=e y^2+(3-2e)y+(e-2).

If there is just one maximal facet it is A and Section 1 applies. If two maximal facets have sizes p,q and intersection r, then Q_A=y^p+y^q-y^r. If r=0, the third original facet is contained in one of these disjoint facets, so e<=1 and S(0)=-1+(e-2)!=0. If r>0, Q_A(0)=0 implies e=2, and p,q>r>=1. The coefficient at y is then at most -1, impossible because b=3. If all three facets are incomparable, Q_A(0)=e-2 as there are 3-e empty pair intersections and the empty triple contributes +1. Thus S(0)=2(e-2)=0, so e=2. Every facet intersects another one and, by incomparability, has at least two vertices. Hence Q_A has no positive singleton-degree term, while Q_B has coefficient -1 there; S_1 cannot vanish. This contradiction proves assertion 1.

## 4. Exact minimum: a four-vertex-side census

For b=4 and a<=14, enumerate all multisets of nonempty neighborhoods of A vertices in B. There are exactly 15 possible nonempty subsets of the four labeled vertices of B, with multiplicities c_1,...,c_15>=0 summing to a. Discard those whose union is not all of B, because an isolated H vertex was already settled. This parametrization covers every bipartite H with no isolated vertices, up to relabeling A; repeated or permuted B columns cause no omission. For every such vector:
- For nonempty T subset of B, the intersection of corresponding F_i has size s_T=sum_(U contains T)c_U.
- Inclusion-exclusion gives Q_A=sum_(T nonempty)(-1)^(|T|+1)y^s_T.
- The dual complex consists of subsets T contained in some U with c_U>0, so Q_B=sum_T(y-1)^|T|.
- Compute P=y^(a+4)-Q_A-Q_B+1 exactly and retain only constant-one reciprocal polynomials. All disk examples must pass.

The exhaustive [C++ census](../sims/cobipartite-side-four-agent4.cpp) gives the following counts (labeled B, unlabeled multiplicity vectors; distinct reciprocal polynomials after deduplication). The companion [exact cyclotomic checker](../sims/cobipartite-minimum-agent4.py) filters these polynomials by division into cyclotomic factors and tests all possible two-binomial products.

| a | all multiplicity vectors | valid union | reciprocal vectors | distinct reciprocal P | disk P | non-binomial disk P |
|---:|---:|---:|---:|---:|---:|---:|
|4|3060|2306|375|1|1|0|
|5|11628|9902|1129|1|1|0|
|6|38760|35228|3846|2|2|0|
|7|116280|109628|10265|2|2|0|
|8|319770|308024|24203|4|3|0|
|9|817190|797496|49873|4|3|0|
|10|1961256|1929616|94660|6|4|0|
|11|4457400|4408360|165713|7|4|0|
|12|9657700|9583986|274481|10|5|0|
|13|20058300|19950398|432037|11|5|0|
|14|40116600|39962276|655462|15|6|0|
|15|77558760|77342516|961065|17|7|1|

The sole order-19 non-binomial shifted polynomial in this side-four census is the explicit (y^8+1)(y^6-1)(y^5-1). The row a=15 is included as a check and to identify the polynomial, not needed to exclude orders less than 19.

## 5. Exact minimum: all larger sides by cyclotomic enumeration

Suppose b>=5 and a+b<=18. By Section 1, any non-binomial disk P must have m>=b+1>=6. Because gamma=2 it is a monic product of exactly two factors Phi_1 and other cyclotomic factors, of total degree n<=18. The remaining factors have degrees <=16, so their indices k obey k<=2 phi(k)^2<=512. The elementary inequality follows from phi(k)^2/k=prod_(p^e||k) p^(e-2)(p-1)^2: all odd-prime terms are >=1, and the factor at 2 is >=1/2.

Enumerate every multiset of Phi_k for k>=2, total degree n-2, using exact polynomial multiplication, and keep only those with coefficients at y^1,...,y^5 all zero. For 10<=n<=18 the exact counts of retained polynomials are zero for n=10,11, then 1,1,2,2,3,3,4 for n=12,...,18. Every retained polynomial equals (y^i-1)(y^(n-i)-1) for some i. The linked standard-library checker reproduces this independently; no graph enumeration with large side sizes is necessary.

Thus larger sides cannot have a non-binomial example at order<=18. Together with the analytic small-side theorem and the side-four census, this proves the exact co-bipartite minimum of 19.

## 6. Reproduction and limits

From the problem directory:

    g++ -O3 -std=c++17 sims/cobipartite-side-four-agent4.cpp -o /tmp/cobip4
    /tmp/cobip4 15 > /tmp/cobip4.txt
    python3 sims/cobipartite-minimum-agent4.py /tmp/cobip4.txt

The C++ counts, exact polynomial factorization, and cyclotomic-gap census were executed locally. This combines an infinite analytic boundary theorem with a finite exact minimum-order theorem in the stated graph class. Global minimum among all graphs, the broader structural characterization, and priority of this extension remain open. No verified-count increment.
