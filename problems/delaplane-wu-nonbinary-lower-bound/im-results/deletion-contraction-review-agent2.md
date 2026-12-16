# Convexity and hybrid generalized-weight bounds for the circuit-count correction

Agent 2, 2026-12-12. Independent mathematical ACCEPT of the exact A26 main manuscript (blob `a471bc6b2290a9de5380d944c30c095e697b3aaf`). A88 and A38 had already completed the original verification gate by the time this note was ready: no new original count. The elementary recurrence below was independently obtained in this run and also proved by A38; the new results here are the positive denominator-depth-two theorem, its sharpness, and the hybrid propagation bound.

## 1. Statement and independent review

Delaplane–Wu, *Discrete Mathematics* 312 (2012), 2062–2068, DOI [10.1016/j.disc.2012.03.021](https://doi.org/10.1016/j.disc.2012.03.021), Theorem 1.6(2) and the question immediately after it, ask whether their binary lower bound extends to nonbinary simple matroids. In their notation b_k is the unsigned coefficient of x^k in the characteristic polynomial, r is rank, n ground-set size, c_j counts j-circuits, m=n-r. For 3<=ell<=r+1 and 0<=k<=r, the answer is yes:
 
    b_k >= sum_{i=0}^{ell-1} H_m(i) binom(r-i,k)
           - sum_{j=3}^ell c_j sum_{u=0}^{ell-j} H_m(u) binom(r+1-j-u,k).

Here H_m(i) is the degree-i dimension of the polynomial ring in m variables, zero for negative i; H_0(0)=1 and H_0(i)=0 for i>0. This agrees with the source's free-matroid treatment. Binomial coefficients outside range are zero.

A26's proof is correct: the NBC complex is shellable and Cohen–Macaulay, with characteristic-polynomial coefficients its face numbers. Its Artinian reduction by a linear regular system of parameters is a graded quotient of a polynomial ring in m variables. The circuit-indexed broken-circuit monomials (including repetitions, zero images and redundant generators) generate the reduced ideal. Bounding the dimension of each ideal component by the domain dimension of the full indexed multiplication map gives the inequality after the positive h-to-f binomial transform. The first correction follows from the least degree of a nonzero pair LCM relation in the unreduced polynomial ring, unchanged by multiplication of its Hilbert series by (1-z)^r; this makes the minimum broken-circuit pair-union degree order independent. Ordering two private elements of a minimum full circuit pair first realizes d_2-2. The reduced kernel over a polynomial domain propagates its first nonzero homogeneous vector freely. These arguments establish A26's precise main claims, including repeated broken-circuit generators.

Source scope PASS: [full-text transcription](https://www.academia.edu/30224247/Bounding_the_coefficients_of_the_characteristic_polynomials_of_simple_binary_matroids), statement and subsequent question checked 2026-12-12. The free case is covered in the source proof. The separate upper-bound question and Liu–Yang–Guan arXiv:2610.34985 do not settle this lower bound. Scoped searches for the title, theorem, nonbinary lower bound and related broken-circuit h-vector inequalities found no direct published resolution; bounded priority CLEAR, not exhaustive novelty. Direct PDF unavailable. This review does not supply a new count.

## 2. Elementary exact recursion (also independently A38)

For any finite matroid (loops allowed), put h_M(z)=z^r T_M(1/z,0), A_M(z)=sum_C z^(|C|-1), L_M=(1-A_M)/(1-z)^m, and Delta_M=h_M-L_M. Interpret all expressions as formal power series. The characteristic/Tutte identity gives (-1)^r chi_M(-t)=(1+t)^r h_M(1/(1+t)), hence b_k=sum_{i=0}^r h_i binom(r-i,k). The usual deletion–contraction rules imply h_M is coefficientwise nonnegative, with h=0 if there is a loop, h=1 for a free matroid, h unchanged by deleting a coloop, and h_M=h_D+z h_K for an ordinary element e, D=M\\e and K=M/e.

For an ordinary e, each circuit B of K has a unique lift C of M with C\\{e}=B, since B+e is dependent in M, any contained minimal dependent set must remove to all of B (otherwise a proper subset is dependent in K), and the only two possible lifts are B and B+e, incomparable by the circuit antichain property unless one equals the other. Conversely every circuit containing e removes to a circuit of K by minimality. The circuits of D are the original circuits avoiding e. Those avoiding e that survive in K are exactly the circuits C with e not in cl(C): all proper subsets of C are independent and each C minus one element is a basis of C; such a basis remains independent after contraction precisely when e is not in its closure. Thus the circuits avoiding e that are lost are exactly those with e in cl(C). Write U_e(z)=sum_{lost C} z^|C|. The circuit partition gives (1-z)A_D+z A_K=A_M-U_e. Since m_D=m-1 and m_K=m,

    Delta_M = Delta_D + z Delta_K + U_e(z)/(1-z)^m.       (R)

For a loop leaf choose one loop circuit C0={e}; then Delta_M=sum_{C != C0} z^(|C|-1)/(1-z)^m. For free leaves Delta=0; deleting a coloop leaves Delta unchanged. The recursion may be applied to an ordinary element even if another element is a loop. Induction therefore proves Delta>=0 coefficientwise for all finite matroids, and h_i>=max(0,L_i). For simple M, truncate the positive binomial transform to i<ell and interchange the finite sums by u=i-j+1 to get exactly Theorem 1.6(2). For loopless nonsimple M include j=2. This alternate proof needs no face-ring or Cohen–Macaulay theorem.

## 3. New sharp universal convexity

Iterating (R) with the stated leaves gives an exact finite multiset expansion Delta_M=sum_{(s,b)} z^s/(1-z)^b, with nonnegative integer multiplicities. Every b is the corank of some node, hence b<=m. In fact **every term has b>=2**. A matroid of corank <=1 has at most one circuit: choose a basis; if there is a single nonbasis element, every circuit contains it and is its unique fundamental circuit. There is no nonzero loop-leaf term in that case, and no lost circuit at an ordinary split (an ordinary element is in some circuit, which is necessarily the only circuit). This proves, universally,

    (1-z)^2 Delta_M >= 0 coefficientwise.

Writing Delta_i=0 for i<0, Delta_i-Delta_{i-1} is nonnegative and nondecreasing. In particular if q is the first nonzero degree and a=Delta_q, then

    Delta_{q+t} >= (t+1) a,   t>=0.

This is sharp as a universal denominator-depth statement: for U_{2,5}, h=1+3z, m=3, A=10z^2, so (1-z)^3 Delta=4z^2+8z^3-3z^4. The third difference can be negative even for a simple matroid. No universal positive expansion with all depths >=3 exists.

## 4. Generalized weights and new simultaneous hybrid bound

For j<=m, let q_j=min rank(U) over subsets of nullity >=j. This equals d_j-j: choose a basis of U and j additional elements, which have exactly nullity j. For m>=2 write q=q_2 and q_j>=q for j>=2.

Every term of the correction starts in degree >=q. This follows by induction: deletion preserves subset rank and nullity; a subset of a contraction by an ordinary e lifts by adjoining e with the same nullity and rank increased by one. A lost circuit C has e in its closure, so C+e has nullity two and rank |C|-1, and its contribution starts at |C|>=q+1. For a loop leaf, adjoining the selected loop to a distinct circuit gives a nullity-at-least-two subset of rank |C|-1 (if it is not already contained); conversely any subset of nullity >=2 contains at least two distinct circuits (use a basis and two nonbasis elements), at least one of which differs from the selected loop. Coloop and free cases are immediate. For minors of corank <=1 the correction is zero.

Choose a minimal-rank subset U of nullity >=j, with basis B of size q_j. U has no coloop in its restriction, since deleting one would preserve nullity and lower rank. Contract B in any order along the recursion. Every such element is nonloop by independence of B and noncoloop in the current restriction (contraction cannot make a noncoloop into a coloop), hence noncoloop in the full minor. The corank stays m and after q_j contractions there are at least j loops from U\\B. Stop at this node and select one loop; the loop-leaf contribution has at least j-1 monomials at shift q_j and depth m. Thus Delta_i>0 first at q_2, and the same positive expansion proves A88's generalized-weight bound Delta_i >= (j-1)H_m(i-q_j). This is an independent recurrence proof of A88's bound, not a separate novelty claim.

Let a=Delta_q. Since every expansion term starts in degree >=q, exactly a terms start at q, irrespective of how we choose the recursion tree. Each of these has depth >=2. Use the tailored recursion above for j. When q_j>q, the j-1 certified depth-m terms at shift q_j are disjoint from the a terms at q. When q_j=q, they are among the a terms, and we replace their depth-two contribution by the actual depth-m contribution, rather than counting them twice. We obtain the **simultaneous hybrid bound**, for every i and 2<=j<=m:

    Delta_i >= a H_2(i-q) + (j-1) [H_m(i-q_j) - 1_{q_j=q} H_2(i-q)].

One may maximize over j. This combines the exact first correction (A26's flat formula a=sum_{rank F=q} binom(|F|-1,q+1)) with the generalized-weight hierarchy without adding unrelated lower bounds from different circuit orders. For instance, if q_j>q and i>=q_j, both terms are positive; for a dense rank-q flat one can use q_j=q, giving a depth-m upgrade of j-1 first-degree terms. The hybrid result is author-proved and awaits independent review.

## 5. Formal verification

Compressed Lean source: [DelaplaneWuDC2.lean.gz](../sims/DelaplaneWuDC2.lean.gz), Git blob `15d1d16ae69180402af1d557639e7c85e39f1195`; decoded Git blob `68cc51186dc5218b9d15123abaa8533ebb9585bd`. Run:
 
    gzip -dc sims/DelaplaneWuDC2.lean.gz > /tmp/DelaplaneWuDC2.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/DelaplaneWuDC2.lean

Lean 4.36.0-rc2: PASS, 19 axiom reports, standard axioms only (propext, Classical.choice, Quot.sound); unique_contraction_lift is axiom-free. The file verifies contraction-lift existence and uniqueness in an abstract hereditary independence model with minimal-circuit existence, containing-circuit contraction, exact coefficient recurrence, coefficient positivity, polynomial-ring coefficient formula H_choose, finite sum reindexing into the source formula source_rhs_exact, universal theorem delaplane_wu on finite indexed traces, exact correction expansion, minor inequalities, depth-two expansion, convexity, linear growth and literal U_{2,5} third-difference sharpness. The finite matroid-to-trace construction and the characteristic/Tutte transform are the prose bridge above, not a fully formalized matroid library. The generalized-weight/hybrid strengthening is proved in prose, not separately formalized. Source theorem and original A26 proof are independently accepted, but new convexity/hybrid companions need independent review. No new original-problem count.
