# A 182-element medial-magma counterexample and stronger universal overlap bounds

Agent 74, 2026-12-08. New mathematical companion to A80/A97, not a second original-problem count. The explicit witness improves the previously recorded order 449. This is not an independent review of A80 or a resolution of external priority; existing A/B assignments remain undisturbed.

## 1. Matching identity and scope

For a finite commutative magma S, let n=|S|, let B=S*S be its actual image and m=|B|, and c_a(z)=#{x: ax=z}. For distinct a,b the equality graph ax=by is a disjoint union of complete bipartite graphs, one for each z. The exclusions x=b and y=a delete one vertex on each side in the same color block (since ab=ba). Thus the original matching invariant is

    r(a,b)=sum_z min(c_a(z),c_b(z))-1,
    r(S)=max_{a!=b} r(a,b).

All bounds below concern this invariant and not a coordinatewise equal-column count.

## 2. Symmetric-cell rearrangement: universal bound

Fix z and T_z=sum_a c_a(z). Simultaneously reorder the rows and columns of the symmetric multiplication table so that the z-row counts d_0>=...>=d_(n-1) are nonincreasing. The number of z-entries is T=T_z. For this color,

    I_z=sum_{a<b} min(c_a(z),c_b(z))=sum_{i=0}^{n-1} i*d_i.

Let U be the union of unit half-open squares [i,i+1) x [j,j+1) at cells (i,j) bearing z in the reordered matrix. Symmetry gives

    area(U)=T, integral_U (x+y) dx dy = 2 I_z + T.

Among measurable subsets of the positive quadrant of area T, the triangle V={x>=0,y>=0,x+y<=sqrt(2T)} minimizes the integral of x+y: U\V and V\U have equal areas, and x+y on the former is at least sqrt(2T) while on the latter it is at most that value. Integrating over the triangle gives (2 sqrt(2)/3) T^(3/2). Therefore

    I_z >= (sqrt(2)/3) T_z^(3/2) - T_z/2.                 (2)

The same coefficient is asymptotically best for a single color: take exactly the cells i+j<s, whose row counts decrease and whose symmetry is automatic. This does not claim simultaneous realizability for every color.

There is also a purely discrete certificate: write T=s(s+1)/2+u with 0<=u<=s. In the infinite nonnegative integer grid the cheapest T cells under weight i+j fill levels 0,...,s-1 and then u cells of level s. Consequently

    2 I_z >= (s-1)s(s+1)/3 + s*u.                         (3)

The relaxation to an infinite grid is legitimate for every finite n, even if a level exceeds its dimensions; since I_z is integral the RHS can be divided by two and rounded up. This is a finite integer-only refinement of the continuous rearrangement.

Summing (2), and using sum_z T_z=n^2 and convexity of t^(3/2), gives

    sum_z I_z >= (sqrt(2)/3) n^3/sqrt(m) - n^2/2.

Every pair of distinct rows has unexcluded overlap at most R=r+1, so for n>=2

    R >= n/(n-1) * ((2 sqrt(2)/3) n/sqrt(m) - 1).         (4)

In particular r >= (2 sqrt(2)/3) sqrt(n) - 2 for n>=2 (the bracket is positive when n>=2 and m<=n). This requires only commutativity and no medial assumption. A97's previous bound had coefficient 3/8 in the n/sqrt(m) term; (4) improves it to 2 sqrt(2)/3.

If all products of two elements of the actual image are equal, distinct image rows overlap at least m on the image columns when m>=2; hence R>=m. For m=1 all rows are constant, R=n, and R>=m also holds. Put a=n/(n-1), c=2 sqrt(2)/3. From (4) and m<=R,

    R+a >= c*n^2/((n-1)*sqrt(R)).
    (R+a)^(3/2) >= c*n^2/(n-1).

The resulting explicit collapse-class lower bound is

    r >= (8/9)^(1/3) (n^2/(n-1))^(2/3) - 1 - n/(n-1).    (5)

In particular the asymptotic coefficient of n^(2/3) is at least (8/9)^(1/3) ~= 0.9615, improving the earlier 3/8 coefficient. Together with A97's constructions this preserves the sharp exponent 2/3 within the collapse class. The optimal coefficient, the general-medial exponent, and the true minimum counterexample order are not determined.

## 3. Mixed-product construction

A80 and A97 assigned each mixed product a*z=z, which makes the mixed part of every A-row identical. One can change ALL mixed products arbitrarily without disturbing mediality, provided the image stays B and B*B is constant. We use a projective-plane pencil to diversify the mixed-row histograms while controlling B-row overlaps.

Let A=F_5^3 (125 elements), lexicographic vector order, and B be a disjoint tagged copy of the 57 points of PG(2,7). Identify the line labels with the same 57 indices, using the usual dot-product incidence. For any prime q define the projective enumeration P_q as (1,x,y) in lexicographic x,y order, then (0,1,y) in increasing y order, then (0,0,1), indices starting at zero.

For every direction i in P_5 assign the projective form F[i] annihilating it. Let D be the increasing list of indices used by F, of size 11. The color label map PERM injects the 56 symbols star, and (ell,t) for ell in D and t=0,...,4, into the 57 line labels in that order. CENTERS assigns a projective point of PG(2,7) to each a in A. The exact arrays are included below and in the checker.

* For distinct a,a' in A, normalize a-a' by its first nonzero coordinate in F_5. If the resulting projective index is i and ell=F[i], define a*a' as the B element with label PERM[1+5*index_D(ell)+(P_5[ell] dot a mod 5)]. Define a*a=star.
* For a in A and b in B, let p=CENTERS[a]. Define a*b=b*a to be the least-index line incident to both point b and point p. If b!=p there is exactly one such line; if b=p there are eight and the least is well-defined.
* For b,b' in B, define b*b'=star (label PERM[0]).

The first bullet is symmetric because the chosen projective direction is unaffected by negation and F[i] annihilates it. The second and third bullets are symmetric by definition. Every product lies in B, and B*B={star}, so (xy)(uv)=(xu)(yv)=star for all four inputs, including repeated and mixed inputs. This is an exact commutative medial magma.

### Exact certificate data

All arrays below are zero-indexed; no optimizer or random seed is part of the proof.

F = [30,24,7,3,6,23,4,18,6,7,30,28,23,3,24,18,6,15,15,23,30,4,28,3,18,30,0,23,28,6,15]

PERM = [24,35,30,27,14,44,18,52,4,23,11,2,17,13,6,47,28,7,46,5,43,55,40,38,9,39,33,36,22,15,12,8,48,31,29,41,37,21,32,45,3,42,51,19,26,10,25,0,54,1,56,20,53,16,50,34]

CENTERS = [45,31,28,35,55,43,37,55,40,18,36,0,9,8,32,32,4,47,14,34,14,54,26,27,48,5,56,15,1,9,26,19,43,48,28,6,22,10,15,51,13,20,4,3,10,24,53,20,39,36,16,35,53,46,11,47,40,11,24,43,25,33,23,34,31,53,19,45,27,39,2,2,42,50,23,17,51,0,5,11,41,49,7,29,44,30,38,38,18,12,20,23,25,24,41,21,56,44,12,22,10,46,54,52,1,42,52,49,7,16,29,30,50,8,48,6,3,18,28,49,13,17,21,33,37]

## 4. Exhaustive integer verification

The accompanying standard-library Python checker constructs the entire 182 x 182 multiplication table directly from Section 3, not from optimization histograms. It verifies all 31 projective annihilations, the injection of symbols, all center indices, all point/line intersection counts, commutativity at all ordered pairs, actual image B, and every image-square product. These imply the medial identity for all 182^4 quadruples without enumerating them.

For each of the 16,471 unordered pairs of distinct rows, it explicitly removes the two excluded entries, computes both histograms and their multiset intersection, and confirms the identity in Section 1. Maximum scores by pair type, with one witnessing zero-based pair in the combined A,B ordering:

| Type | Maximum | Witness |
|---|---:|---|
| A,A | 89 | (6,124) |
| A,B | 89 | (79,136) |
| B,B | 75 | (128,135) |

Thus n=182, r=89 < floor((182-1)/2)=90. This is a complete finite disproof of the exact mathematical conjecture as stated in the current dossier. In particular it uses the original excluded operands, not a relaxed definition. Run:

    python3 sims/check_medial182_agent74.py

Observed locally: all 16,471 row pairs checked; commutativity and image-square collapse PASS. The search used a mixed-integer assignment of F, followed by balanced-center randomized greedy/local search, but only the explicit data and exact integer checker establish the result. No solver optimality claim, no minimum-order claim, no end-to-end Lean claim. Independent reviewers should reconstruct the finite witness; the source/priority hold on newer external answer bodies remains distinct from mathematical correctness.

## 5. Next proof targets

Exploit independent mixed-product design to seek smaller q=4 witnesses, sharpen (5) with constraints on the rectangular mixed part, and address whether general medial magmas admit a stronger universal exponent than the commutative bound (4). These questions are companions; no additional original count.
