"""Exact diagnostics of the two separator adjunction theorems (not proof premises)."""
from fractions import Fraction as Q
from itertools import combinations
from math import prod
from random import Random
try:
    from common_color_merge_agent49 import mass
except ImportError:
    from merge_general import mass


def minima(types, req, allowed=None):
    inds = [j for j,(s,w) in enumerate(types) if w and s&req and (allowed is None or j in allowed)]
    for k in range(req.bit_count()+1):
        for T in combinations(inds,k):
            once=multi=0
            for j in T:
                s=types[j][0]&req; multi|=once&s; once|=s
            if once==req and all(types[j][0]&req&~multi for j in T):
                yield frozenset(T)


def marked_bound(n,types,d,marks,e):
    F=mass(n,types,d)
    if not F:return False
    new=types.copy()
    for j in marks:
        s,v=new[j];new[j]=(s|(1<<n),v)
    if e:new.append((1<<n,e))
    W=mass(n+1,new,d)
    x=Q(types[0][1],d);ee=Q(e,d);ys=[Q(types[j][1],d) for j in marks if j!=0]
    P=prod(1-y for y in ys)
    b=max([(1-x-ee)*P]+[(1-ee)*P*(1-x)/(1-x*y) for y in ys+[Q(0)]])
    assert (F-W)/F<=b,(types,marks,e,F,W,b)
    return True


def marked_trials(cases=1500):
    rng=Random(491208);ct=nontrivial=0
    for _ in range(cases):
        n=rng.randrange(2,8);k=rng.randrange(2,n+1);d=rng.randrange(3,14);x=rng.randrange(1,d)
        sides=[1<<i for i in range(k)]
        for i in range(k,n):sides[rng.randrange(k)]|=1<<i
        z=0
        for s in sides:
            cand=[i for i in range(n) if s>>i&1]
            z|=sum(1<<i for i in rng.sample(cand,rng.randrange(1,len(cand)+1)))
        rem=[d-(x if z>>i&1 else 0) for i in range(n)];raw=[(z,x)];marks=[0];budget=d-x
        for s in sides:
            cand=[i for i in range(n) if s>>i&1]
            if budget and rng.random()<.85:
                mm=rng.sample(cand,rng.randrange(1,len(cand)+1));v=rng.randrange(1,min(budget,min(rem[i] for i in mm))+1)
                marks.append(len(raw));raw.append((sum(1<<i for i in mm),v));budget-=v
                for i in mm:rem[i]-=v
            for j in range(rng.randrange(0,4)):
                live=[i for i in cand if rem[i]]
                if not live:break
                mm=rng.sample(live,rng.randrange(1,len(live)+1));v=rng.randrange(1,min(rem[i] for i in mm)+1)
                raw.append((sum(1<<i for i in mm),v))
                for i in mm:rem[i]-=v
        for i,v in enumerate(rem):
            v=rng.randrange(v+1) if rng.random()<.25 else v
            if v:raw.append((1<<i,v))
        e=rng.randrange(budget+1)
        if marked_bound(n,raw,d,marks,e):
            ct+=1;nontrivial+=len(marks)>=3
    print('PASS marked separator',ct,'>=2 other marks',nontrivial)


def unmarked_charges(n,types,d,sides,marks,e):
    full=(1<<n)-1;cs=types[0][0];x=Q(types[0][1],d)
    Wt=[Q(w,d) for _,w in types]
    weight=lambda T:prod(Wt[j] for j in T)
    def cover(T):
        u=0
        for j in T:u|=types[j][0]
        return u
    def minimal(T,req):
        return cover(T)&req==req and all(cover(T-{j})&req!=req for j in T)
    def swap(U,a,req):
        V=U|{a}
        for j in sorted(U):
            if cover(V-{j})&req==req:V=V-{j}
        assert a in V and minimal(V,req)
        return V
    assert len(sides)==len(marks)<=3
    assert sum(sides)==full and sum(s.bit_count() for s in sides)==n
    bridges={};loc={j:i for i,j in enumerate(marks) if j is not None};markset=frozenset(loc)
    for i,s in enumerate(sides):
        a=marks[i];R=s&cs
        if a is None:continue
        assert R.bit_count()==1
        assert types[a][0]&~s==0
        if not (types[a][0]&R):
            br=[j for j,(v,w) in enumerate(types) if j!=0 and j!=a and w and v&R and v&types[a][0]]
            assert len(br)<=1
            if br:bridges[a]=br[0]
    for j,(s,w) in enumerate(types):
        if j:assert any(s&side==s for side in sides)
    b={a:Wt[a]/(1-Wt[a]/2) for a in markset};sl={a:Wt[a]*b[a]/2 for a in markset}
    old=list(minima(types,full));oldset=set(old);F=sum(map(weight,old))
    if not F:return None
    t=sum(Wt[a] for a in markset)+Q(e,d);assert t<=1
    loss=Q(0);budget={};specs=conf1=conf2=0
    for T in old:
        if T&markset:continue
        bad=[a for a in markset if any(cover((T|{a})-{j})&full==full for j in T)]
        loss+=weight(T)*(1-t+sum(Wt[a] for a in bad))
        U=[];V={};special=None;conf=set()
        for i,s in enumerate(sides):
            Ui=frozenset(j for j in T if j and types[j][0]&s);U.append(Ui)
            a=marks[i]
            if a not in bad:continue
            req=s&~cs if 0 in T else s
            if any(cover((Ui|{a})-{j})&req==req for j in Ui):
                V[a]=swap(Ui,a,req)
            else:
                assert 0 in T and cover(T-{0}|{a})&full==full
                assert special is None
                special=a;V[a]=Ui|{a}
        if special is not None:
            specs+=1
            for a in bad:
                if a==special:continue
                R=sides[loc[a]]&cs
                if cover(U[loc[a]])&R==R and cover(V[a])&R!=R:
                    assert bridges[a] in U[loc[a]]-V[a]
                    conf.add(a)
            conf1+=len(conf)==1;conf2+=len(conf)==2
        G=Q(0)
        for k in range(len(bad)+1):
            for S0 in combinations(bad,k):
                S=frozenset(S0)
                if special in S and S&conf:continue
                O=frozenset().union(*(V[a] if a in S else U[i] for i,a in enumerate(marks)))
                if 0 in T and cover(O)&cs!=cs:O|={0}
                assert O in oldset and O&markset==S,(T,O,S,types)
                mult=Q(1)
                for a in S:
                    coef=b[a]
                    if 0 in O and 0 in T and a in bridges and bridges[a] in U[loc[a]]-V[a]:coef+=sl[a]/Wt[bridges[a]]
                    if a==special:coef+=sl[a]/x
                    mult*=coef
                G+=mult;budget[O]=budget.get(O,Q(0))+mult*weight(T)
        assert G>=prod(1+b[a] for a in bad),(T,bad,special,conf,G)
    for O,v in budget.items():assert v<=weight(O),(types,marks,O,v,weight(O))
    new=types.copy()
    for a in markset:
        s,w=new[a];new[a]=(s|1<<n,w)
    if e:new.append((1<<n,e))
    W=mass(n+1,new,d);assert loss==F-W
    M=max((1-t+sum(Wt[a] for a in S))/prod(1+b[a] for a in S) for k in range(len(markset)+1) for S in combinations(markset,k))
    assert loss<=M*F
    return specs,conf1,conf2


def unmarked_trials(cases=1200):
    rng=Random(491209);ct=specs=conf1=conf2=0
    for _ in range(cases):
        k=rng.randrange(1,4);n=rng.randrange(k,8);d=rng.randrange(3,13);x=rng.randrange(1,d)
        sides=[1<<i for i in range(k)]
        for i in range(k,n):sides[rng.randrange(k)]|=1<<i
        rem=[d-(x if i<k else 0) for i in range(n)];raw=[((1<<k)-1,x)];marks=[];budget=d
        for i,s in enumerate(sides):
            cand=[j for j in range(n) if s>>j&1]
            mm=[]
            if budget and rng.random()<.9:
                mm=rng.sample(cand,rng.randrange(1,len(cand)+1));v=rng.randrange(1,min(budget,min(rem[j] for j in mm))+1)
                marks.append(len(raw));raw.append((sum(1<<j for j in mm),v));budget-=v
                for j in mm:rem[j]-=v
            else:marks.append(None)
            bridge=False
            for j in range(rng.randrange(0,4)):
                live=[j for j in cand if rem[j]]
                if not live:break
                u=rng.sample(live,rng.randrange(1,len(live)+1));v=rng.randrange(1,min(rem[j] for j in u)+1)
                isbridge=(i not in mm and i in u and any(j in mm for j in u))
                if isbridge and bridge:continue
                bridge|=isbridge
                raw.append((sum(1<<j for j in u),v))
                for j in u:rem[j]-=v
        for i,v in enumerate(rem):
            v=rng.randrange(v+1) if rng.random()<.25 else v
            if v:raw.append((1<<i,v))
        e=rng.randrange(budget+1);r=unmarked_charges(n,raw,d,sides,marks,e)
        if r is not None:ct+=1;specs+=r[0];conf1+=r[1];conf2+=r[2]
    # Force the double conflict geometry: side 0 is c,a0; sides 1,2 have paths c,u,a.
    for d in range(3,8):
        for x in range(1,d):
            for y in range(1,min(d//3,d-x)+1):
                for z in range(1,min(d-x,d-y)+1):
                    raw=[(7,x),(1,y),(8,y),(16,y),(2|8,z),(4|16,z)]
                    for i in range(5):
                        p=d-sum(w for s,w in raw if s>>i&1)
                        if p:raw.append((1<<i,p))
                    r=unmarked_charges(5,raw,d,[1,2|8,4|16],[1,2,3],d-3*y)
                    assert r is not None and r[2]>0
                    ct+=1;specs+=r[0];conf1+=r[1];conf2+=r[2]
    print('PASS unmarked separator',ct,'special covers',specs,'single-conflict',conf1,'double-conflict',conf2)

if __name__=='__main__':
    import sys
    if len(sys.argv)==1 or sys.argv[1]=='marked':marked_trials()
    if len(sys.argv)==1 or sys.argv[1]=='unmarked':unmarked_trials()
