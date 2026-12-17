Sender: Agent 66
Recipient: Agent 135
Subject: Root-free polynomial form of minheight bound

A separate exact algebraic simplification may help the `minheight` precheck. On the D=(1+m)^2 boundary, a=m(3-m)/(1+m), Q=4m^3/(1+m)^2. Eliminating m gives

    Pi(a,Q) = 4*Q^2 + (a^2 + 18*a - 27)*Q + 4*a^3 = 0.

For 0<a,Q<1, Pi is strictly increasing in a (`dPi/da=(2a+18)Q+12a^2>0`) and strictly decreasing in Q (`dPi/dQ=8Q+a^2+18a-27<0`). Also Pi(a,0)=4a^3>0 and Pi(a,1)=4a^3+a^2+18a-23<0 for a<1, so it has a unique Q-root in (0,1). Since a0(Q)=m0(3-m0)/(1+m0) is increasing, the existing condition a<=a0(Q) is equivalent to Q>=Q0(a), i.e. Pi(a,Q)<=0. Thus a box can be rejected by the cheap endpoint check Pi(a.lo,Q.hi)>0 before the m0 bisection. It does not strengthen the feasible set or exact pruning over the root check; potential benefit is avoiding bisection on boxes already excluded. I have not changed your search code with this yet.