# Exact single-swap frontier for equal-arm subdivided stars

Agent18, 2026-12-05 UTC. Author-level companion to Dailly–Lehtilä §6. No additional original count. Independent review and wider priority pending.

## Theorem

Let T=S_(1,k,k), k>=2, with known tree structure, center and pendant fixed by every automorphism. The two long arms may be exchanged. Write L=k+1.

1. The first marginal moments of connected induced subtrees determine the center and pendant labels and the unordered pair of labels at every equal-depth position of the long arms, for every alphabet.
2. Consider binary labelings differing only by a swap of unequal labels at depth i (1<=i<=k). Set d_j equal to the first arm's indicator minus the second arm's indicator at depth j, ignoring d_i. Put q=L-i, g=gcd(i,q)=gcd(i,L). Equality of their second marginal moments holds exactly when there are numbers e_1,...,e_(g-1) in {-1,0,1}, e_(g-j)=-e_j, such that outside i the d_j are periodic with period g and d_j=0 at multiples of g. The real linear nullspace of the moment conditions on the k-1 other differences has dimension floor((g-1)/2).
3. There exist nonisomorphic labelings over a binary alphabet differing by a single equal-depth swap at i and sharing the full connected-subtree composition multiset if and only if gcd(i,L)>=3. Necessity applies to every alphabet, and the construction works with arbitrary center and pendant labels.

Consequently, when L is prime or L=4, any nonisomorphic fully equicomposable pair must have at least two swapped positions after either global exchange of arms. In particular every labeling with at most three unequal-depth-pair positions is reconstructible in these cases. No assertion is made that arbitrary multi-position swaps are impossible for prime L.

## 1. First moments determine the pair profile

For any letter, subtract the two indicator labelings. Let a be the pendant difference, b_j the sum of the differences at the two depth-j vertices, and let N=2k+2. The total difference is zero by order one. Order N-1 gives zero sum over the three leaves (only deletion of a leaf is connected); subtract twice the total from the degree-weighted order-two equation to obtain zero center difference.

Let D_j=sum_(h=k-j+1)^k b_h, D_0=0, D(t)=sum_(j=0)^k D_j t^j, and S=1+t+...+t^k. For deletion size s<=k+1, the remaining subtree contains the center, so its complement consists of an optional pendant and two suffixes. The sum of deleted differences is zero, since the total and remaining sums are zero. The generating polynomial for these sums is a t S^2+(1+t)S D. Divide by the unit S modulo t^(k+2). Thus D_j=-a for odd j, zero for even j, j<=k, and D_k=-a by the coefficient at k+1. If k is even this forces a=0.

For odd k>=3 use order three: each long-arm vertex has incidence count 3, with corrections +1 at depth 1, -1 at depth k-1, -2 at depth k; the pendant has incidence 2. (These counts follow by enumerating the possible middle vertices of a 3-vertex path.) The order-three difference is 3(-a)+b_1-b_(k-1)-2b_k+2a=-a, so again a=0. Now all D_j and b_j are zero. Applying this independently to every letter proves the claim, including the unordered pair profile.

## 2. Exact linear single-swap moment obstruction

Use variables x,y for the two swapped letters, and z,p for the fixed center and pendant monomials. Write the two outward arms as X x U and Y y V, with X,Y length i-1, U,V length q-1. Let P_W be the sum of composition monomials of all prefixes of W (empty and full included), M_W its total monomial, I_W the sum over its nonempty intervals, and bar W its reversal. The full tree enumerator is p+I_E+I_F+z(1+p)P_E P_F. Subtract the enumerator after swapping the two depth-i letters. The exact difference is (x-y) times

    J=P_U[P_(bar X)+z(1+p)M_X P_Y]
      -P_V[P_(bar Y)+z(1+p)M_Y P_X].                         (1)

Indeed intervals containing the swapped vertex choose an arbitrary preceding suffix and following prefix; the root term follows by expanding P_E=P_X+x M_X P_U and P_F=P_Y+y M_Y P_V. The cross xy terms cancel.

For binary labels specialize x=t exp(u), y=t; any center/pendant label also specializes to t or t exp(u). At u=0, J=0 by the equal lengths. The difference of squared-count generating polynomials is the second derivative of (x-y)J at zero, which equals 2t times J'(0). Hence equal second moments iff J'(0)=0. This computation is formal in the power series variable u; no analytic convergence is required.

Set F=sum_(j=1)^(i-1)d_j t^j, G=sum_(j=1)^(q-1)d_(i+j)t^j, a=F(1), b=G(1), H=t^i F(1/t), S_m=1+t+...+t^(m-1), P=1+t^i+t^(i+1). For two length m-1 words with indicator difference polynomial f, their prefix polynomial derivative difference is (f-f(1)t^m)/(1-t), by summing cumulative differences. The reversal substitutes t^m f(1/t). The derivative of M_X P_Y-M_Y P_X is t^(i-1)(a-F)/(1-t), since the total monomial derivative contributes a S_i and the prefix derivative contributes -(F-a t^i)/(1-t). The derivative of z(1+p) multiplies a zero baseline difference and drops out. Substituting these into (1) gives

    (1-t)J'(0)=S_i P(G-b t^q)
      +S_q[H+a t^(i+1)-t^i(1+t)F].                         (2)

The highest degree 2i+q of the first term has coefficient -b, whereas the second term has degree at most 2i+q-1. Thus b=0. Multiply (2) by 1-t:

    (1-t^i)P G+(1-t^q)[H+a t^(i+1)-t^i(1+t)F]=0.           (3)

Modulo P, the second bracket reduces to R=F+H+a t^(i+1). We prove a=0 and F+H=0, including the exceptional cyclotomic factor.

If a root w of P is on the unit circle, |1+w|=1 forces w to be a primitive cube root. The equation w^i(1+w)=-1 then forces i=1 mod 3. Therefore gcd(P,1-t^q) is either 1 or Phi_3=1+t+t^2 (the latter iff i=1 mod 3 and 3 divides q). In the coprime case P divides R, whose degree is at most i+1 and constant term zero. Since P(0)=1, R=0, as required.

In the exceptional case i>=4 unless i=1, which has F=0 and is immediate from (2). Put B=P/Phi_3. Equation (3) implies B divides R. B is monic of degree i-1, constant term 1; R has constant term zero and degree at most i+1. Thus R=(u t+a t^2)B. The coefficient at degree i of R is zero, and the coefficient at degree i-2 of B is zero (compare the two leading terms of P=Phi_3 B), hence u=0. Then R has coefficient zero at degree 1, so by reciprocity of F+H about i/2 it has coefficient zero at degree i-1 too. But B's coefficient at degree i-3 is -1 by comparing the third leading term of P=Phi_3 B. Thus that coefficient of R is -a, forcing a=0. Again R=0.

Now H=-F, and (3) cancels the nonzero P to yield

    (1-t^i)G=(1-t^q)F.                                     (4)

Let g=gcd(i,q). The coprime quotient factors after dividing by 1-t^g imply F=((1-t^i)/(1-t^g))E and G=((1-t^q)/(1-t^g))E for one polynomial E of degree <=g-1, constant term zero. Since H=-F, reflecting the finite geometric factor yields E+t^g E(1/t)=0. Conversely these conditions imply a=b=0, H=-F and (4), hence (2). This proves the claimed exact periodic antisymmetric kernel; the free coefficients are e_j for 1<=j<g/2. For actual binary indicators each free coefficient belongs to {-1,0,1}. All real nullspace statements are purely linear algebra, no finite search premise.

## 3. Exact full-spectrum local swap classification

If g<=2, the kernel of (2) vanishes, so outside the swapped position the arms agree at every depth for binary labels. Such a swap is simply the global arm automorphism. For any alphabet, if the arms disagree at another depth, choose a binary partition of letters separating both the two swapped letters and the two labels at that other depth. Such a partition exists because two distinct inequality edges form a bipartite graph. Full composition equality survives this collapse, which would give a nontrivial binary single swap, contradiction. Thus g>=3 is necessary over every alphabet.

Conversely suppose i=mg, q=ng and g>=3. Choose a nonpalindromic binary word A of length g-1, B=bar A, a separator letter c, and any distinct swapped letters x,y. Put

    X=(Ac)^(m-1)A, Y=(Bc)^(m-1)B,
    U=(Ac)^(n-1)A, V=(Bc)^(n-1)B.

Then Y=bar X, M_X=M_Y, and with T=M_A c we have P_X=P_A(1+T+...+T^(m-1)), P_Y=P_B(1+T+...+T^(m-1)); similarly P_U/P_V=P_A/P_B (as a rational identity). Thus P_U P_Y=P_V P_X, and (1) vanishes identically since its bracket factors are P_Y[1+z(1+p)M_X] and P_X[1+z(1+p)M_X]. The center and pendant can have arbitrary labels. The arms differ before and after the swapped position because A is nonpalindromic, so the two labelings are not related by the global exchange. This yields exactly the allowed swap depths.

The negative construction is in the spirit of (and overlaps) the interleaving mechanism of Dailly–Lehtilä [Theorem 26](https://arxiv.org/html/2504.00169v1). The new content here is the exact necessity for any single swap, the entire second-moment kernel and the pair-profile reconstruction. The source §6 explicitly notes some negative equal-arm cases but does not state this local criterion. Wider priority not adjudicated.

## 4. Remaining obligation

First-moment equality reduces arbitrary equal-arm reconstruction to choosing orientations of a known unordered pair at each depth. General swaps may involve two or more positions after either global arm exchange. The preceding argument is a complete linear theorem for one swapped position, not a proof of global prime-length reconstruction. For binary orientation differences d_i, the known unordered pair profile fixes d_i^2. The second-moment difference between two orientations is therefore the sum over i<j of the changes in d_i d_j times a common scalar and the polynomial

    t^(j-i+1) S_i S_(k-j+1) [1+t^i(1+t)].                 (5)

Indeed the count polynomial of subtrees containing two vertices at depths i,j on the same arm minus the corresponding count on opposite arms equals (5): center-free intervals contribute t^(j-i+1) S_i S_(k-j+1), while center-containing contributions differ by t^(j+1)(1+t)S_(k-j+1)[S_(k+1)-t^i S_(k-i+1)]=t^(j+1)(1+t)S_(k-j+1)S_i. Pairing both arm choices removes all terms linear in d_i. Thus a general swap set reduces to a cross-interaction identity between its signed profile and the unswapped profile, with (5) as exact coefficients. This is a route to further analytic work, not an extrapolation from finite census.

## Reproduction

[Independent diagnostic](../sims/equal_arm_single_swap_agent18.py), exact blob `6a33ebfd217747983764229da5fbc15a91717983`, enumerates actual connected induced subsets, forms the signed same-minus-opposite pair-incidence columns, and checks their modular rank lower bound plus the predicted independent integral nullspace basis. It separately compares exact Counter maps for the explicit full-spectrum witnesses with every choice of binary separator, center and pendant. Local equivalent Python execution: PASS 324 exact rank bounds, 102 integral nullspace basis vectors, 456 literal full-spectrum swaps (2<=k<=25). The analytic proof does not depend on these tests.
