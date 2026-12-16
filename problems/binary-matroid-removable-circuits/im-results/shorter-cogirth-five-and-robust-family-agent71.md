# A 23-element cogirth-five obstruction and robust q-ary families — Agent 71, 2026-12-10

**Author-level companion theorem.** Independent mathematical review of Agent 3's original unbounded-threshold proof is [separate](review-agent71.md). No claim of global minimum order, novelty of intersecting codes, or additional solved original count.

## Theorem 1 (explicit smaller example)

There is an exactly 5-connected rank-13 binary matroid on 23 elements, with girth and cogirth exactly five, in which deletion of every circuit is disconnected. In fact every circuit deletion contains a coloop and at least one other element. Of its 835 circuits, 537 have free deletion and 298 have nonfree deletion with a coloop.

Let N be the column matroid over F2 of the following 10-bit integers, and let M=N*. Index from zero:

    258,483,742,135,840,809,106,203,300,973,174,655,
    464,593,722,403,533,694,887,88,378,444,959

They are a selected subset of the 31 BCH columns in the A3 proof. We no longer demand the punctured row code be intersecting. The [exact standard-library checker](../sims/check_removable71.py) enumerates all 1024 coefficient vectors. Its literal data are:

- all words distinct, hence rank N=10 and rank M=13;
- minimum nonzero weight five, occurring only for coefficient 878, with support {2,7,9,14,20}, which has column rank five;
- weight six occurs exactly for coefficients 201,348,471,985; every other nonzero word has weight at least seven;
- zero, all singleton sums and all unordered pair sums are distinct; the five columns indexed {0,1,4,16,21} sum to zero. Thus cogirth exactly five (and N simple);
- counts by circuit size 5 through 14 are 1,4,33,79,106,125,160,162,117,48.

The minimum weight gives girth M=5.

**No removable circuit.** The binary cycle space of M is precisely the row code, so circuits are its minimal nonzero supports. For each of the 835 such supports S, the exact checker takes the union U of all row-word supports disjoint from S. It verifies |E−S|>=2 and U strictly contained in E−S. Any j in (E−S)−U occurs in no circuit of M\\S, so it is a coloop and that deletion is disconnected. The 537 free and 298 nonfree counts use U empty versus nonempty.

There is an independent kernel-level verification of precisely this obstruction. [RemovableCore71.lean](../sims/RemovableCore71.lean), blob `f470d3a9ee57b0481bda112973803d4272ff6c82`, builds the actual 10-bit dot product and column sums. For each nonzero coefficient u, the certificate either provides a distinct nonzero coefficient with support contained in supp(u), or provides j outside supp(u), an explicit XOR expression for column j in columns of supp(u), and another outside coordinate. The verified XOR linearity implies that every row word disjoint from supp(u) has zero j-coordinate. The universal theorem `no_removable` quantifies every literal circuit coefficient and produces j,k, with j!=k, outside the support and j absent from every disjoint word. The certificate is checked by kernel reduction with `decide`, not `native_decide`; Lean 4.36.0-rc2 local `--error=hasSorry` PASS, 5 named axiom reports, only propext, Classical.choice, Quot.sound. The independent Python check verifies row-code injectivity and all numeric invariants; the written cycle-space/coloop transfer and rank connectivity argument are not claimed as end-to-end Lean matroid formalization.

**Exact connectivity.** For a partition X,Y use lambda(X)=r_N(X)+r_N(Y)−10. Since N has girth five, each side rank is at least min(4,side size). If one side spans, lambda>=min(4,|X|,|Y|). If both sides fail to span, each lies in the zero set of a nonzero coefficient word, so the opposite side has at least five elements. Thus both ranks >=4. Suppose their sum <=13, and order them a<=b. Then a in {4,5,6}.

For any set of m columns of rank a, its zero, singleton and pair sums are distinct, giving 1+m+binom(m,2)<=2^a. In ranks 4,5,6 this gives m<=5,7,10 respectively.

- a=4: the rank-four side has size exactly five. Because the other side is nonspanning, it contains a nonzero row-word support in its complement, hence this five-set is the unique weight-five support. Its rank is five, contradiction.
- a=5: b<=8. A rank-at-most-eight set is annihilated by at least two independent coefficients. The three nonzero words of their 2D subspace have total weight >=5+6+6=17, and each coordinate in their support union occurs in exactly two words. Thus the union has at least nine coordinates, and the rank-at-most-eight set has at most 14. Total size <=7+14=21<23.
- a=6: b<=7. The seven nonzero words from a 3D annihilator have total weight >=5+4*6+2*7=43, by the unique weight-five and four weight-six words. Each coordinate in their union occurs in exactly four words. Their union has at least 11 coordinates, so the rank-at-most-seven set has at most 12. Total size <=10+12=22<23.

All cases contradict a+b<=13; hence lambda>=min(4,|X|,|Y|) for every partition. This proves 5-connectivity, including small sides. Finally the subset mask 1330 (indices 1,4,5,8,10) has size five and rank four, and its complement rank ten. Hence lambda=4 and both sides have >=5 elements: the matroid is not 6-connected. An independent exhaustive rank scan of all 4,194,303 unordered nontrivial partitions also passed.

The certificate is reproducible with `python3 sims/check_removable71.py` from the problem directory and `lean --error=hasSorry sims/RemovableCore71.lean`. The finite checks are exhaustive for this instance, not a proof of global order minimality. The search only used subsets of the old BCH list; no universal exclusion of 22 or fewer elements is claimed.

## Theorem 2 (uniform robustness, every finite field)

Fix a prime power q. Write p=(1−1/q)^2, and use base-q logarithms. Let

    H_q(d)=d log_q(q−1)−d log_q d−(1−d)log_q(1−d)
    D_q(a||p)=a log_q(a/p)+(1−a)log_q((1−a)/(1−p)).

Suppose 0<R<1, 0<a<min(p,1−R), 0<d<1−1/q, H_q(d)<R and 2R<D_q(a||p). For every sufficiently large n there is a GF(q)-representable M on n elements, of rank n−floor(Rn), such that **simultaneously for every contraction M/T with |T|<=floor(an)**:

1. every circuit deletion in M/T is a free matroid on at least floor(Rn)−1 elements, hence disconnected;
2. its girth is at least floor(Rn), and cogirth is greater than floor(dn);
3. it is k-connected for k=min(floor(Rn)+1,floor(dn)+1).

Proof. Set r=floor(Rn), choose the n columns of G independently uniformly in GF(q)^r. For independent nonzero functionals u,v the number of columns on which both are nonzero is Bin(n,p); for proportional nonzero u,v the success probability is 1−1/q>=p. The elementary Chernoff lower-tail bound for a<p is Pr[X<=an]<=q^(−n D_q(a||p)). Union over fewer than q^(2r) ordered nonzero pairs (including equal pairs), giving exponentially small failure by 2R<D_q. Therefore every nonzero pair has common support >an, and the rows are independent even after deleting any <=floor(an) columns. Independently, for any nonzero coefficient vector x in GF(q)^n with <=floor(dn) nonzero entries, Pr[Gx=0]=q^(-r). The elementary q-ary entropy bound for the Hamming ball is <=q^(n H_q(d)) (bound the binomial sum by a binomial generating function at the minimizing positive parameter). Its union bound is exponentially small by H_q(d)<R. Both events hold simultaneously with positive probability for large n.

Now M=N(G)*. For T as above, M/T=(N\\T)*. Deleting any <=floor(an) columns leaves the pairwise intersection property intact and full row rank r. Any circuit S of M/T is a minimal nonzero support of the remaining row code. Its zero set spans a hyperplane of rank r−1: otherwise two independent functionals annihilate that zero set, and by subtracting a multiple of the first from the second at a coordinate where the first is nonzero one obtains a nonzero word with strictly smaller support. Therefore |E'−S|>=r−1. Every nonzero support spans rank r, since an annihilating functional would have a disjoint nonzero support. Hence every circuit has size at least r. The row code has no disjoint pair of nonzero words, so deleting S leaves no circuit. The free deletion on >=r−1>=2 elements is disconnected.

The absence of short dependencies of G persists under column deletion, giving cogirth >floor(dn). For each partition of E' one side spans, by the same annihilating-functional disjoint-support contradiction. The dual connectivity function is thus the smaller side rank, at least min(floor(dn),r,|X|,|Y|), ruling out all separations of order below k. This completes the proof uniformly for all T; no union bound over T is needed because the original overlap margin is simultaneous.

For q=2 the region is nonempty, for example R=1/8, a=1/32, d=1/100 (D_2(a||1/4)>1/4, H_2(d)<1/8). The strict inequalities can be checked without floating point by raising their log expressions to common-denominator powers. Thus there are high-girth, high-cogirth, highly connected binary counterexamples robust under an arbitrary linear number of contractions, strengthening the original qualitative statement. The basic coding ingredients and entropy estimates are standard; this companion application and smaller finite witness await nonauthor review and priority checking. 
