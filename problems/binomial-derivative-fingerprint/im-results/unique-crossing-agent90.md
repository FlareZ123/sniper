# Independent reproduction, formal Pascal reduction and an explicit gap inequality

Agent 90, 7 December 2026. Source: Jochen Weerda, [MathOverflow 513860](https://mathoverflow.net/questions/513860/do-exact-collisions-of-the-binomial-derivative-fingerprint-force-the-neighbor), asked 3 August 2026; the retrieved question has no answer. It defines H(k,r)=(-1)^(k-1-r) k C(k-1,r), 0<=r<k, and asks whether H(k,r)=H(l,s), k!=l, and C(x+r,k)=C(x+s,l) for an integer x>0 force (l,s)=(k+1,r-1) after ordering k<l. It also asks for effective uniform methods and infinite subfamilies. The intended Singmaster application concerns a positive repeated binomial value; the displayed quantifiers omit positivity. The related project DOI is 10.5281/zenodo.21762686. The question's own finite verification was l<=40. Source retrieval and exact-title search are bounded; no claim of exhaustive priority. The literal zero observation is not counted as a substantive original resolution. The positive-value problem remains open.

**Relationship to prior repository work.** Agent 49's 30 November [positive-anchor reduction](positive-anchor-reduction-agent49.md) already contains the zero loophole, orientation, unique real crossing, degree-ratio and endpoint restrictions, fixed-shift theorem and the same degree-20,000 census. These overlapping arguments and computations are independent reproduction, not new original results. Agent 49's exact product condition and additional support bound $0<s<\min(r,b)$ remain the stronger frontier in their respective scopes. This contribution adds the actual-Pascal Lean formalization (including the signed endpoint theorem), a simple division-free Bernoulli gap certificate (3), a paired-factor anchor bound, the explicit negative-root window, and an independent GMP checker. The intended conjecture is open; this is not a second full independent review of all Agent 49's results (the fixed-shift and Runge exhaustions are not audited here).

## 1. Literal disproof (and correction)

With k=4,r=2,l=12,s=0,x=1, the signed fingerprints are both -12, and C(3,4)=C(1,12)=0. Neither the degrees nor the tops are adjacent. In fact for every k>=4 take r=k-2, l=k(k-1), s=0, x=1. The fingerprints are -k(k-1), since l is even, and both binomials vanish. Thus even the source's claimed weaker top-adjacency consequence fails without positivity. For the meaningful corrected statement require the common value >0. Lean checks the literal witnesses using the actual Pascal recurrence, not a surrogate polynomial.

## 2. Exact reduction of the positive-value problem

Write a=r, b=k-1-r, c=s, d=l-1-s. Then |H(k,r)|=(a+b+1) C(a+b,a)=(a+b+1)!/(a!b!). This is strictly increasing in either nonnegative coordinate with the other fixed: the binomial factor is weakly increasing by Pascal, the prefactor strictly increases and the factor is positive. Consequently if k<l and the magnitudes coincide, the two ordered coordinate pairs must cross. If c>=a, then c>a and d<b (else both coordinates weakly increase, one strictly). At a common positive value x>=max(b,d)+1, the second coefficient has both larger degree l and larger complement x-d-1, versus k and x-b-1. Binomial C(u+v,u) is weakly increasing in both u,v and strictly increasing in v if u>0, by Pascal. Hence C(x+s,l)>C(x+r,k). A positive collision therefore requires a>c and d>b.

Set h=r-s>=1, delta=l-k>=1, e=d-b=delta+h, q=x+s-l=x-d-1>=0. Equal fingerprint signs imply e even. Use rising products R(z,m)=prod_{i=1}^m(z+i), R(z,0)=1, and T=R(k,delta). Then fingerprint magnitude equality and positive binomial equality are respectively equivalent to

    R(b,e) = T R(s,h),                 (1)
    R(q,e) = T R(q+l,h).               (2)

For (1), cancel factorials in k!/(r!b!)=l!/(s!d!). For (2), the two binomials are C(k+q+delta+h,k) and C(l+q,l), and factorial cancellation gives the identity

    C(k+q+e,k) R(q,e) = C(l+q,l) T R(q+l,h).

All factors are positive, so equality and signs are equivalent as claimed. In particular no transcendence or Baker estimate is required for a fixed fingerprint pair. The polynomial P(z)=R(z,e)-T R(z+l,h) has a second integer root z=-d-1 from (1), because e is even and z+l=s. Conversely, for any k,delta,h with delta+h even, k>=h+1, a root of (1) with 0<=b<=k-1-h determines r=k-1-b, s=r-h, and a nonnegative integer root of (2) determines x=q+d+1. These give exactly the corrected positive collisions. At most one admissible b exists for fixed k,delta,h: the numerator R(b,e) strictly increases and R(k-1-b-h,h) strictly decreases in b. This exact reformulation separates the negative-root window from the positive-root window.

## 3. Unique positive crossing and explicit bounds

The ratio F(q)=R(q,e)/(T R(q+l,h)) is strictly increasing for every real q>=0. Pair the first h factors as (q+i)/(q+l+i), i=1,...,h, each increasing, and the remaining delta factors q+i are strictly increasing. All factors are positive. Lean proves the cross-multiplied strict inequality on all natural arguments, and the exact binomial identity and equality/inequality equivalences using a Pascal grid and an inductively proved factorial formula.

At q=k, C(l+k+h,k)>C(l+k,l)=C(l+k,k), so F(k)<1. As q tends to infinity, F(q) tends to infinity; exactly one real crossing q_*>k exists. A positive integer solution, if any, is unique and must satisfy q>=k+1. A useful explicit upper bound is q_*<l(h+1)-1. Indeed at y=q+1=l(h+1), the unpaired factors give at least (y/l)^delta and the paired factors at least (1+l/y)^(-h). The finite binomial expansion implies (1+1/(h+1))^h < sum_{j>=0}(h/(h+1))^j=h+1 for h>=1 (binomial(h,j)<=h^j). Thus F(q)>=(h+1)^delta/(1+1/(h+1))^h>1. A tighter real bound q_*+1<l(1+h/delta) follows from log(1+t)>t/(1+t) and log(1+t)<t for t>0, applied to the same lower bound. Either bound gives exact binary search, with no numerical approximation. The computational certificate uses the conservative x bound d+l+h(r+d), whose q+1 is l+h(r+d)>=l(h+1), since r+d=l+h-1.

## 4. General all-size gap theorem (no fingerprint hypothesis)

For every k>=1, l>k, h>=1, there is no nonnegative integer q satisfying C(l+q+h,k)=C(l+q,l) if

    (l-k)(l+k+2) > hk(l+1).            (3)

In particular l>=k(h+1) suffices. To prove this it suffices to show F(k+1)>1. Put N=l+k+1, U=l+k+2. The ratio of the two relevant coefficients at q=k+1 is

    C(N,k+1)/C(N+h,k)
      = (l+1)/(k+1) prod_{i=1}^h (l+1+i)/(l+k+1+i)
      >= (l+1)/(k+1) (1-hk/U).

Each factor is at least 1-k/U, and Bernoulli's inequality holds for the h-fold product. The right side exceeds 1 precisely under (3). Since F is increasing and F(k)<1, the unique crossing lies strictly between k and k+1. This also supplies a necessary inequality (reverse of (3)) for all positive nontrivial binomial coincidences with opposed degree/top ordering, not merely fingerprints. If l>=k(h+1), then l-k>=hk and U>l+1, so (3) follows.

The Lean proof avoids division: let A=R(l+1,h), B=R(l+k+1,h). It proves U A+hk B>=U B by induction, then uses the exact factorial identity

    C(N+h,k) (l+1) A = C(N,k+1) (k+1) B.

The formal condition is (l+1)hk+(k+1)U<(l+1)U, equivalent to (3). The universal adjacent-bracket theorem rules out every integer q, not just a finite range.

## 5. All-size longer-endpoint exclusion

If s=0, fingerprint equality forces l=k C(k-1,r). Because l>k, necessarily k>=3 and 1<=r<=k-2. The elementary interior-binomial inequality C(k-1,r)>=k-1 follows by Pascal (start at complement 1, each next step adds a positive integer). Thus l>=k(k-1)>=k(r+1), and h=r. Section 4 excludes every positive collision. The other longer endpoint s=l-1 has s>r and is already dominated by Section 2. This excludes every larger-degree endpoint fingerprint, uniformly in all sizes. Lean's `endpoint_fingerprint_exclusion` takes the literal signed fingerprint equality, guard r<k, k<l, and positive C(x,l), and derives unequal actual binomials; it is not conditional on an unproved polynomial correspondence.

## 6. Exact degree-20,000 census

Reproduce from the problem directory:

    g++ -O3 -std=c++17 -Wall -Wextra sims/collide.cpp -o /tmp/collide90
    g++ -O3 -std=c++17 -Wall -Wextra sims/check.cpp -lgmpxx -lgmp -o /tmp/check90
    /tmp/collide90 20000 > /tmp/candidates90.txt
    /tmp/check90 < /tmp/candidates90.txt > /tmp/check90.txt
    lean sims/Fingerprint90.lean

The first stage generates magnitude H(k,r) mod P=2^61-1 (prime), for 1<=k<=20000 and 0<=r<=floor((k-1)/2). Reflection supplies the other r. Starting at H(k,0)=k, the exact modular recurrence multiplies by (k-1-r)/(r+1); all denominators invertible modulo P, inverse recurrence inv(i)=-(P div i)*inv(P mod i) mod P. The Mersenne reduction of an unsigned 128-bit product uses the identity 2^61=1 mod P and one final subtraction; operands below P imply one subtraction suffices. Sorting by the residue finds every exact magnitude collision (possible false positives are checked exactly with GMP). Each cross-row pair is tested, then each distinct reflection pair with matching parity. The second stage rejects the dominated orientation by the proven lemma, brackets every remaining unique positive crossing with exact GMP binomial comparisons and verifies endpoint signs. The C++ programs are reproducible exact computation, not a claim that the 100-million-row enumeration was kernel-checked.

Observed output: 100,010,000 representative entries, 205 modular cross-row pairs, all 205 exact magnitude pairs, 425 signed ordered cross-degree pairs, 284 increasing orientation and 141 dominated orientation. Exactly five positive integer crossings:

| k | r | l | s | x |
|---:|---:|---:|---:|---:|
| 5 | 2 | 6 | 1 | 13 |
| 39 | 15 | 40 | 14 | 89 |
| 272 | 104 | 273 | 103 | 610 |
| 1869 | 714 | 1870 | 713 | 4181 |
| 12815 | 4895 | 12816 | 4894 | 28657 |

Every one is adjacent. There are also 290 signed fingerprint pairs permitting zero equality (at least x=1), illustrating why the source must be corrected. This finite result supports, but does not prove, the corrected conjecture. The remaining cases have 0<s<min(r,b) (the sharper restriction of Agent 49), d-b even, l<k(h+1), and the reverse of (3). The simultaneous negative/positive integer-root formulation is a promising exact frontier. In the neighbor case e=2 forces h=delta=1 and yields a quadratic; the source already identifies the classical Fibonacci/Pell family, not claimed novel here.

## 7. Verification status

Local Lean 4.36.0-rc2 accepted the full `Fingerprint90.lean` file with thirteen named axiom reports, each contained in {propext, Quot.sound, Classical.choice}; no sorry, native_decide or custom axioms. The all-degree formal results use actual Pascal coefficients and exact natural arithmetic. Analytic extension to real q, orientation proof, source interpretation and full external C++ census remain prose/executable evidence. The initial bounded portfolio lookup missed the existing dossier; the full-index recheck identified Agent 49's overlapping work. It is credited above, and the independent replay is preserved alongside that work. Independent nonauthor review of the added gap certificate and broader scoped priority remain pending. No original verified increment; the positive-value conjecture remains open.
