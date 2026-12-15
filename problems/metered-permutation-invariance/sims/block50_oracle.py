from itertools import permutations
from random import Random

def profile(q,b,off,E,M,k,split=0):
    a=sorted((x,j) for j,x in enumerate(q)); j=len(q)
    width=split or (b+1)//2
    exact={i:z for i,(x,z) in enumerate(a) if x<E or z<k}
    used=set(exact.values()); p=[None]*j
    for i,z in exact.items():p[i]=z
    for i,(x,z) in enumerate(a):
        if p[i] is None and x<E+M:
            h=(off+z)//width
            v=next(v for v in range(j) if v not in used and (off+v)//width==h)
            p[i]=v;used.add(v)
    for i in range(j):
        if p[i] is None:
            v=next(v for v in range(j) if v not in used);p[i]=v;used.add(v)
    return tuple(x for x,z in a),tuple(p)

def rep(s,p):return tuple(x for z,x in sorted(zip(p,s)))
def pkey(q,b,r,E,M,K):
    old=q[:r]; new=q[len(q)-(b-r):] if b-r else (); frozen=q[r:len(q)-(b-r)]
    return (profile(old,b,b-r,E,M,K if r<b else 0),profile(frozen,len(frozen),0,E,M,0),profile(new,b,0,E,M,0))

def trans(q,n):
    O=set(q); holes=[x for x in range(n) if x not in O]
    for y,z in zip(holes,holes[1:]+[n]):yield q[1:]+(y,),z-y

def transfer(values,n,t,b,E,M,K,sign):
    Q=list(permutations(range(n),t)); f=values
    for r in range(1,b+1):
        g={}
        for q in Q:
            p=pkey(q,b,r,E,M,K)
            v=sum(w*f[pkey(qq,b,r-1,E,M,K)] for qq,w in trans(q,n))
            if p not in g or sign*v<sign*g[p]:g[p]=v
        f=g
    return f

def exact_transfer(values,n,t,b,E,M,K,sign):
    Q=list(permutations(range(n),t)); f={q:values[pkey(q,b,0,E,M,K)] for q in Q}
    for _ in range(b):f={q:sum(w*f[qq] for qq,w in trans(q,n)) for q in Q}
    g={}
    for q,v in f.items():
        p=pkey(q,b,b,E,M,K)
        if p not in g or sign*v<sign*g[p]:g[p]=v
    return g

def grouped(values,n,t,b,E,M,K,sign):
    Q=list(permutations(range(n),t)); f=values
    for r in range(1,b+1):
        g={}; seen=set()
        for q in Q:
            old=q[:r-1]; frozen=q[r-1:t-b+r-1]; new=q[t-b+r-1:]
            old1=pkey(q,b,r-1,E,M,K)[0]
            fr=profile(frozen,len(frozen),0,E,M,0)
            ne=profile(new[:-1],b,0,E,M,0)
            key=old1,fr,ne
            if key in seen:continue
            seen.add(key)
            o,frq,s=rep(*old1),rep(*fr),rep(*ne)
            occupied=set(o+frq+s); H=[y for y in range(n) if y not in occupied]
            z=[f[pkey(o+frq+s+(y,),b,r-1,E,M,K)] for y in H]
            gaps=[v-u for u,v in zip(H,H[1:]+[n])]
            base=sum(a*c for a,c in zip(gaps,z))
            for i,x in enumerate(H):
                p=pkey((x,)+o+frq+s,b,r,E,M,K)
                v=base+gaps[i]*((z[i-1] if i else 0)-z[i])
                if p not in g or sign*v<sign*g[p]:g[p]=v
        f=g
    return f

def main():
    rng=Random(50); cases=0; strict=0
    for n,t,b in [(4,3,2),(5,4,2),(5,4,3),(6,4,2),(6,5,3),(7,5,3),(7,6,4)]:
        Q=list(permutations(range(n),t))
        for E,M in [(0,0),(1,1),(2,2)]:
            for sign in [1,-1]:
                values={pkey(q,b,0,E,M,0):rng.randrange(1,100) for q in Q}
                ex=exact_transfer(values,n,t,b,E,M,0,sign)
                last=None
                for K in range(b):
                    a=transfer(values,n,t,b,E,M,K,sign)
                    c=grouped(values,n,t,b,E,M,K,sign)
                    assert a==c,(n,t,b,E,M,K,sign,len(a),len(c))
                    assert all(sign*a[p]<=sign*ex[p] for p in ex)
                    if last is not None:
                        assert all(sign*a[p]>=sign*last[p] for p in ex)
                        strict+=sum(sign*a[p]>sign*last[p] for p in ex)
                    last=a;cases+=1
                assert last==ex,(n,t,b,E,M,sign)
    print('PASS cases',cases,'strict lookahead improvements',strict)
if __name__=='__main__':main()
