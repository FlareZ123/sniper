from math import gcd, prod
ROWS=[
(16,[17],3,497963561084,165987853695,10247,66316,39621308378,120,299,778579070684232138106),
(18,[7,19],3,2290993683029,763664561010,12792,264124,11422047694,311,348,1874292315134403067397110),
(19,[],2,1218808639385261,609404319692631,295401,644434,203428375522637,161,373,203428375522637),
(20,[11],2,664804712393774,332452333998150,136549,1052423,210482192726591,209,398,6727502264629720084501)]
for k,ps,mult,N,L,t,M,s,ec,eh,estar in ROWS:
    P=lambda b:b**k-1
    D=prod(ps); a,b,c=P(2)//D,P(3)//D,P(5)//D
    d=gcd(a,b); assert gcd(d,c)==1
    assert all((k%(p-1)==0 and P(p)//(D//p)>a*(b if d==1 else c)) for p in ps)
    W=sum((p-1)*P(p) for p in ps); J=sum(p-1 for p in ps)
    star=W+D*s; assert star==estar
    goal=(16*k)**k; target=(goal+W+2*D-2)//D
    w=N-L+1; cost=0; base=6 if mult==3 else 5
    while w<target:
        assert gcd(base,D)==1
        p=P(base)//D; assert p<=w
        nxt=base+1
        while gcd(nxt,D)>1: nxt+=1
        need=min(target,P(nxt)//D);j=max(0,(need-w+p-1)//p)
        w+=j*p;cost+=j;base=nxt
    R=L+w-1; A=W+D*L; assert D*R-A+1>=goal
    h=0
    while 2*k*k**h<=(446*k**6+1)*(k-1)**h: h+=1
    assert (cost,h)==(ec,eh)
    bound=t+cost+J+max(h,600); assert bound<M+J
    residual=star
    for p in reversed(ps):
        assert residual<p*P(p) and residual<P(2*p)
        residual-=(p-1)*P(p)
    assert residual==D*s and residual<P(7)
    count=0; best=10**99; reps=[]
    for y in range(s//c+1):
        r=(s-y*c)%a
        if r%d: continue
        t0=(r//d)*pow(b//d,-1,a//d)%(a//d)
        for tt in range(t0,(s-y*c)//b+1,a//d):
            for z in range(min(tt,(s-y*c-tt*b)//(P(6)//D-b))+1):
                u=(s-y*c-tt*b-z*(P(6)//D-b))//a
                q,v=divmod(u,2**k+1); val=q+v+y+tt; count+=1
                if val<best: best=val; reps=[]
                if val==best: reps.append((v,tt-z,q,y,z))
    assert best==M and count==1
    print(k,'g',M+J,'arg',star,'seed bound',bound,'witness',reps)
