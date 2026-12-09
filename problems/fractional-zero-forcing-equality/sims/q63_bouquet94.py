"""Exact replay of 35 rooted A94 bouquet classes. Python standard library only."""
import itertools as it
import json
from fractions import Fraction as F
from collections import Counter
from pathlib import Path

D=((0,1),(0,2),(0,3),(0,5),(3,4),(3,5))
P=((0,1),(0,2),(0,5),(1,3),(2,4),(4,5))
PAR=32

def variants():
    n=6
    for u in range(n):yield n,D,P,PAR,u,['core',u]
    for j,(a,b) in enumerate(P):
        for left,right in it.product([1,2,3],repeat=2):
            if (left+right)%2!=(PAR>>j&1):continue
            d=list(D);p=list(P[:j]+P[j+1:]);bits=[PAR>>k&1 for k in range(len(P)) if k!=j]
            for i,L in [(a,left),(b,right)]:
                if L==1:d.append((i,n))
                else:p.append((i,n));bits.append(L&1)
            yield n+1,tuple(d),tuple(p),sum(x<<k for k,x in enumerate(bits)),n,['split',j,left,right]

def profile(n,d,p,u):
    adj=[0]*(n+len(p))
    for a,b in list(d)+[(a,n+j) for j,(a,b) in enumerate(p)]+[(b,n+j) for j,(a,b) in enumerate(p)]:
        adj[a]|=1<<b;adj[b]|=1<<a
    N=len(adj);full=(1<<N)-1;ret=[]
    for seeded,allow in ((True,False),(True,True),(False,False),(False,True)):
        for k in range(N):
            for S in it.combinations([v for v in range(N) if v!=u],k):
                blue=sum(1<<v for v in S)|(1<<u if seeded else 0)
                while True:
                    new=blue
                    for v in range(N):
                        if blue>>v&1 and (v!=u or allow):
                            w=adj[v]&~blue
                            if w and w&(w-1)==0:new|=w
                    if new==blue:break
                    blue=new
                if blue==full:break
            else:continue
            ret.append(k);break
        else:raise AssertionError('no forcing set')
    return tuple(ret)

def signatures(n,d,p,u):
    N=[0]*n;J=[0]*n
    for a,b in d:N[a]|=1<<b;N[b]|=1<<a
    for j,(a,b) in enumerate(p):J[a]|=1<<j;J[b]|=1<<j
    for c in range(1<<n):
        must=0
        for i in range(n):
            if c>>i&1:must|=J[i]
        free=((1<<len(p))-1)^must;r=free
        while True:
            h=r|must
            if (c or h) and all(i==u or c>>i&1 or (N[i]&c).bit_count()+(J[i]&h).bit_count()!=1 for i in range(n)):
                count=(N[u]&c).bit_count()+(J[u]&h).bit_count()
                t=4 if c>>u&1 else 1+min(2,count)
                C=[c>>i&1 for i in range(n)];H=[h>>j&1 for j in range(len(p))]
                col=C+H+[H[j]-C[a] for j,(a,b) in enumerate(p)]+[H[j]-C[b] for j,(a,b) in enumerate(p)]
                yield c,h,t,col
            if r==0:break
            r=(r-1)&free

def disjoint(p,par,s,t):
    c,h,_,_=s;d,k,_,_=t
    if c&d:return False
    for j,(a,b) in enumerate(p):
        if (h&k)>>j&1:
            if not ((c|d)>>a&1 and (c|d)>>b&1):return False
            if (((c>>a)^(c>>b))&1)!=(par>>j&1):return False
    return True

def dual(rhs,pairs):
    y={int(i):F(v) for i,v in pairs}
    assert len(y)==len(pairs) and all(0<=i<len(rhs) and v>=0 for i,v in y.items())
    return sum(rhs[i]*v for i,v in y.items()),lambda a:sum(a[i]*v for i,v in y.items())

def q2(s):return 0 if s[2]==4 else 1 if s[2]==2 else 2

def ob2(s):return q2(s)+int(s[2]==4)

def upper(rhs,S,cert,obj,bound):
    cost,dot=dual(rhs,cert)
    assert cost<=bound and all(dot(s[3])>=obj(s) for s in S)

def exclude(rhs,S,p,par,cert):
    steps=0
    for i,rec in enumerate(cert):
        if rec[0]=='u':
            assert i==len(cert)-1
            cost,dot=dual(rhs,rec[1]);assert cost<5 and all(dot(s[3])>=ob2(s) for s in S)
            return steps
        cmd,j,lam,y=rec;assert cmd=='s' and 0<=j<len(p);lam=F(lam)
        cost,dot=dual(rhs,y);assert 5*lam-cost>=2
        assert all(lam*ob2(s)-dot(s[3])<=((s[1]>>j)&1) for s in S)
        a,b=p[j];odd=par>>j&1
        S=[s for s in S if not(s[1]>>j&1) or (((s[0]>>a)^(s[0]>>b))&1)==odd];steps+=1
    raise AssertionError('missing final certificate')

def main():
    data=json.loads(Path(__file__).with_name('q63_bouquet94.json').read_text());v=list(variants())
    assert len(v)==len(data)==35
    stat=Counter()
    for (n,d,p,par,u,lab),rec in zip(v,data):
        assert lab==rec[0];tag=rec[1];pr=profile(n,d,p,u);S=list(signatures(n,d,p,u));rhs=[1]*n+[2]*len(p)+[1]*(2*len(p))
        stat[tag]+=1
        if tag=='P':
            assert pr==(3,2,3,3)
            assert any(disjoint(p,par,s,t) for s in S if s[2]==2 for t in S if t[2] in (1,3))
        elif tag in ('A','B'):
            assert pr==((2,2,3,3) if tag=='A' else (3,2,3,3))
            upper(rhs,S,rec[2],q2,4)
            stat['saturation_steps']+=exclude(rhs,S,p,par,rec[3])
        else:
            assert tag=='C' and pr==(4,3,4,3)
            upper(rhs,S,rec[2],q2,6);upper(rhs,S,rec[3],ob2,6)
    assert stat==Counter(A=1,B=20,C=10,P=4,saturation_steps=33),stat
    print('PASS',dict(stat))
if __name__=='__main__':main()
