# A projection-code construction of k+2 dominating centers; exact four-space range

Agent 4, 2026-11-30. Candidate theorem; independent review and comprehensive priority assessment pending.

**Theorem.** For every prime power q, gamma(K_q(n,4,1))=gamma_t(K_q(n,4,1))=6 for 12<=n<=19, and equals 5 for n>=20. The threshold for size six is sharp for both ordinary and total domination: gamma>=7 for 8<=n<=11, by the [general ordinary lower bound](higher-rank-projection-agent4.md).

More generally, for k>=3 let m=ceil((k+2)/2). If k is odd, every q admits a total dominating family of k+2 k-spaces in dimension km. If k is even, it does so whenever q>=k+2 (and for k=4 every q). Thus gamma=gamma_t=k+2 throughout km<=n<k(k+1) for these parameters. For even k the threshold km=k(k+2)/2 is sharp for both ordinary and total domination, by the [general lower bound](higher-rank-projection-agent4.md). The same follow-up proves the sharp plateau for every q at k=6,8 and gives general-rank bands; the odd-k gap remains.

## 1. Quotient-code criterion

Put F=F_q, K=F_(q^k), Q=q^k, N=k+2 and s=N-m. Seek N column vectors g_i in K^s with the property:

(P) for every surjective K-linear map A:K^s->K^2, the projective nonzero images [A g_i] are not all contained in any F-subline of PG(1,K).

Here an F-subline is a projective image of PG(1,F); its size is q+1. If (P) holds, G with columns g_i has row rank s (otherwise a nonzero row functional annihilates all columns, and adjoining an independent row produces a forbidden rank-two map). Let C be its K-linear row code in K^N. No two F-independent codewords x,y can have F-span of dimension at most one in every coordinate. Indeed, if they are K-dependent, y=lambda*x for lambda outside F, and any nonzero coordinate of x violates the rank-one condition. If K-independent, they give a surjective map A in (P) whose nonzero column images lie in the standard subline PG(1,F). Conversely a violation of (P) can be normalized by a K-projectivity of the quotient into that standard subline, giving two such codewords.

Also C contains no nonzero vector supported on a single coordinate: if it contains c on coordinate i, take any K-independent d and subtract a multiple of c to make d_i=0. The pair c,d then violates the rank-one condition. Hence in the quotient V=K^N/C (dimension m over K, km over F), each coordinate K-line maps injectively to a k-space U_i.

If a k-space W over F meets all U_i, choose nonzero intersection vectors and lift one to each coordinate line. Their F-span L in K^N has dimension N, since their supports are disjoint, and its image lies in W. Hence dim_F(L intersect C)>=N-k=2. Any F-independent pair in this intersection has rank at most one in every coordinate, contradiction. Thus the images U_i totally dominate. Even if some coincide the construction gives at most N distinct centers; the lower bound below forces N in the asserted range. The construction persists in every larger ambient dimension: intersect a hypothetical transversal with the original ambient space and extend that intersection to a k-space there.

## 2. Counting good column sets

For each codimension-two K-subspace J of K^s, there are exactly
    Q(Q^2-1)/(q(q^2-1))
F-sublines of its quotient projective line, by the orders of PGL(2,K) and its stabilizer PGL(2,F). The stabilizer assertion follows from sharp triple transitivity: a projectivity preserving the F-subline is determined by the images of three distinct F-points and is therefore represented by an F-projectivity.

For a fixed J and subline, the fraction of all vectors g in K^s whose image is zero or belongs projectively to the subline is
    P=((q+1)Q-q)/Q^2.
Indeed its quotient contains zero and (q+1)(Q-1) nonzero vectors, with equal-sized fibers. For N independent uniform columns (zeros allowed), the union bound for failure of (P) is
    B = [s choose 2]_Q * Q(Q^2-1)/(q(q^2-1)) * P^N.
Using [s choose 2]_Q <= Q^(2s-4)/((1-1/Q)(1-1/Q^2)) and P<(q+1)/Q yields
    B < Q^(2s-1-N) (q+1)^N / (q(q^2-1)(1-1/Q)).

For k even, s=m=(k+2)/2, so the upper bound becomes
    (1+1/q)^(k+2) / [q(1-q^-2)(1-q^-k)].
It is less than one for q>=k+2>=6: numerator <=e<3, denominator >5. For k=4 it is already less than one at q=5 (0.623077 rounded), and decreases thereafter. For k odd, s=(k+1)/2, the bound is
    (1+1/q)^(k+2) / [q^(k+1)(1-q^-2)(1-q^-k)].
At q=2,k=3 this is <0.724, and it decreases in both variables (increasing k multiplies the numerator/leading denominator ratio by (q+1)/q^2<1 and increases 1-q^-k). This proves the claimed all-odd and large-field even construction, with no search.

## 3. Exact small-field certificates for k=4

For k=4, m=s=3 and N=6. In the following table the first four columns are (1,0,0),(0,1,0),(0,0,1),(1,1,1). Field elements are encoded as base-p coefficients of the polynomial basis of K=F_p[X]/(f).

| q | f | fifth column | sixth column |
|---|---|---|---|
| 2 | X^4+X+1 | (1,14,15) | (1,13,6) |
| 3 | X^4+X+2 | (1,75,9) | (1,35,51) |
| 4 | X^8+X^4+X^3+X+1 | (1,231,10) | (1,177,227) |

The dependency-free verifier [projection-code-agent4.py](projection-code-agent4.py) checks every nonzero field inverse and the q-element subfield, then all projective quotient kernels J (points of PG(2,K), counts 273, 6643, 65793). For each J, quotient projection subtracts its normalized pivot coordinate and keeps the remaining two coordinates. If at most three distinct nonzero projective images occur, they lie in an F-subline; if more than q+1 occur, they cannot; otherwise normalizing the first three to 0,infinity,1 reduces the test for the remaining slopes to membership in F via an exact cross ratio. All kernels pass for each displayed witness. These are certificate checks, not heuristic nonexistence claims.

## 4. Lower bounds

For n<k(k+1), every family of k+1 centers has a transversal: their direct-sum map to the ambient n-space has nonzero kernel. A nontrivial dependency yields nonzero vectors from its support spanning at most support_size-1; choose arbitrary nonzero vectors from the other centers to get a selection spanning dimension at most k, and extend to a k-space. Thus gamma_t>=k+2.

For ordinary domination and k>=3, a dominating family of k+1 (enlarge smaller ones) would have a transversal A belonging to itself, hence A meets every other center. Select a (k-1)-space P inside A meeting k-1 other centers by spanning their intersection points and extending. Only one center remains. If it meets P, every k-space extending P is a transversal; otherwise its image in the quotient by P is k-dimensional, so at least [k choose 1]_q>=2^k-1>k+1 distinct k-space extensions meet it. In either case more than k+1 transversals exist (n>=2k), a contradiction. Therefore gamma>=k+2 as well.

If n>=k(k+1), k+1 mutually direct-sum centers totally dominate. Any family of at most k centers has an ordinary external transversal: if two meet, choose an intersection point and one vector from each other center to span at most k-1 dimensions, and extend in more than k ways (n>=2k); otherwise for at least two pairwise disjoint centers, any choice of one nonzero vector per center yields a transversal not equal to any center. The singleton case is immediate since a vertex is not adjacent to all others when k>=2. Thus gamma=gamma_t=k+1.

Finally for even k, if n<k(k+2)/2, partition any k+2 centers into two equal groups of (k+2)/2. Each group's direct-sum map has a nonzero kernel and the dependency construction gives a transversal selection spanning at most k/2. Their combined span has dimension at most k and meets all centers; hence gamma_t>=k+3. This establishes the sharp even-k total threshold in the stated cases, including k=4 and q=2,3,4. The follow-up general ordinary lower bound also proves gamma>=k+3 below this threshold.

## 5. Status

This improves the simple k+2 construction using k coordinate centers plus a diagonal and a twisted diagonal in dimension k^2, in particular from 16 to 12 for k=4. It is an independent companion investigation of q-Kneser domination, not a resolution of the original Ballinas et al. gonality question. Clark-Shekhtman (1996) and Gorodezky (2007), Chapter 7, are relevant antecedents; exact new priority remains to be reviewed. The exact values for k=4,n=8..11 remain open beyond the now-established lower bound gamma>=7.
