from collections import defaultdict
from itertools import product
from fractions import Fraction
import numpy as np

def moves(p):
    if len(p)>=2 and p[0]>p[-1]:
        a,b=p[0],p[-1]
        yield ('A',a-b,(2*a-b,)+p[1:-1]+(a,))
    for rev in (False,True):
        q=p[::-1] if rev else p; a=q[0]; suffix='R' if rev else ''
        if len(q)>=2 and q[1]!=0:
            u=q[1]; yield ('B'+suffix,u,(a+2*u,)+q[2:]+(u,))
        yield ('C'+suffix,a,(2*a,)+q[1:]+(a,))

def macro(L):
    seed=(2,0,2,1); q=[defaultdict(int) for _ in range(L+1)]; q[0][seed]=1; h=[0]*(L+1)
    for i in range(L):
        for p,v in q[i].items():
            for _,c,t in moves(p):
                if i+c>L: continue
                if t[0]==2 and t[-2:]==(2,1): h[i+c]+=v
                else: q[i+c][t]+=v
        q[i].clear()
    return h

def states(k):
    return [(b,d,I) for b in range(1,k+1) for d in range(1,k+1)
            for I in [(),*((u,) for u in range(1,k+1)),*product(range(1,k+1),repeat=2)]]
def abs_moves(s,k):
    b,d,I=s; a=min(k,b+d)
    def mk(c,b,d,I): return c,(min(k,b),min(k,d),I)
    yield mk(d,a,d,I)
    for rev in (False,True):
        p,q,J=(b,a,I[::-1]) if rev else (a,b,I)
        if not J: yield mk(q,q,p+q,())
        elif len(J)==1: yield mk(J[0],J[0],p+J[0],(q,))
        else: yield mk(J[0],J[0],p+J[0],(1,q))
        yield mk(p,p,p,((J[0],q) if J else (q,)))
def potential(k,p,q,steps=70):
    S=states(k); D=q**k
    def W(c): return p**c*q**(k-c)
    T={s:list(abs_moves(s,k)) for s in S}; V=dict.fromkeys(S,1)
    assert all(t in V and 1<=c<=k for a in T.values() for c,t in a)
    for _ in range(steps):
        V={s:1+(sum(W(c)*V[t] for c,t in T[s])+D-1)//D for s in S}
    assert all(V[s]>=1 and D+sum(W(c)*V[t] for c,t in T[s])<=D*V[s] for s in S)
    print('density potential',k,p,q,'max',max(V.values()),'start',[V[1,1,I] for I in [(),(1,),(1,1)]])
    return V

def graph(K,O,R):
    def cap(x): return x if x<=K else K-(K-x)%2
    def odd(x): return x%2
    def transitions(s):
        b,d,J,H=s; a=cap(b+d)
        assert 1<=b<=K and 1<=d<=K and all(1<=x<=K for x in J)
        assert a%2+b%2+sum(map(odd,J))+(len(H) if H is not None else 0)==O
        assert len(J)<=2*R and (H is None or (len(J)==2*R and all(1<=x<=K and x%2 for x in H)))
        def mk(c,b,d,I,h): return c,(cap(b),cap(d),I,h)
        yield [mk(d,a,d,J,H)]
        for rev in (False,True):
            p,q,I=(b,a,J[::-1]) if rev else (a,b,J)
            if H is None:
                if not I: yield [mk(q,q,p+q,(),None)]
                else: yield [mk(I[0],I[0],p+I[0],I[1:]+(q,),None)]
                if len(I)==2*R:
                    yield [mk(p,p,p,I[:R]+I[R+1:]+(q,),(I[R],) if I[R]%2 else ())]
                else: yield [mk(p,p,p,I+(q,),None)]
            else:
                add=(I[R],) if I[R]%2 else (); nxt=[]
                for z in sorted(set((2,)+H)):
                    hh=list(H)
                    if z%2: hh.remove(z)
                    nxt.append(mk(I[0],I[0],p+I[0],I[1:R]+(z,)+I[R+1:]+(q,),tuple(sorted(tuple(hh)+add))))
                yield nxt
                yield [mk(p,p,p,I[:R]+I[R+1:]+(q,),tuple(sorted(H+add)))]
    roots=[(1,1,(),None)] if O==1 else [(1,2,(),None),(1,1,(1,),None)]
    S=list(roots); si={v:i for i,v in enumerate(S)}; T=[]
    for s in S:
        m=list(transitions(s)); T.append(m)
        assert len(m)==5
        for row in m:
            assert 1<=len(row)<=3 and 1<=row[0][0]<=K and all(c==row[0][0] for c,t in row)
            for c,t in row:
                if t not in si: si[t]=len(S); S.append(t)
    cost=np.array([[row[0][0] for row in m] for m in T],dtype=np.int8)
    dest=np.array([[([si[t] for c,t in row]+[si[row[-1][1]]]*3)[:3] for row in m] for m in T],dtype=np.int32)
    return S,cost,dest

def upper(K=6,R=3,p=14,q=25):
    for O in (1,2):
        S,c,t=graph(K,O,R); D=q**K
        weights=[p**j*q**(K-j) for j in range(K+1)]
        w=np.array(weights,dtype=np.int64)[c]
        a,b,d=[t[:,:,i].copy() for i in range(3)]; del t
        v=np.full(len(S),10**6,dtype=np.int64); lim=(2**63-1)//(10*D)
        for i in range(400):
            assert 1<=int(v.min())<=int(v.max())<=lim
            num=(w*np.maximum(np.maximum(v[a],v[b]),v[d])).sum(1)
            if np.all(D+num<=D*v): break
            v=1+(num+D-1)//D
        else: raise AssertionError('no certificate')
        vv=list(map(int,v))
        assert all(D+sum(weights[int(c[j,k])]*max(vv[int(a[j,k])],vv[int(b[j,k])],vv[int(d[j,k])]) for k in range(5))<=D*vv[j] for j in range(len(S)))
        print('upper PASS',O,len(S),'iteration',i,'min',min(vv),'max',max(vv),'roots',vv[:O])
        assert (len(S),i,min(vv),max(vv),vv[:O])==((93677,13,2,6217985,[6217985]) if O==1 else (379287,23,2,29828309,[3534951,29828309]))

if __name__=='__main__':
    h=macro(22); print('macro',h)
    assert h==[0,1,0,0,0,1,0,2,1,3,4,11,6,16,25,53,42,94,119,247,264,501,584]
    assert sum(h[i]*3**i*5**(22-i) for i in range(1,23))==2399838362160396>5**22
    f=[1]
    for i in range(1,22): f.append(sum(h[j]*f[i-j] for j in range(1,i+1)))
    assert all(f[i]*5**4*3**i>=3**4*5**i for i in range(22))
    print('renewal coefficients',f)
    assert max(potential(3,64,169).values())==97
    V=potential(3,9,25); x=Fraction(3,5); S=sum(V[1,1,I] for I in [(),(1,),(1,1)])
    assert S==73 and max(V.values())==36
    F=(x+3*x*x)*(1+4*x*x*S)/(1-x)**2
    bound=2*(1+Fraction(78125,2187)*F)
    assert bound==Fraction(58035833,729)<79611
    print('density inverse',bound)
    upper()
