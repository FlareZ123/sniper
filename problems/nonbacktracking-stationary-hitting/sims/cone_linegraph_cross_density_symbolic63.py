"""Optional exact original-scalar reconstruction for Agent 63. Requires SymPy.

Checks identities over Q(X,u,v,b), separately from the standard-library
positive-coefficient proof. No numerical evaluation is used.
"""
import time
from sympy.polys.fields import field
from sympy.polys.domains import QQ
start=time.time();FF,X,u,v,b=field('X,u,v,b',QQ)
def report(label):print(label,round(time.time()-start,3),flush=True)
a=u*v/(b+1)-1;Y=X*a/b;s=X+Y;d=u+a+1;e=v+b+1
h=X/s;t=1/s;w=1/d;wo=1/e;M=h*d+(1-h)*e
ci=1/(1-2*w);co=1/(1-2*wo);c=1/(1-w-wo)
Gi=1/(1-t-w);Go=1/(1-t-wo)
report('original conductances')
D=(1-t-w)*(w+t-2*t/(M+1));report('D')
U=(1-2*t)*t*M/(M+1)+(w-t)**2;report('U')
Q=(1-t-w)*(h+(1-h)*w/(1-t));report('Q')
delta=D-U;AA=Q-X*U;zeta=delta-AA
mu=(u-1)/(X+u-1);phi=delta-mu*zeta;report('original phi')
omega=Go+b*c+2*v*co
rho=((2-b)*X+b*(u-1))/(X+u-1)
H=Gi+a*c+2*u*X*ci/(X+u-1)-c*c*a*rho*rho/(rho*(Go+b*c)+2*X*v*co/(X+u-1))
report('original H')
q=b+1;V=u*v+b*b-1;e=v+q;C=u*(v+b)-q;R0=e*C+V;Z0=X*V*u*e;S0=X+u-1
alpha=Z0-b*q*u*e-q*X*V;beta=X*V*(e-1)-b*q*e
B0=(2-b)*X+b*(u-1)
W=B0*(X*V*C+b*u*beta)*(e-2)+2*X*v*beta*C
Hd=q*alpha*S0*(u*e-2*q)*C*W
Hn=q*Z0*S0*(u*e-2*q)*C*W+2*q*u*u*X*e*alpha*C*W+u*e*(u*v-q)*alpha*(u*e-2*q)*(S0*W-u*B0*B0*beta*(e-2))
Pd=S0*Z0*Z0*R0*(X*V-b*q)
Pn=q*X*alpha*((X*V+b*u*e)*R0-2*b*V*u*e)*(X*V-b*q)+q*(u-1)*alpha*X*(b*u*e*(X*V-b*q)+X*V*(V-b*q))*R0-X*u*(b*q*u*u*e**3*C*(X*V-2*b*q)+q*q*(X*V-b*u*e)**2*R0)*(X*V-b*q)
report('compact formulas')
assert H*Hd-Hn==0
report('IDENTITY H*Hd-Hn == 0 over Q(X,u,v,b) PASS')
assert phi*Pd-Pn==0
report('IDENTITY phi*Pd-Pn == 0 over Q(X,u,v,b) PASS')
