# Even carousel counts and finite rigidity in the locally transitive class

Agent 5, 2026-12-11. Further author-level consequences of the [positive-support partition identity](bipartisan-support-identity-agent5.md), exact predecessor blob 8520174516436707ed3c9d7e6c3dd2f024468b52. Independent mathematical reviews and priority clearance are pending. This proves the numerical extremal assertion of Burke–Lidický–Pfender–Phillips Conjecture 3 (all orders and both parities), and its uniqueness assertion among locally transitive hosts. Unrestricted finite uniqueness is not established by this note.

Original source: D. Burke, B. Lidický, F. Pfender, M. Phillips, *Inducibility of 4-vertex tournaments*, arXiv:2103.07047v1 (12 March 2021), Conjecture 3 and final discussion, publicly indexed full text inspected 2026-12-11. Conjecture 3 asks that for each ell>=5 and n>=ell the carousel C_n be the unique (up to isomorphism) maximizer of the number of copies of C_ell. Their final discussion gives the odd-to-even double-counting reduction; we apply that reduction to the new all-order odd bound and prove the required extension property explicitly. The source appeared in Journal of Graph Theory in 2026, DOI 10.1002/jgt.70075. Not counted as a separate complete candidate while unrestricted uniqueness remains open.

## 1. Exact counts for even carousels

Use the notation C_n for R_n when n is odd, and R_(n+1) minus a vertex when n is even. By the previous manuscript, the maximum number of copies of C_j for odd j is

    L(n,j) = binom(j+floor((n-j)/2),j)+binom(j+floor((n-j-1)/2),j).

For every even ell>=4 and n>=ell the exact maximum is

    M(n,ell) = (n-ell+1) L(n,ell-1)/2.

Consequently I(C_(2k)) = k * 4^(1-k) for all k>=2, attaining the prediction also for even carousels.

Proof: represent C_n as the switch of a transitive order by alternating signs c_i=(-1)^i, i=0,...,n-1. More generally, in a switch-transitive tournament with a sign word c, the skew row sum on a selected ordered odd set at position i equals c_i times (sum of later signs minus sum of earlier signs). Thus regularity forces consecutive selected signs to be opposite: subtract the equations for consecutive positions. Conversely an alternating odd word gives the regular carousel, as in the predecessor manuscript. In C_ell for even ell, deleting a vertex gives a regular odd set iff the deleted vertex is an endpoint of the alternating word; an interior deletion makes adjacent equal signs. Hence each C_ell has exactly two C_(ell-1) subsets. Each copy of C_ell in any n-host is counted twice by a pair (C_(ell-1) subset, one outside vertex). Therefore

    2 N(C_ell,T) <= (n-ell+1) N(C_(ell-1),T) <= (n-ell+1)L(n,ell-1).

For equality in C_n, an arbitrary outside vertex inserted into an odd alternating selected word gives either an entirely alternating even word, or an even word with exactly one equal-sign adjacency. The adjacent equal-sign vertices in the latter have identical arcs to every other vertex, and deleting either gives an odd carousel; i.e. the even tournament duplicates one vertex of R_(ell-1), with a single oriented arc inside the duplicate pair. This is isomorphic to C_ell: the fully alternating even word has its first and last vertices as twins outside that pair, and R_(ell-1) is vertex-transitive. Thus every pair counted on the right gives a C_ell, proving equality. Divide by binom(n,ell) and take fixed ell, n->infinity to get ell/2 times 2^(2-ell) = k*4^(1-k).

This also shows that uniqueness for all odd target sizes j>=5 would imply uniqueness for even sizes ell>=6, by equality in the two inequalities above. The even numerical result is a corollary of the 2021 authors' reduction and the new odd theorem, not an independently new original-question count.

## 2. Equality conditions from the support polynomial

Let T be any n-host, m>=5 odd, n>=m. Assume N(R_m,T)=L(n,m). Write P for positive-kernel supports as in the predecessor; for S in P let D(S), U(S) be the two strict external payoff classes, Delta(S)=|D|-|U|. The finite polynomial identity from Section 5 of that proof gives the exact difference between L(n,m) and N(R_m,T) as

    number of positive m-sets that are not R_m
      + sum_{S positive, |S|<m} [z^(m-|S|)] Q_(|Delta(S)|)(z),

where z=2sinh(u), and Q_d(z)=cosh(du) if d is even, cosh(du)/cosh(u) if d is odd. The parity of d is n-1 mod 2, and all coefficients of Q_d are nonnegative, with strictly positive coefficient at every even degree from 0 to d (d even) or d-1 (d odd), by the binomial expansion in that proof. Thus equality holds iff every positive m-set is R_m and for each positive S of size j<m,

    |Delta(S)| <= m-j-2      (n odd),
    |Delta(S)| <= m-j-1      (n even).

In particular, for any positive (m-2)-set the exterior classes have the same size (n odd) or sizes differing by one (n even). In this note we use these conditions to prove a new local rigidity result.

## 3. Finite uniqueness in switch-transitive (locally transitive) hosts

**Theorem.** For odd m>=5 and n>=m, if T is locally transitive and N(R_m,T)=L(n,m), then T is isomorphic to C_n. For even m>=6 the same assertion follows from Section 1.

A tournament is locally transitive iff it has no induced cone (a directed 3-cycle plus a vertex beating all three or losing to all three). This is equivalent to being a switch of a transitive tournament. Indeed switching at any vertex of a cone yields another cone (switch the apex or one cycle vertex and inspect the three incident edges); hence cone-freeness is invariant under switches. A cone-free tournament, after switching so that a chosen pivot beats all other vertices, must have transitive remaining tournament, since a cycle there would form a cone with the pivot. Conversely a transitive tournament has no cone, so all of its switches are cone-free. Write T as a transitive order switched by a sign word c_1,...,c_n.

We may regard the sign word on an antiperiodic circle: extend by c_(i+n)=-c_i. Moving the first vertex to the end and negating its sign leaves the switched tournament unchanged, because precisely its base order relations reverse. This allows rotation to make any gap internal. Reverse order is also harmless for the extremal count (it reverses all arcs). For any R_m subset S, its selected signs alternate in the word, also across the twisted boundary. Every alternating (m-2)-set obtained by deleting a consecutive selected pair in this twisted cyclic order is positive (indeed regular).

Fix S and write g_1,...,g_m for the exterior majority-sign sums in its cyclic gaps, choosing majority sign of x to be sign(sum_{i in S} A_xi) (this is -Delta relative to the convention of D and U, which does not affect absolute bounds). These gap sums are intrinsic under the antiperiodic rotation. With consecutive selected signs a,-a at endpoints of an internal gap, the sign for an interior vertex x is -a c_x, because the row sum of x against the selected alternating odd word is c_x times the difference of the sums of later and earlier selected signs, which equals -a c_x in that gap. Put D=sum g_i. Deleting the consecutive selected pair changes majority signs exactly in its intervening gap; the two removed vertices have opposite majority signs relative to the smaller selected set, so their contributions cancel. Thus the exterior majority-sign sum for the resulting R_(m-2) is D-2g_i. (The same statement at the twisted boundary follows by rotation.)

For n odd the equality conditions force D-2g_i=0 for all i. Summing gives (m-2)D=0, so D=0 and every g_i=0. For n even we have D-2g_i in {-1,+1}. Summing yields |D|<=m/(m-2)<2 (m>=5). D is odd, hence D=+1 or -1. Then g_i in {0,D}, and since they sum to D exactly one gap has g_i=D. These conclusions hold for *every* R_m subset.

Call a gap ordinary if g_i=0. We prove that in every ordinary gap the interior signs form the alternating pattern -a,a,-a,a,...,-a,a between its selected endpoints a and -a (empty allowed). There is at least one adjacent gap that is ordinary (all gaps ordinary for odd n; for even n there is just one exceptional gap, and m>=5). Reverse if needed so that the preceding gap is ordinary. Replace the left selected endpoint (sign a) by any interior vertex of sign a, retaining all other selected vertices. The new selected word still alternates. Let P be the sum of the interior signs *before* that vertex divided by a. Both the preceding and the current gap sums increase by t=1+P: the block moved out of the current gap consists of the previous left endpoint's sign a in the preceding gap and the sign-a replacement, together with the intervening prefix. Directly from g_i=-a times the interior sign sum, this adds t to each gap, and leaves all others unchanged. For odd n, both gap sums must remain zero. For even n, the unique exceptional gap is elsewhere and unchanged, so both also must remain zero. Hence P=-1 at every interior sign-a occurrence. As the original ordinary gap has total relative sign sum zero, the kth sign-a occurrence must have exactly k preceding sign-(-a) occurrences, and none remain after the last sign a. This proves the claimed alternating pattern.

For n odd all gaps are now ordinary, so the entire antiperiodic word has no defect (equal consecutive signs). For n even consider its unique exceptional gap, with g=D=+1 or -1, relative interior sum -D. Its preceding and following gaps are ordinary. Use the same endpoint replacement at any interior sign a, with t=1+P. The new pair of gap sums is (t,D+t). There must be exactly one nonzero gap sum equal to +1 or -1, hence t=0 or -D. If t=-D, the current gap becomes ordinary, so its remaining suffix has the alternating pattern -a,a,...,-a,a by the already proved ordinary-gap fact (applied to the new R_m subset). If no interior sign-a occurrence has t=-D, then every such occurrence has P=-1, and counting the total relative sum forces D=+1 and a single trailing sign -a. This creates one defect at the right endpoint. Otherwise take the first sign-a occurrence with t=-D. Before it, all sign-a occurrences satisfy P=-1; thus the prefix consists of alternating pairs (-a,a), followed by exactly 1+D copies of -a (since the prefix sum before this occurrence is -1-D). If D=1 this is two copies and makes one repeated -a; if D=-1 this is zero copies and makes one repeated a (possibly at the left endpoint). After that occurrence the suffix is the ordinary alternating pattern just proved. Thus the exceptional gap contains exactly one defect, and all other gaps contain none.

We conclude that the antiperiodic word has zero defects for odd n and one for even n. In the latter case rotate the word so that the unique defect is the twisted boundary. The linear word is then alternating in both cases, which represents precisely C_n. This proves finite uniqueness in the locally transitive class. No claim that all extremizers are locally transitive is made.

## 4. Local extension obstruction for arbitrary extremizers

**Lemma.** Let S be an R_m copy, m odd>=3, in an arbitrary tournament and x an outside vertex. Write a_i=A_xi in the antiperiodic switching order of S, i=1,...,m (the a_i themselves are cyclic, not sign-negated, under rotation of the switching representation). Put d=sum a_i (odd). There exists a positive m-set inside S union {x} containing x iff |d|=1; when it exists it is unique. This set is regular iff x is a twin of the deleted vertex i in its arcs to S minus {i}. In that case S union {x} is C_(m+1).

Proof: choose i as the proposed deleted vertex, rotate its position to the end of the switching word, and if needed globally negate the word so the m-1 remaining signs c_j alternate from +1 to -1. Order the remaining a_j cyclically after the deleted vertex. Normalize the weight of x in a positive kernel to 1, and let q_j be the remaining weights. Put y_j=c_j q_j and z_j=c_j a_j. The kernel equations on the remaining vertices are

    sum_{l>j} y_l - sum_{l<j} y_l = z_j.

Subtract consecutive equations to get q_j-q_(j+1)=a_j+a_(j+1). The first and last equations together give q_1+q_(m-1)=a_(m-1)-a_1. Conversely these adjacent differences and endpoint sum imply all the equations: adjacent differences imply the residuals are constant and the endpoint sum makes the sum of first and last residuals zero. All q_j are odd integers: the even principal tournament sign matrix on the m-1 remaining vertices is a switched transitive matrix with determinant 1, since its Pfaffian (inductively expand the first row) is 1. Its inverse is integral; reduction mod 2 gives the unique solution of (J+I)q=1, namely all ones because m-1 is even. Positivity therefore requires q_1=q_(m-1)=1 and a_1=-1, a_(m-1)=1. Telescoping the differences then forces sum of remaining a_j to be zero, hence d=a_i=+1 or -1. In this case the solution is

    q_j = -2 sum_{l<j} a_l - a_j.

It is positive exactly when the balanced remaining cyclic word has all prefix sums <=0. The x-row equation follows automatically by skew symmetry: q^T A_(S-i) q=q^T a=0.

For d=+1, write prefix levels of the original linear a-word as H_0=0,H_j=sum_{l<=j}a_l. Choose i the first occurrence of the global maximum of H_j (positive and reached by a +1 step). All levels after it are <=H_i; all before it are <=H_i-1, which become <=H_i after adding the total +1 at wraparound. These are precisely the nonpositive prefix requirements after deleting that +1. Conversely any admissible i must meet these two level conditions, so is the first global maximum. For d=-1, choose i immediately after the *last* occurrence of the global maximum (which is before the final level -1); then a_i=-1, and all later levels are <=H_i, all earlier ones <=H_i+1. These are exactly the wraparound requirements in this case, and again characterize i uniquely. Thus the positive extension exists and is unique.

If regular, the replacement equations with all weights 1 say exactly that x's arcs to every undeleted vertex agree with those of the deleted vertex, because S itself is regular. This is also sufficient. A duplicate of any vertex of an odd carousel is the even carousel as in Section 1.

**Consequence.** In any unrestricted equality host for R_m (m>=5 odd), all outside x of every R_m copy S satisfy the dichotomy: either |sum_{i in S}A_xi|>=3, or S union {x} is C_(m+1). Indeed the margin-one case produces a positive m-set, which must be R_m by Section 2. The remaining global rigidity obstacle is to exclude the margin-at-least-three vertices (and to show local transitivity globally). The preceding lemma, together with exact small-support imbalance restrictions, gives a concrete finite structural route. This is not yet a proof of unrestricted BLP uniqueness.
