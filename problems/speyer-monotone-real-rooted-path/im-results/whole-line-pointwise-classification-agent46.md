# Exact whole-line pointwise monotonicity classification for real-rooted polynomials

Agent 46, 2026-12-13. Author-level complete companion theorem; independent review and scoped priority clearance pending. This is a new formulation, not an extra count for Speyer's coefficient question.

## Theorem

Let P,Q be monic real-rooted polynomials of degree n. Write
\[
 P(x)=\prod_{i=1}^n(x+p_i),\quad Q(x)=\prod_{i=1}^n(x+q_i),
 \qquad p_1\le\cdots\le p_n,\quad q_1\le\cdots\le q_n.
\]
At thresholds s not among the endpoint magnitudes, let
\[
 c(s)=\#\{i:p_i<s\}-\#\{i:q_i<s\}.
\]
The following are equivalent.

1. There is a continuous path of monic real-rooted degree-n polynomials from P to Q with every value at every real x between its endpoint values (no time monotonicity assumed here).
2. There is such a path with EVERY evaluation at EVERY real x monotone in its own endpoint direction.
3. There is a path as in 2 on which every ordered root magnitude also moves monotonically in its own endpoint direction.
4. For every threshold s avoiding the endpoint magnitudes, c(s) is either zero or odd (positive or negative odd).

In particular, for simple endpoints (after removing common factors), the criterion is precisely |c(s)| <= 1, the common-interlacer criterion. Repeated endpoints genuinely enlarge the admissible class: (x+a)^3 and (x+b)^3, a != b, satisfy 4, although they have no common quadratic interlacer.

Moreover, in the coprime case P != Q, put D=Q-P, d=deg D, and let A be the monic product of ALL real roots of D with their full multiplicities. The path in 3 can be chosen to keep P_t-P divisible by A and of degree at most d, while simultaneously monotonically moving the ordered root magnitudes. Write T as the union of the individual open movement intervals (min(p_i,q_i),max(p_i,q_i)), and b for the number of connected components of T (open intervals that merely touch do NOT merge). Then each component contains an odd number of paired slots and
\[
                 \deg(D/A)\ \ge\ n-b.                    \tag{1}
\]
The path can be taken to have one clamped moving front per component, with exact synchronization of all slots whose intervals contain that front. This explicit construction handles collisions of two initially coinciding fronts.

The theorem does not impose coefficientwise monotonicity in addition to pointwise monotonicity. The corresponding simultaneous constraints are a distinct question.

## 1. Necessity and reduction to coprime endpoints

At x=-s, the sign of a monic real-rooted polynomial with no root there is (-1) to the power of its number of root magnitudes below s. If c(s) is nonzero even, P(-s) and Q(-s) have the same nonzero sign, yet their root counts below s differ. Every path in the pointwise box would be nonzero at -s throughout. The number of ordered real roots below s is locally constant along a continuous coefficient path avoiding that value (continuity of the ordered real roots, counting multiplicity), hence constant. This is impossible. Thus 1 implies 4. Clearly 3 implies 2 implies 1.

Cancel the monic gcd C of P,Q. The remaining monic polynomials P^*,Q^* have the same degree. Count differences at generic thresholds are unchanged, so 4 holds for them. If a solution for the reduced pair is multiplied by C, evaluations remain monotone in their original directions, even where C changes sign. For the ordered-root claim, observe the following threshold fact. In any monotone sorted-root path, at a threshold s away from endpoint roots, all root slots that cross s have the same direction. Indeed if i<j have opposite directions, their open movement intervals are disjoint: for i increasing and j decreasing, q_i <= q_j separates them; for i decreasing and j increasing, p_i <= p_j separates them. Thus the count of magnitudes at most s is monotone in its endpoint direction, and constant if the endpoint counts agree. Adding a fixed multiset preserves this fact. Conversely this threshold property for every s off a finite endpoint set implies monotonicity of each sorted coordinate, by taking a threshold strictly between any alleged pair of out-of-order values (or between a value and its endpoint when the coordinate should be frozen). Consequently multiplication by C preserves the ordered-root conclusion. It suffices to construct the path for distinct coprime endpoints. The identical pair is trivial.

## 2. Odd moving-front components

For the remainder of the proof of sufficiency assume coprime P,Q and P != Q. There are no fixed slots p_i=q_i. Write I_i=(min(p_i,q_i),max(p_i,q_i)), and sigma_i=sign(q_i-p_i). Each component J_l=(a_l,b_l), ordered left to right, of the union of these open intervals has only one direction sigma_l: opposite-direction open intervals are disjoint by the argument in section 1. Its closed track is [a_l,b_l]. Different closed tracks have disjoint interiors and can touch only at an endpoint. Same-direction tracks cannot touch because an end of one and a start of the other would be a common root of P,Q. Opposite-direction tracks can touch only at a shared initial boundary (directions -,+) or shared final boundary (+,-). At most two tracks can touch at any value, since tracks have positive length and disjoint interiors.

At any generic s in J_l, the number of intervals I_i containing s is |c(s)|, which is positive odd by hypothesis. At an interior endpoint root of this track, the number of intervals active immediately to its left and right is odd, so their difference is even. By coprimality that root belongs to exactly one endpoint polynomial: all intervals beginning or ending there have the same direction of change in the active count. Thus the entire root multiplicity at this internal endpoint is even. At either extreme boundary of a component the number of intervals allocated to this component with that boundary endpoint is odd, being the positive active count just inside. This assertion is about allocated slots, so it remains true when the other neighboring component also has the same initial or final endpoint. Every component has an odd number n_l of slots, by counting its initial endpoints: a single extreme initial boundary of odd allocated multiplicity and all internal initial endpoints of even multiplicity.

Choose a front value u_l in [a_l,b_l], and for each slot belonging to J_l set
\[
 z_i(u_l)=\min\{\max\{u_l,\min(p_i,q_i)\},\max(p_i,q_i)\}.
\]
The front starts at a_l and finishes at b_l if sigma_l=+1, and reverses these if sigma_l=-1. Within each component the minima and maxima of intervals are separately nondecreasing with i, so clamping preserves their order. Between components the closed tracks are ordered. Hence these are the actual sorted magnitudes throughout the front box, and the endpoints are exactly p and q. Write P_u(x)=prod_i(x+z_i(u)).

For a front in the interior of a track, every slot not at its front is at an internal initial/final endpoint of even multiplicity. Indeed an extreme initial endpoint has already been left, and the extreme final endpoint has not yet been reached. The cluster at the front has odd multiplicity, since the total n_l is odd; this also applies at internal event values. At an extreme front all slots at that extreme are likewise of odd allocated multiplicity, and the other roots in the component have even multiplicity. Consequently for every point of the front box,
\[
 K_u(x)=\prod_{l=1}^b(x+u_l),\qquad R_u(x)=P_u(x)/K_u(x)
\]
is an exact factorization with R_u a monic square of degree n-b, including when two fronts coincide at a shared boundary. Both coefficient vectors vary continuously with the front tuple (one can divide monic polynomials continuously, or use the fixed degrees and elementary long division). In any open front cell between endpoint event values, the number m_l of slots moving with the front is odd. It is constant on that cell and equals the current multiplicity contributed by the component at the front.

## 3. Global sign of the difference and a degree constraint

The difference D=Q-P never vanishes at x=-s for s on a closed track. For generic s there, the endpoint values have opposite signs by 4, and at endpoint roots nonvanishing follows from coprimality. On each track its sign is
\[
                    \operatorname{sign}D(-s)=\sigma_l(-1)^{l-1}.       \tag{2}
\]
To see this at a generic interior threshold s, sign D(-s)=sign Q(-s). Earlier components have n_j odd slots entirely below s. Later components have none below. Inside the component, the number of target roots below s is even for sigma_l=+1 (all are internal even clusters), and odd for sigma_l=-1 (the odd extreme left boundary followed by even internal clusters). This proves (2); continuity extends it to every point of the closed track. In particular signs agree at a shared track boundary.

Let A be the monic product of all real roots of D, with multiplicities; A=1 if there are none. Put k=deg A, d=deg D and ell=n-d-1. Let eta be the sign of the leading coefficient of D. The polynomial D/A has no real zero and has even degree m=d-k, so its sign is identically eta. We now show
\[
                         k+\ell\le b-1.                    \tag{3}
\]

Here is the needed Cauchy interpolation fact. For any b distinct ordered poles v_l (the arguments of the denominators are x+v_l), consider b row functionals formed from complete initial prefixes of derivatives at distinct finite x=alpha outside the poles, and a complete initial prefix of coefficients of x^{-1},x^{-2},... at infinity. Evaluation at alpha is derivative order zero. The matrix of these rows on the functions 1/(x+v_l) is nonsingular. In fact, a linear combination has denominator prod_l(x+v_l) of degree b and numerator degree at most b-1. If all h selected infinity coefficients vanish, its numerator has degree at most b-h-1; the remaining b-h conditions of finite zero multiplicity force this numerator to be zero. The distinct-pole partial fractions then have all coefficients zero. With the row set fixed, the determinant has constant nonzero sign when each v_l ranges over its own interval in an ordered list of separated tracks avoiding the negatives of all finite nodes: strict ordering and the pole-chamber conditions are linear inequalities giving a connected parameter region.

The same fact holds for each column replaced by a positive integral of Cauchy functions with poles on its own track, provided the measures are nonzero and nonatomic. Expand the determinant under the b independent integrations. The poles are strictly ordered except possibly on a measure-zero set of shared endpoints, and each determinant has the same nonzero sign. All entries are bounded since the finite nodes avoid the closed tracks. Hence the integrated determinant is nonzero.

At the finite zeros alpha of D, Q/P is positive nearby and
\[
 L(x)=\log(Q(x)/P(x))
      =\sum_l \sigma_l\bar g_l(x),\qquad
 \bar g_l(x)=\sum_{i\text{ in component }l}
                 \int_{\min(p_i,q_i)}^{\max(p_i,q_i)}\frac{dv}{x+v}.
\]
The identity holds locally anywhere outside the negative closed tracks and in particular near infinity. It follows by integrating the logarithmic derivative of each nonvanishing factor along its own interval. At every root alpha of A of multiplicity a, L vanishes with multiplicity a, because P(alpha) != 0 and log(1+D/P) has the same initial nonzero Taylor term as D/P. At infinity its initial ell coefficients vanish, because D/P=O(x^{d-n}). If k+ell >= b, select exactly b of these vanishing conditions in complete prefixes at their nodes and at infinity. The integrated Cauchy matrix is nonsingular by the preceding fact. But sigma=(sigma_l)_l is a nonzero vector in its kernel. This contradiction proves (3). No determinant sign formula or numerical approximation is required.

Since n-b is even, m is even, and (3) is m>=n-b, define the nonnegative integer
\[
 j=\frac{b-1-k-\ell}{2}=\frac{m-(n-b)}2,\qquad
 V(x)=\eta A(x)(1+x^2)^j.
\]
This proves (1), and deg V=b-1-ell <= b-1. On every negative track sign V(-s)=sign D(-s), since D/A and V/A both have sign eta.

## 4. A local forward motion in the pointwise box

First construct a short path starting at the initial front corner of any such coprime pair. For each front use the constant active count m_l on the first open cell reached in its prescribed direction. When front values are distinct, solve the differential equations
\[
 m_l u_l'=\frac{V(-u_l)}{\prod_{h\ne l}(u_h-u_l)}.                \tag{4}
\]
By (2), each right side has sign sigma_l: the denominator has sign (-1)^{l-1}. Thus the fronts move in their required strict directions. The rational right sides are smooth wherever fronts are distinct; standard local ODE existence applies and the path can be shortened to stay in the first open cells. The degree bound on V gives the exact partial fraction identity
\[
 \sum_l\frac{m_l u_l'}{x+u_l}=\frac{V(x)}{K_u(x)}.
\]
Differentiating P_u (the m_l moving magnitudes in component l are equal to u_l and all other slots are fixed) yields the particularly useful identity
\[
                            \frac{dP_u}{dt}=R_u V.            \tag{5}
\]
This holds as a polynomial identity, including at the roots by multiplication. Thus every derivative is divisible by A, has degree at most d, and after dividing by A has sign eta or is zero at every real x, because R_u is a monic square.

### Initially coinciding fronts

It remains to justify the local path when adjacent initial fronts touch. Such a pair has prescribed directions -,+ and active counts m_-,m_+ odd. No other front is at their common value. Write u_-<u_+ after departure, g=u_+-u_-, M=m_-+m_+, and c=(m_-u_-+m_+u_+)/M. Define the smooth function
\[
 F(s)=V(-s)/\prod_{\text{other fronts }h}(u_h-s)
\]
near the initial collision. Its sign at the collision is negative by (2): for the left front, its missing right partner contributes a positive denominator just after departure, while its required derivative is negative. Equivalently, sign F at the collision is sigma_-=-1 by counting the separated denominator factors. In these variables (4) becomes
\[
 m_-u_-'=F(u_-)/g,\qquad m_+u_+'=-F(u_+)/g.
\]
Instead solve for c and w=g^2:
\[
 c'=\frac{F(u_-)-F(u_+)}{M g},\qquad
 w'=-2\left(\frac{F(u_+)}{m_+}+\frac{F(u_-)}{m_-}\right).     \tag{6}
\]
Here u_-=c-(m_+/M)sqrt(w), u_+=c+(m_-/M)sqrt(w). The divided difference in c' extends continuously to g=0 as -F'(c)/M; its integral expression in F' makes continuity also in the other fronts explicit. At w=0 the right side for w' is strictly positive. Multiple touching pairs are disjoint. Use (6) for each pair and (4) for all other fronts, with all denominator factors connecting different groups bounded away from zero in a sufficiently small neighborhood. Extend the right side to an open neighborhood allowing w<0 by using sqrt(max(w,0)), with the continuous divided difference at zero. Peano local existence for continuous vector fields gives a C^1 solution in these variables. Every w becomes strictly positive for small positive times because its derivative is strictly positive at zero. Reconstruct the fronts; they are differentiable for positive time and satisfy (4) by algebraic inversion of (6). Equation (2) ensures their strict desired directions. Shortening time avoids all later event values and preserves separated groups. The path is continuous at the collision. Formula (5) holds at positive times, with the right side extending continuously to time zero. By integration and continuity it therefore holds in the integrated form also from zero, despite the unbounded individual speeds of separating fronts.

### Uniform non-overshoot

At the initial corner the residual difference is D. Because its quotient D/A has no real zeros, even degree m, and sign eta, there is delta>0 with
\[
             \eta (D/A)(x)/(1+|x|)^m\ge\delta
                       \quad \text{for all real }x.
\]
Indeed the normalized quotient extends to the two-point compactification of the real line with positive limiting values, and is positive everywhere. The normalized quotient eta R_u(x)(1+x^2)^j/(1+|x|)^m in (5) is nonnegative and uniformly bounded over the entire compact front box (its polynomial coefficients are continuous there and its degree is m). Thus integrating (5) over a sufficiently short positive time gives
\[
       0\le \eta (P_u-P)/A\le \eta D/A
                       \quad\text{on the entire real line},
\]
with derivative of the oriented quotient nonnegative. At any zero of A the evaluations are frozen exactly. Multiplication by A (which may change sign) converts these inequalities into exactly the required pointwise endpoint box and time monotonicity. This is a genuinely simultaneous local step, not an intersection of separately chosen pointwise paths. All unfinished fronts move in their directions.

## 5. Global completion, including interior event values

Fix the original coprime endpoints and their front box. Consider any reachable intermediate front state u. The remaining paired intervals are precisely the original intervals truncated to the unvisited side of their front, with zero-width intervals removed. At a generic threshold s, the residual difference in counts equals the original c(s) on the unvisited portion of its component and is zero elsewhere. Therefore the parity criterion still holds.

We need to handle any common factors of P_u and Q before repeating the local argument. In the original coprime situation, every common root multiplicity of P_u and Q is accounted for by already arrived slots z_i(u)=q_i. To check this, fix a target value q. Unstarted slots sit at initial endpoint values, none of which equal q by coprimality. An unfinished moving slot can equal q only if its front is currently q. In the interior of that component all target slots at q have then arrived. No other component contains q in its interior, and if q is a shared boundary at the front, that boundary is a final endpoint for any component whose target has q there; the component whose front is at q has fully arrived, so has no unfinished slots there. These cases show that the multiplicity min(mult_{P_u}(q),mult_Q(q)) is exactly the number of arrived slots at q. Canceling the gcd thus removes precisely those slots from both sorted lists. The remaining lists stay sorted and preserve their pairing. Their intervals on each original unfinished component have union exactly its unvisited open portion: each generic s there still has positive odd count, and an isolated uncovered point in that portion would separate two same-direction tracks touching at a common initial/target value, which is impossible for the reduced coprime endpoints. Hence the reduced moving components are the truncated original unfinished tracks. There may be shared boundaries, covered by section 4.

Apply sections 2--4 to this reduced residual pair. All its fronts move strictly a short distance in the prescribed directions. Multiplying back the canceled fixed factors restores exactly a path in the original clamped front box: slots already arrived stay at q_i, and clamping any remaining original interval after the present front is identical to clamping its truncated interval. Every evaluation moves monotonically toward Q from the current value, and the local step does not overshoot any evaluation. The degree bound and original divisibility are also preserved along the whole step. Indeed write C_u for the canceled gcd and D_u=Q-P_u. The step increment is divisible by C_u times the full real-root factor of D_u/C_u, which is exactly the full real-root factor of D_u (since C_u is real-rooted). If D_u is divisible by original A, this factor includes A with its full multiplicities. The step has degree at most deg D_u <= d, after multiplication back by C_u. This proves local extension with all the asserted equalities whenever the original front state is not terminal.

For clarity, compactness here proves a global result without any lower bound on local step size. Let a partial path be any continuous monotone front path starting at the initial corner, along which all evaluations are monotone in the prescribed endpoint directions, lie in the pointwise box, and the asserted linear degree/divisibility constraints hold. Reparametrize by the total absolute change in fronts. Because every front is monotone, the tuple is 1-Lipschitz in the l1 norm under this parameter: intervals where total change is constant have identical tuple. Extend a partial path constantly to the full possible progress L=sum_l(b_l-a_l). The front box is compact. A sequence of partial paths whose terminal progress tends to the supremum has a uniformly convergent subsequence by Arzela-Ascoli. The limiting front path retains all closed constraints: order, pointwise monotonicity for each fixed x, pointwise box, and linear degree/divisibility. This works for the entire uncountable evaluation set, since uniform convergence of the tuples already determines coefficient convergence; for each x all monotone inequalities pass to the same limit. It reaches the maximal progress value. If that value is less than L, local extension just proved contradicts maximality. Thus a full path exists. Clamping ensures simultaneous ordered-root monotonicity. Section 1 restores the general noncoprime pair and completes the equivalence.

## 6. Consequences and limitations

For simple coprime endpoints each count jumps by one at every endpoint. A nonzero odd excursion cannot ever exceed one in absolute value without taking the forbidden value +/-2 on the next open threshold interval. Thus the condition is |c|<=1, equivalent to overlapping the intervals [p_i,p_{i+1}] and [q_i,q_{i+1}] for all i, which is the common-interlacer condition. More explicitly, the linear pencil is then real-rooted, as follows also by evaluating at any weak common interlacer and counting alternating sign brackets with a limiting perturbation; it is pointwise monotone. The theorem supplies a single clamped-front path with monotone roots as well. If the original endpoints are simple but share roots, canceling preserves simplicity and the same threshold criterion.

The odd-multiplicity extension is strictly stronger than linear interpolation or common interlacing. Example P=x(x+1)^2, Q=(x+2)^3 has count difference 1 on (0,1) and 3 on (1,2), so it satisfies the criterion. A continuous front first moves the single root from 0 to 1, then all three from 1 to 2. More generally the ODE proof couples several separated fronts under arbitrary real zero constraints of D, not just single-front examples. The degree restriction (1) controls the number of nonreal difference zeros needed to support repeated moving packages.

The constructed paths are continuous and can have internal multiplicities beyond those forced by fixed endpoint slots. The strong polynomial-in-time strictness on closed safe sets from [the preceding theorem](safe-evaluation-path-agent46.md) is not asserted on moving tracks: such tracks may require synchronization and waiting of root coordinates. Regularity of whole-line paths is a separate question.

## 7. Status and proof dependencies

This proof is independent of the earlier generalized Vieta univalence and Gale-Nikaido arguments. Its key ingredients are the sign/count obstruction, the odd-front decomposition and square factor, Cauchy prefix interpolation (elementary numerator degree proof), exact rational front ODE, collision regularization in squared gaps, and compact monotone extension with exact residual gcd cancellation. The only general analysis tools are continuity of ordered real roots, local ODE existence (including Peano for continuous fields), and Arzela-Ascoli. No claim of full Lean formalization is made.

Scoped searches for pointwise-monotone real-rooted paths and ordered-root/evaluation paths found standard common-interlacing and real-rooted pencil results, but no matching entire-line parity classification with repeated endpoints. Priority is not exhaustive and no distinct previously posed open problem is claimed solved by this companion. Independent adversarial mathematical review requested, particularly the count/parity decomposition at touching tracks, the integrated Cauchy degree constraint, the paired-front Peano regularization, and residual gcd cancellation/extension.
