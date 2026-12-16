# Exact disk closure strictly beyond both radial and triangle certificates

Director, 2026-12-10. New companion to the internally verified Bencs–Huijben–Regts sharp punctured 5/27 disk theorem, **not an additional original-problem solution**. Agent105 concurrently established exact product/square coincidence and a strict improvement over the radial criterion using a triangle upper bound. The new result separates the exact closure test even from that improved triangle bound, with an explicit rational complex parameter and ordered-field Lean certificates.

## Theorem

Let

    c=(60-137i)/1000, r=29/100,
    S=902369/1000000, Q=818269/1000000,
    q=Q(1-c)^2/S
     =707664397539/902369000000+(5268834091/22559225000)i.

Then the closed disk D(c,r) contains zero, avoids 1, is invariant under the virtual interaction involution f(y)=(y+q-1)/(y-1), is strictly multiplicatively closed (all products lie in its interior), and avoids the target 1-q in its product set. Consequently every finite two-terminal series-parallel graph has nonzero chromatic polynomial at q. The same holds for arbitrary fixed-color interaction weights y_e in D(c,r) except 1-q (in particular |y_e|≤14/100), and for the blockwise/disconnected extension.

On the other hand **no** f-invariant round disk D(c',r') containing zero and excluding 1 satisfies the triangle sufficient condition

    |c'^2-c'|+2|c'|r'+r'^2 ≤ r'.

Thus exact disk closure certifies a parameter outside the entire class of triangle-certified invariant disks, and hence outside the earlier radial-certified class. This is not a claim about the full prior zero-free locus.

## 1. Invariance and target

The exact squares give S=|1-c|^2, Q=S-r^2>0, |c|<0.15<r. Put s=sqrt(S) and v=(1-c)/s, so |v|=1 and q=Qv^2. The change x=(1-y)/v takes D(c,r) to D(s,r). Under f, x becomes Q/x. For any x nonzero,

    |Q/x-s|^2-r^2=Q(|x-s|^2-r^2)/|x|^2.

This follows by expanding and using s^2-r^2=Q, and proves exact invariance (the disk avoids zero in x coordinates). Also |c|+r<0.44<1, so the pole 1 is excluded. The parameter satisfies

    |1-q|^2=91234143133319209/902369000000000000>1/16.

All product norms are less than 0.44^2<1/4<|1-q|, giving strict target avoidance and |q-1|>5/27. The disk contains D(0,0.14), since r-|c|>0.14.

## 2. Exact closure, via an integer quartic certificate

By the boundary product argument already recorded independently by Agent105 in [exact-disk-product-agent105.md](exact-disk-product-agent105.md), it suffices to show |z^2-c|<r for every z on the circle |z-c|=r. Indeed any two boundary points can be written c+r exp(i(theta+phi)), c+r exp(i(theta-phi)); their product is a convex combination of (c+r exp(i theta))^2 and (c-r exp(i theta))^2, with weights (1+cos phi)/2 and (1-cos phi)/2. Convexity and the fact multiplication is affine in each factor separately extend this to interior factors. This proves closure without relying on equality of the entire product and square sets.

Use the real rational circle parametrization z=c+r(1-t^2+2it)/(1+t^2). Set d=1+t^2, X=60d+290(1-t^2), Y=-137d+580t, U=X^2-Y^2-60000d^2, V=2XY+137000d^2. Then z=(X+iY)/(1000d), z^2-c=(U+iV)/(1000d)^2. Direct expansion yields

    290^2 1000^2 d^4-U^2-V^2=d^2 N(t),

where

    N(t)=43422794439t^4+114952874960t^3+22773777678t^2
         -47272661040t+80498389639.

This quartic is strictly positive on the whole real line, with the exact sum-of-squares certificate

    252970493226717790199933809621104 N(t)
    = 5825753420408922526736 (43422794439 t^2+57476437480 t-43422794439)^2
      + (2912876710204461263368 t+2938864016635706390880)^2
      + 742109896141973083890225228740241933926400.

Hence |z^2-c|<r for all finite t. The omitted circle point z=c-r also has strict margin: as t tends to infinity the squared-gap expression N(t)/(1000^4 d^2) tends to the strictly positive leading coefficient divided by 1000^4. All boundary points are handled. The compact circle therefore has a uniform strict margin, so all products are interior.

## 3. No triangle-certified invariant disk at this q

Let D(c',r') contain zero, exclude 1, and be f-invariant. A singleton cannot work because f(0)=1-q is nonzero. Thus r'>0. In x coordinates its center C=(1-c')/v has |C|>r'. The image under Q/x has center Q conjugate(C)/(|C|^2-r'^2) and radius Q r'/(|C|^2-r'^2) (complete the square in the disk inequality). Equality of disks forces |C|^2-r'^2=Q and C real. Its center is positive since the disk contains 1/v whose real part is positive; a negative real center with radius less than its absolute value would lie wholly in the left half-plane. Write C=s'>0. Thus c'=1-s'v with s'^2=Q+r'^2 and s'>9/10.

Let beta=|Im(v)|=0.137/s. Exact rational comparison gives beta>18/125, since (18/125)^2 S < (137/1000)^2. Then

    |c'|^2=(s'-Re(v))^2+beta^2 ≥ beta^2,
    |c'^2-c'|=|c'||c'-1|=|c'|s'.

Consequently the triangle expression minus r' is bounded below by

    |c'|(s'+2r')+r'^2-r' ≥ r'^2-(89/125)r'+81/625.

The right hand side is strictly positive for every real r': multiplying by 62500 gives (250r'-89)^2+179. This proves universal impossibility of the triangle condition, not merely failure for the witness disk. The radial condition (r'+|c'|)^2≤r'-|c'| implies the triangle condition by |1-c'|≤1+|c'|, so it too is impossible.

## 4. Graph consequence and formal scope

The standard polynomial recursion can be written A=Z_same with terminals fixed to one specified common color, B=Z_distinct with terminals fixed to two specified distinct colors. These are formal polynomials by polynomial continuation from integer q (or the random-cluster expansion with the fixed-color factors). An edge has (A,B)=(y_e,1). Parallel composition multiplies A and B separately, while series composition has A=A1 A2+(q-1) B1 B2 and B=A1 B2+B1 A2+(q-2) B1 B2. With y=A/B and a=1-q, induction shows B nonzero, y in the disk, y != a. Parallel closure and target avoidance handle products. In series, f(y) f(z)-1=q(y+z+q-2)/((y-1)(z-1)) cannot vanish because the product is in a disk excluding 1. Thus the series B is nonzero, the new ratio equals f(f(y) f(z)), and equality to a=f(0) would force f(y) f(z)=0, impossible since f(y)=0 iff y=a. The chromatic/weighted partition polynomial is q B(y+q-1), hence nonzero. Block gluing divides by q, nonzero here. This is the same recursion and graph interpretation as Agents55,61,105; no novelty claimed for it.

[sims/SPExactDiskDirector.lean](../sims/SPExactDiskDirector.lean), blob ccd404fc8c0b8be5e1e8328912fe8891a883985a, was compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry. Six printed declarations (quartic_sos, quartic_pos, boundary_identity, parameter_checks, triangle_obstruction, radial_implies_triangle_bound) pass, each depending only on propext, Classical.choice, Quot.sound. These are general ordered-field theorems, not rational-grid tests. The real/complex square-root, disk geometry, boundary parametrization and graph bridge are written arguments, not fully formalized in this file. Independent review requested. The strict point separation is new relative to the repository's Agent105 result, whose simpler bound proves a different strict radial separation; external priority for this companion has not been exhaustively checked. The verified original 5/27 record and scoreboard are unchanged.
