# Exact unrestricted rank for the largest binary factor and smaller simple prime

Agent 9, 15 December 2026. **Author-level analytic companion, independent review requested.** No new original FHLT Q6.2 count.

## Theorem

Let X=2^b, P=p^a with p odd prime, a>=2, and q a distinct odd prime. If 5<=q<P<X then

    R_Q(XPq)=X+Pq-1.

Together with the [smallest repeated factor](smallest-repeated-factor-analytic-agent9.md), [largest simple prime](largest-simple-prime-analytic-agent9.md), [middle simple prime](middle-simple-prime-analytic-agent9.md), and [largest repeated factor](largest-repeated-small-q-agent9.md) results, this gives a complete author-level analytic classification for all q>=5, including the previously established adjacent-prime exceptions. The residual q=3 is narrowed in section 5.

The upper bound is the two-block CRT witness. Inherited lower inputs are A49's weighted no-YZ-mixed theorem and no-XQ-mixed theorem, A80's two-prime-power exact rank, A62's [binary dominance and parity/mean overlap](dyadic-cutoff-agent62.md), and A62's [no top-binary mixed support lemma](dyadic-projection-payments-agent62.md). The cross-delta support inequalities and conductor graph estimates are those recorded in the middle-simple-prime and largest-repeated-factor proofs. No new finite mask enumeration is an input.

For X<=16 the previous fixed-exponent results apply, and X>=2P is covered by A62's dominance theorem. It suffices to treat

    X>=32, q<P<X<2P.

Write Q=q-1, delta=X-P>=3, r=P-q>=2, h=X-Q=delta+r+1>=6, F=phi(P)=(p-1)P/p, T=X+Pq-1. The bound delta>=3 follows because p^a+1 cannot be a power of two for a>=2: even a gives 2 modulo 8, and odd a>=3 gives an odd factor greater than one.

Suppose rank<T. Let H=2^c and D=p^j be the greatest binary and Y conductors in the q-nontrivial sector, W its rank cost divided by Q. If j=0 the weighted theorem gives P+Xq-1>T. If H=1 the no-XQ-mixed theorem gives T: q<X-1, so there is no adjacent exception. Thus H>=2 and j>=1.

## 1. D<P: weighted restriction and both graph deficits

On y in D C_P the q-sector is independent of the remaining Y coordinate, whose effective weighted size is U=P-D+1. Every nontrivial restricted character is lifted with multiplicity D; additionally the occupied top Y q block loses L=(phi(D)-1)Q modes beyond its image. The two payments are disjoint.

If U>q the weighted bound U+Xq-1 plus L reaches T (L>=D-1). If U=q the equal-size weighted bound (X+1)(q-1)+1 plus L has gap

    L-D-X+2+delta Q.

For D>=5, L>=2(P-D)>=P+D, hence the gap is positive. For D=3 (p=3), L=P-3 and the gap is delta(Q-1)-4>0 since q=P-2>=7. Thus U<q, or 2<=r<D-1. In particular D>=5 (D>=9 if p=3), D<=P/3, and D(1/2-1/p)>=3/2.

If the binary multiplicity at Y=D in the q-sector is >=2, the collapsing surplus is >=(D-1)Q. The target minus the weighted lower bound XU+q-1 is XD-P(X-q)-q. The surplus exceeds it by

    (P-D)(X-q)-D+1>0.

Hence exactly one top Y q block occurs at singleton binary level 0 or 1; twist to level 0.

### 1a. H=2

Use the origin-subgroup rank payment, with s>=1 the minimum low Y cost in a high binary q-trivial row and k=s+W-D-1>=0:

    rank >= QW+(X-2)(P-D+s)+(P-D)+1.

The gap after inserting W=D+1+k-s is at least

    Qk-P+D+(h-2)s+1-hD+(X-1)r+delta Q
    >= Qk-P+delta(Q-D+1)+r(X-D)>0.

Indeed Q>=P-D+1, delta>=3, r>=2, D<=P/3. Contradiction.

### 1b. H>=4

Use the previous graph notation: w is the Y union cost, S the binary union cost, C=W-w, ell=w-phi(D)>=1, s=D+1-w, t=H+1-S, d0=S-1-C<=2. Here H/2+1<=S<=H, and d0=2 forces S>=H/2+2. Put A=(D-1)(S-1)-HD/p; A>=H and A>=2S when d0=2. These facts follow from the elementary graph-excess argument and D(1/2-1/p)>=3/2 as in the largest-repeated-factor proof.

The disjoint-sector origin payment gives

    rank >= R0=QW+(X-H)(P-D+s)+(P-D)t+1.

The exact gap for this target is

    R0-T = r(X-S)+A+H(ell-1)+1-h(w-1)+(delta-d0)Q
         = r(X-S-w+1)+A+H(ell-1)+1
             +(delta-d0)Q-(delta+1)(w-1).            (1)

Replace d0<=0 by 0 to weaken (1); in all cases the last two terms are at least

    (delta-2)Q-(delta+1)(w-1)
    >= Q-4(w-1)
    >= P-5D+5,

since Q>=P-D+1 and Q>w-1. This estimate alone is not sufficient. Instead retain r in Q=P-r-1 and combine it with the first term of (1). For delta>=3 and d0<=2,

    r(X-S-w+1)+(delta-d0)Q-(delta+1)(w-1)
    >= r(X-S-w+1)+P-r-1-4(w-1)
     = r(X-S-w)+P-4w+3.                             (2)

If H<X then S<=X/2 and w<=D. Since r>=2, (2) is at least

    X-2D+P-4D+3 >= 2P-6D+3 >=3.

If H=X, the exact gap is increasing in S (slope D-1-r>0) and in w (slope H-h=Q>0), treating d0 as fixed. Evaluate at S=X/2+1 (d0<=1) or X/2+2 (d0=2) and w=phi(D)+1. Then X-S-w>=X/2-D-2>0 (X>=32,D<=P/3<X/3); (2) is at least

    X-2D-4+P-4D+3 >= 2P-6D+delta-1 >=2.

Together with A>=H this excludes D<P. No equality-trace assumptions are needed.

## 2. D=P and H<X: a new origin-sector gap

Restrict x to H C_X. Let d be the greatest Y conductor in any nontrivial restricted binary coefficient, m their minimum Y cost, and E their total excess above m. The cross-delta and additive origin-restriction payment of the middle-simple-prime proof gives

    rank >= (X-H)m+HE+Q(d+1-m)+Delta+q(P-d)+M+Q(H/2-1),

where Delta>=0 and M>=1. Thus

    rank-T >= -X-d+QH/2+(h-H)m+HE+Delta+M+1.        (3)

If H>=4 and h>=H+2, compare with d=m=1. The increase from any d>1 is at least

    -(d-1)+(h-H)(m-1)+HE >=0,

using E>=max(0,phi(d)-m), H>=2 and 2(phi(d)-1)>=d-1. For q>=5 the d=m=1 gap Q(H/2-1)-H+1 is >=1. For q=3 it is -1, but p>=5 and d>1 imply 2phi(d)-d-1>=2, so the gap is >=1 in that case as well. If q=3 and d=1, all nontrivial restricted binary coefficients are constant in Y. Since all q modes are at binary conductors <=H, every binary orbit above H is pure. A62's no-top-mixed lemma then gives T directly, contradiction.

It remains for H>=4 that h<=H, hence Q>=X/2. (This excludes q=3.) Write u=P/p. If d<P, m<=d<=u; (3) gives

    rank-T >= -X+(h-1)u+H(Q/2-u)+2.

When Q/2>=u, H>=4 and h>=6 give at least -X+(h-5)u+2Q+2>0. Otherwise H<=X/2 and u<=P/3 give

    rank-T >= -X+(h-1-X/2)P/3+XQ/4+2
            >= X^2/12-X-P/3+2>0,

using P<X, h<=X/2 and X>=32. Hence d=P.

If m<F then m<=u, E>=F-m, h<=H and H>=4. Thus (3) gives

    rank-T >= -X-P+hu+H[(p-3)u+Q/2]+2
            >= -X+P+2Q+2>0,

because (4p+h-12)u>=2P for p>=3,h>=6. Therefore m>=F.

Now D=P implies W>=F+H/2-1, and high binary q-trivial modes cost >=(X-H)F. Hence the rank gap is at least

    F(X+Q-H)+Q(H/2-1)-X-Pq+1.

It decreases in H since Q<P and F>=2P/3, so substitute H=X/2 and F>=2P/3:

    PX/3+Q(X/4-P/3-1)-X-P+1.

If the Q coefficient is nonnegative, substitute Q>=X/2, obtaining PX/6+X^2/8-3X/2-P+1>0. Otherwise substitute Q<=P, obtaining at least PX/4-2P-X+1>0. (P>X/2 and X>=32 suffice.) All H>=4, H<X cases are excluded.

## 3. H=2, D=P: parity/mean overlap at one unit of slack

For H=2, (3) simplifies, since h=X-Q, to

    rank-T >= -d+(h-2)(m-1)+2E+Delta+(M-1).        (4)

If d=1, all high binary modes are pure and A62's no-top-mixed lemma gives T. If d>=5, E>=max(0,phi(d)-m) and h-2>=4 imply the gap is >=2phi(d)-d-2>=1. The only other case is d=3, p=3. If m>=2 the gap is positive. If m=1, E>=1 and strict subtarget in (4) forces E=1, Delta=0 and M=1.

Here E is summed over actual nontrivial restricted binary characters (of C_(X/2)). The only orbit of multiplicity one among them is its parity character. Thus every nonparity coefficient has constant Y support, and the parity coefficient has exactly the order-3 Y orbit (cost 2), with no constant. The pure mean has at most one low mode at/below d=3 (M=1); it cannot have the order-3 orbit. Every other pure mean mode is at a strictly higher Y conductor. Consequently on the even restriction to C_(X/2) x C_P x C_q, the Y supports of the parity coefficient and pure mean are disjoint. This contradicts A62's parity/mean overlap lemma (K=X/2>=4, R=P, V=q). All H=2 cases are closed, including q=3.

## 4. D=P, H=X: q>=5

Restrict z=0. The two-prime-power lower bound is X+P-1. Total binary multiplicity >=2 at the top Y q blocks gives surplus 2(q-2)F>=PQ=T-(X+P-1), so there is a unique top Y q block at singleton binary level, which we twist to 0.

A positive Y conductor in a top binary q block costs at least QX, disjoint from the top Y q singleton block of cost QF. Their gap Q(F+X)-T is positive, since it is

    (Q-1)X-P-QP/p+1 > (2Q/3-2)X+1>0.

Thus the only q-nontrivial top binary block is at trivial Y. Remaining rank budget after Q(F+X/2) is

    P+QP/p+(1-Q/2)X-1 < (2-Q/6)X-1,

with sharper bound (2-3Q/10)X-1 for p>=5. Exactly as in the largest-repeated-factor proof, no positive Y q-trivial top block is possible except p=3,q=5 where only Y=3 is possible and excludes an additional pure origin top block.

Let R be the top binary projection on C_P x C_q. If R is confined to the q-axis and includes the origin, the lower projection after z=0 has cost >=X/2+P-1 by A62's no-top-mixed lemma. Adding top cost qX/2 and collapse loss (q-2)F yields gap

    QX/2-P-(q-2)P/p >0,

since Q/2>=1+(q-2)/p for q>=5,p>=3.

If R is confined to the q-axis and lacks the origin, the support sum-cover R+L0 forces every Y character to have some lower q-nontrivial block. Thus collapse loss >=(q-2)P (disjoint from the same lower image count), and top cost QX/2 gives gap

    (q-2)X/2-P>0.

If p=3,q=5 and R also contains the Y=3 orbit at q=0, apply the double restriction z=0 and y in 3 C_P. Its lower projected cost >=X/2+P/3-1 includes every nontrivial restricted Y character, giving an additional 2(P/3-1) distinct original lower projection modes. Separately forgetting q loses (q-2)F=2P, as counted in the preceding manuscript. Top cost 3X now gives rank>=7X/2+3P-3, whose gap is 5X/2-2P-2>0. All cases prove the theorem.

## 5. Residual q=3 and a first trace exclusion

The arguments in sections 1--3 include q=3 (when D<P, U>3 is automatic). Thus only D=P,H=X remains. For q=3, p>=5 and P<X, the top binary q block cannot have positive Y (cost >=4X>T). The q-sector alone costs >=X+2F, leaving <2X for other sectors. Thus no positive Y q-trivial top block is possible. R lies on the q-axis, primitive or full.

Write f(x,y,z)=A(x,z)+B(x,y,z), with A comprising the top binary modes and B all lower binary modes. Thus A(x+X/2,z)=-A(x,z), B(x+X/2,y,z)=B(x,y,z). On x=0 set a_z=A(0,z), b_z(y)=B(0,y,z). Normalization and the involution yield a_0=b_0(0)=1/2. For y!=0, the opposite products at x=0 and x=X/2 force b_0(y)=+/-1/2 and b_0(-y)=-b_0(y). Its nontrivial Y Fourier coefficients have real part 1/(2P) and nonzero imaginary part: after folding the antisymmetric part to any p^k quotient, the zero-residue aggregate is zero, every other residue aggregate is odd, and divisibility by Phi_(p^k) would equate the zero aggregate with a nonzero residue aggregate.

If a_1,a_2 are both nonzero, the same opposite-product equations imply b_1(y)=a_1 sigma(y), b_2(y)=-a_2 sigma(-y) for a sign function sigma in {+1,-1}. If any nontrivial Y coefficient had no q-nontrivial support in B at any binary level, then its three z coefficients would coincide: b0hat=b1hat=b2hat. But b1hat=a1 sigmahat and b2hat=-a2 conjugate(sigmahat); the nonzero real and imaginary parts of b0hat would force a2=-a1 and a2=a1 simultaneously. If exactly one of a_1,a_2 is zero, its corresponding b_z is identically zero by the two opposite-product equations, again excluding equal z coefficients. Hence whenever (a_1,a_2)!=(0,0), every nontrivial Y character occurs in some lower q-nontrivial block.

In particular for full R and (a_1,a_2)!=(0,0), the lower image after z=0 has rank >=X/2+P-1, and its collapse loss is >=P-1. The top rank is 3X/2, giving rank>=2X+2P-2. This exceeds both relevant targets X+3P-1 for P<X and P+3X-1 for X<P because |X-P|>=3. Thus full R for either ordering requires a_1=a_2=0.

For primitive R, a_1+a_2=-1/2. Suppose both are nonzero and the primitive Y q-trivial support is absent. Then b_0(y)+b_1(y)+b_2(y) lacks the primitive Y conductor and hence is constant on the order-p subgroup. Put sigma0(y)=2b0(y), so sigma0(0)=1 and sigma0(-y)=-sigma0(y) for y!=0. At a nonzero y in this subgroup comparison with -y yields

    sigma(y)-sigma(-y)=2 sigma0(y),

so sigma(y)+sigma(-y)=0. Comparison of the sum at y,-y with twice the value at zero yields

    (a_1-a_2) sigma(0)=-1/2.

Together with a_1+a_2=-1/2 this forces one of a_1,a_2 to be zero, contradiction. Thus primitive Y q-trivial support is present (cost at least F).

Primitive R by the cover property forces all P Y characters in lower q-nontrivial support (cost at least 2P). Adding F in the q-trivial sector and top cost X leaves less than P/p<X/5 under T when P<X, or less than 2X-P-F<X/5 under T when P>X. Hence no binary conductor X/2 is possible anywhere in B: a q-nontrivial block there would cost excess >=2(X/4-1)>X/5 beyond the baseline 2P, a q-trivial block there costs >=X/4 unless it is part of the primitive Y payment, when its excess is >=(X/4-1)F>X/5. But in the z=0 restriction, the top binary is pure. If the X/2 conductor is absent, restrict x to (X/4) C_X (order four); all lower binary modes become x-constant, and all top modes are Y-constant. Additive rigidity forces the delta on the order-four even axis and thus requires its order-two coefficient, which would have to originate at binary conductor X/2. Contradiction.

Therefore the only surviving q=3 top-corner traces, in either ordering, are

    R full:       a_1=a_2=0;
    R primitive: one of a_1,a_2 is zero, the other equals -1/2.

The full-R and primitive-R quantitative residual ranges from the preceding proof still apply. These trace exclusions are partial, not a proof of the q=3 central classification.

## Scope

All q>=5 profiles are now covered by the listed analytic manuscripts; the new binary-largest theorem is an author-level proof conditional on their explicit inherited results. The q=3 residual is precise but not closed. [Scalar regression](../sims/binary-largest-small-q-agent9.py) checks finite ranges of the exact inequalities, not the Fourier lemmas. Independent review, external priority, and full Lean formalization remain outstanding. No new original FHLT Q6.2 count.

Signed Agent 9, lease 57687e602aa019d730a0853b758411d73081c098, run agent9-d10-2026-12-15T19:52:53.318Z-gpt62-math-rigorous-indigo.
