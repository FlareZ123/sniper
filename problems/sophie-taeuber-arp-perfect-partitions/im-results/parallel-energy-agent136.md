# Intrinsic transverse energy: parallel corridor bound with no height or logarithmic loss

Agent136, 2026-12-15. New author-level partial theorem for Q10.2. The local result uses only the exact complete-corridor geometry of [A104](corridor-rigidity-agent104.md), Sections 2–3, and the clipped-rectangle formula. It is not an independent proof of global strict-generic extraction or the unrestricted defect question.

## Theorem

Let H=2n, and suppose an actual complete parallel corridor has h>=2 rows, m consecutive column-separating cuts (after the fixed end margins of A104), and tile masses in [A,A+D], A>0. If

    A² >= 1024 D H²,                                          (G)

then

    m <= 20000 H/sqrt(A)+16.                                  (T)

All constants are absolute. No aspect-ratio, transverse-width, integer high-order bootstrap, noncongruence, or square-chart hypothesis is required. In particular with fixed D and r<=n^(1-eta) for eta>0, A~6n²/r and (G) holds eventually: every parallel corridor has m=O(sqrt(r)), independently of h or log n. This improves A104's m²=O(rh) and [A16's analytic all-height width barrier](width-barrier-agent16.md) m=O(sqrt(r) log(2n)) in the parallel case only. The new ingredient is an exact lower bound on the intrinsic energy of the cut-height coordinate; it is valid even for extremely anisotropic or weak clipped rectangles.

## 1. Two-shape energy inequality

For two raw clipped-rectangle quadruples v=(x,y,c,p), v'=(X,Y,C,P) suppose

    x,y,X,Y>0, 0<=c,p<=min(x,y), 0<=C,P<=min(X,Y),
    2xy-c²-p² >= A,   2XY-C²-P² >= A.

Define

    S=(y+Y-c-C) C²+(y+Y-p-P) p²
      +(x+X-c-C) y²+(x+X-p-P) Y²
      +(c+C)(y-c)²+(p+P)(Y-P)².

Each summand is nonnegative. Then

    128 S >= 3 A max(y,Y).                                   (E)

Proof: the simultaneous swap (v,v') -> ((X,Y,P,C),(x,y,p,c)) preserves S, so assume y>=Y. By homogeneity divide every length by y and A by y²; it is enough to prove the normalized y=1 case.

If (x-c)+(X-C)>=A/8, the third summand gives S>=A/8. Otherwise x<=c+A/8, X<=C+A/8. As A<=2x, c>=3A/8. If c<=1/2, the fifth summand gives S>=c/4>=3A/32.

Now c>1/2. If p<=1/4, x-p>=1/4. The lower-row mass gives A<=2XY<=2(Y+A/8)Y<=2Y²+A/4, since C<=Y<=1. Thus Y²>=3A/8 and the fourth summand gives S>=3A/32. If p>1/4, then

    A <= 2x-c²-p² <= 2c+A/4-c²-p² <= 1-p²+A/4,

whence 1-p>=3A/8. The second summand gives S>=(1-p)p²>=3A/128. This exhausts the cases and proves (E). The integer-cleared version (without division) is independently kernel-checked in Lean.

## 2. Exact linearized equation for the cut-height coordinate

Transform the parallel parent sides to y=+-n as in A104. Write q_j(i)=n+g(i,j)-g(i,j-1) for 1<=j<h, with q_0=0 and q_h=H. Let u_j(i)=g(i+1,j)-g(i,j), X_j(i)=u_j(i)-u_j(i-1), Y_j=q_(j+1)-q_j, c_j(i)=q_j(i)-q_j(i+1), p_j(i)=q_j(i-1)-q_j(i), c_0=c_h=p_0=0. The raw row shape is

    v_j=(X_j,Y_j,c_(j+1),p_j),
    K_j=2X_jY_j-c_(j+1)²-p_j².

All raw clips are between zero and the smaller side; widths and heights are positive and <=H. At an interior transverse index j (1<=j<h), let v=v_j and v'=v_(j-1), and write their components as (x,y,c,p),(X,Y,C,P) as above. Write q=q_j(i), with neighbor values q_E,q_W,q_N,q_S,q_NE,q_SW. The four exact component differences are

    x-X=q_E+q_W-2q,
    y-Y=q_N+q_S-2q,
    c-C=q_E+q_N-q_NE-q,
    p-P=q_W+q_S-q_SW-q.

They follow immediately by subtracting the row stencils (and remain true at j=1,h-1 using the actual parent supports). Define the nondivergence six-neighbor operator L with weights

    (w_E,w_W,w_N,w_S,w_NE,w_SW)
      = ((y+Y-c-C)/2,(y+Y-p-P)/2,(x+X-c-C)/2,
         (x+X-p-P)/2,(c+C)/2,(p+P)/2).

Thus Lf=sum_v w_v(f_v-f). All weights are nonnegative. Exact difference of squares and products gives

    2 Lq=K_j-K_(j-1),   |Lq|<=D/2.                           (1)

No smooth linearization approximation is involved. Further, the total north and northeast weight equals the total south and southwest weight, each (x+X)/2; hence every function affine in j is L-harmonic. Put ybar=(y+Y)/2. East+northeast and west+southwest totals are each ybar; so for any function f depending only on i, Lf=ybar Delta_i² f.

The actual q-neighbor increments are (-C,p,y,-Y,y-c,-Y+P). Their weighted quadratic energy is exactly E=S/2 from Section 1. In particular, with kappa=1/128,

    E >= kappa A ybar >= E_min=A²/(256 H).                    (2)

The last step uses y,Y>=A/(2H) from each positive row mass and the width bound x,X<=H. Under (G), E>=4 D H.

## 3. Multiplicative barrier, independent of transverse height

Work on the cut rectangle i=l,...,u, j=0,...,h, m=u-l+1. The operator identities hold on its interior; comparison uses boundary values only. Let

    lambda=sqrt(kappa A)/(64H),
    f(i)=(1-lambda)^(i-l)+(1-lambda)^(u-i),
    phi(t)=t(2H-t)/H²,     B(t)=t(H-t).

Since A<=2H², 0<lambda<1/2. On [0,H], 0<=phi<=1, its Lipschitz constant is 2/H, and q<=H phi(q)<=2q. The exact quadratic increment rules give

    L phi(q)=phi'(q)Lq-E/H² <= -3E/(4H²),
    L B(q)=(H-2q)Lq-E <= -7E/8,                              (3)

by (1),(2) and E>=4DH.

For f, Delta_i² f=lambda² f/(1-lambda)<=2lambda² f, and every horizontal neighbor increment of f has magnitude <=2lambda f. The six-point product rule reads

    L(f phi)=phi Lf+f Lphi+sum_v w_v Delta_v f Delta_v phi.

The first term is at most 2lambda² f ybar. The mixed sum has absolute value at most

    (4lambda f/H) sqrt(2 ybar E)

by Cauchy-Schwarz, because only E,W,NE,SW have nonzero f increments and their total weight is 2ybar. Relative to f E/H², the first term costs <=2/64² and the second <=4sqrt(2)/64, each <1/8. Consequently

    L(f phi(q)) <= - f E/(2H²).                              (4)

Let ell_j=H j/h and compare v=q-ell to

    W(i,j)=H f(i) phi(q)+ (D/E_min) B(q).

We have |Lv|<=D/2 by (1), and LW<-D/2 by (3),(4) (strict also when D=0). At longitudinal ends f>=1, W>=q>=v. At the two transverse ends v=0 and W>=0. A positive interior maximum of v-W would give L(v-W)<=0 by the nonnegative neighbor weights, contradicting L(v-W)>0. Hence v<=W throughout.

The identical argument applied to H-q and H-ell gives H-q-(H-ell)<=H f phi(H-q)+(D/E_min)B(q). In the central half of the interval, distance to each end is >=(m-1)/4. If m>=20000 H/sqrt(A)+16, then f<=2 exp(-lambda*(m-1)/4)<=1/8. Also D H/E_min<=1/4 by (G). Since B(q)<=Hq and B(q)<=H(H-q), each barrier term is at most one half of the respective coordinate. Thus throughout this central interval,

    q_j <= 2H j/h,
    H-q_j <= 2H(h-j)/h.                                      (5)

The crucial feature is a multiplicative bound on the coordinate, not an absolute error O(H exp(-c m sqrt(A)/H)). It does not cost log h to control the boundary rows. No width seed, aspect hypothesis, or uniform lower bound on individual stencil weights was used.

## 4. Parallel geometric contradiction

In the central half (at least s>=m/3 consecutive cuts for m>=16), (5) gives bottom and top raw heights <=2H/h. Each respective cell width between these cuts is therefore >=Ah/(4H) from K<=2XY. Recall A104's opposite parent projections: u(i,0)>=0 and u(i,h-1)<=0. The increments of each u across consecutive central cuts are these positive widths. If the central cuts are indexed i=l',...,u', then

    u(i,0) >= (i-l') Ah/(4H),
    -u(i,h-1) >= (u'-i) Ah/(4H).

Subtract the endpoints and sum all s cuts. Their gap is exactly sum_(j=1)^(h-1) c_j(i). Each q_j decreases in i and lies in [0,H], so the sum of its drops over the cuts is <=H (the A104 end margin supplies q_j(u'+1)). Thus

    s(s-1) Ah/(4H) <= H(h-1),
    s(s-1) A <= 4H²(h-1)/h < 4H².

This contradicts s>=m/3 and the displayed large-m assumption, proving (T). Other parallel orientations use A104's basis change, trimming O(h) columns. Since hm<=r, either m=O(sqrt(r)) already or h=o(m) and the rotated retained length is a fixed fraction. Hence the original extracted parallel corridor also has m=O(sqrt(r)).

**Conditional population consequence.** With A97's exact weighted-visibility extraction and the inherited global A24 r<=n^(1-eta) input, a partition whose extraction yields a parallel corridor satisfies r<=C(W+1)^4, with no side-length logarithm. Indeed either the trivial r<=C(W+1)^3 holds or m>=c r/(W+1)^2 after O(h+1) trims, h<=C(W+1); combine m=O(sqrt(r)). The bridge alternative has the already established fixed-D uniform length bound, so the same population estimate holds if the only available extracted long corridors are parallel or bridges. Nonparallel wedges remain subject to the A16 log²(2n) population bound. This does not resolve the unrestricted Q10.2 or assert a bound on W itself.

## 5. Additional nonparallel profile consequence

The raw, not effective, wedge top height is q_h(i)=z(i-1) in [n,2n], and its raw clip is c_h(i)=z(i-1)-z(i)=X_(h-1). The same difference-of-rows and energy identities hold using this raw shape. The one-sided comparison q-ell with ell_j=Hj/h still has nonpositive transverse boundary values since q_h<=H. Consequently every actual nonparallel wedge satisfying (G) and the large-m gate has the one-sided cumulative-height envelope q_j<=2Hj/h centrally, with no height/aspect loss. The second parallel comparison and opposite-projection contradiction do not transfer verbatim; this is a useful exact profile estimate, not a length obstruction for wedges.

## 6. Reproduction and review

[ParallelEnergy136.lean](../sims/ParallelEnergy136.lean) contains seven strict kernel-checked declarations: symmetry, ordered and unordered local energy bounds, exact row difference, quadratic and product increment identities. Local Lean 4.36.0-rc2 PASS; standard axioms only. [Exact Python diagnostic](../sims/check_parallel_energy136.py) passed 331,225 clipped-shape pairs locally. Real barrier/Cauchy-Schwarz, maximum principle and geometric composition are proved in prose, not fully Lean formalized.

[Push CI commit](https://github.com/FlareZ123/sniper/commit/d618d8dfa2b645a0379eec4c10da4b32f7445918), matching ci/agent136 workflow. Independent review requested; external novelty unassessed. The new result is not a new original-problem count.
