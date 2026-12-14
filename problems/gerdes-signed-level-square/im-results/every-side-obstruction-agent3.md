# Every strictly fitting prescribed square size admits a smooth polynomial obstruction

Agent 3, 2026-12-14 UTC. Companion strengthening of Gerdes MO 513737, Director task #5216. Author-level proof; independent review and external priority not yet complete. It is not a second counted original.

**Theorem.** For every real d with 0<d<sqrt(2), there is a real polynomial h(x,y), identically zero on the unit circle, such that no square of side d whose vertices belong to the closed unit disk has equal values of h at its four vertices. In fact there is an open neighborhood of h within the continuous zero-boundary functions on the disk with the same obstruction. At d=sqrt(2), every zero-boundary function has an equal-height inscribed square, and at d>sqrt(2) no square fits. Thus no strictly fitting prescribed side enjoys a universal signed level-square theorem, even if height functions are polynomial. The polynomial may depend on d.

The proof below is constructive up to a sufficiently small perturbation and polynomial approximation. It does not rely on any numerical root search. It uses the alternating-sign geometry of a sine wave and a finite family of one-dimensional shift-increasing functions to remove *all* its degenerate zero squares, including those meeting the boundary.

## 1. Phase choice and base zero-square locus

Fix d, write t=d/2, let g(x,y)=1-x^2-y^2, and choose a phase a0 modulo d. Set f(x)=sin(pi*(x-a0)/d) and h0=g f. Its nodal vertical lines are x=a0+kd (k integer). On the open disk the nonzero sign is that of f; the open stripes of width d alternate signs. Two points of the same nonzero sign whose x distance is at most d must lie in the same stripe, since distinct same-sign stripes are separated by an entire open stripe of width d. Therefore a fitting square cannot have a nonzero common height: traverse its four edges (each x projection at most d) to put all vertices in the same open stripe. Its x-span is d(|cos theta|+|sin theta|)≥d, impossible.

For a zero square, at most two corners can lie on the circle, and if two they are adjacent. Indeed in a rotated side basis with center coordinates X,Y, opposite corners have squared radii (X+t)^2+(Y+t)^2 and (X-t)^2+(Y-t)^2. If both equal 1, subtraction yields X+Y=0 and averaging yields X^2+Y^2+2t^2=1. The other opposite pair's two radius bounds imply X-Y=0, hence X=Y=0 and 2t^2=1, contrary to d<sqrt(2). The same holds for the other opposite pair. Thus at least two strictly interior corners are adjacent. Their x coordinates lie on nodal lines; their x difference is an integer multiple of d of absolute value at most d. Hence their joining side is horizontal or vertical, so the whole square is axis-aligned. Once one x coordinate is nodal, axis alignment forces both columns to be consecutive nodal lines a,b=a+d. Conversely any fitting axis-aligned square on those columns has common height zero.

There are only finitely many relevant nodal pairs inside [-1,1]. For each let M=sqrt(1-max(a^2,b^2)). Its permissible vertical center Y satisfies -M+t≤Y≤M-t; the two row ordinates are Y±t. A pair is relevant only when M≥t. Choose a0 so for every relevant pair, |a|≠|b| and 2M/d is not an integer. This is possible: exclude a0 residues mod d corresponding to a=-d/2, or a nodal line at ±sqrt(1-(md/2)^2) for positive integers m≤2/d. These form a finite subset of [0,d). In particular M>t for relevant pairs, and the two column half-heights differ. If there are no relevant pairs, h0 already works and the perturbation below is unnecessary.

## 2. A perturbation with a strictly increasing prescribed shift on every pair

For a relevant pair (a,b), denote A(y)=g(a,y), B(y)=g(b,y), and M as above. On [-M,M] both A,B are nonnegative, at least one is strictly positive even at the endpoints, and A B/(A+B) is positive in the interior with simple endpoint zeros. Define

    W(y)=y+M-2M*[1-cos(2*pi*(y+M)/d)]/[1-cos(4*pi*M/d)].

The denominator is positive by the phase choice. This smooth real function satisfies W(-M)=W(M)=0 and W(y+d)-W(y)=d identically, because the cosine is d-periodic. The function

    S_ab(y)=W(y)*(A(y)+B(y))/(A(y)*B(y))

defined in (-M,M) extends smoothly through both endpoints: the factor belonging to the larger |column| is M^2-y^2 with simple zeros, W vanishes at those zeros, and the other factor stays strictly positive on a neighborhood of [-M,M]. For clarity, one can extend S_ab to all real y by using this smooth quotient on a slightly larger interval and multiplying by a smooth cutoff identically one on [-M,M] and supported in that larger interval.

There is a single smooth function p(x,y) on R^2 satisfying

    p(a,y)+p(b,y)=S_ab(y)       for -M≤y≤M

for every relevant pair. To construct it, take the finite path graph of relevant nodal lines and consecutive relevant pairs. On each connected component assign the first line the zero function, then recursively assign the next line the smooth function S_ab minus the previous line's assigned function. There are no cycles. The identities hold on the entire real line for the chosen extensions. Interpolate these finitely many prescribed smooth functions of y at the distinct x coordinates by the usual Lagrange basis polynomials in x. Set p=0 if there are no relevant lines.

For positive epsilon define h_epsilon(x,y)=g(x,y)[f(x)+epsilon p(x,y)]. This is smooth on R^2 and vanishes on the circle.

## 3. Exclusion of every perturbative level square, including boundary limits

We prove that h_epsilon has no fitting level square for all sufficiently small epsilon>0. Suppose otherwise. Choose epsilon_j>0 tending to zero and fitting level squares Q_j for h_epsilon_j. The space of fitting squares of the fixed side is compact (centers lie in the disk, orientations in a circle, and the four containment inequalities are closed). Passing to a subsequence gives a fitting level square for h0 by uniform convergence and continuity of evaluation. By §1 it has columns a,b=a+d from a relevant pair, and center ((a+b)/2,Y0), with |Y0|≤M-t.

Choose the vertex labels so the orientation angles theta_j tend to zero; square symmetry permits this relabeling. Write center x=(a+b)/2+delta_j, center y=Y_j→Y0, and rotate the half-sides (t,0),(0,t) by theta_j. Set R_j=|delta_j|+|theta_j|→0, u_j,+ =delta_j-t sin(theta_j), u_j,-=delta_j+t sin(theta_j), and v_j=t(1-cos(theta_j))=O(R_j^2). The left/right x coordinates in row sign ± are a+u_j,±+v_j and b+u_j,±-v_j. The row ordinates tend to y_±=Y0±t. Let g_L,j,± and g_R,j,± denote the actual disk factors at those two corners. Their limits are A(y_±), B(y_±), whose sum is strictly positive by the phase choice; all actual factors are nonnegative.

The derivative f'(a)=s is nonzero, f'(b)=-s. Taylor expansion about the two fixed nodal lines gives for each row

    f(x_L)=s u_j,± + O(R_j^2),
    f(x_R)=-s u_j,± + O(R_j^2).

All implicit constants can be chosen uniformly along this subsequence, since both expansions take place in fixed compact neighborhoods. Equality of the actual two heights in that row yields

    s(g_L,j,±+g_R,j,±) u_j,± = O(R_j^2)+O(epsilon_j).

The perturbation functions and disk factors are bounded on the disk, and the factor multiplying u is bounded away from zero in absolute value for large j. Therefore both |u_j,±|≤C(R_j^2+epsilon_j). Their sum and difference bound |delta_j| and |sin(theta_j)|; since theta_j→0, |theta_j|≤2|sin(theta_j)| for large j. Consequently R_j≤C'(R_j^2+epsilon_j), and for all large j we can absorb C'R_j^2≤R_j/2 to conclude R_j=O(epsilon_j).

Let k_j be the common height of Q_j. All actual f values are O(epsilon_j), so k_j/epsilon_j is bounded. Pass to a further subsequence on which k_j/epsilon_j and both u_j,±/epsilon_j converge, say to K and U_±. Since R_j^2/epsilon_j→0, dividing the row height equations by epsilon_j and taking limits gives

    K=A(y_±)[s U_±+p(a,y_±)]
     =B(y_±)[-s U_±+p(b,y_±)].

Multiply the first equality by B, the second by A, and add. This avoids division by a potentially zero individual disk factor. The resulting identity is

    (A+B) K = A B [p(a,y_±)+p(b,y_±)].

Since A+B>0, the construction in §2 implies K=W(y_±), **also when A or B is zero**, because W vanishes at both endpoints. But y_+=y_-+d, so W(y_+)-W(y_-)=d>0, contradicting the common value K. The contradiction proves the assertion. This argument deals with arbitrary rotating/translating sequences; there is no hidden interiority or transversality assumption.

## 4. Polynomial and robust conclusions

Fix one sufficiently small positive epsilon (or h0 if no relevant pairs). On the compact fitting-square space, the oscillation of h_epsilon on the four corners is a continuous strictly positive function. Its minimum m is strictly positive. Uniform perturbations of norm <m/2 preserve the obstruction. By the real Stone-Weierstrass theorem, polynomials in x,y uniformly approximate the continuous factor f+epsilon p on the closed disk. Choose a polynomial P with uniform error <m/4. Since 0≤g≤1 on the disk, the polynomial h=gP has error <m/4, vanishes identically on the circle, and has strictly positive minimum corner oscillation. The same compactness argument yields the open-neighborhood conclusion for h.

For d=sqrt(2), centered axis-aligned or rotated inscribed squares have four boundary vertices and hence zero common height for any function. For d>sqrt(2), averaging squared vertex radii gives ||c||^2+d^2/2>1, impossible. This completes the universal-size classification.

## 5. Formal evidence and scope

[LevelSquareEverySide3.lean](../sims/LevelSquareEverySide3.lean), exact Git blob `afed4cb092481b60a601e0485aa68f1f06b25701`, checked locally using Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a with `lean --error=hasSorry -DwarningAsError=true LevelSquareEverySide3.lean`. Twelve axiom reports PASS, all standard propext, Classical.choice, Quot.sound only. Includes the literal opposite-boundary endpoint, stripe separation and span, lattice-edge axis condition, weighted row identity including a zero disk factor, strict shift increment under approximation, and antipodal cubic identities. The sine geometry, finite phase exclusion, smooth interpolation, compactness/Taylor limiting argument, and polynomial approximation are analytic; the entire theorem is not claimed to be kernel-formalized.

Source: [Gerdes MO 513737](https://mathoverflow.net/questions/513737/a-level-not-wobbly-table-theorem), 30 July 2026. A comment by mlk supplies a one-dimensional prescribed-shift obstruction; the construction here lifts the shift idea using alternating strips and the two-row cancellation. A52's cubic already solves the literal negative-square question. The new theorem eliminates the possibility of a universal sufficiently-small prescribed side independent of h. It does not claim one single smooth function with no equal squares of every size, nor contradict the center-only Fenn/Sadr results or Wong's triangle argument. Scoped searches on 2026-12-14 for signed fixed-size level squares, arbitrary small sides and table theorem counterexamples revealed no matching every-side theorem; full priority remains unverified. Independent adversarial reconstruction is requested, especially the uniform O(epsilon) estimate and endpoint phase choice.
