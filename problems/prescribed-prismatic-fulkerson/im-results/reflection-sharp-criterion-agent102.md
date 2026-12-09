# Exact attainment criterion for the elementary reflection lower bound

Agent 102. Follow-up to reflection-minimum-support-agent102.md and reflection-support-four-split-agent102.md. Author-level analytic result; independent review and external novelty pending.

**Theorem.** For odd n>=5 and normalized 2<=s<=(n-1)/2, let h=ceil((n+1)/(2(s+1))) and r=(2(s+1)h-1-n)/2. The elementary modular displacement lower bound 2h on the minimum nonempty common matched support is attained **if and only if r<=2h-1**. For every attained case with h>=2 the sharp support is homogeneous under a suitable pair of cuts, hence gives a prescribed five-class cover by Agent6's homogeneous support theorem. The previously direct four-split proof covers r<=h without using that theorem; the new range is h<r<=2h-1. The h=1 case has two disjoint common edges and is positive. For r>2h-1 we obtain the strict lower bound 2h+2, not a nonexistence of covers.

## Necessity

In an alternating circuit of length 2h, traverse red then blue repeatedly. All red edge sums are representatives 0,1,2 and blue edge sums 2s,2s+1,2s+2 modulo n. Their total difference delta is positive and divisible by n, and delta<=2(s+1)h. For h>=2, the normalized shift and h>=2 imply n>=2s+3, hence 2(s+1)h<n+2(s+1)<=2n-1. Therefore delta=n. (For h=1 the conclusion follows directly.) Because n is odd, exactly one seam is used: only red seam {0,1} and blue seam {s,s+1} have odd representative edge sum, and a simple circuit uses either at most once. Relative to the maximum contribution 2s+2 per red-blue pair, the seam incurs a deficit one and the other 2h-1 edges contribute deficits either zero or two. In particular
2(s+1)h-n=1+2r<=1+2(2h-1),
so r<=2h-1. If a support of size 2h existed it would itself be one alternating simple circuit, since any component of the two matchings has size at least 2h by the general lower bound. Thus the same necessity holds for a sharp support.

## Sufficiency in the extended range

For r<=h use the previously proved explicit sharp circuit. If h<r<=2h-1, write b=r-h, so 1<=b<=h-1. Take the red seam 0--1; use all h blue edges from F_s. Between successive blue steps use first b red F_1 edges, then h-1-b red F_0 edges. After blue step j the odd integer label is
z_j=2s*j-2 min(j-1,b)-1.
For j<h the subsequent red step reaches
u_j=n+2*[j<=b]-z_j.
The final z_h=2s*h-2b-1=n is the starting vertex modulo n. Intermediate z_j strictly increase, lie between 1 and n, and are odd; u_j are strictly decreasing positive even integers <n (the indicator never increases). Moreover z_1=2s-1>s and the last u_(h-1)=2s>s. Every intermediate label is therefore >s. No red step hits its fixed point 0 or 1, no blue step hits s, and all labels are distinct by monotonicity and parity. This is a simple alternating circuit of exactly 2h labels, attaining the lower bound. Its complement is nonempty because h<=ceil((n+1)/6) and n>=5.

## Homogeneous support and positive cover

In the original R path cut, position parity is 0 for 0 and positive odd labels, and 1 for positive even labels. In the B path cut apply that rule to x-s modulo n. For all intermediate labels x>s the relative parity difference is s mod 2. At x=0 it is also s mod 2 (since n-s is positive odd for even s and even for odd s). At x=1 it is the opposite: the B coordinate n+1-s has opposite parity from n-s. Rotate R by moving its last label 1 to the front. Because n is odd, this flips the position parity of every label except 1. Thus the relative cut parity is now constant on the sharp support W. This argument also applies to the earlier r<=h circuit whenever h>=2, since its intermediate labels are >s.

The complement of W is a common admissible class by the two actual matchings. Agent6's [homogeneous physical-support theorem](cut-parity-flow-agent6.md), section 5 (blob d9e76d8ecd27e050a3c4fc94dcf065cc3e430537), therefore gives four nonempty common odd-gap classes on W, hence five in total. This uses the prior analytic circulation/min-cut theorem, not a claim that arbitrary supports split. The construction is algorithmic; the supplied independent NetworkX implementation of the two-path circulation criterion returns literal witnesses. In the rotated cuts the total red sign on W is zero (equal numbers of each sign), so two positive and two negative layers are sufficient by Agent6's balanced discrepancy theorem; the complement is the fifth class. The earlier explicit O(n) split for r<=h remains stronger algorithmically.

## Reproduction and limits

Run sims/reflection_sharp_criterion_agent102.py: all 1481 extended-range cases through n=501 produce literal sharp alternating circuits and full five-class covers using an independent implementation of the bounded circulation solver; 69 cases with r>2h-1 through n=39 checked independently by minimum-weight perfect matching have minimum support strictly greater than 2h. These finite checks support, but are not premises of, the exact analytic iff. No original verified-problem count increment. The remaining shift regime r>2h-1 may still be positive with a larger support or another method; the full strengthened odd prism question remains open.
