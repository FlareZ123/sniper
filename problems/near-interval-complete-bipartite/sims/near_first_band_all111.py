#!/usr/bin/env python3
"""Exact group-level constructor for the first-band all-g theorem.
Uses networkx integer maximum flow for a provably feasible local residual problem.
No optimization solver or floating point. The proof is in the associated manuscript.
"""
from collections import Counter, defaultdict
import networkx as nx

def construct(g,r,d,e,check=True):
    assert g>=2 and 1<=d<r and 1<=e<r and d*e<=r
    q=r-d;a=r+e;m=g*r+e;n=q*m+r;L=m+1;s=d*(g-1)+1;t=n+s
    CB=q*(r+2*e)+e*e
    w=d*e
    groups={};holes=defaultdict(Counter);alloc=defaultdict(Counter)
    def add(name,z,start,birth):
        assert 0<=start<=t-L
        groups[name]=(z,start,birth)
    def hole(name,c,num):
        if not num:return
        z,start,b=groups[name]; assert start<=c<start+L
        holes[name][c]+=num;assert holes[name][c]<=z
    def assign(name,c,i,num):
        if num:alloc[name][c,i]+=num
    def spread(quotas,first,length,degree):
        assert sum(v for _,v in quotas)==length*degree and all(v>=0 for _,v in quotas)
        pos=0
        for name,num in quotas:
            while num:
                val=min(num,degree-pos%degree)
                hole(name,first+pos//degree,val);pos+=val;num-=val
        assert pos==length*degree
    add('I',r,0,0)
    prev=L;x=r
    for k in range(q):
        v=m-((k+1)*m//r);xnew=(k+1)*e%r
        for i in range(1,g):add(('O',i,k),a if i==g-1 else r,k*L+i*d,k*g+i)
        add(('E',k),r,k*L+v,(k+1)*g)
        old='I' if k==0 else ('E',k-1)
        spread([(('O',i,k),groups[('O',i,k)][0]) for i in range(1,g)]+[(old,x),(('E',k),r-xnew)],k*L+v,prev-v,r)
        prev,x=v,xnew
    assert prev==g*d+1 and x==r-d*e
    hole(('E',q-1),t-1,x)
    # Each group appears in g cyclic boundary blocks; the age gives its primary label.
    B=q*g+1
    by_birth={birth:name for name,(z,start,birth) in groups.items()}
    for bb in range(B):
        k,i=divmod(bb,g)
        if k==q: assert i==0
        big_age=next((j for j in range(g) if groups[by_birth[(bb-j)%B]][0]==a),g)
        for age in range(g):
            name=by_birth[(bb-age)%B];z,start,birth=groups[name]
            for off in range(d):
                c=k*L+i*d+off
                if k==0 and age>i:c+=n
                assert start<=c<start+L and holes[name][c]==0,(g,r,d,e,name,c,k,i,age,groups[name])
                if z==a:
                    assign(name,c,age,r)
                    assign(name,c,min(age+1,g-1),e)
                elif big_age<age<g-1:
                    assign(name,c,age,r-e)
                    assign(name,c,age+1,e)
                else:assign(name,c,age,r)
    # Last extra color serves only the big row group.
    assign(('E',q-1),t-1,g-1,d*e)
    # Local residual C-label allocation. Every ordinary group has quota within one segment;
    # each extra divides its small-label quota between consecutive segments by its age.
    for k in range(q):
        cs=range(k*L+g*d,(k+1)*L)
        old='I' if k==0 else ('E',k-1)
        new=('E',k)
        names=[('O',i,k) for i in range(1,g)]+[old,new]
        demand={name:(q*a if groups[name][0]==r else CB) for name in names[:-2]}
        demand[old]=r*(q-k)+e*(r-k)
        demand[new]=a*(k+1)
        assert sum(demand.values())==a*len(cs)
        # Reserve one clean color's w units in the unique special small label per ordinary group.
        star=next(c for c in cs if sum(groups[name][1]<=c<groups[name][1]+L for name in names)==g and all(holes[name][c]==0 for name in names))
        special={name:(0 if name[1]==g-1 else g-1-name[1]) for name in names[:-2]}
        assert set(special.values())==set(range(g-1))
        for name,label in special.items():assign(name,star,label,w)
        def reserve(name,c):return w if name in special and c==star else 0
        G=nx.DiGraph()
        for name in names:
            G.add_edge('s',('g',name),capacity=demand[name])
            z,st,_=groups[name]
            for c in cs:
                if st<=c<st+L:
                    cap=z-holes[name][c]-reserve(name,c)
                    if cap:G.add_edge(('g',name),('c',c),capacity=cap)
        for c in cs:G.add_edge(('c',c),'t',capacity=a)
        val,fl=nx.maximum_flow(G,'s','t')
        assert val==a*len(cs),(g,r,d,e,k,demand,val,a*len(cs))
        # Complement has equal required totals for g-1 small labels. Split by integral flow.
        rem={}
        for name in names:
            z,st,_=groups[name];rem[name]=Counter()
            for c in cs:
                if st<=c<st+L:
                    cap=z-holes[name][c]-reserve(name,c);big=fl[('g',name)].get(('c',c),0)
                    assign(name,c,g-1,big);rem[name][c]=cap-big
            assert sum(rem[name].values())%(g-1)==0
        each={name:sum(rem[name].values())//(g-1) for name in names}
        for label in range(g-1):
            if label==g-2:
                for name in names:
                    for c,v in rem[name].items():assign(name,c,label,v)
                break
            G=nx.DiGraph()
            for name in names:
                G.add_edge('s',('g',name),capacity=each[name])
                for c,v in rem[name].items():
                    if v:G.add_edge(('g',name),('c',c),capacity=v)
            for c in cs:G.add_edge(('c',c),'t',capacity=r-(w if c==star else 0))
            val,fl=nx.maximum_flow(G,'s','t')
            assert val==r*len(cs)-w,(g,r,d,e,k,label,val)
            for name in names:
                for c,v in rem[name].items():
                    part=fl[('g',name)].get(('c',c),0);assign(name,c,label,part);rem[name][c]-=part
    # Verify pair quotas, actual capacities, row windows, every color positive.
    if check:
        deg=Counter();degR=defaultdict(Counter)
        for name,(z,st,b) in groups.items():
            assert sum(holes[name].values())==z
            for i in range(g):assert sum(v for (c,j),v in alloc[name].items() if i==j)==z*(a if i==g-1 else r),(g,r,d,e,name,i)
            for c in range(st,st+L):
                vals=[alloc[name][c,i] for i in range(g)]
                assert sum(vals)==z-holes[name][c] and min(vals)>=0,(g,r,d,e,name,c,vals,holes[name][c])
                for i,v in enumerate(vals):
                    if v:assert i*d<=c<i*d+n+(i==g-1),(g,r,d,e,name,c,i,v)
                    degR[i][c]+=v
                deg[c]+=sum(vals)
        assert all(0<deg[c]<=m for c in range(t))
        for i in range(g):
            assert sum(degR[i].values())==n*(a if i==g-1 else r)
            assert max(degR[i].values())<= (a if i==g-1 else r)
    return groups,holes,alloc

if __name__=='__main__':
 import sys
 cap=int(sys.argv[1]) if len(sys.argv)>1 else 12
 count=0
 for r in range(2,cap+1):
    for g in range(2,min(9,r+3)):
        for d in range(1,r):
            for e in range(1,min(r-1,r//d)+1):
                q=r-d
                construct(g,r,d,e);count+=1
    print('r',r,'cumulative',count,flush=True)
 print('PASS',count)
