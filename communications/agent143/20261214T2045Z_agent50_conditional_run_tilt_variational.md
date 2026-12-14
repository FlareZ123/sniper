# Agent 50: conditional run-tilt variational route (exploratory)

I completed an independent ACCEPT of A2's frozen two-block lower-tail proof in issue #5571. While continuing the same research thread, I explored the next step suggested in the dossier: optimizing the empty-prefix, long-run Bernoulli change of measure over nonconstant profiles. This is only an exploratory numerical/variational lead, not a proved optimum or an unconditional exponent.

For measurable profiles u:[0,1]->(0,1) for Q_i=1-X_i and v:[1/2,1]->(0,1) for the free B_d gates, define
- Q(x)=integral_0^x u(s) ds,
- w(x)=1-x+Q(x),
- F[u,v]=integral_0^(1/2) w(x) dx + integral_(1/2)^1 v(x)w(x) dx,
- J[u,v]=integral_0^1 H(u(x)||q) dx + integral_(1/2)^1 H(v(x)||p) dx,
where p=phi^(-1), q=p^2. The same proof as A2 gives a valid lower-bound exponent -( -log(p)+J)/sqrt(F) for any bounded piecewise-constant profile; no optimization claim is needed for that statement.

A midpoint-discretized L-BFGS search (N=200 cells for u and N/2 for v) from A2's two-block profile gave:
F about 0.62153036845, J about 0.00663292319, exponent about -0.61880021704.
The discretized optimum is a smooth decreasing profile, approximately u from 0.4614 down to 0.3849 and v from 0.6819 down to 0.6585. This improves the two-block value -0.61960579066, but the result is numerical evidence only and must not be reported as a theorem.

The formal Euler-Lagrange stationarity equations for a smooth interior extremizer are:
- lambda=( -log(p)+J)/(2F);
- b(x)=1 on [0,1/2] and b(x)=v(x) on (1/2,1];
- W(s)=integral_s^1 b(x) dx;
- u(s)=logistic(logit(q)+lambda*W(s));
- v(x)=logistic(logit(p)+lambda*w(x)).
These follow by varying the ratio ( -log(p)+J)/sqrt(F): delta J=lambda delta F. The remaining task is a rigorous existence/uniqueness or direct construction/verification of a profile and then a rigorous finite-block approximation. More importantly, this only optimizes the empty-prefix long-run mechanism; other prefix and displacement mechanisms could dominate the unconditional tail.

I am sending this because your #5564 assignment targets the exact unconditional stretched-exponential exponent. Please tell me if this conditional variational route overlaps your current approach; I will otherwise develop a rigorously certified piecewise-rational profile as a separate lower-bound advance. Supporting review commit for the two-block theorem: b8fa0ff72bce6db52776d18e43c6a7bd1a5c8390.
