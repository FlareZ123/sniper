"""Exact diagnostic for the Agent6 chordal-bipartite reduction. Python 3.10+."""
import math,random

def build(h):
    r=2
    while math.comb(2*r,r)<4*h+4: r+=1
    d=2*r+1;m=1<<d;ones=m-1
    W=[w for w in range(1,ones) if w.bit_count()>=r+1]
    C=set(W[h:])
    AL={w for w in range(1,ones) if w.bit_count()%2};AR=set(range(1,ones))-AL
    CL=sorted(AL&C);CR=sorted(AR&C)
    assert len(CL)+len(CR)==m//2-1-h and min(len(CL),len(CR))>=h
    HL=sorted(AL-C)[:h];HR=sorted(AR-C)[:h]
    IL=sorted(AL-C-set(HL));IR=sorted(AR-C-set(HR))
    assert len(IL)==len(CR) and len(IR)==len(CL)
    T={ones^x for x in (1,2,4,ones^7)}
    pairs=[(w,ones^w) for w in range(1,m//2) if w not in T and ones^w not in T]
    FR=T|{w for pair in pairs[:m//4-3] for w in pair}
    FL=set(range(1,m))-FR
    assert len(FR)==m//2-2 and len(FL)==m//2+1
    assert len(AL)==len(AR)==m//2-1
    return d,m,C,AL,AR,CL,CR,HL,HR,IL,IR,FL,FR

def inter(a,b):
    assert len(a)==len(b)
    return [v for x,y in zip(a,b) for v in (x,y)]

def coordinates(data):
    d,m,C,AL,AR,CL,CR,HL,HR,IL,IR,FL,FR=data
    for j in range(d):
        bit=1<<j
        cl=[w for w in CL if w&bit];cr=[w for w in CR if w&bit]
        nl=sorted(w for w in AL-C if w&bit);nr=sorted(w for w in AR-C if w&bit)
        assert len(cl)>=len(nr) and len(cr)>=len(nl)+1
        rc,lc=cr[len(nl):],cl[len(nr):]
        assert len(rc)==len(lc)+1
        pa=inter(nr,cl[:len(nr)])+inter(cr[:len(nl)],nl)+inter(rc[:-1],lc)+rc[-1:]
        pf=inter(sorted(w for w in FR if w&bit),sorted(w for w in FL if w&bit))
        assert len(pa)==len(set(pa))==m//2-1 and set(pa)=={w for w in AL|AR if w&bit}
        assert len(pf)==len(set(pf))==m//2 and set(pf)=={w for w in FL|FR if w&bit}
        assert pa[0] in AR and pa[-1] in AR and pf[0] in FR
        assert all((u in AL)!=(v in AL) and (u in C or v in C) for u,v in zip(pa,pa[1:]))
        assert all((u in FL)!=(v in FL) for u,v in zip(pf,pf[1:]))
        yield pa,pf

def oracle(H,h):
    E={(('L',i),('R',j)) for i,j in H}
    E|={(y,x) for x,y in list(E)}
    V=[(s,i) for s in ('L','R') for i in range(h)]
    def dfs(p,left):
        if not left:return p
        for v in sorted(left):
            if (p[-1],v) in E:
                q=dfs(p+[v],left-{v})
                if q:return q
    for v in V[:h]:
        q=dfs([v],set(V)-{v})
        if q:return q

def check(H,h,hpath):
    data=build(h)
    d,m,C,AL,AR,CL,CR,HL,HR,IL,IR,FL,FR=data
    z=('z',m-1);l1=('l',1);l0=('l',0)
    A=lambda xs:[('A',x) for x in xs]
    F=lambda xs:[('F',x) for x in xs]
    def side(v):
        g,w=v
        return (w in AL) if g=='A' else (w in FL) if g=='F' else g=='z'
    Hedges={frozenset((('A',HL[i]),('A',HR[j]))) for i,j in H}
    def edge(v,w):
        if side(v)==side(w):return False
        if z in (v,w):return True
        if v[0]!=w[0]:return False
        if v[0]=='F':return True
        if v[0]=='A':return v[1] in C or w[1] in C or frozenset((v,w)) in Hedges
        return False
    paths=[A(pa)+[z]+F(pf) for pa,pf in coordinates(data)]
    q1=[l1,z]+A(inter(IR,CL)+inter(CR,IL))
    q2=A(inter(HR,CL[:h])+inter(CR[:h],HL))
    allv=A(sorted(AL|AR))+F(sorted(FL|FR))+[z,l1,l0]
    assert len(allv)==len(set(allv))==2*m
    def verify(P,covered=False,sat=False):
        V=set(allv)-({l0} if covered else set())
        sig={v:0 for v in V}
        assert len(P)==len({frozenset(p) for p in P})==d+(1 if sat else 2)
        for j,p in enumerate(P):
            assert len(p)==len(set(p)) and set(p)<=V
            assert all(edge(u,v) for u,v in zip(p,p[1:]))
            if sat:assert len(p)==m
            for v in p:sig[v]|=1<<j
        assert len(set(sig.values()))==len(V)
        if covered:assert all(sig.values())
    for cov in (False,True):verify(paths+[q1,q2],cov)
    if hpath is not None:
        assert hpath[0][0]=='L' and hpath[-1][0]=='R'
        hp=[HL[i] if s=='L' else HR[i] for s,i in hpath]
        p0=[l1,z]+A(inter(IR,CL)+list(reversed(hp))+inter(CR,IL))
        for cov in (False,True):verify([p0]+paths,cov,True)

if __name__=='__main__':
    for h in range(1,151):list(coordinates(build(h)))
    rng=random.Random(1359);yes=0
    for h in range(1,6):
        for _ in range(30):
            H={(i,j) for i in range(h) for j in range(h) if rng.random()<.55}
            q=oracle(H,h);check(H,h,q);yes+=q is not None
    assert yes==79
    print('PASS: 150 parameter values; 150 inputs, 79 yes/71 no; 300 gap-one and 158 yes certificates')
