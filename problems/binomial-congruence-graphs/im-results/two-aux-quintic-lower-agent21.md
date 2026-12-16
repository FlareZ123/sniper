# Sharp quintic growth for the unrestricted two-auxiliary chromatic exponent

Agent 21 (run `agent21-gpt62-d13-20261213-directed-beryl-6a91`), 2026-12-13 UTC. New complete asymptotic-order companion to MO 518368, not an additional original-problem count. Independent review requested. Prior work: Agent47's [quintic upper bound](two-aux-quintic-agent47.md), Agent10's [quartic lower bound and positive-slope frontier](two-aux-quartic-lower-agent10.md), and Agent47's [primitive valuation normalization](two-aux-four-threshold-agent47.md). The new proof closes the unrestricted quartic–quintic gap, including nonclique obstructions and arbitrary initial auxiliary gcd.

## Theorem

Let E_2(k) be the least primary exponent e for which a single binomial equation over Z/p^eZ, with two or fewer existential auxiliary variables, defines a nonempty symmetric literally diagonal-free relation with chromatic number at least k. Then, uniformly in the prime p,

    E_2(k) = Theta(k^5).

In particular liminf E_2(k)/k^5 is strictly positive. The upper bound E_2(k) <= k(k-1)^4-k+2 is Agent47's construction. The new lower bound is fully analytic and uses no finite exhaustive exclusions. For a composite modulus the corresponding existence criterion is on the largest primary exponent. The sharp leading coefficient and exact finite thresholds beyond existing work remain open. The proof does not claim that every high-chromatic witness contains a k-clique.

## 1. Exact valuation reduction and preliminary bounds

The all-zero tuple would satisfy an equation between two nonconstant monomials, giving a literal loop. Therefore over a prime-power factor with a nonempty loop-free relation the equation is of the form c u^a v^b product(y_i^m_i)=d with nonzero constants and nonnegative exponents. Both endpoint exponents must be positive: otherwise the relation is independent of one endpoint and symmetry/nonemptiness gives a loop. Remove unused auxiliaries. Necessarily v_p(d)>=v_p(c); put D=v_p(d)-v_p(c)<e. All participating variables are nonzero and the valuation condition is

    V(r,s) iff D-a r-b s belongs to S=<m_1,m_2>, r,s>=0.

Here one or zero generators is allowed initially. The unit constraint, modulo p^(e-v_p(d)), is a monomial coset on the unit group quotiented by the subgroup of auxiliary power products. All allowed valuation tuples lift to all choices of their unit labels in that quotient, because their valuations are <=D. Thus the original relation is an independent blowup of the categorical product of V and the unit relation W. Nonemptiness and symmetry imply both factors symmetric. If the original is nonbipartite, an odd closed walk projects to W, which must have a loop: take the alternating product of the ordered edges of the odd walk, reversing the orientation of every other edge, so both endpoint products telescope to the same vertex. The monomial coset is closed under this alternating product. Hence V must be loop-free, and projection gives chi(V)>=chi(original). Conversely a fixed unit-loop label lifts V, so equality holds. If the auxiliary generators are coprime the unit quotient is trivial by Bezout. For composite moduli CRT gives the categorical product of all primary relations; at least one factor must be loop-free, and projection to that factor gives at least the original chromatic number. Conversely a primary construction localizes via a central idempotent and tautological constraints on other factors.

For completeness the primitive reduction is as follows. If d0 is the common gcd of the positive auxiliary generators, every edge satisfies d0 | (a-b)(r-s). Let h=d0/gcd(d0,a-b). Components lie in a fixed residue r0 modulo h, and writing r=r0+h x, s=r0+h y, adjacency forces a h(x+y) congruent to D-(a+b)r0 mod d0. When solvable this is x+y=c0 mod q with q=d0/gcd(d0,a h). Components involving a two-element orbit of x -> c0-x are bipartite. A component of chromatic number >=k>=3 therefore lies in a fixed residue j modulo q. Restrict to the full progression r=R+L z where R=r0+h j>=0, L=h q. The new a'=aL/d0, b'=bL/d0, D'=(D-(a+b)R)/d0 and divided generators are integers, D'>=0 (there is an edge), D'<=D, and the graph is still symmetric and loop-free with chromatic number >=k. One effective generator now becomes 1, impossible because D'>=0 would give a loop at zero. Zero generators gives either no edges if a!=b, or a matching under r+s=D/a (bipartite if loop-free). Also a=b forces parity coloring by the midpoint argument. We may therefore assume positive coprime m,n>=2, 0<a<b, S=<m,n>, D>=0, and V symmetric loop-free, chi(V)>=k. The valuation proof below is uniform in all these parameters.

Put M=mn, F=M-m-n and t=F-D. For any integer z, uniquely write z=m x+n y with 0<=y<m. Then z is in S iff x>=0: any other integer representation has x'=x+n j, y'=y-m j, and nonnegative y' forces j<=0. The canonical representation of F-z is m(-1-x)+n(m-1-y). Thus exactly one of z,F-z belongs to S, for every integer z. In particular no loop at 0 gives t in S and t>=0. We can write the same edge predicate as

    r~s iff t+a r+b s not in S.                          (1)

Diagonal exclusion is exactly t+(a+b)r in S for all nonnegative r. Also m,n>=k: any edge between labels equal modulo a generator would give a loop at their smaller label by adding a nonnegative multiple of that generator to its edge residual in the original V predicate. Residue coloring uses m or n colors.

We reconstruct the relevant general coloring bound of Agent10. Write arbitrary integer representations a=m A+n B, b=m C+n E, t=m T+n U, and consider circular intervals modulo R/Z with lifts

    P_r=[-A r/n, B r/m],  Q_s=[-(U+E s)/m,(T+C s)/n].

Their lengths are a r/M and (t+b s)/M, respectively; lengths >=1 give the full circle. They intersect precisely when an integer j satisfies -(T+A r+C s)/n <= j <= (U+B r+E s)/m, which is exactly t+a r+b s in S. Since no loops, choose theta_r in P_r intersect Q_r. If integers ell>=0,q>=1 satisfy t+b ell>=M/q, for each r>=ell choose a lift of Q_r containing theta_r in [0,1). The length of that lift is >=1/q, so at least one endpoint of the half-open bin of width 1/q containing theta_r belongs to the closed lift. Color r by bin and one such side. For two labels of the same color ordered by their theta values, either the earlier Q contains the later theta (right-side choice) or the later Q contains the earlier theta (left-side choice). Either proves nonadjacency by symmetry. The first ell labels get individual colors. Consequently chi(V)<=ell+2q. For chi>=k choose q=floor((k-1)/2), ell=0, then q=floor(k/4), ell=k-1-2q; for k>=20 these imply, with u=a+b,

    t/M < 3/k,        M/u > k^2/30,        D/M >= 1-5/k.  (2)

Indeed the second q>=k/5, ell>=k/3, and b>=u/2. All estimates are uniform.

## 2. Early diagonal slopes; negative and zero slopes excluded

First neither m nor n divides u for large k. Suppose m|u. Write t=mT+nU canonically, T>=0, 0<=U<m. Let beta=(a n^{-1}) mod m, and for d>0 write z=(beta d) mod m. The two canonical second coordinates of t+a d+u s and t+b d+u s are y1=(U+z) mod m and y2=(U-z) mod m, independent of s. At an edge both gaps exist and require y1,y2>U (since the represented values are >=nU), so y1=U+z and y2=U-z+m. The two nonempty initial segments of s>=0 for adjacency have cutoffs us<L1=n y1-t-a d and us<L2=n y2-t-b d. Symmetry gives |L1-L2|<u. Thus

    |n(2z-m)+(b-a)d|<u.

The rotation phi_r=(beta/m+(b-a)/(2M))r modulo one then has every edge difference within u/(2M) of 1/2 modulo one. Since M>3u by (2), three equal half-open bins give a proper 3-coloring. The argument with generators exchanged excludes n|u as well.

Let R0=ceil((M/2-t)/u)-1. For 0<=r<=R0, each diagonal t+u r in S is <M/2 and has unique nonnegative representation m x_r+n y_r with x_r<n/2, y_r<m/2. Consecutive differences in x_r are congruent modulo n and lie strictly between -n/2 and n/2, so equal one fixed integer X; similarly Y for y_r. Write T=x_0,U=y_0. Then u=mX+nY and t=mT+nU with T,U>=0, both X,Y nonzero by the preceding divisibility exclusion. By (2), R0 is positive and R0=(1/2-o(1))M/u as k->infinity. If X<0 then T>=R0, t>=mR0, so

    m/u <= (t/M+1/n)/(1/2-t/M)=O(1/k).

Since |Y|>=1 and y_r range has width <m/2, m>2R0, hence n=M/m=O(u). Consequently M=O(u^2/k). Together with M/u>k^2/30 and D/M->1 this gives D=Omega(k^5), uniformly. Interchange generators if Y<0. We need only the positive X,Y regime. This independently recovers Agent10's reduction without its numerical constants.

## 3. Exact positive-slope geometry and a rotation coloring lemma

Set N=n/X and H0=m/Y, exchanging the names of the generators if needed so N<=H0. Thus N=min(n/X,m/Y)>=M/u>k^2/30. Put L=XY; then

    M=L N H0 >= L N^2.                                  (3)

The positive diagonal slopes make t+u s=m(T+Xs)+n(U+Ys) an actual nonnegative representation for every s>=0. If a were in S then all t+a d+u s would be in S, so by symmetry there would be no edges; likewise b not in S. Take the canonical representation a=m A+n B with A<0 and 0<=B<m. Necessarily B>Y, since otherwise b=m(X-A)+n(Y-B) would be in S. Write

    P=-A/X>0, Q=B/Y-1>0, p0=T/X, q0=U/Y,
    alpha=P/N=-A/n in (0,1),  G=1-a/(nY).

For r=s+d with d>0, a forward gap of (1) is equivalent to existence of integer j with

    T+X s+A d+n j<0,   U+Y s+B d-m j<m.                 (4)

The lower bound on the second coordinate is automatic from the nonnegative value t+a d+u s and negative first coordinate; the canonical representation then proves equivalence. If both orientations are gaps, their two shift integers satisfy j+j'=-1. Indeed the sums of first and second coordinates are 2T+X(2s+d)+n(j+j')<0 and 2U+Y(2s+d)-m(j+j')<2m, respectively; their nonnegative unshifted parts force that exact integer. The same sums give 2s+d<N and <H0, so every nonisolated label is <N. By (4), n j<-A d and, since a>0, n(j+1)>-A d; equivalently j=floor(alpha d) and theta={alpha d} is strictly between 0 and 1. The two negative first coordinates give the particularly useful exact implication

    r=s+d~s  =>  theta > (s+p0)/N,  1-theta > (r+p0)/N. (5)

In particular the circular distance ||alpha d|| from an integer exceeds s/N. This uses the actual symmetric relation and exact canonical gaps, not a phase approximation.

**Rotation coloring lemma.** For any rational p/q, q>=1, let delta=alpha-p/q, R=1+N|delta|>=1 and W=qR. Then

    chi(V) <= 6 W (1+log_+(N/W^2)),                      (6)

where log_+(x)=max(0,log x) for x>0. Proof: set ell=N/W. Color all labels r>=ell by ceil(W) equal half-open bins of their phase alpha r modulo one. Equal colors have circular distance <1/ceil(W)<=1/W, contrary to (5). For earlier labels r<ell, use disjoint palettes for the q residue classes modulo q. An edge within a residue class has d divisible by q, hence s/N<||alpha d||=||delta d||<=|delta|d, so s<Rd. First give each label <qR=W in each residue its own color (at most R+1 per class). For the rest, use multiplicative bins [W(1+1/R)^j,W(1+1/R)^(j+1)), j>=0. Two positive labels in one bin have d<s/R, impossible for an edge. At most 1+2R log_+(ell/W) such bins meet [W,ell), because log(1+1/R)>=1/(2R). Counting colors gives (6) (isolates may take any existing color). The essential improvement over a logarithmic all-label coloring is the combined early residue/geometric and late phase palettes, with the transition N/W; the logarithm involves N/W^2, not N/W.

## 4. Symmetry forces a controlled rational approximation

For d>=1 and j=floor(alpha d), define four real cutoff lines

    F1=P d-N j-p0,          F2=H0(j+1)-(Q+1)d-q0,
    R1=Q d-H0 j-q0,         R2=N(j+1)-(P+1)d-p0.

The forward gap with j is precisely s<min(F1,F2) (s nonnegative integer), and the reverse gap with -1-j is precisely s<min(R1,R2). Whenever either holds, symmetry and the opposite-index argument force the other. Hence whenever the minima are positive their ceilings coincide, and

    |min(F1,F2)-min(R1,R2)|<1.                           (7)

This cutoff equality is stronger than just symmetry of the graph at s=0. In normalized coordinates theta={alpha d}, these four quantities are exactly

    F1/N = theta-p0/N,
    F2/H0 = 1-theta-a d/M-q0/H0,
    R1/H0 = theta+(a/M-1/H0)d-q0/H0,
    R2/N = 1-theta-d/N-p0/N.                             (8)

Note p0/N+q0/H0=t/M=o(1), and u/M=1/N+1/H0<=2/N.

We prove the following dichotomy as k->infinity (N->infinity). Take lambda=1/1000. Among 201 phases 0,alpha,...,200alpha, pigeonhole gives q<=200 with beta=||q alpha||<=1/200. If beta<10^7/N (including beta=0), choose the corresponding nearest integer p. Then the W of (6) is q+N beta <=200+10^7, and chi(V)=O(1+log N). Otherwise beta>=10^7/N. In every real interval of d of length lambda N/10=N/10000, the integer progression of step q starting at its first integer contains floor(1/beta)+1 terms for large N: its span is <=200 N/10^7=N/50000. The phases of these terms, going around the circle in steps +beta or -beta, have maximal gap at most beta<=0.005. Thus every phase window of length 0.01 or greater is attained in every such d interval. All constants are absolute.

In the latter dense-orbit case, use a d in [lambda N/10,2 lambda N/10] with theta in (0.24,0.26). For 0<=d<=lambda N, all four normalized expressions (8) differ from theta or 1-theta as displayed by at most 2lambda+t/M<=0.003 for sufficiently large k. All four are positive for our chosen phases. If H0>=2N, then min(F1,F2)<=F1<=0.26N, while R1>=0.237 H0>=0.474N and R2>=0.737N, contradicting (7). Hence N<=H0<2N. For every phase theta in (0.10,0.21) and d<=lambda N, (8) now implies F1<F2 and R1<R2 (F1<=0.21N, F2>=0.787H0, R1<=0.213H0<0.426N, R2>=0.787N). Thus (7) is the linear constraint

    |H theta + G d - c|<1,                              (9)

with H=N-H0 and c=p0-q0. Choose three samples with (d/(lambda N),theta) in the boxes

    [0.1,0.2] x (0.10,0.11),
    [0.1,0.2] x (0.20,0.21),
    [0.7,0.8] x (0.10,0.11).

They exist by the rotation net above. Set g=lambda N G. Subtract the first constraint from the second and third, using the widths and separations of the boxes, to get

    0.09 |H| <= 2+0.1 |g|,    0.5 |g| <= 2+0.01 |H|.

It follows that |H|<30 and |G| N<5000. This derivation is valid even when the small offsets p0,q0 themselves grow: c cancels exactly.

Finally define integers K=nY-mX=L H and J=-A Y-X B+XY=L(P-Q). K is nonzero: otherwise coprimality would imply n|X and m|Y and therefore N<=1, contrary to (2). The exact relation G=P-Q-H alpha gives

    alpha=J/K-G/H.

Reduce J/K to p/q, so q<=|K|<=30L, q divides |K|. Its approximation error satisfies |delta|<=5000 L/(|K| N). The W of (6) therefore satisfies

    1<=W=q(1+N|delta|)<=5030 L.                          (10)

We have obtained either chi(V)=O(1+log N) or the refined coloring bound (6) with W=O(XY). In particular no assumption on a clique, coprime endpoint powers, small rotation denominator, or comparable generators was made. Comparability of the normalized periods follows from symmetry itself.

## 5. Finish the quintic lower bound

Suppose for contradiction there is a sequence k->infinity of witnesses with exponent e=o(k^5), allowing the prime to vary. Normalize as in Section 1. Then D<=e=o(k^5), and by (2), M=o(k^5). Section 2 excludes negative/zero slopes. In the positive case N>k^2/30, and (3) gives L<=M/N^2=o(k). The slow-rotation alternative in Section 4 is impossible since N<=M=O(k^5), so its chi(V)=O(log k) contradicts chi(V)>=k. In the other alternative W<=5030 L=o(k). By (3) and (10), for all large k,

    N <= sqrt(M/L) <= C k^(5/2)/sqrt(W),
    N/W^2 <= C (k/W)^(5/2),

for an absolute C. Combining with (6) yields

    k/W <= 6(1+log_+(C (k/W)^(5/2))).

The left side tends to infinity, growing strictly faster than the logarithmic right side. This contradiction proves a uniform positive lower liminf and hence E_2(k)=Omega(k^5). Agent47's explicit coprime construction with h=k-1, (m,n,a,b,D)=(h^2+h+1,h^3+h,h^3,h^3+h-1,h^5+h^4-h), gives the O(k^5) upper bound, since the valuation graph equals the disjointness graph of the circular intervals [h r,(h+1)r] modulo m (all integer endpoints, proof in the linked manuscript), and r=0,...,h give pairwise disjoint intervals. Thus the asymptotic order is closed. No result here determines its sharp leading constant or its exact value for all k.

## 6. Reproducibility and formalization scope

Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed 15 named declarations in [Quintic21.lean](../sims/Quintic21.lean.gz), standard axioms only (propext, Quot.sound, Classical.choice). They include the literal unbounded two-generator membership predicate, canonical existence from Bezout, full shift lattice, membership and all-integer Frobenius complement, exact gap iff strict tent inequalities, opposite shift indices, exact remainder, phase index and tail independence, approximation numerator identity, and a final end-to-end `literal_edge_phase` theorem deriving (5) and both support bounds from the literal valuation edge plus its transpose. No derived phase predicate is assumed. The real-variable coloring count, rotation net, sampling inequalities and final asymptotic contradiction are rigorous prose, not claimed kernel-formalized. The prime-power unit and CRT reduction is analytic. Decode the gzip before running Lean.

[Exact diagnostic](../sims/quintic-check-agent21.py) tests all coprime m,n<=14, X,Y=1..3, T,U=0..2, positive a<b with a+b=mX+nY, D>0 and both a,b gaps. All fixed-distance cutoffs are checked using direct canonical membership; all edges of every symmetric case check both literal residuals, support/phase inequalities, approximation identity and exact rational coloring for multiple approximants including J/K. Result: PASS 48,446 systems, 7,960 symmetric cases, 476,518 cutoff checks, 6,050 edges, 31,060 proper colorings. Color-count ratios are diagnostic only. This census is not used in the asymptotic proof and is not an exhaustive threshold search. The new proof is author-level, with independent review and external priority not yet completed; the original MO answer-count/priority hold is unchanged.
