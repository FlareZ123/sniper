"""Exact standard-library certificate for the true-twin switch and rooted profile gluing."""
from collections import defaultdict
from functools import lru_cache

D=((0,1),(0,3),(0,4),(1,2),(2,3),(3,4))
DD=D+((1,5),(0,5),(2,5))
ROOT=4

def bits(x):
    while x:
        v=x&-x;yield v.bit_length()-1;x^=v

def graph(n,edges):
    a=[0]*n
    for u,v in edges:a[u]|=1<<v;a[v]|=1<<u
    return a

def forts(a):
    M=(1<<len(a))-1
    f=[]
    for F in range(1,M+1):
        if any((a[u]&F).bit_count()==1 for u in bits(M^F)):continue
        C=F&-F
        while True:
            E=C
            for u in bits(C):E|=a[u]&F
            if E==C:break
            C=E
        if C==F:f.append(F)
    return f

def closure_function(a):
    M=(1<<len(a))-1
    @lru_cache(None)
    def closure(B):
        while True:
            W=M^B;todo=W;add=0
            while todo:
                C=todo&-todo
                while True:
                    E=C
                    for u in bits(C):E|=a[u]&W
                    if E==C:break
                    C=E
                todo^=C
                for u in bits(B):
                    K=a[u]&C
                    if K and not K&(K-1):add|=K
            if not add:return B
            B|=add
    return closure

def profile(a,r):
    f=forts(a);M=(1<<len(a))-1;rb=1<<r;cl=closure_function(a)
    p={}
    for S in range(M+1):
        if S&rb:continue
        P=all(any(F&S==1<<s for F in f) for s in bits(S))
        Q=all(any(F&S==1<<s and not F&rb for F in f) for s in bits(S))
        R=any(F&rb and not F&S for F in f)
        assert P==all(not cl(S^1<<s)&1<<s for s in bits(S))
        assert Q==all(not cl((S^1<<s)|rb)&1<<s for s in bits(S))
        assert R==bool(not cl(S)&rb)
        p[S]=(P,Q,R)
    out={}
    for name,I in [('P',(0,)),('Q',(1,)),('PF',(0,2)),('QF',(1,2))]:
        fam={S for S,v in p.items() if all(v[i] for i in I)}
        d=defaultdict(list)
        for S in fam:
            if all(S|1<<j not in fam for j in bits(M^rb^S)):
                d[p[S][1:]].append(S)
        out[name]={k:sorted(v) for k,v in d.items()}
    return p,out

def sizes(out):
    return {f:{k:min(S.bit_count() for S in vals) for k,vals in d.items()} for f,d in out.items()}

def arm(m):
    e=[(i,j) for i in range(1,m+1) for j in range(i+1,m+1)]
    for i in range(1,m+1):
        u=m+2*i-1;v=u+1
        e.extend(((u,v),(0,u),(0,v),(i,u),(i,v)))
    return graph(3*m+1,e)

def wedge(A,r,B,s):
    d={s:r};d.update({v:len(A)+i for i,v in enumerate(v for v in range(len(B)) if v!=s)})
    E=[(u,v) for u,mask in enumerate(A) for v in bits(mask) if u<v]
    E.extend((d[u],d[v]) for u,mask in enumerate(B) for v in bits(mask) if u<v)
    return graph(len(A)+len(B)-1,E)

def lower(a):
    M=(1<<len(a))-1;cl=closure_function(a)
    @lru_cache(None)
    def irr(S):return all(not cl(S^1<<s)&1<<s for s in bits(S))
    return min(S.bit_count() for S in range(M+1) if irr(S) and all(not irr(S|1<<v) for v in bits(M^S)))

def main():
    a,b=graph(5,D),graph(6,DD)
    p,q=profile(a,ROOT);pp,qq=profile(b,ROOT)
    assert sizes(q)=={'P':{(False,False):2,(True,False):2},'Q':{(True,True):1,(True,False):2},'PF':{(True,True):1},'QF':{(True,True):1}}
    assert sizes(qq)=={'P':{(False,False):3,(True,False):3},'Q':{(True,True):2,(True,False):3},'PF':{(True,True):2,(False,True):2},'QF':{(True,True):2}}
    assert qq['PF'][(False,True)]==[12]
    print('switch connected forts',len(forts(a)),len(forts(b)))
    print('before full maximal profiles',q,'after',qq)
    for m in (2,3,4):
        h=arm(m);p,pr=profile(h,0)
        assert sizes(pr)=={'P':{(False,False):2*m},'Q':{(True,True):2*m-1},'PF':{(True,True):2*m-1,(False,True):m},'QF':{(True,True):2*m-1}}
        for S,observed in p.items():
            v=[((S>>(m+2*i-1))&3).bit_count() for i in range(1,m+1)]
            t=[(S>>i)&1 for i in range(1,m+1)]
            full=sum(a==2 and b==1 for a,b in zip(v,t));U=any(a<=1 and b==0 for a,b in zip(v,t))
            assert observed==(full==0 or (full==1 and U),full==0 and U,not any(v) or (full==0 and U))
        print('H_m',m,'rooted profile PASS')
    for m in (2,3):
        h=arm(m);g=wedge(h,0,a,ROOT);gg=wedge(h,0,b,ROOT)
        z,zp=lower(g),lower(gg)
        print('direct full closure',len(g),len(gg),z,zp,flush=True)
        assert (z,zp)==(2*m+1,m+2)
    print('PASS: all switch profiles, arm diagnostics and direct small glued graphs')

if __name__=='__main__':main()
