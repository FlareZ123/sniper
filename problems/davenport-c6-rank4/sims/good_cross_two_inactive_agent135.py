"""Literal certificate checker: no two good-cross masses may vanish.

Agent135, 14 December 2026. Standard library only. This checks stored integer
annihilators and complete affine proof trees; it does not search for ranks or
extrapolate a finite prime census. Run with the adjacent JSON packet.

The affine reduction routines adapt Agent113's AlignedPoolBranch113.py,
blob e20eab190d209c196cc766aa69a91e4af3734008. Mathematical reductions and
the exact role of prior results are in good-cross-two-inactive-agent135.md.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import comb, gcd, lcm
from pathlib import Path
import json

E=(4,5,8,12)
U=tuple(g for g in range(4,16) if g not in E)
def hit(w,g): return (w&g).bit_count()%2
def factors(n):
    n=abs(n); out=set(); k=2
    while k*k<=n:
        if n%k==0:
            out.add(k)
            while n%k==0:n//=k
        k+=1
    if n>1:out.add(n)
    return out
def kraw(n,j,k):
    return sum((-1)**h*comb(k,h)*comb(n-k,j-h)
               for h in range(max(0,j-(n-k)),min(j,k)+1))
def mul(xs):
    out=1
    for x in xs:out*=x
    return out

def descriptor(key):
    geom,D,c,side=key
    t0,t1=(4,8) if geom==0 else (8,12)
    if c==-1:
        p0,p1=(5,12) if geom==0 else (4,5)
        groups=((t0,1,(0,1)),(t1,1,(-2,-1)),(p0,3,(1,0)),(p1,3,(1,0)))
        return groups,2,((0,1),(2,1),(1,1))
    P=(17 if geom==0 else 9)-D
    if c==0:
        groups=((t0,1,(0,1)),(t1,1,(1,-1)),(D,2,(1,0)),(D,1,(-2,0)),(P,3,(1,0)))
        return groups,2,((0,1),(1,-1))
    if side==0:
        groups=((t0,1,(0,0,1)),(t1,1,(1,0,-1)),(D,2*c,(0,1,0)),
                (D,1,(2*c-2,-2*c,0)),(P,3,(1,0,0)))
        forbidden=((0,1,0),(-1,1,0),(0,0,1),(1,0,-1),(2*c-2,1-2*c,0))
    else:
        groups=((t0,1,(0,0,1)),(t1,1,(0,1,-1)),(P,2*c,(0,1,0)),
                (P,1,(0,1,0)),(D,2,(1,0,0)),(D,1,(2*c,-2*c-2,0)))
        forbidden=((0,1,0),(-1,1,0),(0,0,1),(0,1,-1),(2*c+1,-2*c-2,0))
    return groups,c+1,forbidden

@lru_cache(None)
def rows(key):
    groups,C,_=descriptor(key); ns=[n for t,n,a in groups]; out=[]
    total=tuple(sum(n*a[j] for t,n,a in groups) for j in range(len(groups[0][2])))
    assert total==(2*C,)+(0,)*(len(total)-1)
    for k in product(*(range(n+1) for n in ns)):
        if k>tuple(n-i for n,i in zip(ns,k)):continue
        S=tuple(sum(i*a[j] for i,(t,n,a) in zip(k,groups)) for j in range(len(total)))
        out.append((k,tuple((S[0]-2*h,)+S[1:] for h in range(1,C))))
    return tuple(out)

@lru_cache(None)
def matrix(key,Q):
    groups,C,_=descriptor(key); ns=[n for t,n,a in groups]; ts=[t for t,n,a in groups]
    assert len(set(Q))==len(Q) and set(Q)<=set(U)
    r=len(Q); G=tuple(sum(hit(w,g)*(1-2*(g in Q)) for g in U) for w in range(16))
    assert 0<=r<=4 and min(G)>=0
    cols=tuple(j for j in product(*(range(n+1) for n in ns))
               if sum(j)%2==r%2 and any(G[w]+sum(n-v if hit(w,t) else v
               for n,v,t in zip(ns,j,ts))<=4-r for w in range(16)))
    return tuple(tuple(mul(kraw(n,jj,kk) for n,jj,kk in zip(ns,j,k))
                       for j in cols) for k,_ in rows(key))

def rref(forms,p=0):
    if not forms:return (),set()
    exc=set(); bas={}; d=len(forms[0]); order=list(range(1,d))+[0]
    for form in forms:
        v=list(map(F,form)) if not p else [x%p for x in form]
        for j in order:
            if not v[j]:continue
            if j in bas:
                a=v[j];w=bas[j]
                v=[x-a*y for x,y in zip(v,w)] if not p else [(x-a*y)%p for x,y in zip(v,w)]
            else:
                a=v[j]
                if not p:
                    exc|=factors(a.numerator)|factors(a.denominator);v=[x/a for x in v]
                else:
                    a=pow(a,-1,p);v=[x*a%p for x in v]
                for i,w in list(bas.items()):
                    a=w[j]
                    if a:bas[i]=[x-a*y for x,y in zip(w,v)] if not p else [(x-a*y)%p for x,y in zip(w,v)]
                bas[j]=v;break
    return tuple(tuple(bas[j]) for j in order if j in bas),exc

def reduce(f,R,p=0):
    v=list(map(F,f)) if not p else [x%p for x in f]
    for row in R:
        j=next(j for j in list(range(1,len(row)))+[0] if row[j])
        a=v[j]
        if a:v=[x-a*y for x,y in zip(v,row)] if not p else [(x-a*y)%p for x,y in zip(v,row)]
    return tuple(v)

def canonical(f,p,exc):
    if p:
        a=next(x for x in f if x)
        return tuple(x*pow(a,-1,p)%p for x in f)
    D=lcm(*(x.denominator for x in f));v=[int(x*D) for x in f];g=gcd(*v)
    exc.update(factors(D)|factors(g));v=[x//g for x in v]
    a=next(x for x in v if x)
    return tuple(x if a>0 else -x for x in v)

def check_tree(data):
    key=(data.get('geom',0),data['D'],data['c'],data['side']);p=data['p']
    groups,C,forbidden=descriptor(key)
    assert data['ok'] and not data['leaves']
    if p:
        assert p>=7 and factors(p)=={p} and p>2*max(data['c'],1)
        assert 0<p-C<p and all(0<n<p for t,n,a in groups)
    certs={}
    for R,vi,Q,weights,rhs,branches in data['certs']:
        R=tuple(tuple(F(*x) for x in row) for row in R) if not p else tuple(map(tuple,R))
        assert R not in certs and vi==0
        certs[R]=(tuple(Q),tuple(map(tuple,weights)),rhs,tuple(map(tuple,branches)))
    exc=set();visited=set();used=set();void=0
    def visit(forms=()):
        nonlocal void
        R,ex=rref(forms,p);exc.update(ex)
        if R in visited:return
        visited.add(R)
        if any(row[0] and not any(row[1:]) for row in R) or any(not any(reduce(f,R,p)) for f in forbidden):
            void+=1;return
        assert R in certs,('unclosed affine leaf',key,p,R)
        used.add(R);Q,weights,rhs,claimed=certs[R];M=matrix(key,Q)
        assert len(dict(weights))==len(weights) and all(a for i,a in weights)
        assert all(0<=i<len(M) for i,a in weights)
        endpoint=sum(a for i,a in weights if i==0)
        lhs=[sum(a*M[i][j] for i,a in weights) for j in range(len(M[0]))]
        if p:assert all(x%p==0 for x in lhs) and endpoint%p==rhs%p!=0
        else:assert not any(lhs) and endpoint==rhs!=0
        if not p:exc.update(factors(rhs))
        branches=set()
        for i,a in weights:
            for f in rows(key)[i][1]:
                f=reduce(f,R,p);assert any(f),('unavailable row',key,p,R,i)
                if any(f[1:]):branches.add(canonical(f,p,exc))
                elif not p:exc.update(factors(f[0].numerator)|factors(f[0].denominator))
        assert branches==set(claimed)
        rr=tuple(canonical(row,p,exc) for row in R)
        for f in sorted(branches):visit(rr+(f,))
    visit()
    assert used==set(certs) and len(visited)==data['nodes']
    if not p:assert exc<=set(data['exceptions'])
    return len(visited),len(used),void

def profile_checks(packet):
    gaps_checked=0
    for index,cap,Q0,records,want in packet['pure_profiles']:
        lhs=defaultdict(int);rhs=defaultdict(int)
        for v,d,a,e in records:
            assert all(-c<=t<=c+1 for t,c in zip(d,cap))
            Q=set(Q0)^set(g for g in U if hit(v,g));assert sum(d)+len(Q)==3
            gaps=[sum(hit(w,g)*(1-2*(g in Q)) for g in U)+sum(hit(w,g)*(1-2*t) for g,t in zip(E,d)) for w in range(16)]
            gaps_checked+=16;assert min(gaps)==0;rhs[tuple(e)]+=a
            for w,G in enumerate(gaps):
                if G:continue
                z=tuple(1-t if hit(w,g) else t for g,t in zip(E,d));s=sum(z)
                assert all(-c<=t<=c+1 for t,c in zip(z,cap)) and s<=0 and z[1] in (0,1)
                if s<-1:continue
                ex=tuple(b+t for b,t in zip(e,z[1:]));assert ex[0]>=0
                if s==-1:lhs[v^w,0,ex]+=a
                else:
                    lhs[v^w,1,ex]+=a
                    for j in range(3):
                        if not z[j]:continue
                        f=(ex[0]-1,*ex[1:]) if j==1 else ex
                        assert f[0]>=0;lhs[v^w,2+j,f]+=a*z[j]
        assert not any(lhs.values())
        rhs={k:v for k,v in rhs.items() if v}
        expected=({(0,0,0):1,(1,1,0):1,(1,0,1):1,(1,0,0):-1,(0,1,0):-1,(0,0,1):-1}
                  if index==2 else {(1,1,0):1,(1,0,1):-1,(1,0,0):1,(0,1,1):-1,(0,0,2):1,(0,0,1):-1})
        assert rhs==expected=={tuple(e):a for e,a in want}
    for index,cap,j,Q0,records,want in packet['outlier_profiles']:
        lhs=defaultdict(int);rhs=defaultdict(int)
        for v,d,b,a,e in records:
            assert all(-c<=t<=c+1 for t,c in zip(d,cap)) and 0<=2+d[j]-b<=4
            Q=set(Q0)^set(g for g in U if hit(v,g));assert sum(d)+len(Q)==3
            gaps=[sum(hit(w,g)*(1-2*(g in Q)) for g in U)+sum(hit(w,g)*(1-2*t) for g,t in zip(E,d)) for w in range(16)]
            gaps_checked+=16;assert min(gaps)==0;rhs[tuple(e)]+=a
            for w,G in enumerate(gaps):
                if G:continue
                z=tuple(1-t if hit(w,g) else t for g,t in zip(E,d));s=sum(z);bp=b^hit(w,E[j])
                assert all(-c<=t<=c+1 for t,c in zip(z,cap)) and 0<=2+z[j]-bp<=4 and s<=0
                if s<-1:continue
                ex=tuple(u+t for u,t in zip(e,(*z[1:],bp)));assert ex[-1]>=0
                if s==-1:lhs[v^w,0,ex]+=a
                else:
                    lhs[v^w,1,ex]+=a
                    for h in range(3):lhs[v^w,2+h,ex]+=a*z[h]
                    if bp:lhs[v^w,5,tuple(u+t for u,t in zip(e,(*z[1:],0)))]+=a
        expected={
            2:{(0,0,0,0):1,(0,0,0,1):-1,(1,0,0,0):-1,(1,0,0,1):1},
            3:{(0,0,0,0):1,(0,0,0,1):-1,(0,0,1,0):-1,(0,0,1,1):1,(0,1,0,0):-1,(0,1,0,1):1},
            5:{(0,0,0,0):-1,(0,0,0,1):1,(0,0,1,0):-1,(0,0,1,1):1,(1,0,0,0):1,(1,0,0,1):-1},
        }[index]
        assert not any(lhs.values()) and {k:v for k,v in rhs.items() if v}=={tuple(e):a for e,a in want}==expected
    assert gaps_checked==448
    return gaps_checked

def interval_check():
    count=0
    for c in range(7,15):
        for p in range(2*c+1,6*c+1):
            for d in range(1,p):
                if d==p-1 or gcd(d,p)!=1:continue
                assert sum(1<=d*x%p<=p-c-1 for x in range(1,c+1))>=3
                count+=1
    assert count==8700
    return count

def main():
    assert __debug__
    packet=json.loads(Path(__file__).with_suffix('.json').read_text())
    expected={(g,0,-1,0) for g in (0,1)}|{(0,d,0,0) for d in (5,12)}|{(1,d,0,0) for d in (4,5)}
    expected|={(0,d,c,s) for d in (5,12) for c in range(2,7) for s in (0,1)}
    expected|={(1,5,c,s) for c in range(2,7) for s in (0,1)}
    def key(d):return d.get('geom',0),d['D'],d['c'],d['side']
    rats={key(d):d for d in packet['rational']};mods={(key(d),d['p']):d for d in packet['modular']}
    assert set(rats)==expected and len(rats)==len(packet['rational'])==36
    needed={(k,p) for k,d in rats.items() for p in d['exceptions'] if p>=7 and p>2*max(k[2],1)}
    assert set(mods)==needed and len(mods)==len(packet['modular'])
    rn=rd=mn=md=void=0
    for d in rats.values():
        n,c,v=check_tree(d);rn+=n;rd+=c;void+=v
    for d in mods.values():
        n,c,v=check_tree(d);mn+=n;md+=c;void+=v
    print('PASS:',len(rats),'rational trees,',rn,'nodes,',rd,'integer duals;',len(mods),
          'exceptional-field trees,',mn,'nodes,',md,'modular duals;',void,'void leaves;',
          interval_check(),'finite interval cases;',profile_checks(packet),'weakened-profile gaps')

if __name__=='__main__':main()
