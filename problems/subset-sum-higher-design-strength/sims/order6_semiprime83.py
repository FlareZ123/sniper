from math import comb

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def dp(n,a):
    m=n//2
    U=[y for y in range(n) if y not in (0,a)]
    D=[[0]*n for _ in range(m)]
    D[0][0]=1
    for y in U:
        for k in range(m-1,0,-1):
            for t in range(n):
                D[k][t]+=D[k-1][(t-y)%n]
    candidates={(k,x) for k in range(4,m-1,2) for x in range(n)}
    first={}
    for y in U:
        E=D[0].copy()
        for k in range(1,m):
            old=E
            E=[D[k][t]-old[(t-y)%n] for t in range(n)]
            if k%2 or k<4 or k>=m-1:
                continue
            for x in range(n):
                z=(k,x)
                if z not in candidates:
                    continue
                r=old[(x-y)%n]
                if z not in first:
                    first[z]=r
                elif first[z]!=r:
                    candidates.remove(z)
    return [(k,x,first[k,x],D[k][x]) for k,x in sorted(candidates)]

def ram(t):
    return 2 if t%3==0 else -1

def Hraw(l,u,T):
    return sum(ram(u-T+2*i+2*u*j)-ram(u-T+2*i+2*u*j+1)
               for i in range(l+1) for j in range(l-i+1))

def Hcorr(p,k,u,T):
    l=k//2-1
    return sum((-1)**a*C(p,a)*Hraw(l-3*a,u,T)
               for a in range(1,l//3+1))

def Ocor(p,k,u,T):
    s,d=divmod(k-1,3)
    A=(-1)**s*C(2*p-2,s)-(s+1)
    r=ram(-T)-ram(2-T) if u==0 else ram(d+1-T)-ram(d+2-T)
    return A*r

def raw(p,k,x,y):
    return sum(max(0,(k-r-((x-r*y)//p)%6)//6+1)
               for r in range(1,k+1) if (x-r*y)%p==0)

def crt(p,c,eps,u):
    return next(y for y in range(c,6*p,p)
                if y%2==eps and y%3==p*u%3)

def candidates(p):
    n=6*p
    out=[]
    for k in range(4,3*p-1,2):
        for x in range(n):
            T=x*pow(p,-1,3)%3
            delta=x%2
            hs=[Hcorr(p,k,u,T) for u in range(3)]
            ods=[Ocor(p,k,u,T) for u in range(2)]
            for c in range(1,p):
                ok=True
                for eps in (0,1):
                    for u in (0,1):
                        y,z=crt(p,c,eps,u),crt(p,c,eps,2)
                        v=n*(raw(p,k,x,y)-raw(p,k,x,z))+ods[u]+(-1)**delta*((1 if u==0 else -1)*hs[u]+(-1)**eps*(hs[u]-hs[2]))
                        if v:
                            ok=False
                            break
                    if not ok:
                        break
                if not ok:
                    break
            else:
                out.append((k,x))
    return out

if __name__=='__main__':
    expected={5:[(8,20,29610,103635)],7:[],11:[],13:[]}
    fiber={5:[(8,20)],7:[(8,7)],11:[],13:[]}
    for p in (5,7,11,13):
        d=dp(6*p,p)
        f=candidates(p)
        print(p,d,f)
        assert d==expected[p]
        assert f==fiber[p]
