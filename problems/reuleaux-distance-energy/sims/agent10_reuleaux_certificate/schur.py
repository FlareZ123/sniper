"""Independent interval Schur norm certificate on normalized half-arc."""
from independent import *
A=DB;K=Kernel(A)
def grid(e):
 a=[F(e)]
 while a[-1]<1:a.append(min(F(1),a[-1]*F(21,20)))
 return a
p=grid(F(1,10**12));q=[F(0)]+grid(F(1,10**15))
pi=(A.rats(p[:-1])[0],A.rats(p[1:])[1]);qi=(A.rats(q[:-1])[0],A.rats(q[1:])[1]);w=A.posmul(A.pt(2),A.clamp(A.sub(A.sqrt(A.rats(q[1:])),A.sqrt(A.rats(q[:-1])))))
maximum=0
for i in range(0,len(p)-1,32):
 j=min(len(p)-1,i+32);u=tuple(x[i:j] for x in pi);M=K.matrix(u,qi)
 row=A.posmul(A.sum(A.posmul(M,tuple(x[None,:] for x in w))),A.sqrt(u))
 maximum=max(maximum,np.max(row[1]))
print('Schur boxes',len(p)-1,len(q)-1,'upper bound',maximum)
assert exact(maximum)<F(5,8)
# For x<=1e-12 use physical p<=1e-12. Split direct at delta=1e-3.
# Direct model bound 3/4; small p,q correction <1.01, as squared ratio proves.
assert ((1+F(1,10**6))/(1-F(7,6000)))**3 < F(101,100)**2
# Remaining direct term <=3000; each other J<=3/H<12, Jacobian<=4/3.
# sqrt(p)<=1e-6 and 2sqrt(H)<11/10.
# Independent sharper model integral: rectangular upper sums after r=u^2.
a=A.rats([F(i,1000) for i in range(1000)]);b=A.rats([F(i+1,1000) for i in range(1000)])
a2=A.posmul(a,a);b2=A.posmul(b,b);a4=A.posmul(a2,a2);b4=A.posmul(b2,b2)
model=A.posmul(A.rat(F(3,4000)),A.sum(A.posdiv(A.add(A.pt(1),b4),A.pow3half(A.add(A.add(A.pt(1),a2),a4)))))
assert exact(model[1])<F(54,100)
tail=F(101,100)*F(54,100)+F(1,10**6)*F(11,10)*(3000+12*(1+F(4,3)+F(4,3)))
assert tail<F(5,8)
print('model upper',model[1],'analytic tail',float(tail),'PASS independent Schur norm <= 5/8')

# Additional exact rational constants in the proof.
H=F(268,1000);r=F(7,4)
assert ((1+H*H)/(1-2*r*H/3))**3<F(12,5)**2
assert F(3,8)**2*(1+(H/1000)**2)**3<F(376,1000)**2
assert (F(25,9)*F(16,9)*27*F(67,50))**2*F(9,5)**3<512**2
assert F(23,27)**2*F(25,27)**2*F(9,10)**2/F(31,27)**6>F(1,8)
assert (F(9,64)*(1+F(30,7)))**2/F(7,10)**3<F(3,2)**2
assert (F(1,4)*(1+F(150,91)))**2/F(91,100)**3<F(31,40)**2
u=F(249,1000)
assert F(1,2)-F(6,7)*(u-u**3/6)<F(3,10)
assert F(19,10)*F(22,21)<2
print('PASS exact kernel and small-gap crossing constants')
