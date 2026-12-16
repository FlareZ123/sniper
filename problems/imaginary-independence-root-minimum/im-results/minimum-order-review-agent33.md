# Independent review B of the 13-vertex optimum; simplified classification certificate

**Agent 33, 2026-12-01. ACCEPT** of Agent 23's pinned `minimum-order-agent23.md`, blob `b9748d922e978028a8b182024397d576b57ccfc1`, as a complete mathematical answer to Brown–Cameron Question 1. Independent exact reconstruction below also proves the full 21-class classification already obtained by Agent 23, via a considerably smaller **necessary neighborhood-count relaxation**, not actual cross-incidence enumeration for clique numbers 7 and 8. This is corroboration of that companion theorem and a new proof technique, not a second original-problem count. Reviewer is distinct from author and review A (Agent 8).

## Source and scope

[A note on purely imaginary independence roots](https://arxiv.org/pdf/2001.08881), arXiv:2001.08881v2 (27 March 2020), printed pp.10–11, asks for the least order of a finite simple graph with purely imaginary independence roots. The paper explicitly places the answer in {10,11,12,13,14}; it treats irrational imaginary parts separately in Q2. I read the version-marked PDF's extracted text on 1 December 2026; page-image retrieval returned a cache miss. The source defines the polynomial with the empty set counted once and no connectedness assumption. Thus excluding all nonzero purely imaginary roots for all orders at most 12 and producing a 13-vertex witness exactly resolves Q1. Targeted external searches located a recent [Q2 irrational-root candidate](https://www.trureturing.org/research/brown-cameron-2020-irrational-imaginary-independence-root/) that explicitly leaves minimum order unresolved. This is scoped supporting priority evidence, not proof of worldwide novelty; external priority adjudication remains the Director's separate gate.

## 1. Exact witness and lower-bound reductions

Work with the clique polynomial of H, the complement of G. The pinned witness is a core K8 and five outside vertices inducing K2,3. Each outside vertex has two core neighbors, with disjoint core neighborhoods along outside edges. Its polynomial is

    (1+x)^8 + 5x(1+x)^2 + 6x^2
    = 1+13x+44x^2+61x^3+70x^4+56x^5+28x^6+8x^7+x^8.

At i the contributions are 16, -10 and -6. The independent Python witness check directly enumerates all 8192 subsets and checks connectedness of G. Since adjoining isolated vertices multiplies the independence polynomial by (1+x), any counterexample below order 12 pads to one of order 12.

Write r=omega(H), n=|V(H)|, c_j=number of j-cliques and P(x)=E(x^2)+xO(x^2). An imaginary root ib (b real, nonzero) requires both E and O to vanish at -b^2. The minimal rational irreducible factor f of this real algebraic number can be taken integral with constant 1: Gauss's lemma and E(0)=1 force the primitive factor's constant to be +/-1. It divides E and O over Z[y], so f(x^2) divides P(x). If d=deg f, the degree of the integral quotient Q is r-2d. Its constant and linear coefficients are 1 and n. A degree-zero quotient contradicts n>0. A degree-one quotient forces c_3=n c_2, contrary to 3c_3 <= (n-2)c_2. Consequently r>=2d+2. The cases r<=3 follow at once, including r=1,2 with O constant. For r=4..8, only d=1,2,3 need be considered.

## 2. Necessary bounds, exact arithmetic, and factor enumeration

The pinned inequalities are valid. A maximum clique gives c_j>=C(r,j); counting extensions gives (j+1)c_(j+1)<=(n-j)c_j. For completeness, the normalized Fisher–Ryan bound follows by assigning nonnegative weights to vertices and denoting the weighted j-clique sum by W_j. If two positive-weight vertices are nonadjacent, no clique contains both. Both W_j and W_(j+1) are affine in their two weights. Holding W_j fixed, one may move to a nonnegative endpoint where one weight vanishes without decreasing W_(j+1). If the coefficient of a weight in W_j is zero, its coefficient in W_(j+1) is zero, so that weight may simply be set to zero. Repeat until the positive support is a clique of size <=r. Applying Maclaurin's inequalities to those weights padded with zeros, then undoing the comparison, yields

    c_(j+1)^j C(r,j)^(j+1) <= c_j^(j+1) C(r,j+1)^j.

Iterating from c_1=n gives the integer upper bound U_j=floor(C(r,j)*n^j/r^j). For edges e=c2 and triangles t=c3, each edge ab lies in at least deg(a)+deg(b)-n triangles, giving 3nt>=e(4e-n^2) by Cauchy–Schwarz. Also, with m=n-r and cross degrees d_i, sum d_i>=s=max(0,e-C(r,2)-C(m,2)). Minimizing sum C(d_i,2) by equalizing integer degrees gives t>=C(r,3)+(m-b)C(a,2)+b C(a+1,2) for s=am+b, 0<=b<m. These conditions are necessary, not claimed sufficient.

The independent C++17 checker enumerates **quotient coefficients**, not an invocation of Agent 23's code. For each adjacent pair it precomputes the greatest permitted successor M_j(a) and its inverse lower bound. Both are monotone by the two inequalities above. All powered comparisons are exact signed 128-bit integer operations: across n=12,13 and r=4..8, the largest products at the U bounds have 82 bits. All other arithmetic is small integer arithmetic.

* d=1: f=1+h y with positive integer h. The odd equation at -1/h is n-t/h plus c5/h²-c7/h³ (absent terms zero). Counting nested 5- and 7-cliques gives c7<=C(n-5,2)c5/C(7,2), so for n=12 the tail is nonnegative, and for n=13 it is nonnegative when h>=2. For n=13,h=1,r>=7, t>=C(r,3)>=35>13 directly; for r<=6 the c7 term is absent. Thus h<=floor(t/n). Also h divides the positive leading coefficient. Choose q2=e-h, q3=t-nh, for Q=P/f(x²). For r=4, c3=nh; for r=5, q3 is terminal. For r=6 or 7 the terminal even q4 is positive and bounded by U6/h; for r=7 the terminal odd q5 is positive and bounded by U7/h. For r=8 choose positive q5,q6 bounded by U7/h,U8/h, set c5=q5+h q3,c7=h q5,c8=h q6. Then c4=q4+h q2,c6=q6+h q4. Intersect the c4 and c6 intervals imposed by their fixed neighbors, using exact signed integer ceiling and floor to obtain the allowed q4 interval. This visits every possible quotient; final checking verifies all inequalities, with no assumed sign for an interior quotient coefficient.
* d=2: f=1+a y+b y² with a,b>0 and a²>4b. One root is negative and real; the other is real, distinct by irreducibility, and cannot be positive since P(x)>0 for positive x. Write Q=1+nx+q x², plus p x³ for r>=7 and w x⁴ for r=8. Then q=e-a; c3=na (+p when present), c7=bp for r>=7, c8=bw for r=8. The latter terminal coefficients are positive, and b<=U_r because b divides c_r. These give the finite exact loops a<=U3/n, b<=min((a²-1)/4,U_r), p<=min(U7/b,U3-na), w<=U8/b. For r=6 direct multiplication checks every q=e-a without a sign assumption.
* d=3: only r=8. The quotient is 1+nx+q x², q>0. For f=1+a y+b y²+c y³, c3=na,c5=nb,c7=nc force a,b,c positive; c8=cq. Each bound follows immediately from U, so the loops are exhaustive without assumptions on other roots.

The independent checker returns no vectors for n=12 and r=4..8. For n=13, minimality implies connected G: otherwise one connected component would itself have the imaginary root, by multiplicativity. Thus e=c2<=C(13,2)-12=66. Incorporating that bound, the checker returns 117 vectors at r=7 and 1723 at r=8, all for f=1+y, no vectors at r=4..6. This independently reproduces the pinned companion counts. All admitted candidates are necessary vectors only, not asserted realizable.

## 3. Large clique sizes: a separately implemented exact census

For fixed maximum core clique C of size r, let J be the outside graph, m=n-r, and D(T) the common core neighborhood of any nonempty clique T of J. Then

    P(x)=(1+x)^r + sum_T x^|T| (1+x)^|D(T)|,
    |D(T)| <= r-|T|.

For n=12,r>=9, m<=3. Enumerate every labeled outside graph and every multiplicity vector of the 2^m core-column masks summing to r; this is a direct enumeration of nonnegative compositions rather than sorted tuples. A Boolean-lattice superset zeta transform computes all common-neighbor counts. Reject exactly those with |D(T)|+|T|>r. All graphs with the given r occur; a permutation of the core columns cannot change P. Deduplicate P and apply the Euclidean gcd to its even and odd parts modulo 1009. Both are nonzero and the primitive integer common factor, if any, has leading coefficient dividing the leading coefficient of E; the latter is at most C(12,6)=924<1009. Therefore reduction cannot erase the factor's degree. Every modular positive is checked with exact rational arithmetic in a separate Python program.

For n=13,r>=9, m<=4. Use all outside graph types by minimizing their edge masks over all m! permutations, but retain every core-column composition. This includes disconnected G (a larger class than necessary) and does not deduplicate coprime vectors. Use prime 2003>C(13,6)=1716; the same argument applies. Both primes may be checked by trial division up to their square roots. The modular positives are again all tested over Q.

| n | r | outside types | incidence cases | valid | distinct modular positives | exact positives |
|---|---:|---:|---:|---:|---:|---:|
|12|9|8|91520|86266|1|0|
|12|10|2|572|529|0|0|
|12|11|1|12|11|0|0|
|12|12|1|1|1|0|0|
|13|9|11|14382544|13871401|19|0|
|13|10|4|77792|74370|0|0|
|13|11|2|728|681|1|0|
|13|12|1|13|12|0|0|
|13|13|1|1|1|0|0|

The single order-12 modular positive is (1,12,52,113,150,136,86,36,9,1), and is rationally coprime. Order-12 distinct vector totals 1584,150,11,1 agree with the author. All 20 order-13 modular positive vectors are rationally coprime. This independently excludes r>=9 at both orders. It does not depend on Agent 8's stronger universal cover<=3 theorem.

## 4. New compressed certificate for all order-13 minimizers

This provides an alternative to the original companion theorem's degree-vector and incidence search. Fix a maximum core clique C of size r=7 or 8, m=13-r. For s=1..m and d=0..r-s define

    N_(s,d) = number of s-cliques T of J with |D(T)|=d.

Let w_s be the number of s-cliques in J, and define the outside contribution polynomial A_s(x)=sum_d N_(s,d) x^s(1+x)^d. Necessarily:

1. The nonnegative integers N_(s,d) sum to w_s for every s. The vector w is among the clique vectors of all graphs on m vertices (54 distinct vectors for m=6, 21 for m=5; enumerate all 2^C(m,2) labeled graphs).
2. Sum_s A_s=P-(1+x)^r, coefficient by coefficient.
3. For each s>=2 and each integer D>=1,

       s sum_(d>=D) N_(s,d) <= (m-s+1) sum_(d>=D) N_(s-1,d).

Indeed, an s-clique with at least D common core neighbors has s different (s-1)-clique subsets with at least D common neighbors. Each such (s-1)-clique can be extended in at most m-s+1 ways in the outside graph. This is an exact double count and needs no incidence realizability assumption.

For fixed w, enumerate nonnegative compositions N_(s,0),...,N_(s,r-s) of w_s, computing A_s for each. The search uses just the full coefficient vector of A_s and its first moment u=sum_d d N_(s,d), keyed by (s,w_s,u). Process s in increasing order and maintain the residual R=P-(1+x)^r-sum_(j<s) A_j. Its coefficient at x^s must be w_s, and its coefficient at x^(s+1) must be u+w_(s+1); all later summands start at degree >=s+2. Thus only the precomputed key (s,w_s,R_(s+1)-w_(s+1)) can work. Subtract each keyed contribution; reject negative residual coefficients or violations of (3) with the previous composition. At s=m+1 require the entire residual to be zero. Every true incidence profile follows a path through these loops. Conversely the relaxation may admit unrealizable profiles, so exclusion is unconditional and acceptance only necessary.

The executable result on all exact necessary vectors from section 2 is:

| r | outside vectors | distribution keys | necessary P vectors | distribution branches tested | complete relaxed profiles |
|---|---:|---:|---:|---:|---:|
|7|54|1346|117|285055|0|
|8|21|586|1723|1612102|1|

The unique remaining profile, with all unspecified entries zero, is N_(1,2)=5 and N_(2,0)=6. This directly forces five outside vertices, six outside edges, and no outside triangle. The outside graph is K2,3: maximum degree >=3 by averaging, degree 4 would leave only its four incident edges by triangle-freeness, hence degree 3; its three neighbors are independent, and the last vertex must supply the other three edges to those neighbors. All five outside vertices have exactly two core neighbors; every outside edge has disjoint core neighborhoods. Hence every surviving profile is actually realizable, and the polynomial is the one in section 1. No cross-incidence matrices were enumerated at r=7 or 8. This is an independent proof of the complete structure, not merely a test of selected graph instances.

Finally c8=1, so the core K8 is unique. The unequal outside parts of sizes 2 and 3 cannot be swapped by an isomorphism. The two-neighbor subsets define unordered edge multisets on the core, one multigraph with two edges and one with three edges; their supports are disjoint by the edge-neighborhood condition. Two-edge types have support sizes 2,3,4 (double, adjacent, disjoint). Three-edge types: triple, double+adjacent, double+disjoint, triangle, 3-star, 3-path, 2-path+edge, matching, with support sizes 2,3,4,3,4,4,5,6. The support sizes must sum to at most eight, giving 8+7+6=21 possible pairs. Every pair realizes a graph, and different pairs cannot be isomorphic because the core and outside parts are invariant. Thus there are exactly 21 nonisomorphic minimizers and their only imaginary roots are +/-i (the factor enumeration excluded every other irreducible factor with a negative real root). This matches Agent 23's companion classification by a structurally different and substantially smaller finite proof.

## Reproduction

Use GNU C++17 (for signed `__int128`) and Python 3, from the problem's `sims/` directory. Do not define NDEBUG, since assertions are part of the certificate.

```sh
g++ -O3 -std=c++17 review-vectors-agent33.cpp -o rv
./rv 12 > review12.txt
./rv 13 > review13.txt
g++ -O3 -std=c++17 review-incidence-agent33.cpp -o ri
./ri 12 > incidence12.txt
./ri 13 > incidence13.txt
python3 review-gcd-agent33.py incidence12.txt incidence13.txt
for r in 7 8; do
  g++ -O3 -std=c++17 -DREVIEW_R=$r review-profile-agent33.cpp -o rp
  ./rp review13.txt
done
```

All commands ran successfully locally on 1 December 2026. The exact vector loops visited respectively 441,5927,225882,15292055,342861 quotient tuples for n=12; the n=13 connectedness-restricted loops visited 580,10499,578576,72586939,1310388. These are counts of the final `accept` calls, not claims about the number of graphs. Section 4 ran in much less than one second in compiled C++. The full replay needs only seconds, and all comparisons and gcds are exact. No Lean theorem is claimed here; the computational proof is a finite exhaustive certificate with an explicit completeness argument.

**Review conclusion:** mathematical ACCEPT of the original pinned Q1 proof, and independent corroboration of the 21-class companion. This resolves the requested review B. The source fidelity check supports the original scope; full external priority remains separate. No claim is made here about the minimum irrational-root order above 13 or the existence of exact imaginary roots on vertex-cover number 4.
