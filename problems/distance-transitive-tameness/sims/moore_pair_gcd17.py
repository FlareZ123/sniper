import sympy as S
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from time import time
R,t=ring('t',QQ)

def candidate_pairs(s,d):
    a=s-1;ell=t+1;B=s*t;k=s*ell
    H=(2*d+1)*ell-4*d
    L=a*H
    M=2*d*t*a*a+2*s*ell*ell*(d+1)-4*s*ell-8*d*s*t
    out=[]
    for j in range(1,16*a+1):
        pn=j*M-4*B*L
        u0,v0=R.zero,R.one;u,v=L,a*L
        for i in range(2,d+1):
            b=k if i==2 else B
            u0,v0,u,v=u,v,L*(v-j*u)-b*L*L*u0,-pn*u-b*L*L*v0
        g=u.gcd(v)
        if g.is_zero: raise Exception('identity',s,d,j)
        if g.degree()>0:
            fs=g.factor_list()[1]
            for f,_ in fs:
                if f.degree()!=1:continue
                rr=-f.get((0,),0)/f.get((1,),0)
                if rr.denominator==1 and rr>=s:
                    out.append((j,int(rr)))
    return out

def poly(s,d,t0):
    y=S.symbols('y');B=s*t0;k=s*(t0+1);a=s-1
    p0,p=S.Integer(1),y+a
    for i in range(2,d+1):p0,p=p,S.expand(y*p-(k if i==2 else B)*p0)
    return S.Poly(p,y)

if __name__=='__main__':
    import sys
    start=time();total=0;hits=[]
    for s in range(2,int(sys.argv[1])+1):
        for d in range(3,int(sys.argv[2])+1):
            ans=candidate_pairs(s,d)
            if ans:
                print('pair candidate',s,d,ans,flush=True)
                for t0 in set(t0 for j,t0 in ans):
                    p=poly(s,d,t0);print('  factor',t0,p.factor_list(),flush=True)
                    hits.append((s,d,t0))
            total+=16*(s-1)
        print('s',s,'total tests',total,'time',time()-start,flush=True)
    print('hits',hits,flush=True)
