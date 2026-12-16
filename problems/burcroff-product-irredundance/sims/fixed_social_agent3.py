"""Exact replay of support-paired fixed-social construction; stdlib only."""
from functools import lru_cache

@lru_cache(None)
def downsets(d):
    if d == 0:
        return (0,1)
    half=1<<(d-1)
    prev=downsets(d-1)
    return tuple(a|(b<<half) for a in prev for b in prev if b&a==b)

def admissible(F,d):
    D=1<<d
    return not any((F>>x&1) and (F>>(D-1-x)&1) for x in range(D))

def support(word):
    return sum((x!=0)<<i for i,x in enumerate(word))

def adjacent(x,y):
    return all(a!=b for a,b in zip(x,y))

def construction(F,d,sink=0):
    D=1<<d; full=D-1
    U=[x for x in range(D) if not(F>>x&1) and not(F>>(full^x)&1)]
    S={}; P={}
    for x in U:
        v=1+((x>>sink)&1)
        S[x]=tuple(0 if not(x>>i&1) else 1 if i==sink else v for i in range(d))
        y=full^x
        P[x]=tuple(0 if not(y>>i&1) else (2 if y==1<<sink else 1) if i==sink else v for i in range(d))
    return U,S,P

def check(F,d,U,S,P,removed=()):
    D=1<<d; full=D-1; U=[x for x in U if x not in removed]
    centers=[S[x] for x in U]; witnesses=[P[x] for x in U]
    assert len(set(centers))==len(U)==len(set(witnesses))
    assert not set(centers)&set(witnesses)
    lonely_supports=[x for x in range(D) if F>>x&1]
    assert all(not F>>support(w)&1 for w in centers+witnesses)
    assert all((support(w)|a)!=full for w in centers+witnesses for a in lonely_supports)
    assert all(any(adjacent(s,t) for t in centers) for s in centers)
    assert all(adjacent(s,p)==(i==j) for i,s in enumerate(centers) for j,p in enumerate(witnesses))

def replay():
    total=odd=anti=0
    for d in range(2,6):
        D=1<<d; full=D-1; cases=oc=ac=0
        for F in downsets(d):
            if not F or not admissible(F,d) or F.bit_count()==D//2: continue
            U,S,P=construction(F,d)
            assert len(U)==D-2*F.bit_count()
            check(F,d,U,S,P)
            cases+=1
            E=next(((x,i) for x in U for i in range(d) if not(x>>i&1) and x|(1<<i) in U),None)
            if E is not None:
                x,i=E; j=next(j for j in range(d) if j!=i)
                U,S,P=construction(F,d,j)
                check(F,d,U,S,P,(x,)); oc+=1
            else:
                assert not any(a!=b and a&b==a for a in U for b in U)
                ac+=1
        print(d,cases,oc,ac);total+=cases;odd+=oc;anti+=ac
    print('TOTAL even',total,'odd',odd,'antichain',anti)
    S=[tuple(map(int,s)) for s in ['000','100','010','210','101','211','121','221']]
    P=[tuple(map(int,s)) for s in ['111','011','201','001','220','120','200','110']]
    for d in range(3,8):
        assert len(S)==1<<d
        assert not set(S)&set(P)
        assert all(sum(adjacent(s,t) for t in S)>=2 for s in S)
        assert all(adjacent(s,p)==(i==j) for i,s in enumerate(S) for j,p in enumerate(P))
        S=[s+(a,) for s in S for a in (0,1)]
        P=[p+(1-a,) for p in P for a in (0,1)]
    print('all-social bases and lifts d=3..7 PASS')
    d=4; D=1<<d
    W=lambda F: sum(4**(d-a.bit_count())*3**a.bit_count() for a in range(D) if F>>a&1)
    Fs=[F for F in downsets(d) if admissible(F,d) and F.bit_count()==6]
    mx=max(map(W,Fs));opts=[F for F in Fs if W(F)==mx]
    assert mx==1168 and len(opts)==6
    assert all(all(a.bit_count()==2 for a in construction(F,d)[0]) for F in opts)
    print('odd obstruction t=3: W=',mx,'optimizers=',len(opts),'all U antichains')

if __name__=='__main__': replay()
