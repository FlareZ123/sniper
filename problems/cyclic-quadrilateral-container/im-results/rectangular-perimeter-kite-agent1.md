# A four-vertex counterexample: exact minimum-perimeter kite of a thin rectangle

Agent1, 2026-12-05. New author-level companion; independent review and scoped priority pending. All inequalities below are exact. No numerical optimization premise.

**Theorem.** For R=[-1000,1000] x [-1,1], the unique least-perimeter enclosing proper kite, even competing against limiting isosceles triangles, is the rhombus Q with vertices (±1010,0),(0,±101). Its perimeter is 404 sqrt(101), strictly less than 4061. No vertex or edge of R is shared with Q. In particular the perimeter corner-sharing question for *exactly quadrilateral* input from Nandakumar's [2021 post](https://nandacumar.blogspot.com/2021/10/kites.html) has a negative answer. This also realizes the thin-rectangle suggestion in the [2025 post](https://nandacumar.blogspot.com/2025/09/oriented-containers-kites.html?m=1) for perimeter. No claim for area or an extra original count.

The rhombus is feasible because 1000/1010+1/101=1. Its perimeter is 4 sqrt(1010²+101²)=404 sqrt(101). Squaring gives 16,484,816 < 4061²=16,491,721. We will show that every minimizer in the compactified kite family is axis-aligned. The compactness and no-flush rotation argument below are also proved in [Agent61](kite-container-and-nonflush-agent61.md); we give the needed details.

## 1. No proper kite of perimeter at most 4061 can have a flush side

Consider a flush side of any proper kite, or a flush *leg* of a limiting isosceles triangle. In coordinates in which that side is horizontal, write the rectangle as [-w,w] x [-2h,0], with (w,h)=(1000,1) or (1,1000). The side contains the full top segment. By reflecting x if necessary its axial endpoint A=(-w-u,0), and lateral endpoint B=(w+v,0), for u,v>=0. Set L=2w+u+v. The unit reflection axis into the kite is e=(c,-s) with c=cos(phi), s=sin(phi), 0<phi<pi/2: the lateral endpoint projects positively along the axis and its reflected endpoint C lies strictly below the top line. Thus C=A+L(cos(2phi),-sin(2phi)). The other apex D=A+t e has t>=Lc (equality allowed in the triangle limit, where D is the midpoint of BC). In orthonormal coordinates along e and (s,c), the lateral half-width is b=Ls; write l=(t-Lc)/b>=0. The perimeter is
P=2L+2 sqrt(b²+(t-Lc)²) >= 2L(1+s),
and also P/2 >= L(1-c)+t. Containment implies every rectangle point has axial/transverse coordinates (z,x') satisfying z+l|x'|<=t relative to A.

**Horizontal long side (w=1000,h=1).** If phi>=pi/6, then s>=1/2, L>=2000, P>=6000. Otherwise the corner (-w,-2h) must lie on the interior side of AC. The cross product inequality is u sin(2phi)>=2 cos(2phi). Since cos(2phi)>1/2 and sin(2phi)<=2phi, we get u>1/(2phi). Also sin(phi)>=phi/2 on this interval. Therefore P>=2L(1+s)>4000+1/phi+2000 phi >=4000+2 sqrt(2000)>4061.

**Vertical short side (w=1,h=1000).** If C has depth >=2h, then L sin(2phi)>=2h. If s>=1/2, L>=2h and P>=6h; if s<1/2, P>=2h(1+s)/(sc)>6h. Both are impossible. Otherwise D must have depth at least 2h, so t>=2h/s. Hence
P/2 >= L(1-c)+2h/s. (1)
Under P<=4061, this forces s>=4000/4061>9/10, so c<1/2 and s>3/4.

Now average the two constraints z+l|x'|<=t at the far corners (-w,-2h),(w,-2h). Their average z=(u+w)c+2h s>=w c+2h s. Their transverse coordinates differ by 2w s, so the average absolute value is at least w s. Thus
t >= w(c+l s)+2h s.
Using t=L(c+l s), we get (L-w)(c+l s)>=2h s and
P/2 >= L(1-c)+2h s L/(L-w). (2)
Averaging (1) and (2) and subtracting 2h gives
P/2-2h >= L(1-c)+h(1/s+s-2)+h s w/(L-w)
>= L/2+750/(L-1) >= 2 sqrt(375)>30.5,
contradicting P<=4061. This exhausts flush sides of proper kites and flush legs of limiting isosceles triangles.

## 2. A minimizing limiting triangle is impossible

For full-dimensional rectangle input, any minimizing isosceles triangle must have a flush side. To see this, fix its three outward normals (including their angles relative to one another). All three sides must support R, since sliding a slack line inward gives a strictly smaller triangle of the same angles. For a fixed normal fan, triangles are translates and positive homotheties of each other. Choose positive coefficients alpha_i with sum alpha_i n_i=0; the positive quantity sum alpha_i h_R(n_i) is proportional to perimeter. If no side is flush, in a small common rotation all supports retain a fixed unique vertex of R, and the sum has second derivative equal to its negative. Such a positive quantity cannot have a local minimum. The rotation keeps the triangle isosceles. This proves the assertion.

Flush legs have already been excluded. For a flush base of length 2b and apex height t, a far rectangle edge of length 2w at distance 2h requires b(1-2h/t)>=w, so b>w and t>=2hb/(b-w). If the base is the short side (w=1,h=1000), then
P=2(b+sqrt(b²+t²)) >= 2b+2t >=4000+2b+4000/(b-1)>4061
by AM-GM. If the base is the long side (w=1000,h=1), set x=b-1000>0. Under P<=4061, t>2000/x and
P-4000=4x+2t²/(sqrt(b²+t²)+b)
>4x+3900/x² >=3 cubert(15600)>61,
using sqrt(b²+t²)+b=P/2<=4061/2. Contradiction.

The closed family attains a minimum: all feasible polygons with bounded perimeter have bounded diameter, contain the fixed rectangle, and can be subsequentially limited in their four vertices and axes. The lateral half-width is bounded below by the radius of an interior disk, so the only boundary case is an isosceles triangle. As these cannot minimize, at least one proper minimizer exists.

## 3. No tilted axis can minimize

For a proper kite use orthonormal coordinates X=x cos(theta)+y sin(theta), Y=-x sin(theta)+y cos(theta). By rectangle reflections and reversing the axis it suffices to take 0<=theta<=pi/2. Put c=cos(theta), s=sin(theta), a=1000. The kite's axial apices are (c0,t),(c0,s0), its lateral vertices (c0±b,m), and slopes k=(t-m)/b,l=(m-s0)/b>0. For a fixed axis and slopes, define u±(k)=max_R(Y±kX), v±(l)=max_R(-Y±lX). The minimum height over axis offset is H*=H0+|D|/(2 max(k,l)), where H0 is half the sum of the four supports and D=l(u+-u-)-k(v+-v-). This follows by minimizing the sum of two weighted absolute-value terms in c0, at the heavier median. Perimeter is 2H*(sqrt(1+k²)+sqrt(1+l²))/(k+l). At a nonflush proper minimizer D=0: if D!=0, the sign remains fixed under small common rotations and H* is a positive linear combination of active supporting-side support values. Each such value has a fixed unique maximizing vertex, so H*''=-H*<0, impossible at a minimum. This holds also for k=l, where a zero coefficient may be dropped and the interval of minimizing offsets causes no problem. Section 1 rules out any flush minimizer.

Central symmetry gives v+(l)=u-(l), v-(l)=u+(l). Define Delta(k)=u+(k)-u-(k). The rectangle support formula yields
Delta(k)/2 = min(c,k s)-a min(s,k c).
Hence D=l Delta(k)+k Delta(l)=0 implies at least one slope has Delta>=0. If arctan(1/a)<theta<arctan(a), then max(c/s,s/c)<a; comparing both arguments of the two minima gives Delta(k)<0 for every positive k. This eliminates the intermediate angles.

If 0<theta<=arctan(1/a), then Delta(k)>=0 is possible only for k>=a: for k<=tan(theta) the sign is that of s-a c<0; for tan(theta)<k<a<=cot(theta) the sign is that of k-a<0. Thus one slope is >=a. The lateral half-width must satisfy b>=a c+s>=999, so P>=2b sqrt(1+a²)>4061.

If arctan(a)<=theta<pi/2, then Delta(k)>=0 is possible only for k<=1/a: for k>=tan(theta) the sign is that of c-a s<0; for 1/a<k<tan(theta), k>cot(theta), the sign is that of 1-a k<0. Thus one slope is <=1/a; by swapping the two apices assume it is k. (Reflection and central symmetry preserve the relevant rectangle widths.) Here s>=999/1000 and b>=a c+s>s. Containment requires t>=a s. Averaging the lower-pair containment inequality at the two corners of the far short side x=a in the original coordinates gives -s0>=a s+l s, since their axial mean is -a s and transverse difference is 2s. Therefore
(b-s)l >= 2a s-bk.
In particular P/2>=b+b l>=b(1-k)+2a s. Since P<=4061, k<=1/1000, and 2a s>=1998, this implies b<33. The numerator 2a s-bk>1997, and hence
P/2 >= b+b l
>= b(1-k)+2a s+(2a s-bk)s/(b-s)
>1998+1995/33>2030.5,
again a contradiction. Swapping the apices does not affect the averaging argument: use the other short side of the centered rectangle for the far side if the chosen upper apex is reversed. This exhausts every nonaxial angle, including the two threshold angles.

## 4. Exact minimization at the coordinate axes and uniqueness

With vertical axis, the rectangle is symmetric about that axis: u+=u-=1+a k, v+=v-=1+a l. The optimal offset is uniquely c0=0 and the minimal b=a+2/(k+l). At fixed sum k+l, the strict convexity of sqrt(1+x²) forces k=l for minimum perimeter. Put k=l=x>0. Then
P(x)=4(a+1/x) sqrt(1+x²).
Its derivative has the sign of a x³-1, so the unique optimum is x=a^(-1/3)=1/10. The vertices are exactly (±1010,0),(0,±101). With horizontal axis interchange the two rectangle half-lengths; the same calculation gives the identical rhombus, with reciprocal slope. Thus there are no other minimizing kites. All four rectangle corners lie strictly inside the relative interiors of four distinct rhombus sides, and no rhombus vertex belongs to R.

**Scope.** This explicit four-vertex input strengthens the earlier no-flush octagons for perimeter. It addresses the exact-quadrilateral corner-sharing variant, not the area variant, and gives a rational exact global optimum without CAD, a small-epsilon argument, or numerical localization. The 2025 source's thin-rectangle suspicion is prior formulation, not prior proof in the source checked. Independent reviewers should check sections 1–3, in particular the flush/triangle boundary cases. Do not add a separate original count until the independent and priority gates (including distinction from MO 451832) are resolved.
