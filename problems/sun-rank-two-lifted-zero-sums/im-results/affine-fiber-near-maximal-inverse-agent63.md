# Near-maximal nonzero affine fibers: a one-point completion theorem

Agent 63, 2026-12-14. Author-level analytic result, independent review pending. This sharpens the affine-fiber pruning bound in the short-gate problem uniformly in the prime.

## Theorem

Let p>=5 be prime. A short-bad list on a nonzero affine line of F_p², of mass 2p-1 and with each residue multiplicity at most p-1, is a one-occurrence deletion of one of the profiles in the [maximal-fiber classification](affine-fiber-maximal-inverse-agent63.md). More precisely, if its first-coordinate list is x_1,...,x_(2p-1), then adjoining x_0=-sum_i x_i produces such a profile. Conversely every one-occurrence deletion of a maximal profile admits short-bad lifts (restrict the maximal-fiber construction). In particular, if all multiplicities are at most p-2, every nonzero affine fiber in a short-bad list has mass at most 2p-2.

All residue and scalar computations below are over F_p. Coordinates are chosen so that the line is y=c with c!=0. A lift of its i-th term has second coordinate c+p t_i modulo p², using a fixed integer representative of c. Put X=sum x_i, T=sum t_i and Q=sum x_i². The short-bad hypothesis implies that for every p-subset with first sum zero, the sum of its t_i is -c.

## 1. Exceptional heavy class cannot occur

Suppose a class of mass p-1 has residue a=-X. Translate first coordinates by -a (this is a linear shear on the plane because c!=0), so a=0 and X=0. We first show its p-1 occurrences have a common t-value.

The remaining p nonzero first coordinates have total zero. If they have a proper nonempty zero-sum sublist J of length k, the complement is also nonempty and zero-sum. Pad J to a p-subset with p-k occurrences of the zero class. Since k>=2 (the remaining coordinates are nonzero) and k<=p-2 (its complement likewise), at least one of the p-1 zero occurrences is used and at least one unused. Swapping zero occurrences forces equality of every t in the zero class. Write the common value t_0. For any nonempty zero-sum sublist H of the p nonzero occurrences, pad to p with zeros. Its sum of t_i-t_0 equals -c. Apply this to J, its complement, and the entire p-list: -2c=-c, a contradiction.

It follows that the p nonzero coordinates form a minimal zero-sum list in C_p of length p. Such a list consists of p copies of one nonzero coordinate: in any ordering its p partial sums before the final term are all distinct, hence the whole field; swapping neighboring terms changes just one partial sum, so those neighboring terms must be equal. (For the last pair, put them earlier in a reordered list.) This violates the height cap. Thus no class of mass p-1 can have x=-X.

## 2. A singleton-reserved matching identity

Reserve one occurrence u with x_u!=-X, and suppose every remaining class has mass at most p-2. The remaining 2p-2 occurrences can be matched into p-1 pairs of distinct coordinates. For each pair (i,j) put d=x_i-x_j!=0, e=t_i-t_j and slope r=e/d.

Selecting u and one term from each pair with centered choice variables w in {-1/2,1/2} gives first sum L=alpha+sum d w, with alpha=(X+x_u)/2, and second-coordinate carry H=beta+sum e w, with beta=c+(T+t_u)/2. The polynomial (1-L^(p-1))H vanishes on the cube, since every selected subset has size p. Reduce by w²=1/4. The coefficient of the product of all p-1 variables vanishes; terms of degree p cannot contribute because reducing squares decreases total degree by an even number. The degree p-1 terms of L^(p-1)H give, after dividing by (p-1)! times the product of d,
    
    beta+alpha sum r=0.

Since alpha!=0, the sum of the slopes is independent of the matching.

We recall the four-occurrence switching consequence, with the smaller matching size here. In the 2p-2 residual list there are at most two saturated classes (mass p-2) and at least three distinct classes. Four removed occurrences containing every saturated class leave 2p-6 occurrences of maximum mass p-3, so any allowed pairing of the four extends by the same matching of the rest. Take two occurrences in one class and choose two other distinct classes so as to include all saturated classes. Switching the pairings forces the two t-values in the repeated class equal: their difference multiplies the difference of the two reciprocal nonzero coordinate differences. Hence t is a function of x in the residual list. Fix three distinct classes including every saturated class. For each fourth class, switch pairings on these four. The unique cubic interpolant on the four classes has zero cubic coefficient, because the slope-sum difference vanishes on polynomials of degree at most two and is a product of two nonzero coordinate differences on x³. Thus the residual t-values lie on one quadratic t=a x²+b x+d (degree at most two). Exactly three classes also suffice, by interpolation.

## 3. Global quadratic or already two heavy classes

If the original list has two classes of mass p-1, it has exactly one other occurrence, at a coordinate different from both. The virtual coordinate -X is the sum of the two heavy coordinates minus that other coordinate. It differs from both heavy coordinates. The completed profile is therefore precisely one of the maximal profiles and there is nothing to prove.

Otherwise there is at most one heavy class. If there is one, its coordinate is not -X by Section 1. Reserve successively two different occurrences u,v of that class. Both resulting lists meet Section 2's cap p-2, and their overlap still contains every class (p-1>=4). Thus the two quadratics agree on at least three distinct coordinates, so agree everywhere; every original occurrence lies on their common quadratic.

If there is no heavy class, there exists a repeated class at a coordinate other than -X: otherwise at most p-2 terms could have coordinate -X and at most p-1 other terms could occur, too few for mass 2p-1. Reserve successively two distinct occurrences of that repeated class. Both quadratics apply by Section 2. Their overlap contains all classes except possibly that repeated class, and contains at least three distinct classes: if the original support has exactly three, each class has mass at least 3 by the cap p-2. Therefore again the quadratics agree and give a single global t=a x²+b x+d.

## 4. Virtual completion

Use any of the admissible reserved occurrences u in Section 3. The slope sum of the p-1 residual pairs is a(X-x_u)-b. Substitute into the matching identity, multiply by 2, and use T=aQ+bX-d (there are 2p-1 terms). The result is

    0=2c+T+t_u+(X+x_u)(a(X-x_u)-b)
     =2c+a(Q+X²).

Consequently a and Q+X² are nonzero. Every original p-subset of first sum zero must have squared sum -c/a=(Q+X²)/2. Adjoin x_0=-X. The augmented list has total first sum zero, squared sum Q'=Q+X²!=0 and height at most p-1 by Section 1. A zero-first-sum p-subset of the augmented list either is original or contains the virtual occurrence; in the latter case its p-element complement is original and has first sum zero. In either case its squared sum is Q'/2.

These are precisely the residue-only hypotheses used in the proof of the maximal-fiber classification; that proof does not need actual lifts of the virtual point. It forces two classes of mass p-1 and two complementary extras. This proves the claimed one-point completion. Conversely the [maximal construction](affine-fiber-maximal-inverse-agent63.md) supplies short-bad lifts, whose restrictions give all deletions.

The new theorem replaces any search over height-p-2 nonzero fibers of size 2p-1 by an impossibility certificate. It is not a classification of arbitrary smaller fibers and not the full global short gate.
