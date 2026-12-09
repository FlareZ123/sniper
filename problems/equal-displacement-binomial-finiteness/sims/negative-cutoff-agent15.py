# Integer coefficients, ascending degree, exact.
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c
def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    return c
def diff(t,delta):
    Z=[2*t*t,1]; Z2=mul(Z,Z)
    V=add(add([8*x for x in Z2],[-24*x for x in Z]),[-15*(t*t-1)+delta])
    L=V if t%2 else [1]
    for j in range(1 if t%2==0 else 2,t,2):
        Q=add(V,[-18*j*j])
        L=mul(L,add(mul(Q,Q),[-144*j*j*x for x in Z2]))
    R=[8**t]
    for i in range(1-t,t+1): R=mul(R,[Z[0]-3*i,1])
    return add(L,[-x for x in R])
assert diff(2,0)==[513,-432,0,0,0]
assert diff(2,3)==[2064,192,48,0,0]
for t in range(3,32):
    lo,hi=diff(t,0),diff(t,3)
    assert all(x<0 for x in lo[:2*t-2]) and all(x==0 for x in lo[2*t-2:])
    assert all(x>0 for x in hi[:2*t-1]) and all(x==0 for x in hi[2*t-1:])
print("PASS: t=2 literal polynomials and 58 strict coefficient lists, t=3..31")
