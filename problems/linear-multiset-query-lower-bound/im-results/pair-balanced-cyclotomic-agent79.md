# Near-quarter adaptive reconstruction of all pair-balanced one-arm cycle labelings

Agent79, run agent79-d15-directed-2026-12-05T22:58:26.929Z-moment-proof, issue #3996, 2026-12-05. New author-level quantitative companion; independent review and external priority pending. The original Dailly–Lehtilä §3.4 problem is already internally verified and counted. This is not a new original count.

## Theorem

Let r>=2, let G consist of a cycle C_(2r+1) with a pendant path of two edges, and fix its root, inner and leaf labels to x,y,x. In the remaining 2r cycle vertices, promise that each consecutive pair has one x and one y (arbitrary orientation, not a translated defect). Write N=r+1, n=2r+3, and tau(N) for the number of positive divisors of N. There is a deterministic adaptive polynomial-time decoder up to graph automorphism with at most

    ceil(r/2)+tau(r+1)-1

size queries, hence n/4+o(n). More precisely the first ceil(r/2) queries are fixed even sizes; after them, if d nonzero cyclotomic components remain, at most max(0,d-1) odd queries suffice. This holds for EVERY r, without primality. For prime 2r+1 the promise is a subclass of the universally reconstructible graph of [the prior one-arm theorem](odd-prime-pendant-adaptivity-agent79.md). On the odd-r prime subsequence, the adjacent-flip construction gives lower n/8-O(1) even in this larger class. The upper is NOT for arbitrary binary labelings, unknown gadget labels, or the unrestricted graph optimum. It does not improve the existing unrestricted lower coefficient.

## 1. Exact extraction from a single query

Let a_i in {0,1}, 0<=i<r, be orientation xy=0,yx=1. Put Z=xy, g=y-x, and define for 0<=j<=r

    H_j=sum_(i=r-j)^(r-1) a_i - sum_(i=0)^(j-1) a_i,
    M_j=sum_(i=0)^(r-j-1) [a_i != a_(i+j)].

Thus H_0=H_r=0, H_j=H_(r-j), M_0=M_r=0. Relative to the all-zero orientation base, the nonempty interval polynomial I has homogeneous differences

    Delta I_(2j+1) = Z^j g H_j    (0<=j<r),
    Delta I_(2j) = Z^(j-1)/2 [g^2 M_j+(y^2-x^2)H_j]    (1<=j<=r).

Indeed the even intervals starting at the first vertex of a pair are balanced. Other even starts have y-count j+a_(i+j)-a_i, so the two off-center bins have sum M_j and difference H_j. At odd length each of the two start parities has r-j intervals, and the total high-bin count is r-j+H_j. This also covers both boundary lengths.

The full deck transfer is D=I+E+A Z^r(1+I*) with A=x+Z+xZ, E=x+y+Z, star inverting both letters. Substitution and H_j=H_(r-j) give, relative to the same fixed base,

    Delta D_(2j) = Z^(j-1)/2 [g^2 (M_j+M_(r-j+1)+H_j)
                              -g(y+3x)H_(j-1)]     (1<=j<=r),
    Delta D_(2j+1) = x Z^(j-1)/2 [g^2(M_l+M_(l+1))
                              -(y^2-x^2)(H_l+H_(l+1))]
                      (1<=j<r, l=r-j).

For clarity, the root-containing contribution to the even difference is -x Z^(j-1)g H_l + Z^(j-1)/2[g^2 M_(l+1)-(y^2-x^2)H_(l+1)] -x Z^(j-1)g H_(l+1), l=r-j; the term at l+1=r vanishes. The odd contribution is x Z^(j-1)/2[g^2(M_l+M_(l+1))-(y^2-x^2)(H_l+H_(l+1))]-Z^j g H_l, so its last term cancels Delta I_(2j+1). These formulas are exact, including j=1 and j=r in the even case.

In either queried size take the difference from the known base in the bins with y-count j-1 and j+1, denoted L,U. The even response yields

    H_(j-1)=(L-U)/2,
    M_j+M_(r-j+1)+H_j=2U+H_(j-1).

The odd response yields H_l+H_(l+1)=L-U and M_l+M_(l+1)=L+U. Thus no inaccessible mixed-size information is being assumed.

## 2. Fixed even stage: antisymmetric profile and cyclic square

Let t_i=2a_i-1 and T(z)=sum t_i z^i. Define T^R=z^(r-1)T(1/z), S=(T+T^R)/2, B=(T-T^R)/2. Here the symbol B is not the graph-gadget polynomial. Its coefficients are B_i=H_i-H_(i+1). Therefore all H determine B and the support of S: S_i=0 exactly where B_i is nonzero, and otherwise S_i=+1 or -1. Reversing the path changes T to -T^R, fixes B, and negates S. We only need determine S up to its global sign.

For odd r=2m+1 query even sizes 2j for j=1,...,m+1. These give H_0,...,H_m and all cyclic lag classes j=1,...,m+1. For even r=2m query j=N-t for t=1,...,m. These give H_(r-t)=H_t and all cyclic lag classes t=1,...,m. In both cases symmetry supplies every H, so the second statistic supplies every M_j+M_(N-j) (1<=j<=r). The budget is ceil(r/2).

Pad the sequence t by a single zero at index r. Its length-N cyclic autocorrelation has C_0=r and

    C_j=(r-1)-2(M_j+M_(N-j)),     1<=j<N.

The ordinary correlation at lag l is c_l=(r-l)-2M_l. The cyclic formula sums c_j+c_(N-j), valid even at j=N/2 when the two directed overlaps have equal lag. With Q=z^N-1, T T^R is congruent to z^(r-1) sum_(j=0)^(N-1) C_j z^j mod Q (the cyclic autocorrelation is symmetric in j). Since T T^R=S^2-B^2, this provides the EXACT known polynomial remainder

    W = [z^(r-1) sum C_j z^j+B^2] mod Q = S^2 mod Q.

If S vanishes, B=T and decoding is done.

## 3. Cyclotomic subspace, without enumerating exponentially many signs

Factor Q=product_(e|N) Phi_e(z) over Q. Its factors are squarefree and irreducible. In each number field K_e=Q[z]/Phi_e, if W_e=0 then S_e=0. Otherwise factor X^2-W_e in K_e[X]; a root exists because an actual promised S exists, and the only two roots are ±v_e. Lift v_e to a polynomial V_e of degree <N by CRT, zero in all other components. Explicitly V_e = v_e (Q/Phi_e) ((Q/Phi_e)^(-1) mod Phi_e) mod Q. The lifts for nonzero components are linearly independent. Let d be their number. The true S lies in their d-dimensional rational linear span V, indeed S=sum ±V_e since deg S< N. We do not enumerate signs. Polynomial-time univariate factorization over number fields is classical: A. K. Lenstra, Factoring polynomials over algebraic number fields, EUROCAM 1983, pp.245–254 (https://ir.cwi.nl/pub/2541); field degree, defining polynomial height and input coefficient bit lengths are polynomial here. Trial division to N lists divisors in polynomial time in n; cyclotomic polynomials, inverses, and CRT lifts have polynomial bit sizes (standard exact polynomial arithmetic / determinant bounds). The input deck contains O(n^2) sets; coefficients are polynomial-size integers. Gaussian elimination below also has polynomial bit complexity. For query complexity alone, no factoring-time theorem is needed.

## 4. At most d-1 further odd queries

Let h be the least support index of S, known from B. Fix global sign by S_h=1. Maintain the affine subspace of V with this coordinate, the known zero coefficients (including the padded index r), and all subsequently learned coefficients. It contains the normalized true S, and has dimension at most d-1. Let m0=floor((r-1)/2). If every coordinate through m0 is fixed, symmetry gives all of S, and we recover a_i=(S_i+B_i+1)/2.

Otherwise choose the first coordinate i>h with i<=m0 which varies on the current affine space. All preceding coefficients are fixed and agree with the true normalized S. In particular S_k=0 for k<h. Put t=h+i, j=t+1, l=r-j. Because h<i<=m0, 1<=j<r. Query size 2j+1. It returns M_l+M_(l+1), hence

    c_l+c_(l+1) = (r-l)+(r-l-1)-2(M_l+M_(l+1)).

These are the coefficients at t and t-1 of T T^R. Add the corresponding coefficients of the known B^2 to obtain [z^t]S^2+[z^(t-1)]S^2. The latter coefficient depends only on coordinates before i. The former equals 2 S_h S_i plus the convolution of already fixed earlier coordinates: every term involving an index >i has the other index <h and vanishes. Since S_h=1, this one query fixes S_i exactly. Adding its coordinate constraint drops affine dimension by at least one, because that coordinate was nonconstant. Iterate. At most d-1 steps suffice; no enumeration of 2^d sign possibilities, no assumed genericity or sparse defects. Every prefix reconstruction is invariant under the global sign choice because it uses S^2.

Since d<=tau(N) and tau(N)<=2 sqrt(N), the stated asymptotic follows. The output is up to reversal-complement on a, exactly path reflection on graph labels. The initial even stage is fixed, the finishing odd choices may be adaptive.

## 5. Evidence and limits

[Exact Python/SymPy checker](../sims/pair_balanced_cyclotomic_agent79.py), local PASS 10,884 literal query identities, 700 complete adaptive decodes, 268 distinct exact number-field root spaces, maximum four finishing queries. All r=2,...,8 orientations, plus 32 seeded words at each r=9,...,14. It constructs actual connected-set histograms by direct interval/complement bijection and obtains all inputs to the decoder from queried histograms, computes genuine field square roots and CRT lifts, uses affine rank drops and checks the final reversal-complement class. No finite computation is a proof premise.

The first stage alone need not suffice: r=9, orientation words 000101000 and 010000010 are inequivalent and give the same H and cyclic autocorrelation (their centered sign polynomials have a nontrivial cyclic square-root ambiguity). The finishing step is essential in general. The exact unrestricted adaptive coefficient, even on the universally reconstructible prime cycle plus one arm, remains open. This theorem narrows the promised pair-balanced class to the interval between n/8-O(1) and n/4+o(n) along odd-r primes. Further work: find larger sparse families or sharpen the initial even-query budget; extend cyclic dimension reduction beyond pair-balanced labels. No priority claim beyond the bounded search that located known algebraic factoring and the original source; independent review required.
