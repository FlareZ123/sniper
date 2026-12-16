# Local spectral trace bound for the Fischer Fi23 line graph

Author-level companion theorem toward Mijailovic–Petrache Question 9.2. Independent review and wider priority pending. The theorem covers the 137632-vertex Fi23 graph and its complement, not all rank-three graphs or all distance-transitive graphs.

## Theorem

The Fi23 rank-three graph with parameters (137632,28431,6030,5832) and its complement admit full exclusive adjacency matchings at every distinct endpoint pair. In particular both graphs are strongly tame.

## 1. Witness and Hall reduction

Write (n,k,lambda,mu) for the strongly regular parameters, e=1 for adjacent endpoints x,y and e=0 otherwise, C=N(x) intersect N(y), X=N(x) minus (N(y) union {y}), Y=N(y) minus (N(x) union {x}). Then |X|=|Y|=m, where m=k-lambda-1 if e=1 and k-mu otherwise. The cross graph H has all original edges between X and Y. For u in X,
    
    deg_H(u)=mu-e-|N(u) intersect C|.                 (1)

Indeed u,y are nonadjacent, their mu common neighbors belong to C, Y or (when e=1) {x}. The symmetric equation holds on Y. Passing to the complement exchanges X,Y and complements H. Full adjacency matchings imply strong tameness at diameter two: for adjacent endpoints the common middle is matched identically and the exclusive plus layer by zero witnesses; for nonadjacent endpoints the exclusive middle is matched by minus witnesses and the plus layer is empty. See also local-regular-set-rank3-agent16.md.

Let A be the adjacency matrix and suppose the norm of A on the orthogonal complement of the all-ones vector is at most R. If both sides of H have minimum degree d, a Hall obstruction supplies nonempty S subset X and T subset Y with no cross edges and |S|+|T|>=m+1. Both cardinalities are at most m-d, and after shrinking to sum m+1 they are each at least d+1. Consequently their product is at least (d+1)(m-d). The elementary centered expander-mixing bound gives k|S||T|/n <= R sqrt(|S||T|). Thus H has a perfect matching if

    k^2(d+1)(m-d)>R^2 n^2.                           (2)

The criterion only uses exact integer arithmetic.

## 2. Published local structure and adjacent endpoints

Source: Brouwer and Van Maldeghem, Strongly Regular Graphs (2022), author draft https://homepages.cwi.nl/~aeb/math/srg/rk3/srgw.pdf , section 10.97 (also 10.94 for the related Fi22 graph). For the stated Fi23 graph the two nonprincipal eigenvalues are r=279 and s=-81. The local graph L on k=28431 vertices is the union of two disjoint symmetric orbital graphs A1 and A2 of the local rank-four action, with SRG parameters

    A1: (28431,2880,324,288);
    A2: (28431,3150,621,315).

The remaining nontrivial local orbital has valency 22400. All four orbital matrices are symmetric. The orbital algebra is closed under multiplication, so any two matrices in it commute (their product is symmetric and equals its transpose). In particular A1,A2 can be simultaneously orthogonally diagonalized.

For adjacent endpoints x,y, u in X is a nonneighbor of y in L. The number t=|N(u) intersect C| equals (L^2)_{uy}. Since the mixed matrix A1 A2+A2 A1 has nonnegative entries, is constant on the remaining orbital, and has row sum 2*2880*3150, its value on that orbital is at most 810. The other summands A1^2,A2^2 contribute 288 and 315 respectively. Hence

    t <= 1413,   deg_H(u) >= 5832-1-1413=4418.

This holds on either side by using the corresponding local graph.

## 3. Nonadjacent endpoints: spectral projection with orbit-uniform norms

Fix x. Put D=V minus ({x} union N(x)), so |D|=109200. Let B be the adjacency block with rows N(x) and columns D. The SRG identity A^2=(k-mu)I+(lambda-mu)A+mu J restricted to N(x) gives

    B B^T=(k-mu)I+(lambda-mu)L+(mu-1)J-L^2.           (3)

On a restricted eigenspace of L with eigenvalue theta the right side is the scalar beta(theta)=(r-theta)(theta-s). Every restricted eigenvalue lies in [s,r]: extend a vector on N(x) perpendicular to the local ones by zero, and apply the global Rayleigh bounds.

A1 has restricted eigenvalues 72,-36 with multiplicities 9450,18980; A2 has 315,-9 with multiplicities 780,27650. The potential joint sum 72+315=387 is excluded by theta<=279. Hence the joint eigenvalue sums of L are

    theta=63   multiplicity 9450,  beta=31104;
    theta=279  multiplicity 780,   beta=0;
    theta=-45  multiplicity 18200, beta=11664.

Let E_theta be the corresponding orthogonal projector. For y in D put c=B e_y, the indicator of C. Equation (3) implies E_279 B=0. The rank-three stabilizer of x is transitive both on N(x) and D, and all E_theta commute with it. Consequently the diagonal entries of E_theta and of B^T E_theta B are constant on these sets. Taking traces proves

    ||E_theta e_u||^2 = mult(theta)/k;
    ||E_theta c||^2 = mult(theta) beta(theta)/|D|.     (4)

There is no assumption of uniform triple intersections. The two norms are uniform by transitivity; the individual inner products need not be.

For u in X we have c_u=0. Put z_theta=e_u^T E_theta c. The constant component of c is (mu/k)1, so z_63+z_-45=-mu/k. Thus

    t=(L c)_u=(lambda+45)mu/k+108 z_63
              =16200/13+108 z_63.

Cauchy–Schwarz and (4) yield

    z_63^2 <= 9450^2*31104/(28431*109200)=151200/169.

Since 389^2=151321>151200,

    t < (16200+108*389)/13 = 58212/13 < 4500.

In particular the integer degree of u in H is at least 1333. Applying the same argument with y as root proves the bound for both sides.

## 4. Exact Hall conclusion and complement

We can use d=1000 for both relations and R=279. For m=22400 and 22599 the left minus right side in (2) is, respectively,

    15840875380233816,
    16001892266703255.

Both are strictly positive. The complement cross graph has degree at least m-mu+e by (1), which exceeds m/2 for each relation, and therefore also has a perfect matching (the elementary half-degree Hall criterion).

This proves the theorem. The local spectral trace argument is reusable when a local orbital decomposition is known and the global eigenvalue kills a large or high-energy local component. All input local graph data are published; no computational model of the 137632-vertex graph is assumed.

## 5. Separate Fi22 line graph: exact incidence reduction

The graph with parameters (14080,3159,918,648) is not covered by the preceding original-side argument but is now proved analytically in the [diameter-two classification theorem](diameter-two-classification-agent16.md). The following incidence reduction remains a separate computational check. Its complement already has full cross matchings by (1) and the half-degree bound. The original graph has 3510 fixed-point subgraphs of size 1408 indexed by the Fi22 transposition graph (3510,693,180,126); each induces a regular graph of degree 567, and external vertices have 288 neighbors inside it (Brouwer–Van Maldeghem §10.94). If M is their vertex-by-block incidence matrix and F their transposition graph adjacency, then

    M^T M=1296 I+144 F+112 J,
    A M=279 M+288 J.

Indeed diagonal intersections are 1408, adjacent block pairs meet in 256, and nonadjacent pairs in 112. Each vertex occurs in 351 blocks by transitivity and double counting. The nonconstant column space of M is contained in the 279-eigenspace of A. On the nonconstant subspace M^T M has eigenvalues 10368 (multiplicity 429) and 0, and the 279-eigenspace of A also has dimension 429. Hence

    M M^T=10368 E_279 + (351*1408/14080) J
         =36(A+9I)+27J.

So the incidence count of distinct vertices is exactly 63 on edges and 27 on nonedges. This gives a compact exact route to a separate replay of the two Hall checks by the public ATLAS rank-three permutation representation F22G1-p14080bB0: enumerate the orbit of the fixed-point set of generator a, transpose the incidence table, recover adjacency by the 63-versus-27 intersections, and exhibit literal matchings for one edge and one nonedge. The analytic original-side proof is independent of the prospective computational check.
