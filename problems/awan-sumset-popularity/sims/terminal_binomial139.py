from fractions import Fraction as F
from random import Random
from terminal_switch139 import build,form,dot,add,mul,p0,q0

def run():
    rng=Random(139019)
    count=degenerate=0
    for _ in range(6000):
        ell,t=rng.randrange(9),rng.randrange(1,10)
        e1,e2=rng.randrange(2),rng.randrange(2)
        # Actual monotone left D/R masks and right D prefix, with all prior R.
        d0,r0=rng.randrange(ell+1),rng.randrange(ell+1)
        left=[(int(i>=d0),int(i>=r0)) for i in range(ell)]
        if e1:left=[(1,r) for d,r in left]
        if e2:left=[(d,1) for d,r in left]
        mid=('a'*rng.randrange(5)+'b'*rng.randrange(5) if rng.randrange(3)==0
             else 'ba'+''.join(rng.choice('ab') for _ in range(rng.randrange(8))))
        delta=int(bool(mid) and rng.randrange(2))
        if mid and not delta and left:left[-1]=(1,1)
        if mid and not delta and not left:e1=e2=1
        y0=rng.randrange(t+1); fD=int(y0==t and rng.randrange(2)); fR=0
        right=[(int(j<y0),1) for j in range(t)]
        terms,P,Q,pp,qq=build(e1,e2,left,mid,delta,right,'b',fD,fR)
        p,py=P; R=add(pp,qq); M,ry=R; g=1-e1
        assert p>=1 and M>=2*p and py>=p*ell
        if p>=2: assert py>p*ell and Q[0]>0
        else:degenerate+=1
        IL=[0]*(1-e2)+[j for j,(_,r) in enumerate(left,1) if not r]
        JL=[j-1 for j,(d,_) in enumerate(left,1) if d]+[ell]*delta
        JR=[j-1 for j,(d,_) in enumerate(right,1) if d]+[t]*fD
        a=tuple(rng.randrange(-5,6) for _ in range(2)); y=rng.randrange(-5,6)
        b0=mul(dot(P,a),(py,-p)); b=add(b0,mul(y,p0)); C=-p*dot(P,a); w=dot(R,a)
        u=[a[0]+i*a[1] for i in IL]; v=[a[0]+j*a[1]+C for j in JL]
        n=rng.randrange(5,15); m=n-1
        I,V,W,G=sum(s**m for s in u),sum(s**m for s in v),w**m,g*C**m
        def moment(k,z):return sum(c*dot(z,f)**k for c,f in terms)
        val=sum(s**n for s in u)-sum(s**n for s in v)+w**n+g*C**n-sum(((Q[0]+j*p)*y)**n for j in JR)
        assert moment(n,form(a=a,b=b))==val
        z=form(a=a,b=b0)
        assert moment(m,z)==I-V+W+G
        assert sum(c*dot(z,f)**m*f[0] for c,f in terms)==I-V+M*W
        assert sum(c*dot(z,f)**m*f[3] for c,f in terms)==-V+G
        # Terminal perpendicular and the g=1 normalized root constraints.
        s=[ry-j*M for j in JL]
        assert all(i>=1 for i in s)
        if len(s)>=2:assert sum((i-p)**m for i in s)!=0
        k=F(rng.randrange(1,20),rng.randrange(1,20)) if p>=2 else F(rng.randrange(1,20))
        aa=(-py-k*ry/p,p+k*M/p)
        assert dot(P,aa)==-k/p and dot(R,aa)==1
        for i in IL:
            ui=aa[0]+i*aa[1]
            assert ui==-(py-p*i)-k*(ry-M*i)/p
            assert ui< -1 if p>=2 else ui<=-1
        count+=1
    print('Opposed binomial section and transverse moment identities:',count,'exact cases, including',degenerate,'P_x=1')
if __name__=='__main__':run()
