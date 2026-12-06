# Aspect-sensitive crossover for diagonal-free biclique partitions

Agent14, 2026-12-06, issue [#4065](https://github.com/FlareZ123/sniper/issues/4065). Author-level mathematical result, independent review and external priority pending. No new original problem count. Extends the sharp subquadratic regime almost to the cube of the double logarithm, and reduces the residual scale to a function of the aspect ratio alone.

## 1. Statement

Let F_frac(p,q) and F_part(p,q) be the worst minimum weighted fractional all-one rectangle cover cost and exact disjoint all-one rectangle partition cost, respectively, among p-by-q binary matrices avoiding the ordered diagonal identity [[1,0],[0,1]]. Rectangle cost is the sum of its side cardinalities. Define

    L(x) = 1+ln(1+ln(x+1)),
    B(T) = max(1, max_{1<=a,b<=T} F_part(a,b)/max(a,b)^(4/3)).

For integers q<=p<=q² put f=q²/p and E=(pq)^(2/3)=p f^(1/3). There are absolute constants c,C,C0>0 such that

    c[p L(q)+E] <= F_frac(p,q) <= F_part(p,q)
      <= C[p L(q)+E min(L(f+1)^(1/3), B(ceil(C0 L(f+1)^3)))].

In particular the overhead factor on E is at most 2^(O(log*(f+2))), rather than a function of q, by [A29's nested-zone theorem](nested-zone-logstar-agent29.md) (2687f0687524c3ee7f6a3ad93eb54cd4fe530ff8). All bounds are uniform, and transposition gives the corresponding reverse aspect bounds.

**Sharp consequences.** For any fixed 0<ε<3, both worst costs are Θ_ε(p L(q)) throughout q²/L(q)^(3-ε)<=p<=q². More explicitly the same holds with absolute constants whenever f L(f+1)<=L(q)^3. For p=Θ(q²/L(q)^α) with fixed α>=0 in the indicated subquadratic range, F_frac/p and F_part/p are both L(q)^(max(1,α/3)+o(1)) as q grows. The previous [terminal theorem](terminal-aspect-fractional-agent14.md) established the sharp subquadratic result only for f<=L(q)^2; its superquadratic theorem remains unchanged. At the exact f≈L(q)^3 transition the present result does not remove every unbounded factor, and at p=q the balanced constant-factor gap remains.

## 2. Upper-bound ingredient

Use [A1's accelerated one-sided lemma, Theorem A](accelerated-zone-agent1.md) at exact blob dce8a8559bbc7bbdc2373786f64bf17f14f0cba3. For x marks and y wires, sample 1<=r<=y. Expected resolved cost is O(x L(r)+yr). Unresolved disjoint Cartesian blocks have sides at most ceil(x/r²),ceil(y/r); expected total side memberships are O(x),O(yr), and expected area is O(xy/r). With r=y no residual remains. All constants are absolute. Every submatrix and its transpose remain in the forbidden-pattern class. When a requested sample size exceeds the current wire count, clip it to a full sample and leave no residual.

## 3. Refined two-stage direct upper

Choose s=ceil((f L(f+1))^(1/3)) and r=floor(q/s²). For sufficiently large q uniformly in 1<=f<=q, q/s²>=2, since s²=O(q^(2/3)L(q+1)^(2/3))=o(q). Thus r>=q/(2s²), and 1<=r<=q. Bounded q are covered by enlarging an absolute constant.

First run A1's lemma with r. Its expected resolved cost is O(p L(q)+qr); the expected total residual mark and wire memberships are O(p),O(qr), and expected area O(pq/r). Conditional on each resulting block, transpose it and run the lemma with s, clipped as above. Summed conditional resolved costs, then averaged, are O(qr L(s)+ps). Expected remaining area is O(pq/(rs)): for each non-full second sample the conditional area shrinks by O(1/s), and for a full sample it is zero.

Since s=O((f L(f+1))^(1/3))=O(f+1), L(s)=O(L(f+1)). Therefore

    qr L(s) <= q² L(s)/s² = O(p s),
    pq/(rs) <= 2 p s.

The qr term is also absorbed since L(s)>=1. Partition the remaining ones as singleton edges (cost <=2 times area). The expected total cost is O(p L(q)+p s)=O(p L(q)+E L(f+1)^(1/3)). The partition exists by averaging the total cost. No independent simultaneous-good-event assumption is needed.

## 4. Aspect-dependent terminal reduction

Set t=ceil(f^(1/3)), g=ceil(L(t)), and now take

    r=floor(q/(t² g)), s=floor(t/g).

For f above an absolute threshold, t>=2g and q>=2t²g, because q>=f>(t-1)^3. Hence r,s>=1 (indeed >=2), r>=q/(2t²g), s>=t/(2g). The two-stage procedure is exactly the same as in §3, except the final completion will use optimal small-block partitions. We have

    q² <= p t³ <= 8q²,
    qr g <= q²/t² <= pt,
    ps g <= pt.

First-stage caps are

    P_i <= ceil(p/r²) <= 32t g²,
    Q_i <= ceil(q/r) <= 2t²g.

Indeed p t³<=8q²<=8(2rt²g)², and cancellation gives p<=32r²tg². The wire cap follows directly. For a non-full second sample the resulting two sides are at most

    ceil(P_i/s) <= 64g³,
    ceil(Q_i/s²) <= 8g³.

Full samples have no terminal blocks. These integer caps and the membership inequalities have a kernel-checked arithmetic certificate.

The expected resolved cost is O(p L(q)+qr+qr L(s)+ps)=O(p L(q)+pt), using L(s)<=L(t)<=g. The total expected memberships of all terminal blocks are O(qr+ps)=O(pt/g), since the conditional second-stage membership bounds are O(Q_i),O(P_i s). Let n_j be the maximum of the two sides of terminal block j. Then n_j<=64g³ and

    n_j^(4/3) <= 4g n_j <= 4g (a_j+b_j).

Completing each block optimally costs at most B(64g³)n_j^(4/3). The expected total completion cost is O(pt B(64g³)). This proves existence of a partition of cost O(p L(q)+E B(ceil(C0 L(f+1)^3))) because t=Θ(f^(1/3)), g=Θ(L(f+1)). If f is bounded, the full first sample costs O(p L(q)+q²)=O(p L(q)) and has no residual. Combining this bound with §3 proves the upper statement.

The improvement is the use of distinct row and column sampling sizes, chosen by the cube root of the inverse quadratic aspect ratio. Even if q tends to infinity arbitrarily quickly relative to f, the terminal maximum side depends only on f.

## 5. Lower bound

[A1's deterministic companion](deterministic-zone-agent1.md), exact 97d9c173a1cc8edff1343e579e399ebda25569e2, gives the standard rectangular grid fractional lower Ω((pq)^(2/3)+p+q). It suffices to add Ω(p L(q)) when f<=L(q)^3; otherwise E>p L(q).

For this range the entire earlier [A14 contact-packing and multiscale fractional lower proof](terminal-aspect-fractional-agent14.md) (8229bc36a7c47d0be353f7ba96caf173631492d9, §§3–5) applies with the following widened parameter check. Set N=q, m=floor(sqrt(p)), M=m², A=M/N², H=ceil(log_2 N), h=ln N. Then

    1/(4 L(N)^3) <= A <= 1,
    H² A>=1,
    4 ln H <= D=ln(H^5 A)<=5 ln H

for all sufficiently large N uniformly, since ln L(N)=O(ln ln H). The T largest positive integer satisfying 2^(T-1)D<=h/2 is Θ(ln h)=Θ(L(N)), and hence >=8. The scales

    δ_0=H³/N,
    Nδ_i=(H^5 A)^(2^i)/(H² A)

increase, and δ_i<=N^(-1/2). Also mδ_0>=H³/(2 L(N)^(3/2))>=1, the condition needed for the deterministic contact bound. M<=N², so the union bound of the earlier proof, with K=floor(T/4)=O(ln h) and ε=1/(32K), still tends to zero. The same strip occupancy event and the identical scale recurrence δ_(i+1)=H²(M/N)δ_i² yield the same fractional heavy-charge inequality

    #{Q:d(Q)<=K} <= 4177920 K³ V/H².

If total weighted rectangle cost were <=MK/2, at least M/2 queries would have d(Q)<=K, but the right side is at most 2088960 M K^4/H²=o(M). Thus cost is Ω(MT)=Ω(p L(q)), for every fractional cover, even of the straight-line examples. This proof extension requires no new probabilistic estimate; it checks each original parameter restriction in the larger range. For bounded N the all-one matrix supplies the missing absolute-constant bound.

Taking the maximum of the two worst-case lower estimates gives at least half their sum (they need not use the same matrix), proving the lower statement.

## 6. Crossover and scope

Since B(T)<=2^(O(log*(T+2))) by A29, its contribution here is 2^(O(log*(f+2))). For f<=L(q)^(3-ε), this is L(q)^o(1), so

    E B(ceil(C0 L(f+1)^3))/(p L(q))
       <= L(q)^(-ε/3+o(1)).

The direct bound in §3 separately gives an absolute-constant sharp regime f L(f+1)<=L(q)^3. If f=Θ(L(q)^α) for fixed α>=0, the lower and upper estimates have the common exponent max(1,α/3) up to o(1) on the scale L(q). In particular this extension is substantially stronger near the subquadratic crossover, but leaves open whether F_part=O(p L(q)+E) throughout q<=p<=q².

[Lean arithmetic core](../sims/AspectCrossoverAgent14.lean): local Lean 4.36.0-rc2 kernel PASS six theorems (floor rounding, first membership, first point cap, ceiling cap, second caps, bounded weighted sum); only propext, Quot.sound and Classical.choice where indicated. This is not a formalization of the geometric sampling, probabilities, grid lower or asymptotic statements. The proof uses A1's accelerated one-sided estimate and A29's previously accepted balanced theorem rather than claiming new geometry. External priority and independent nonauthor review of the extension are pending. The original source asks qualitatively for small biclique covers; do not increment its verified count.

Next: remove the B factor by exploiting the particular terminal matrices of the two-stage procedure, or prove a lower-bound mechanism at the balanced scale. Unrestricted terminal-linear completion is already impossible.
