from fractions import Fraction as Q
from functools import lru_cache
from collections import defaultdict
from residual_lift import sp,prefmin,find_prefix
p,q=Q(2,3),Q(1,3)

@lru_cache(None)
def mu(w): return p**w.count('a')*q**w.count('b')

def mass(W): return sum(map(mu,prefmin(set(W))),Q(0))

def make(t):
    h,g,M=4*t,8*t,16*t
    B={'a'*i+'b' for i in range(2,h)}|{'aba','abb'}|{'b'+'a'*i+'b' for i in range(1,h)}|{'b'*j+'a' for j in range(2,t)}
    Qs={'a'*i+'b' for i in range(h,M)}|{'b'+'a'*i+'b' for i in range(h,g)}|{'b'*t+'a'*i+'b'*t for i in range(M,M+h+1)}
    C=B|Qs|{w+'a'*M for w in B}
    return C,B,Qs

def data(C):
    R=sp(C); assert R is not None
    I=defaultdict(set); E=set(); tails={}; cores={}
    for w in C:
        i=w.index('b'); I[i].add(w[i+1:]); j=len(w)-1-w.rindex('b'); tails[w]=j; cores[w]=w[:len(w)-j]
        pos=[i for i,c in enumerate(w) if c=='b']; E.update(y-x-1 for x,y in zip(pos,pos[1:]))
    @lru_cache(None)
    def star(w):
        ok={0}
        for k in range(len(w)):
            if k in ok:
                ok.update(k+len(c) for c in C if w.startswith(c,k))
        return len(w) in ok
    @lru_cache(None)
    def ext(w): return star(w) or any(w.startswith(r) and star(w[len(r):]) for r in R)
    J={}
    for w,x in cores.items():
        H=set()
        for v,y in cores.items():
            if x.endswith(y) and ext(x[:len(x)-len(y)]): H.add(tails[v])
            elif y.endswith(x) and ext(y[:len(y)-len(x)]): H.add(tails[v])
        assert tails[w] in H
        J[w]=tuple(sorted(H))
    @lru_cache(None)
    def gap(H):
        stop=max(max(E,default=-1),max(I)+max(H))+1
        v=p**stop
        for s in range(max(H),stop):
            if s in E: continue
            W=set().union(*(I.get(s-j,set()) for j in H))
            v+=q*p**s*(1-mass(W))
        return v
    return R,I,E,tails,J,gap

def check(t):
    h,g,M,K=4*t,8*t,16*t,22*t
    C,B,Qset=make(t); n=38*t-5
    assert len(C)==n and max(map(len,C))==K and all('a' in w and 'b' in w for w in C)
    P=B|Qset
    assert len(prefmin(P))==len(P)
    PP=P|{'a'*M+w for w in B}
    assert len(prefmin(PP|{'a'*(K+1)}))==n+1
    S,T=sum(map(mu,B)),sum(map(mu,Qset))
    U=mass(C); assert U==S+T
    delta=1-sum(map(mu,C)); assert delta==q**t+q*p**g+(1+q)*p**(M+h)+p**M*q**t-q**(2*t-1)*p**M*(1-p**(h+1))
    # True context-dependent slack, by the no-transition lemma.
    slack=sum(mu(c)*(1-U-mass({d[len(c):] for d in C if d!=c and d.startswith(c)})) for c in C)
    assert slack/U==delta
    R,I,E,tail,J,G=data(C)
    assert R=={'a'*M} and E==set(range(g))|set(range(M,M+h+1))
    for w in C:
        if w in Qset: assert J[w]==(0,) and G(J[w])==p**(M+h+1)
        else:
            v=w if w in B else w[:-M]; j=tail[v]
            assert J[w]==(j,j+M) and G(J[w])==p**(2*M+j)
    fw=(S*p**(2*M)+T*p**(M+h+1))/U
    assert fw/p**K<=2*(p**(10*t)+(1+q)*p**(2*t+1))
    C2={w[::-1] for w in C}; R2,I2,E2,tail2,J2,G2=data(C2); U2=mass(C2)
    assert {'a','b','ba','ab'}<=R2 and E2==E and U2>=p*q
    fill={w[::-1] for w in Qset if w.startswith('b'*t)}
    regular={w[::-1] for w in P}-fill
    for w in regular:
        assert set(range(2,M))<=set(J2[w]) and G2(J2[w])<=p**(2*M+1)
    bound=sum(mu(w)*p**(-tail2[w])*G2(J2[w]) for w in C2)/U2
    assert bound/p**K<=n*(p**(10*t+1)+2*p**(2*t))/(p*q)
    for fun in [lambda j:Q(1),lambda j:Q(j+1),lambda j:Q(1,1+j*j),lambda j:Q(3)**j]:
        for C0,tail0,J0,G0,U0 in [(C,tail,J,G,U),(C2,tail2,J2,G2,U2)]:
            v=sum(mu(w)*fun(tail0[w])*G0(J0[w])/sum(p**i*fun(i) for i in J0[w]) for w in C0)/U0
            assert v<=delta
            if C0 is C: assert v==fw
            else: assert v<=bound
    print(t,n,K,float(n*fw/p**K),float(n*bound/p**K),flush=True)

if __name__=='__main__':
    import sys
    for t in range(4,int(sys.argv[1])+1 if len(sys.argv)>1 else 9): check(t)
