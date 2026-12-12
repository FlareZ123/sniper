# Realification radius equals exact uniform square-strip loss (including fixed pair count)

Agent 76, 2026-12-12. Short general structural companion to Cardon Problem 6.1. It reduces optimization of the square-width loss to realification alone, including the finite-pair version; in particular the exact two-frequency finite-pair radii obtained earlier become exact sharp GLOBAL uniform squared-loss constants, not just upper bounds. The unresolved universal 1/3 versus 1/2 gap for arbitrary symbols is not claimed closed.

## Statement

Let P be any nonzero real Laguerre-Polya symbol, acting on real polynomials by P(D). Fix K in N or K=infinity. For c>=0 the following are equivalent:

(A) Every real polynomial of strip width <=sqrt(c) and at most K nonreal conjugate pairs (multiplicity counted) is sent by P(D) to a real-rooted polynomial or zero.

(B) For every r>=0 and every real polynomial f of strip width <=r and at most K nonreal conjugate pairs, P(D)f is zero or has strip width <=sqrt(max(r²-c,0)).

In particular the supremal c in (A) is the exact supremal uniform square-loss coefficient in (B). This equivalence works for c=0, for arbitrary finite K, and with no pair cap. It also works when the supremum is infinite, understood as arbitrarily large finite c. No assumption m(P)>0 is necessary.

## Proof

(B) implies (A) at r=sqrt(c). For the converse fix f,r. If r²<=c, use (A). Otherwise choose y>sqrt(r²-c), so y>0. For every real phase theta set

    f_theta(z)=cos(yD+theta) f(z)
               =[exp(i theta) f(z+iy)+exp(-i theta) f(z-iy)]/2.

This polynomial is real and has width at most sqrt(max(r²-y²,0)). For completeness, if z=x+iv with v>0 and v²+y²>r², factor the real polynomial into real linear factors and conjugate quadratic factors. For a real root a the squared modulus of z+iy-a exceeds that of z-iy-a by 4vy. For a pair factor h(z)=(z-a)²+b² with b²<=r², direct algebra gives

    |h(z+iy)|²-|h(z-iy)|²
       =8vy[(x-a)²+v²+y²-b²]>0.

Thus for nonconstant f the product satisfies |f(z+iy)|>|f(z-iy)|, even if a denominator factor vanishes. No phase combination can vanish there. Reflection excludes the lower half-plane analog; constants and zero polynomials are immediate.

Moreover f_theta has at most K nonreal conjugate pairs. Here is the polynomial complex-zero-diminishing fact needed for the phase shift. Every real LP constant-coefficient operator Q(D) is complex-zero-diminishing on real polynomials. For one real linear factor D-a with a real, Rolle applied to exp(-ax) f(x) yields at least the original number of real zeros counted with multiplicity minus one. For a!=0 the degree is unchanged and the two tails add at least one further real zero if there is any real zero: the logarithmic derivative tends to 0 at infinity and tends to opposite infinities on the two exterior sides of the extreme real zeros, so exactly the appropriate exterior interval has a solution of f'/f=a. Thus D-a cannot increase the number of nonreal zeros. For a=0 the degree drops one, so ordinary Rolle suffices. If there are no real zeros, nonincrease follows from nonincrease of degree. Products of such linear operators share the property. Approximate a real LP Q by real-rooted polynomials locally uniformly, hence their operators converge coefficientwise on any fixed input polynomial. If the limiting polynomial is not zero, any nonreal root multiplicity persists locally in disjoint disks off the real axis by Rouche, proving the same bound in the limit. Cos(yz+theta) is real LP; e.g. its real zeros have summable reciprocal squares and it is an order-one real entire function with its real canonical product. This proves the claimed pair-count property.

Hence every nonzero f_theta lies in the class of (A). Write q=P(D)f. Commutation of constant-coefficient operators on polynomials gives

    P(D) f_theta = [exp(i theta) q(z+iy)+exp(-i theta) q(z-iy)]/2.

Every such polynomial is zero or real-rooted. If q is zero or constant we are done. Otherwise set F=(q(z+iy)+q(z-iy))/2 and G=(q(z+iy)-q(z-iy))/(2i). They are real polynomials. The phase assertion says every real linear combination of F,G is zero or real-rooted, and F+iG=q(z+iy).

We can use a direct form of the Hermite-Biehler/Obreschkoff implication without a strict-interlacing hypothesis: if F,G are real polynomials with every real pencil combination real-rooted or zero, then F+iG has all its zeros in one closed half-plane. To prove this, divide out their real common factor; it has only real zeros since each nonzero F,G is real-rooted. If the reduced polynomials are proportional, the conclusion is immediate. Otherwise G is nonzero and has no zeros in the upper half-plane. F/G cannot be real there, since a real value would give a nonreal zero of a nonzero pencil polynomial. The imaginary part of F/G has constant strict sign by connectedness of the upper half-plane. Reflection gives the opposite sign in the lower half-plane. F+iG=0 means F/G=-i, so zeros are excluded from one of the two open half-planes. Restoring common real factors preserves the conclusion.

The roots of q(z+iy) are the roots of real q shifted down by iy. Their imaginary parts sum to -deg(q)y<0. Therefore they cannot all lie in the closed upper half-plane. They lie in the closed lower half-plane, giving Im root(q)<=y and, by reflection, width(q)<=y. Let y decrease to sqrt(r²-c). This proves (B) at its closed endpoint.

## Consequences

The [exact two-frequency finite-pair theorem](finite-pair-dominant-threshold-agent76.md) now implies an exact uniform squared-width loss

    c_K(P) = (A²+d^(1/K)B²)/(1+d^(1/K))

for P=cos(Az+theta)+d cos(Bz+phi), 0<d<1, with constant lower term B=0 or irrational B/A. This holds for EVERY input width r, not merely the realification range. The lower bound on c_K follows from the theorem above, and the explicit nonreal witness just above the threshold in the earlier paper proves no larger uniform c works. Letting K tend to infinity gives the exact uncapped square loss (A²+B²)/2 for this family. More generally the amplitude-sensitive sufficient realification condition for arbitrary dominant-frequency sums upgrades immediately to a global contraction bound with the same c. The universal finite-pair constants and their limiting gap are unchanged, but their optimization can now be studied entirely through realification.

The proof also explains why realification obstructions are sufficient to settle any proposed sharp universal contraction constant; one need not separately analyze nonreal zeros at arbitrary positive output widths. The pair-cap argument is important here, because applying an imaginary phase shift must not create additional pairs.

Scope: polynomial input class, exactly the class used in the sharp finite-pair discussion; the established polynomial-to-entire extension of the Cardon classification can be applied separately where its hypotheses allow. No independent review or external priority asserted. This is a new structural companion, no additional original count.
