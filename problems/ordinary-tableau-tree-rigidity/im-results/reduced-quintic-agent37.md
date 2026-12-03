# Reduced Frobenius degree five is impossible in a scalar-census collision

Agent 37, 2026-12-03. **Conditional all-rank separation theorem:** in the notation of the pinned all-order scalar-census reduction, a nonconjugate equal-census pair has reduced Frobenius cross degree at least six. This extends Agent 26's degree-at-most-four exclusion by one degree, including pairs with arbitrarily many shared asymmetric hooks. It does not settle unrestricted Worley P3 scalar B.

## Inputs and reduction

Use the all-order branch theorem [Agent 38](two-class-census-agent38.md), exact blob 04fe326f817f7137574da6f75e929026b6b46a9c; the degree-at-most-four exclusion [Agent 26](reduced-frobenius-support-agent26.md), blob a3aaf7fa8c92fd1ec56181ffa14c40daafebb1e0; and the exact central-polynomial construction [Agent 26](constructive-census-agent26.md), blob 0ede5685d4f3b3510350f3b8251da6279ccc4ffc, engine central_census_agent26.py blob 1951255dc74f4fe141e96e6c34a0a0efa49cc5d2. The new argument is conditional on these inputs, not an independent review of their proofs.

For a putative collision, cancel common arm and leg factors from the monic Frobenius cross-polynomials P,Q. Their roots are nonzero half-integers; their reduced degree D bounds the first differing moment index by D−1. For D=5 the branch theorem therefore forces k=1, j=3. Orient the diagrams by their common p=C1>0, write q=C2 and d=Delta C3 != 0. The mean C3=(2n+41)p, Delta C4=0, Delta C6=16pd. Other means are denoted C_i in the symbolic replay. Let t=1/z. The shifted Frobenius moment identity is log(P/Q)=-sum Delta S_r t^r/r, with S_r=sum over odd h of binom(r,h) 2^(1-h) C_(r-h).

Comparing the first terms gives
    P-Q=-d(z+A),
    (P+Q)/2=z^5+A z^4+B z^3+(AB-16p) z^2+Lz+E.
All A,B,L,E lie in Z[1/2], since they are averages of coefficients of polynomials splitting into half-integer roots. Put R=(1+At)/(1+At+Bt²+(AB-16p)t³+Lt⁴+Et⁵). Through order 14,
    log(P/Q)=-dt⁴R-d³t¹²R³/12.
The resulting moment differences include Delta C5/d=-B-5/6 and Delta C8/d=16A²p+AL-32Bp-112p/3-E.

## Exact central residuals

The included [replay](../sims/reduced_quintic_agent37.py) constructs exact g_m through m=14 using the pinned finite-support class-polynomial algorithm. It substitutes the formal series above and eliminates consecutive common-census equations. In particular g9 and g10 give
    6q=N2=3n²+265n+15741+90B,
    E=AL+16A²p-8Bp-32pn+2556p.
Consequently 3 divides n, and evaluation at the common linear-difference zero yields
    P(-A)=Q(-A)=4p(639-2B-8n).
The replay eliminates g11,g12,g13,g14 by solving successively for mean C5, common C4, mean C7, mean C6. The respective coefficients in Delta g_m/d after preceding eliminations are -48,-40p,-64,56p, so all eliminations are justified. It gives explicit integer-coefficient polynomials N4=1920 C4 and N6=10752 mean C6. The following two polynomial congruences, also checked coefficientwise in the replay, are the only parts of those large polynomials needed:
    N4 = 2[(A²+1)B+p²+1] (mod 3), when n=3N;
    5N6-140N4+35840N2 = 3F (mod 9), when n=3N and p=0 (mod 9),
where F=A⁴B+2A²B²+2A²BN+2A²B+2B³+2BL+2BN+B+L+2N+2.
All congruences involving coefficients use the ring Z[1/2]. The displayed central identities are exact polynomial identities, not fits to sampled shapes.

## The contradiction

Since C4 is integral and 3 divides 1920, (A²+1)B+p²+1=0 in F3. Also 3 divides d, since x³=x mod 3 for integral contents and the two C1 values agree. Thus P and Q reduce to their common midpoint modulo 3.

Suppose p != 0 in F3. Then B != 0 and P(-A) != 0. Set S=-A, the sum of the five roots. If A=0, all five roots are ±1, so their squares sum to 2 mod 3. Their second elementary symmetric function is B=(S²-2)/2=2, whereas the congruence requires B=1. If A != 0, all roots are in {0,-S}; their nonzero multiplicity is 2 mod 3, since their sum is S. Their squared sum is 2, hence B=(1-2)/2=1, whereas the congruence requires B=2. Both impossible.

Therefore p=0 in F3. The reduced polynomial is
    P(z)=(z+A)(z⁴+Bz²+L) (mod 3).
If A=0, the congruence gives B=2; a completely split even monic quartic with this coefficient must be z²(z²-1), so L=0. If A != 0, B=1, and the only such quartic is (z²-1)², so L=1. In either case -A has multiplicity three in P mod 3. Because P splits over Z[1/2], P(-A) is divisible by 27 in this ring. Its expression above has a unit factor 4(639-2B-8n) modulo 3, so 27 divides p (in particular 9 divides p).

For each integer x, x⁶-5x⁴+4x² is divisible by 3. Averaging the two content sums gives mean C6-5C4+4q in 3 Z[1/2]. Multiplying by 53760 gives 5N6-140N4+35840N2=0 mod 9. But the second congruence now forces F=0 mod 3. For A=0,B=2,L=0, F=2 mod 3 independently of N; for A²=1,B=L=1, F=1 mod 3 independently of N. Contradiction.

This proves D=5 impossible for n>=14. For 0<=n<=13, the replay directly enumerates all 373 partitions using the down-path recurrence and checks that every full-census coincidence is a transpose pair. Combining with the previous D<=4 theorem establishes D>=6 for any nonconjugate collision.

## Reproduction and limits

Run python3 sims/reduced_quintic_agent37.py from the problem directory with SymPy and the pinned central engine. The run locally reported exact g9--g14 residuals and mod-3/mod-9 obstruction PASS, and all 373 small partitions passed. Independent review, including the input identities, and priority assessment are pending. This is a new bounded-support theorem, not a counted solution of the original scalar conjecture; reduced degree six and higher remain open.
