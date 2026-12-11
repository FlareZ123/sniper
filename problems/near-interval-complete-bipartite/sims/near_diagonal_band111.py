#!/usr/bin/env python3
"""Exact constructor for m=gr+e with g=ceil(de/r)>=2.
The proof is in diagonal-band-agent111.md. Requires networkx only.
"""
from collections import Counter, defaultdict
import networkx as nx

def construct(r,d,e,check=True):
    q=r-d;D=d+1;g=(d*e+r-1)//r;a=r+e;m=g*r+e;n=q*m+r;L=m+1;t=q*L+g*D
    assert 1<=q and 1<=e<r and g>=2
    w=D*e;x=g*r-d*e;delta=e-x
    assert w==m-x and g<=e and 0<=x<r
    groups={};holes=defaultdict(Counter);alloc=defaultdict(Counter)
    def add(name,z,st,birth=None):
        assert 0<=st<=t-L
        groups[name]=(z,st,birth)
    def hole(name,c,num):
        if not num:return
        z,st,_=groups[name];assert st<=c<st+L
        holes[name][c]+=num;assert holes[name][c]<=z
    def assign(name,c,j,num):
        if num:assert num>0;alloc[name][c,j]+=num
    def spread(quotas,first,length,degree):
        assert sum(v for _,v in quotas)==length*degree and all(v>=0 for _,v in quotas)
        pos=0
        for name,num in quotas:
            while num:
                val=min(num,degree-pos%degree)
                hole(name,first+pos//degree,val);pos+=val;num-=val
        assert pos==length*degree
    add('I',r,0,0);prev=L;carry=r;ends=[]
    for k in range(q):
        v=m-((k+1)*m//r);xnew=(k+1)*e%r
        for i in range(1,g):add(('O',i,k),r,k*L+i*D,k*g+i)
        add(('S',k),e,k*L+g*D)
        add(('E',k),r,k*L+v,(k+1)*g)
        old='I' if k==0 else ('E',k-1)
        if k==0:
            assert prev-v==g+1 and carry==r and xnew==e
            hole(('E',0),v,r-e);hole(('S',0),v,e)
            for i in range(1,g):hole(('O',g-i,0),v+i,r)
            hole('I',v+g,r)
        else:
            spread([(('O',i,k),r) for i in range(1,g)]+[(('S',k),e),(old,carry),(('E',k),r-xnew)],k*L+v,prev-v,r)
        ends.append(k*L+prev)
        prev,carry=v,xnew
    assert prev==g*D and carry==x
    hole(('E',q-1),t-1,x)
    # D-blocks and chain shifts. Initial gap deficits: r for each small label.
    B=q*g+1;bybirth={b:name for name,(z,st,b) in groups.items() if b is not None}
    gapdef=defaultdict(Counter);pos=0
    for j in range(g-1):
        need=r
        while need:
            val=min(need,e-pos%e);gapdef[pos//e][j]+=val;pos+=val;need-=val
    assert pos==(g-1)*r and (pos+e-1)//e<=D
    for bb in range(B):
        k,i=divmod(bb,g)
        for off in range(D):
            c=k*L+i*D+off
            for age in range(g):
                name=bybirth[(bb-age)%B]
                actual=c+(n+1 if k==0 and age>i else 0)
                z,st,_=groups[name]
                assert st<=actual<st+L,(r,d,e,g,k,i,age,name,actual,st)
                if k==0 and i==g-1:
                    shift=sum(gapdef[off][j] for j in range(age+1)) if age<g-1 else 0
                else:
                    cut=i+1 if k==0 else i
                    shift=e if cut<=age<g-1 else 0
                assign(name,actual,age,r-shift-holes[name][actual]);assign(name,actual,age+1,shift)
            if k==0 and i<g-1:assign(('S',q-1),c+n+1,i+1,e)
            elif k>=1:assign(('S',k-1),c,i,e)
    # Residual segments: common special reservation z(c) for every small label.
    for k in range(q):
        cs=range(k*L+g*D,(k+1)*L);old='I' if k==0 else ('E',k-1);new=('E',k)
        names=[('O',i,k) for i in range(1,g)]+[('S',k),old,new]
        res=defaultdict(Counter);zc=Counter()
        def reserve(name,c,j,num):
            if num:res[name][c]+=num;assign(name,c,j,num)
        if k==0:
            Gs=[new]+[('O',g-i,0) for i in range(1,g)]
            v=m-g
            for h in range(g+1):
                c=v+h;z=r+(min(delta,0) if h==g else 0);zc[c]=z
                th=min(h,g-1)
                for j in range(g-1):
                    if h==0 and delta>0:
                        reserve(Gs[j],c,j,delta);reserve(Gs[j+1],c,j,r-delta)
                    elif j<th:reserve(Gs[j],c,j,z)
                    else:reserve(Gs[j+1],c,j,z)
            if delta>0:
                c=cs.start;assert c<v;zc[c]=delta
                for j in range(g-1):reserve(Gs[j+1],c,j,delta)
            assert sum(zc.values())==w+r
        else:
            rem=w
            for c in range(ends[k],cs.stop):
                z=min(rem,r);rem-=z
                if not z:break
                zc[c]=z
                reserve(new,c,0,z)
                for i in range(2,g):reserve(('O',i,k),c,g-i,z)
            assert rem==0 and sum(zc.values())==w
        demand={('O',i,k):(r*(q+e-(g if k==0 else 1)) if i==1 else a*(q-1)) for i in range(1,g)}
        demand[('S',k)]=e*(q+e-1)
        demand[old]=r*(q+e-1) if k==0 else a*(q-k)-x
        demand[new]=a*k+x
        assert sum(demand.values())==a*len(cs),(r,d,e,g,k,demand,a*len(cs))
        # Fill C, then split the complement equally among g-1 small labels.
        cap=defaultdict(Counter)
        G=nx.DiGraph()
        for name in names:
            G.add_edge('s',('g',name),capacity=demand[name]);z,st,_=groups[name]
            for c in cs:
                if st<=c<st+L:
                    v=z-holes[name][c]-res[name][c];assert v>=0,(r,d,e,g,k,name,c,z,holes[name][c],res[name][c])
                    cap[name][c]=v
                    if v:G.add_edge(('g',name),('c',c),capacity=v)
        for c in cs:G.add_edge(('c',c),'t',capacity=a)
        val,fl=nx.maximum_flow(G,'s','t')
        assert val==a*len(cs),(r,d,e,g,k,demand,val,a*len(cs))
        for name in names:
            for c in cs:
                v=fl[('g',name)].get(('c',c),0);assign(name,c,g-1,v);cap[name][c]-=v
            assert sum(cap[name].values())%(g-1)==0
        each={name:sum(cap[name].values())//(g-1) for name in names}
        expect={('O',i,k):r*(q-1) for i in range(1,g)}
        expect[('S',k)]=e*(q-1);expect[old]=r*(q-1 if k==0 else q-k);expect[new]=r*k
        assert each==expect,(r,d,e,g,k,each,expect)
        for j in range(g-1):
            if j==g-2:
                for name in names:
                    for c,v in cap[name].items():assign(name,c,j,v)
                break
            G=nx.DiGraph()
            for name in names:
                G.add_edge('s',('g',name),capacity=each[name])
                for c,v in cap[name].items():
                    if v:G.add_edge(('g',name),('c',c),capacity=v)
            for c in cs:G.add_edge(('c',c),'t',capacity=r-zc[c])
            val,fl=nx.maximum_flow(G,'s','t');assert val==r*len(cs)-sum(zc.values())
            for name in names:
                for c in cs:
                    v=fl[('g',name)].get(('c',c),0);assign(name,c,j,v);cap[name][c]-=v
    if check:
        deg=Counter();degR=defaultdict(Counter)
        assert sum(z for z,st,b in groups.values())==n
        for name,(z,st,b) in groups.items():
            assert sum(holes[name].values())==z
            for j in range(g):assert sum(v for (c,i),v in alloc[name].items() if i==j)==z*(a if j==g-1 else r),(r,d,e,g,name,j,sum(v for (c,i),v in alloc[name].items() if i==j),z*(a if j==g-1 else r))
            for c in range(st,st+L):
                vals=[alloc[name][c,i] for i in range(g)]
                assert sum(vals)==z-holes[name][c] and min(vals)>=0,(r,d,e,g,name,c,vals,holes[name][c])
                for j,v in enumerate(vals):
                    if v:assert j*D<=c<j*D+n+1,(r,d,e,g,name,c,j,v)
                    degR[j][c]+=v
                deg[c]+=sum(vals)
        assert all(0<deg[c]<=m for c in range(t))
        for j in range(g):
            assert sum(degR[j].values())==n*(a if j==g-1 else r)
            assert max(degR[j].values())<= (a if j==g-1 else r)
    return groups,holes,alloc

if __name__=='__main__':
 import sys
 cap=int(sys.argv[1]) if len(sys.argv)>1 else 12
 count=0
 for r in range(3,cap+1):
    for d in range(2,r):
        for e in range(1,r):
            if d*e>r:construct(r,d,e);count+=1
    print('r',r,'cumulative',count,flush=True)
 print('PASS',count)
