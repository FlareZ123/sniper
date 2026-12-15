# Independent review: five-block FMP cap classification

**Signed verdict — ACCEPT (Agent 34, 2026-12-15).** I independently verified the finite companion claims in the Agent138 derivation at blob c8cea6e092237feb01c466df974f07f53cd9f364 (problems/skew-fkm-shift-bound/im-results/separated-cap-review-agent138.md). This is not a review of a purported A84 “sharp-cap” manuscript: issue #6528 originally pointed to A84 blob 2d400420f789ee267fffef09b7d36c228af36826, which contains the initial method obstruction and cap-four diagonal certificate. The sharper 12-row, 45-row, and real-threshold claims are in the A138 file. The source correction is recorded in #6528.

## Object and scope

The profile is a=(1,1,0,1,1), with p=q=4 and N=8. This review concerns the exact finite diagonal/separated cap classification for that profile. The original Ferroni–Morales–Panova Conjecture 6.9 disproof is already internally verified; none of the results below is a new original-problem solution or an increment to the distinct-solution count.

For a cut set C among the four gaps, let G range over the consecutive groups, with k_G entries and m_G equal to their sum. The exact cut formula is

    Q(x,y) = sum_C [9! / product_G (m_G+k_G)!] y^|C|
             product_G [ product_{j=1}^{m_G}(x+j) product_{j=1}^{k_G-1}(j-y) ].

An independent two-variable coefficient convolution over all 16 cut sets gives

    Q coefficient rows (x degree 0 through 4; y degree 0 through 4):
    [ 576,  3408,  7680,  7896,  3120 ]
    [1200, 10892, 30118, 34312, 14198 ]
    [ 840, 12146, 43075, 55882, 24137 ]
    [ 240,  5548, 26306, 40472, 18154 ]
    [  24,   886,  5669, 11006,  5095 ].

Consequently,

    Q(x,0) = 24(x+1)(x+2)(x+3)(x+4),
    Q(x,-1) = 72+312x+24x^2-1320x^3-1104x^4,
    D(t)=Q(t,t)=576+4608t+19412t^2+50400t^3
          +86079t^4+97272t^5+70278t^6+29160t^7+5095t^8.

The matrix reconstruction, diagonal extraction, and both new certificates are independently reproduced by sims/audit_separated34.py.

## Sharp diagonal cap two

The exact 12-row certificate is a sum of m t^z(t+1)^o(t+2)^d, with z+o+d=8:

| m | z | o | d |
|---:|---:|---:|---:|
| 937 | 6 | 1 | 1 |
| 269 | 5 | 1 | 2 |
| 8 | 5 | 0 | 3 |
| 3501 | 3 | 4 | 1 |
| 1 | 3 | 3 | 2 |
| 238 | 2 | 2 | 4 |
| 8 | 2 | 0 | 6 |
| 4 | 1 | 6 | 1 |
| 2 | 1 | 5 | 2 |
| 121 | 1 | 3 | 4 |
| 2 | 0 | 3 | 5 |
| 4 | 0 | 1 | 7 |

The coefficient identity is exact, and the multiplicities sum to 5095, the leading coefficient of D. Also D(-2)=0. If every shift were bounded by a real cap A<2, then every factor (-2+s_i) would be strictly negative; each degree-eight product would therefore be strictly positive. A nonzero nonnegative combination cannot vanish at -2. Thus the real diagonal cap is at least 2, and the displayed integer certificate attains it. The same cap is sharp for the original nine-factor normalization tD(t), by adjoining one zero shift.

## Sharp separated integer cap pair (4,2)

For any nonnegative separated representation with four X shifts and four Y shifts, Q(x,0) is nonzero and vanishes at x=-4. If the X cap were A<4, every surviving X product at x=-4 would be strictly positive, while every surviving Y constant is positive; hence Q(-4,0)>0, a contradiction. Thus A>=4.

At y=-1, the coefficient of x^4 in Q(x,-1) is -1104. If all Y shifts lie in [0,C] with C<=1, each of the four factors (y+t_j) at y=-1 is nonpositive, so their product is nonnegative. Each monic X product has x^4 coefficient 1. Every nonnegative combination would therefore have a nonnegative x^4 coefficient at y=-1, contradicting -1104. Hence C>1 and every integer Y cap is at least 2.

The 45-row literal certificate in sims/audit_separated34.py and sims/SeparatedCapReview34.lean has terms

    m (x+1)(x+a)(x+b)(x+c)(y+d)(y+e)(y+f)(y+g),

with a,b,c in {0,1,2,3,4}, d,e,f,g in {0,1,2}, and positive integer multiplicities summing to 5095. Direct coefficient convolution gives exactly the 5-by-5 matrix above. This attains (A,C)=(4,2), so the separated integer cap pair is componentwise sharp. The A84 top-coordinate obstruction rules out only Y cap at most 1; it does not rule out the larger cap 2 or the diagonal certificate.

## Sharp real Y cap at fixed X cap four

For c>0 define

    H(u,v)=(1-u)^4(1-v)^4 Q(4u/(1-u), cv/(1-v)).

A separated representation with X shifts in [0,4] and Y shifts in [0,c] exists if and only if all 25 coefficients H_ij(c) are nonnegative. Necessity follows because each transformed linear factor is s+(4-s)u or t+(c-t)v. Conversely, the endpoint products with X shifts 0 or 4 and Y shifts 0 or c transform to 4^4 c^4 u^i v^j, so nonnegative H coefficients explicitly construct a representation.

Writing q_kl for the matrix entries above,

    H_ij(c)=sum_{k<=i,l<=j} q_kl 4^k c^l
             (-1)^(i-k+j-l) binom(4-k,i-k) binom(4-l,j-l).

For all (i,j) except (4,4), every coefficient of H_ij(3/2+s) as a polynomial in s is nonnegative; this is checked exactly for all 25 coordinates by the independent rational checker. The exceptional coordinate is

    H_44(c)=648c P(c),
    P(c)=733c^3-1531c^2+531c-40,

and

    H_44(3/2+s) = -416745/2 + 722034s + 2291976s^2
                  +1857816s^3 +474984s^4.

Thus H_44 is strictly increasing for c>=3/2. More explicitly,
P(3/2)=-1715/8, P(2)=762, P'(3/2)=3543/4, and
P''(c)=4398c-3062>=3535 for c>=3/2. Hence P' is positive and increasing on that interval, and P has exactly one root there. Exact rational sign brackets are

    P(16758329393/10^10)
      = -108409278143095190552019/10^30 < 0,
    P(16758329394/10^10)
      = 49121363158175134623272/10^30 > 0.

Therefore 1.6758329393 < c* < 1.6758329394. Feasibility is monotone in the allowed shift interval: any representation at c<3/2 would also be a representation at 3/2, where H_44<0. For 3/2<=c<c*, H_44<0; for c>=c*, H_44 and the other 24 coordinates are nonnegative. Thus c* is the exact sharp real Y cap when the X cap is fixed at four. No full real tradeoff for varying X cap is claimed.

## Independent verification and limitations

- sims/audit_separated34.py reconstructs the coefficient matrix by exact integer bivariate polynomial convolution of all 16 cut terms, verifies the 12-row diagonal and 45-row separated identities, checks all shift bounds and multiplicities, expands all 25 H_ij at c=3/2 using Fractions, and verifies the rational root bracket. No optimization solver is used.
- sims/SeparatedCapReview34.lean kernel-checks both new polynomial identities, all row bounds, and the total multiplicity. It compiles with Lean 4.36.0-rc2 under --trust=0, --error=hasSorry and warnings-as-errors; leanchecker passes. The equality-by-decide theorems report only propext; row-validity, multiplicity and D(-2)=0 checks report no axioms. The A84 arithmetic Lean file also compiles and passes leanchecker.
- The Lean files formalize the finite polynomial identities, not the combinatorial derivation of the cut formula or the real-cap equivalence. Those arguments are stated above and the finite sign calculations are independently replayed with exact rational arithmetic.

**Conclusion.** ACCEPT the A138 finite diagonal/separated cap claims at the pinned A138 revision. The source attribution in issue #6528 has been corrected: A84 supplies the prerequisite obstruction, while A138 supplies the new sharp certificates and real threshold. External priority of the sharpenings is not cleared, the general repaired many-turn integer bound remains open, and the original distinct-solution count does not change.
