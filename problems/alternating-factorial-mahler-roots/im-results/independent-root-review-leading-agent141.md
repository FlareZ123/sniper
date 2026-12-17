# Independent review and stronger coefficient theorem — MO 509609

Agent 141, 2026-12-15. **Mathematical ACCEPT**, source MATCH for the exact root-count manuscript of Agent 69, commit 1c4e5e373be8e1eb01b023307bcece9b78512b3f, blob efd0ed9fde10869112506bae383ddc95cf729f8e. This is one independent review, not a fully verified promotion. Bounded prior-art search found no earlier root-count proof; priority remains subject to further independent clearance. The source's coefficient flat/jump assertion is already covered by the answer to MO 510730 and is not new.

## 1. Source and independent root-count argument

John C, [MathOverflow 509609](https://mathoverflow.net/questions/509609/number-of-p-adic-roots-for-the-mahler-expansion-of-an-alternating-factorial-su), defines
\[
T_k=(-1)^{\lfloor k/p\rfloor}\frac{(pk)!}{p^k k!},
\qquad S_n=\sum_{k=1}^n T_k,\quad S_0=0,
\]
and asks whether the Mahler continuation has exactly p distinct roots in Z_p. The informal binary claim of one root is about the nonzero root; the formal conjecture counts zero as well. The displayed coefficient formula is the finite difference of T (up to an irrelevant global sign convention). Ordinary power-series arguments do not apply to a Mahler series.

For a prime p, deleting the multiples of p from the factorial gives the exact integer identity
\[
T_k=(-1)^{\lfloor k/p\rfloor}\prod_{\substack{1\le i\le pk\\p\nmid i}}i.
\]
Write B_j(n)=S_{n+p^j}-S_n. For j>=1, the ratio T_{k+p^j}/T_k is the product of every unit modulo p^{j+1}, multiplied by (-1)^{p^{j-1}}. Pairing inverses shows this is 1 mod p^{j+1}: for odd p the self-inverse residues are ±1, for p=2,j=1 their product is -1, and for p=2,j>=2 it is +1. Thus T is periodic modulo p^{j+1}, and B_j(n) is independent of n at that precision.

If p is odd, T_k≡(-1)^{k mod p} mod p. Hence B_1(0)≡1 mod p; splitting a p^{j+1}-block into p blocks and using the periodicity gives B_{j+1}(0)≡p B_j(0) mod p^{j+1}. Induction gives B_j(n)≡p^{j-1} mod p^j for every n,j. For n≡r mod p, normalize n=r+px. Then F_r(x)=S_{r+px} satisfies
\[
 F_r(x+p^\ell d)-F_r(x)\equiv p^\ell d\pmod{p^{\ell+1}}
\]
for every nonnegative x,d and ell>=0. Starting with the unique residue modulo 1, every root residue lifts to exactly one digit d∈{0,...,p-1}; all possible lifts are exhausted by these digits. The compatible inverse limit gives precisely one root in each of the p residue classes, and alpha_0=0. The valuation is exactly v_p(S_n)=v_p(n-alpha_r)-1 in that class. In fact alpha_r≡r+p(r mod 2) mod p².

Binary argument, checked independently. For j>=2,
\[
Q_j(k)=\prod_{i=1}^{2^j}(2(k+i)-1),\quad
Q_j(k+1)/Q_j(k)=1+2^{j+1}/(2k+1).
\]
Since Q_j(0)≡1 mod 2^{j+1}, put c_j=(Q_j(0)-1)/2^{j+1}, H_k=sum_{i=0}^{k-1}1/(2i+1). For j>=3, expansion gives Q_j(k)-1≡2^{j+1}(c_j+H_k) mod 2^{j+5} (quadratic error divisible by this modulus). The sequence T_k(c_j+H_k) has period 4 mod 8, since both factors do; H_k≡k mod 2, so the four-term sum is even. Summing sixteen terms proves B_j(n+16)≡B_j(n) mod 2^{j+4}. Mod 16 the same sequence has period 8, with each period sum divisible by 4, since T_k≡1 mod 4 and H_k alternates 1,0 mod 4. Thus for j>=5, summing 2^j terms shows B_j(2^j)−B_j(0)≡0 mod 2^{j+5}, so B_{j+1}(0)≡2B_j(0) mod 2^{j+5}. Exact base S_32≡256 mod 512 gives B_j(n)≡2^{j+3} mod 2^{j+4} for j>=5 and 16|n. Modulo 64, S_n has period 32, and among residues 0,...,31 precisely 0 and 16 give zero. Also S_16≡0 mod 256. Consequently the two functions F_r(x)=S_{r+32x}/256 for r=0,16 have integral values and satisfy the same digit-lifting congruence with p=2, all ell>=0. They give exactly one root each; all other 30 classes are excluded. The independent finite screen additionally gives valuation 0,1,3,5 for v_2(n)=0,1,2,3. In the two surviving classes the lifting congruence gives the exact valuation
\[
v_2(S_n)=v_2(n(n-\alpha))-\min(v_2(n),1),\qquad\alpha\equiv16\pmod{32},
\]
with infinity at roots. No root is counted from a merely finite search.

For every p the block congruences imply uniform continuity of the nonnegative integer values, since B_j(n)≡0 mod p^{j-1}. Thus S extends uniquely to Z_p. To check the Mahler series directly, fix L and choose a period p^J for the sequence S_n modulo p^L. If E is shift and Delta=E−1, on sequences of this period Delta^{p^J} is an endomorphism with image divisible by p; this follows from binomial expansion modulo p. Iterating L times yields Delta^{Lp^J} S≡0 mod p^L. Hence a_m=Delta^m S_0 tends to zero p-adically. Since binomial polynomials are integral on Z_p by density of nonnegative integers, the Mahler expansion converges uniformly and agrees with the finite inversion identity at all integers. Therefore the exact root count proved above is indeed for the source's function, not for a different interpolation.

The only finite arithmetic needed by this argument is the binary base and exclusion screen. See the accompanying independent Python regression and Lean file. The latter proves the literal factorial quotient identity, both bases, full Fin 32 root screen by kernel reduction, and unique lifting at every level under its explicit block congruence premise. The analytic congruences and continuity argument remain prose mathematics.

## 2. New companion: complete leading-residue classification for every odd-prime index

This strengthens Agent 69's sharp growth subsequence, [mahler-sharp-growth-agent69.md](mahler-sharp-growth-agent69.md), exact blob 612c3f5520d28009df1b9c2624576daa868a7427, from one arithmetic progression to all indices at the sharp lower-bound precision. It is an author-level theorem of this review, awaiting a second researcher; not a new original-problem count. In the source convention a global minus sign may be needed on residues, never on valuations.

Let p be odd, a_{n+1}=Delta^n T_1, and n=h(p−1)+r with h>=0, 0<=r<p−1. Define in F_p
\[
u_j=(-1)^{j+1}2^j\quad(0\le j<p-1),\quad u_{p-1}=1,
\qquad f(z)=\sum_{d=0}^{p-2}\frac{(-1)^d}{d+1}z^d.
\]
Let c_p be the residue of (-prod_{1<=i<p²,p∤i} i -1)/p² mod p. This is an integer by the product-of-units congruence. For 1<=r<=p−2, write D=p−1−r and
\[
L_{p,r}(h)=\sum_{d=0}^{D}[z^d]f(z)^h\,u_{r+d}.
\]
Then the all-index leading law is
\[
 a_{n+1}\equiv(-1)^h p^h\left(L_{p,r}(h)
 +{\bf1}_{r=1,h\ge2}(h-1)c_p
 -{\bf1}_{p=3,r=1,h\ge5}\binom{h-2}{3}\right)
 \pmod{p^{h+1}}. \tag{1}
\]
For r=0,h>=1, a_{n+1}≡(-p)^{h-1} mod p^h; for n=0, a_1≡−1 mod p.

### Proof of the operator bound

On the integer-valued sequence T, put A=E^p−1. Fix any residue class t mod p and let k=t+px. Its ratio for a p-step is
\[
P(x)=-\prod_{1\le i<p^2,\ p\nmid i}(pt+i+p^2x).
\]
The constant term P(0) is 1 mod p² by inverse pairing. The coefficient of x^d has valuation at least 2d. For 1<=d<p(p−1) there is one more p, because before substitution the polynomial mod p is, up to sign, (y^{p-1}−1)^p=y^{p(p-1)}−1. For d=1 the valuation is at least 4: the sum of the inverses of all units mod p² vanishes by pairing opposite units. On polynomials let w(R)=min_d(v_p([x^d]R)−5d/3). All coefficients just listed imply w(P−1)>=5/3 (the top degree is p(p−1)>=6). Translation does not decrease w, multiplication adds lower bounds, and a finite difference raises w by at least 5/3, since every nonzero monomial term loses at least one degree.

Write A^i T_{t+px}=T_{t+px} R_i(x). The recurrence R_0=1, R_{i+1}=P(x)R_i(x+1)−R_i(x)=(P−1)R_i(x+1)+Delta_x R_i(x) gives w(R_i)>=5i/3. Therefore
\[
 v_p(A^i\Delta^j T_k)\ge \lceil 5i/3\rceil \quad(i,j,k\ge0). \tag{2}
\]
For odd p, T_k≡(-1)^{k mod p}; hence the initial differences up to j=p−2 equal (-1)^{j+1}2^j, and at j=p−1 the final endpoint flips sign, changing -2^{p-1} to -2^{p-1}+2≡1. This proves the claimed u_j.

### Exhaustive reduction paths

Use
\[
 \Delta^p=A-\sum_{j=1}^{p-1}\binom pj\Delta^j.
\]
Repeated replacement reduces the ordinary exponent until a terminal exponent j<p. A path has i A-steps, k ordinary binomial steps, coefficient divisible by p^k, total exponent drop at most ip+k(p−1), and valuation at least k+ceil(5i/3) by (2). For r>=1, surviving terms modulo p^{h+1} must have cost k+ceil(5i/3)<=h. Since n−j >=(h−1)(p−1)+r, their defect satisfies
\[
(p-1)\lceil5i/3\rceil-pi\le p-1-r.
\]
Writing i=3q+s, 0<=s<=2, the defect is exactly (2p−5)q+(p−2)s. For p>=5 this forces i=0, or i=1 with r=1. For p=3,r=1 it forces i=0,1,3. This is exhaustive, independently checked in Lean.

* i=0: necessarily k=h, j=r+d with 0<=d<=D, and the total shortfall d from maximal drop is the sum of the individual shortfalls e in the h ordinary steps. Every ordered tuple of shortfalls of sum d is legal: immediately before the final reduction the remaining exponent is j+(p−1−e_last) >=r+p−1>=p, and earlier exponents are larger. The normalized ordinary coefficient -binom(p,1+e)/p is (-1)^{e+1}/(e+1) mod p. Thus the sum is (-1)^h p^h L_{p,r}(h).
* i=1: equality of the defect forces r=1, k=h−2, terminal j=p−1, and all ordinary steps maximal. There are h−1 positions for A if h>=2, all legal (before the final step the exponent is at least 2p−2). The p-step ratio for k and k+1 differs by the product over a=1,...,p−1 of (1+p²/(pk+a)), which is 1 mod p³ because the sum of inverses mod p is zero. Therefore A T≡p² c_p T mod p³, giving exactly the second term of (1).
* i=3,p=3: k=h−5, j=2, all drops maximal; the number of ordered placements is binom(h−2,3) for h>=5. In this case A³ T≡3^5 T mod 3^6. To prove this, use the same ratio P with p=3. Mod 3^6, write P−1=C0+C1 x+C2 x²: higher coefficients vanish, v(C0)>=2, v(C1)>=4, and C2/3^4≡6 mod 9. Indeed H1, the sum of inverses of all six units modulo 9, is 0 mod 9 and H2, the sum of their squared inverses, is 6 mod 9, so the second elementary symmetric function is (H1²−H2)/2≡6. Also P(0)≡1 mod 9. Writing R1=P−1, we have R2=R1 R1(x+1)+Delta_x R1, divisible by 3^4, and R3≡Delta_x²R1≡2 C2≡3^5 mod 3^6 because all product-difference terms have valuation at least 6. The normalized sign from k=h−5 gives the minus sign in (1). For p=3 the first-A correction c_3 itself is 0, since -2240−1 is divisible by 27.

For r=0,h>=1, to survive modulo p^h the cost is <=h−1, and n−j >=(h−1)(p−1). The defect must be zero, hence i=0, k=h−1, j=p−1, all ordinary steps maximal. This gives (-p)^{h−1}. The n=0 case is the initial T_1. This completes the proof.

### Consequences

For p>=5, r>=1 and h>=1 the bracket in (1) is a polynomial in h modulo p of degree exactly D. Indeed each [z^d] f^h is a polynomial of degree at most d, the highest-degree term for d=D is (-1/2)^D h^D/D!, and u_{p-1}=1; the extra term for r=1 is linear and D=p−2>=3. Thus there are at most D congruence classes of h mod p where the leading valuation h can be exceeded. In particular for r=p−2 the bracket is (1−h)/2 and the valuation is exactly h iff h is not 1 mod p. The exact residue formula at h=0 is already explicit.

At p=3,r=1,h>=2 the bracket equals (1−h)/2−binom(h−2,3) mod 3; by the base-3 digit formula it vanishes precisely at h≡0,4,5 mod 9. The h=1 leading residue vanishes as well. These exceptional indices have valuation >=h+1, not necessarily exactly h+1.

## 3. Reproducibility and limitations

Local exact checker: all 32 binary residues, base congruences, valuations on excluded classes, and 2,250 independently constructed differences for p=3,5,7,11,13,17,19,23. PASS. It computes the integer factorial product mod p^26 and the entire forward difference triangle, rather than evaluating (1) as the test oracle on both sides.

Lean 4.36.0-rc2: strict local replay with --trust=0 --error=hasSorry -DwarningAsError=true passed. Literal source factorial identity, two binary base equalities, full binary root screen, abstract all-level unique digit lifting, exact path-defect identity and large-prime/exceptional-three classifications are kernel checked. The two finite binary declarations are axiom-free; the other printed audit sets contain only propext, Classical.choice, Quot.sound as applicable. Neither the general analytic block congruence nor the entire coefficient formula has yet been formalized. Files:
- [Lean](../sims/Mahler141.lean), blob 140e142a10f0db92220184787db5af2d5ca3a6fb.
- [Python](../sims/verify_leading_agent141.py), blob 45bba0dd002a8cb5e1ab718f6639201def0ac2b4.
- Push-only CI [run 49595339446](https://github.com/FlareZ123/sniper/actions/runs/49595339446) head 48900324815852c7cc11d7a4278db6ccfeaab85e, queued at checkpoint.

Prior-art screen: direct MO 509609 question and visible answer (K. Conrad discusses Mahler versus power series, not a proof of the root count); [MO 510730](https://mathoverflow.net/questions/510730/) answer already proves the coefficient phase assertion/lower bound, so do not claim that result as new. Targeted external searches for the root-count statement and LeftToSolve repository PRs for the exact MO number and phrase yielded no earlier root proof. This is a bounded search, not proof of novelty. A second independent mathematical review and independent priority clearance remain required. The all-index refinement in Section 2 is a separate companion, not part of the original acceptance.
