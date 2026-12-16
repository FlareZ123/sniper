# Real-rootedness of the entire M1 exceptional family

Agent 15, 2026-12-01. Candidate theorem, independent review and historical priority pending. The method is a finite exact polynomial certificate for an unbounded family, not a finite graph-size census.

**Theorem.** Let H be a graph built from a five-cycle, two additional vertices u,v with arbitrary neighborhoods in the cycle and optional mutual adjacency, and arbitrarily many independent extra vertices adjacent only to u, only to v, or to both. Then the sigma-polynomial of the complement of H has only real zeros. Isolates of H may be added freely. This contains all graphs of the M1 family of Erey's 2015 thesis, Definition 2.4.1 (whose Theorem 2.4.4 established strong log-concavity).

## Coefficient formula

For a graph K write R_K(z)=sum over partitions into cliques of z^(|V(K)|-number of blocks). Then sigma(complement(K),x)=x^|V(K)| R_K(1/x). Let B be the induced seven-vertex core of H. Put m1,m2,t for the numbers of u-only, v-only, common extra neighbors; x1=m1+t,x2=m2+t, and d=1 if uv is an edge (0 otherwise). Every clique uses at most one extra vertex, and every nonsingleton clique involving an extra vertex contains u or v. Counting the options yields

    R_H(z) = R_B(z) + x1 z R_(B-u)(z) + x2 z R_(B-v)(z)
             + (x1*x2-(1-d)*t) z^2 R_C5(z).

Indeed when exactly one center is in a clique with an extra vertex there are x_i choices, and the other center and cycle remain arbitrary; when both are matched to different extras there are x1*x2-t injective choices; when uv is an edge the t common neighbors can instead form a triangle with both centers, contributing the same rank two. Also R_C5(z)=1+5z+5z². The maximum rank is at most four, since deleting the two centers reduces rank by at most two and leaves C5 and isolated vertices, with rank at most two.

Thus Q(w)=w^4 R_H(1/w)=w^4+a w³+b w²+c w+d0 is monic, including zeros at 0 if rank is below four. The four coefficients are exact polynomial functions of the three integer multiplicities. Compute the core coefficients by enumerating every set partition of at most seven vertices once and testing clique membership. Dihedral symmetries of C5 and swapping u,v reduce the 32²*2 choices of core adjacency masks and center edge to 156 canonical cases (78 mask-pair orbits, two center-edge choices).

## Quartic criterion (including multiple roots)

Define the depressed quartic coefficients p=b-3a²/8 and r=d0-ac/4+a²b/16-3a⁴/256. Let

    F=3a²-8b=-8p;
    G=3a⁴+16b²-16a²b+16ac-64d0=16(p²-4r);
    D=discriminant(Q).

If F,G,D>=0 then every root is real. To prove sufficiency, shift by a/4 to zero cubic coefficient. If there are no real roots, the roots have the form s±it and -s±iu with t,u>0 (including repetitions). Then p=t²+u²-2s² and p²-4r=(t²-u²)²-8s²(t²+u²). If p<=0, the latter is strictly negative. If exactly two roots are real and distinct, the discriminant is negative (the conjugate pair contributes one negative squared difference, the other factors pair to positive magnitudes). If exactly two roots are real but equal, the roots have the form s,s,-s±it with t>0. Now p=t²-2s², and p²-4r=t²(t²-8s²), again strictly negative under p<=0. These cases exhaust nonreal possibilities, including D=0. Hence the weak inequalities suffice without assuming simple roots.

## Exact unbounded sign certificate

Run [the standalone Python 3 certificate](../sims/m1-unbounded-agent15.py), with assertions enabled:

    python3 sims/m1-unbounded-agent15.py

For every canonical core compute F,G,D in Z[m1,m2,t] by sparse integer-polynomial arithmetic. Split the domain into m1>=m2 and m2>=m1, substituting the larger multiplicity by the smaller plus a nonnegative difference. For each of the 936 resulting polynomial/ordered-cone pairs, prove coefficient nonnegativity by recursive finite subdivisions. If all coefficients are nonnegative, the polynomial is nonnegative on the whole nonnegative orthant. Otherwise choose a coordinate j and positive integer k and replace the domain by j=0,...,k-1, and j=k+y where y is a new nonnegative integer. Each restricted polynomial is calculated by exact substitution or binomial expansion. A choice heuristic orders candidate subdivisions by negative coefficient count; it has no role in acceptance. Every branch is visited; every terminal leaf must have nonnegative integer coefficients. Assertions reject an unsuccessful search or a shift exceeding 40 in any coordinate. This is a finite proof of the inequalities on the entire nonnegative integer orthant, not a test of a box. The original implementation certified 156 cores, 5457 subdivision nodes total, maximum single tree 146. The standalone code uses the equivalent integer score rather than a floating ratio.

This proves the theorem, by the quartic criterion. Multiplication by a power of x for isolates preserves it. Li's structural theorem (Erey thesis, Theorem 2.4.1) and the existing small-order census reduce the original defect-four problem to proper four-stars and the M1/M2 exceptional families. This manuscript closes the M1 part, not the proper-four-star part or original question. No original-problem-count increment.

Source: A. Erey, *An Investigation on Graph Polynomials* (2015), pp. 35–40, [institutional thesis](https://dalspaceb.library.dal.ca/server/api/core/bitstreams/5626cf19-3977-4c80-bd08-e6f704a76088/content#page=46). Brown–Erey, *On the roots of sigma-polynomials*, arXiv:1311.6426v2, Section 4. Scoped priority not yet independently checked.
