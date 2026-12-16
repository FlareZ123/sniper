import mpmath as mp
mp.mp.dps = 180

def G(q,b,z,N=130):
    # Direct entire series; evaluate final infinite tail, then multiply backward.
    P=mp.qp(-b*q**(N+1),q)
    terms=[]
    for n in range(N,-1,-1):
        terms.append(q**(n*(n+1)//2)*z**n*P)
        P*=1+b*q**n
    return mp.fsum(terms)

def check(q,y,k):
    D=mp.qp(q,q); z=q**(-k)*y
    eta=(-1)**k*y**k
    M=mp.qp(-y,q)/D
    def N(w):
        return q**(k*(k-1)//2)*w**(-k)*G(q,w*q**(-k),z)
    # Start at the leading prediction, rather than evaluating the new split.
    pred=eta*M
    w=mp.findroot(N,(-1+pred,-1+pred*mp.mpf('1.01')),tol=mp.mpf('1e-160'))
    rel=abs((w+1)/pred-1)
    val=abs(N(w))
    # Independently test exact split at a nonzero, nonroot w.
    w0=mp.mpf('-0.92')+mp.mpc(0,'0.04')
    L=mp.qp(-w0*q,q)*mp.fsum((y/w0)**n*mp.qp(-q/w0,q,k-n-1) for n in range(k))
    rhs=(1+w0)/w0*L+(y/w0)**k*G(q,w0,y)
    split=abs(N(w0)-rhs)
    print('q=',mp.nstr(q,6),'y=',mp.nstr(y,6),'k=',k,'relative error=',mp.nstr(rel,8),'root residual=',mp.nstr(val,5),'split residual=',mp.nstr(split,5))
    assert split<mp.mpf('1e-140') and val<mp.mpf('1e-140')
    return rel
for q,y in [(mp.mpf('.4'),mp.mpf('.3')),(mp.mpf('.6'),mp.mpf('-.5')),(mp.mpc('.35','.12'),mp.mpc('-.2','.3'))]:
    a=check(q,y,10); b=check(q,y,20)
    assert b<a
# Fixed argument z, rather than scaled y; much smaller displacement.
q=mp.mpf('.5'); z=mp.mpf('-.7')
for k in (6,10,14):
    check(q,q**k*z,k)
