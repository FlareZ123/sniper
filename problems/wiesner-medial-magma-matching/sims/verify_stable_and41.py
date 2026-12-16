"""Exact scalar and small heavy-owner replay for A41 order-17 stable AND.
The C++ packing companion treats the p=4 and p=5 histogram cases.
"""
from functools import lru_cache
from itertools import product,combinations_with_replacement
from verify_stable_xor41 import C2,W,balanced,layer_lower,ov,Q,comps

def grid_test(n,m,b,k,weights):
    a=n-m;R=(n-1)//2;pop=[m-b,b,a-k,k];bits=[0,1,0,1];sizes=[m-b,b]
    cap=2*sum(w*C2(s)*(R-m if i<2 else R) for i,(w,s) in enumerate(zip(weights,pop)))
    low=sum((1 if i==j else 2)*balanced(pop[i],pop[j],weights[i],weights[j],sizes[bits[i]&bits[j]]) for i in range(4) for j in range(max(i,2),4))
    return low>cap
@lru_cache(None)
def group_dp(s,q,u,Pcap):
    pats=[]
    for cc in combinations_with_replacement(range(u+1),s):
        E=sum(cc);P=sum(cc[i]*(s-1-i) for i in range(s));L=sum(C2(x) for x in cc)
        if E<=s*u and P<=Pcap:pats.append((E,P,L))
    states={(0,0):0}
    for _ in range(q):
        nxt={}
        for (E,P),L in states.items():
            for e,p,l in pats:
                if E+e>s*u or P+p>Pcap:continue
                key=(E+e,P+p);nxt[key]=min(nxt.get(key,10**9),L+l)
        states=nxt
    return {P:L for (E,P),L in states.items() if E==s*u}
def aa_grid(a,p,b,k):
    def term(T,q):
        f,r=divmod(T,q);return (q-r)*W(a,a,1,1,f)+r*W(a,a,1,1,f+1)
    return (term(a*a-k*k,p)+term(k*k,b)+1)//2

def marked_heavy(k):
    p=6;a=10;R=8;u=a-k
    ncases=nodes=leaves=0
    D=[]
    for i in range(p):
        D.append([off[:i]+(a-sum(off),)+off[i:] for off in product(range(2),repeat=p-1)])
    for h in product(range(3),repeat=p):
        if sum(h)!=u or tuple(sorted(h[1:],reverse=True))!=h[1:]:continue
        ncases+=1;cap=R*C2(a)-aa_grid(a,p,1,k)-Q(h)-C2(k)
        dom=[[g for g in v if ov(g,h)<=2] for v in D]
        if any(not v for v in dom):continue
        lo=[0]*(p+1)
        for i in reversed(range(p)):lo[i]=lo[i+1]+min(map(Q,dom[i]))
        def rec(chosen,cost):
            nonlocal nodes,leaves
            nodes+=1;i=len(chosen)
            if cost+lo[i]>cap:return
            if i==p:leaves+=1;return
            for g in dom[i]:
                if all(ov(g,f)<=1 for f in chosen):rec(chosen+[g],cost+Q(g))
        rec([],0)
    assert leaves==0
    return ncases,nodes,leaves
if __name__=='__main__':
    n=17;R=8;wts=sorted(product(range(4),repeat=4),key=lambda w:(sum(w),w))
    survivors=[(m,b,k) for m in range(2,R+1) for b in range(1,m) for k in range(n-m+1) if not any(grid_test(n,m,b,k,w) for w in wts)]
    print('weighted survivors',len(survivors),survivors);assert len(survivors)==36
    maximal=[x for x in survivors if x[0]==R];single=[x for x in survivors if x[0]<R and x[0]-x[1]==1]
    assert len(maximal)==4 and len(single)==3
    remain=[];ex=[]
    for m,b,k in survivors:
        if m==R or m-b==1:continue
        a=n-m;p=m-b;d=R-m;u=a-k
        X=layer_lower(p,a,d) if a>p*d else min(group_dp(p,p,a,d*C2(p)).values(),default=10**9)
        cap=d*C2(b);X1=group_dp(b,p,u,cap);Y1=group_dp(b,b,k,cap)
        Y=min((v+w for i,v in X1.items() for j,w in Y1.items() if i+j<=cap),default=10**9)
        bound=R*C2(a)-aa_grid(a,p,b,k)
        if X+Y>bound:ex.append((m,b,k,X,Y,bound))
        else:remain.append((m,b,k))
    assert ex==[(7,3,1,136,60,175)] and len(remain)==28
    assert sum(m-b==4 for m,b,k in remain)==12
    assert sum(m-b==5 for m,b,k in remain)==11
    assert [x for x in remain if x[0]-x[1]==6]==[(7,1,k) for k in range(5)]
    print('layer exclusion',ex,'remaining',remain)
    print('marked heavy k=0:',marked_heavy(0));print('marked heavy k=1:',marked_heavy(1))
    print('PASS scalar and heavy-owner exclusions; C++ packing checks p=4 and p=5 separately')
