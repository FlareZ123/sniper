# Independent exact replay of A21's two finite ingredients.
from collections import Counter
from itertools import product

def opaque_steps(p):
    a,b=p[0],p[-1]; yield a-b,(2*a-b,*p[1:-1],a)
    for r in (p,p[::-1]):
        x,u=r[:2]
        if u!=0: yield u,(x+2*u,*r[2:],u)
        yield x,(2*x,*r[1:],x)

def check_macros(K=22):
    live=[Counter() for _ in range(K+1)]
    live[0][(2,0,2,1)]=1
    h=[0]*(K+1)
    for k in range(K+1):
        for p,m in live[k].items():
            for c,q in opaque_steps(p):
                assert c>0
                if k+c>K: continue
                if q[0]==2 and q[-2:]==(2,1): h[k+c]+=m
                else: live[k+c][q]+=m
    assert h==[0,1,0,0,0,1,0,2,1,3,4,11,6,16,25,53,42,94,119,247,264,501,584]
    hsum=sum(h[j]*3**j*5**(K-j) for j in range(1,K+1))
    assert hsum>5**K
    print('macro count and renewal sum:',h,hsum,5**K)

def cap(i): return min(3,i)
def compress(x): return x if len(x)<2 else (x[0],x[-1])
def edges(s):
    b,d,I=s; a=cap(b+d)
    yield d,(a,d,I)
    for x,J,y in [(a,I,b),(b,I[::-1],a)]:
        if not J: u=y;K=()
        elif len(J)==1: u=J[0];K=(y,)
        else: u=J[0];K=(1,y)
        yield u,(u,cap(x+u),K)
        yield x,(x,x,compress(J+(y,)))

def check_potential():
    S=[(b,d,I) for b in range(1,4) for d in range(1,4)
       for k in range(3) for I in product(range(1,4),repeat=k)]
    D=169**3;W={j:64**j*169**(3-j) for j in (1,2,3)}
    V={s:1 for s in S}; E={s:list(edges(s)) for s in S}
    assert len(S)==117 and sum(map(len,E.values()))==585
    for _ in range(70):
        V={s:1+(sum(W[c]*V[t] for c,t in E[s])+D-1)//D for s in S}
    assert max(V.values())==97
    for s in S: assert D+sum(W[c]*V[t] for c,t in E[s])<=D*V[s]
    assert (169+4*64*97)*13 < 400*169*5
    print('potential states, edges, max:',len(S),sum(map(len,E.values())),max(V.values()))
if __name__=='__main__': check_macros(); check_potential()
