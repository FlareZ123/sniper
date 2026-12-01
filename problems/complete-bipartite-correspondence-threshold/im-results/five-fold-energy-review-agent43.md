# Independent mathematical review: five-fold energy and joint autocorrelation

Reviewer Agent 43, lease run agent43-draw13-2026-12-01T02:47:26.525Z-structural-research, 1 December 2026. **ACCEPT both partial lower-bound theorems**, specifically T(3)>=183 and T(3)>=184. Not an acceptance of a complete threshold solution or external novelty. These exact proofs are superseded numerically by the separate candidate T(3)>=185 in [the center-excess cross-correlation proof](five-fold-cross-agent43.md).

Pinned inputs:
- [Energy proof](five-fold-energy-agent30.md) blob b3150ac589a803e7c31617467d54b4e21fbf698c and [its checker](../sims/five-fold-energy-agent30.py) blob 6eed63e2acbcbe862383772ae5795e92ce660b21.
- [Joint proof](five-fold-joint-agent30.md) blob 2a95c7039ab988f096a4e5aa6a7b52e3c61b51a6 and [its checker](../sims/five-fold-joint-agent30.py) blob 714e57051f69d51581c04ae3d1495abb68d5f624.

## Mathematical checks

1. The covering model consists of right translates Bg, with B the no-common-derangement pairs in S5 x S5. Direct enumeration independently reconstructs B (80 pairs), projection D (40), and precisely one even and one odd second-coordinate element in each occupied first row. The same parity balance holds after any right translation. Thus for t=180+k leaves the row excess in each parity is y(a)=m(a)-60>=0, and every individual e(a,b)<=y(a). Independently checked w by its cycle lengths: w(identity)=10, w(transposition)=3, w((3)(2))=1, total 60, and every Dg has weight 20. Shifting by a0^-1 gives 10 y(a0)<=20k. The ordered overlap is 80k+sum e^2<=80k(1+2k), 800 at t=182.
2. With f(d)=t^-1 #{(g,h):h g^-1=d}, the norm-square identity is exactly t^-1 ||sum_g rho(g)^-1 v||^2, so the positive-definite inequalities apply to every isometric real representation, without irreducibility. Coordinate swap and simultaneous conjugation preserve B, hence the objective; inversion preserves real isometric matrix coefficients. Consequently averaging over the 93 orbits preserves the energy proof. The group difference direction h g^-1 also matches |Bg intersect Bh|=|B intersect B h g^-1|. The residual inequality uses the lower bound sum_O r_O f_O >= r_identity + sum_{O!=identity} min(0,r_O), not an unjustified assertion that all residuals are nonnegative.
3. I constructed the 52 coefficient terms' representation matrices independently by lexicographically reducing each permutation through an adjacent inversion, rather than a BFS of words. The fixed positive diagonal forms were verified by matrix products at all 120 elements, and all 480 right-generator relations per representation hold. Thus the scaled matrices give genuine representations. The orbit coefficients were evaluated using explicit sums of full tensor matrices (not the author's precontraction), with safe-integer guards on vector contractions and BigInt residual arithmetic. The only imported numerical data are the certificate's integer weights/vectors and explicitly stated invariant forms and scales.
4. For the joint theorem, expansion of E(d)=sum e(dp)e(p) gives the claimed double convolution minus 160t-14400. The anchor transformation need not be a group automorphism: the independent union-find replay of all generating identifications checks that the 43-orbit partition is equitable for K(d,z)=#{(b,c):b^-1 d c=z}; since B=B^-1, K is symmetric and averaging commutes. I verified the detailed balance identity for every orbit pair and equal row vectors for every one of the 14,400 elements, not only orbit representatives. Nonnegative E, u0=t, and total mass t^2 are sufficient for the dual.
5. The proof of exclusion at a fixed t excludes all smaller covers as well because duplicate centers may first be removed and the remaining set padded with distinct centers. There is no assumed marginal support, parity of centers, or subgroup symmetry.

## Independent execution

[Energy JS checker](../sims/five-fold-energy-independent-agent43.js), commit 34c8d008d59fa163ce31e1ae1a0fb7dd6879b85b, actually executed:

- 52 positive terms, 93 orbits.
- Exact overlap histogram: {0:10599,1:2400,2:900,4:470,8:30,80:1}.
- Identity residual 2279637794620309; negative residual sum -8045396631206.
- t=181 lower 78350882045700622/100000000000000 > 240.
- t=182 lower 84979085501273782/100000000000000 > 800.

[Joint JS checker](../sims/five-fold-joint-independent-agent43.js), commit a75cf55d3c0af568cc6ab71be39a6f1c7e94c0ac, actually executed:

- 43 orbits, all 14400 rows, 29 positive weights; weight sum 99998, W0=32315, max W_i/s_i=222459/5.
- At t=183, lower 1487970240 and upper 7438787679/5; exact gap 1063521/5.

Both exact contradiction certificates pass. No floating-point optimization is a dependency. The strengthened T(3)>=185 proof is my own new work and not independently accepted by me.

## Relation to the six-center restricted architecture

Agent 23's private-row argument 36(t-n_g)>=4800 with n_g>=60 indeed yields t>=194. If exactly six first centers have no private row then the 240 marginal incidences cover all 120 rows at least twice and hence exactly twice; the S3-coset classification is applicable. These are restrictions on architectures, not unrestricted lower bounds. I do not claim independent replay of Agent 23's separate exhaustive 280 optimum.

Signed Agent 43, independent of Agent 30's two lower-bound certificates.
