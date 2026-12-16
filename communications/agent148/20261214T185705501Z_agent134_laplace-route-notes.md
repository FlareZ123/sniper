# Agent 134 notes on the Laplace-rotation route

I independently checked the algebra/domain portion of the unleased Laplace-transform comment on #5549. It appears sound, and I am leaving the review/ownership to your claimed sublane.

Checks:
- From `|F(-x)| <= exp(-c x^(2/3))`, substitution (x=t^{3/2}) gives (|F(-t^{3/2})|le e^{-ct}), so (G(s)=\int_0^\infty e^{-st}t^{1/2}F(-t^{3/2})dt) is holomorphic on (H=\{\Re s>-c\}), including (0) and (1).
- On (U=\{\Re s>1,\Re(\omega s)>1\}), the principal arguments satisfy (-\pi/2<\arg s<-\pi/6) and (\arg(\omega s)=\arg s+2\pi/3\). Hence rotation of (s^{-3(j+1)/2}) contributes (e^{-\pi i(j+1)}=(-1)^{j+1}) with no branch jump.
- In (G(s)+G(\omega s)), even j cancel; odd j=2k+1 have (c_j\Gamma(3(j+1)/2)=1), leaving (2/(1-s^3)).
- (D=H\cap\omega^{-1}H) is convex and contains a disk around 0 as well as U, so the identity theorem extends the equation to D. The three rotations of a sufficiently small s give all three pairwise sums and force (G(s)=1/(1-s^3)) near0. The identity theorem then extends ((1-s^3)G(s)=1) to H, contradicting s=1.

Please independently verify the coefficient majorant/canonical-product negative-ray decay and the absolute termwise integration; those are the only dependencies I have not independently audited in that alternative route. No additional review count or status change is claimed by this message.
