"""Diagnostic for constant-discrepancy high-template lifts.
Requires numpy, scipy, networkx; floating LP is a construction aid, not proof.
Every final budget/residue/line sum is checked with exact integer arithmetic.
"""
from fractions import Fraction
from math import floor, ceil
import argparse
import numpy as np
import networkx as nx
from scipy.optimize import linprog
from scipy.sparse import coo_matrix


def reserve(cols, h, count):
    # cols = [(column index, positive row indices)]
    G = nx.DiGraph()
    S, T = ('S',), ('T',)
    G.add_nodes_from([S,T]+[('r',i) for i in range(h)])
    for node in G: G.nodes[node]['demand']=0
    def edge(u,v,lo,hi):
        for a in (u,v):
            if a not in G: G.add_node(a,demand=0)
        G.nodes[u]['demand']+=lo
        G.nodes[v]['demand']-=lo
        G.add_edge(u,v,capacity=hi-lo,weight=0)
    exp=[Fraction(0) for _ in range(h)]
    for j,pos in cols:
        c=('c',j)
        edge(S,c,count,count)
        for i in pos:
            edge(c,('r',i),0,1)
            exp[i]+=Fraction(count,len(pos))
    for i,e in enumerate(exp): edge(('r',i),T,floor(e),ceil(e))
    edge(T,S,count*len(cols),count*len(cols))
    f=nx.min_cost_flow(G)
    out={j:[i for i in pos if f[('c',j)][('r',i)]] for j,pos in cols}
    for j in out: assert len(out[j])==count
    for i,e in enumerate(exp): assert floor(e)<=sum(i in v for v in out.values())<=ceil(e)
    return out


def group_round(groups, fixed, targets, h, n, rng):
    # Coordinates: for downward-demand row, positive and total; otherwise zero.
    # options list tuples of (row,col) positions and probabilities.
    if not groups:return set(fixed)
    opts=[]; probs=[]; group_ids=[]; coord_cols=[]
    for gi,(options,weights) in enumerate(groups):
        for op,w in zip(options,weights):
            opts.append(op); probs.append(w); group_ids.append(gi)
            coord_cols.append(tuple(sorted({a for i,j,typ in op for a in targets(i,typ)})))
    probs=np.array(probs); group_ids=np.array(group_ids)
    G=len(groups); D=2*h
    active=set(range(D)); support=np.arange(len(opts)); orig=np.zeros(D)
    for v,w in zip(coord_cols,probs):
        for a in v: orig[a]+=w
    while True:
        active_list=sorted(active); index={a:G+i for i,a in enumerate(active_list)}
        rr=[];cc=[]
        for j,k in enumerate(support):
            rr.append(group_ids[k]);cc.append(j)
            for a in coord_cols[k]:
                if a in index: rr.append(index[a]);cc.append(j)
        mat=coo_matrix((np.ones(len(rr)),(rr,cc)),shape=(G+len(active_list),len(support))).tocsc()
        sol=linprog(rng.uniform(-1,1,len(support)),A_eq=mat,b_eq=np.r_[np.ones(G),orig[active_list]],bounds=(0,1),method='highs-ds')
        assert sol.success,sol.message
        keep=sol.x>1e-8; support=support[keep]; probs=sol.x[keep]
        if len(support)==G: break
        by=[[] for _ in range(G)]
        for k in support: by[group_ids[k]].append(k)
        degree=np.zeros(D,dtype=int)
        for ks in by:
            if len(ks)<2:continue
            v0=set(coord_cols[ks[0]])
            changed=set()
            for k in ks[1:]: changed.update(v0.symmetric_difference(coord_cols[k]))
            for a in changed: degree[a]+=1
        drop={a for a in active if degree[a]<=5}
        assert drop, (len(support)-G,len(active),degree)
        active-=drop
    result=set(fixed)
    for k in support:
        result.update(opts[k])
    # Exact feasibility is checked below; check observed discrepancy too.
    fin=np.zeros(D)
    for k in support:
        for a in coord_cols[k]: fin[a]+=1
    assert np.min(fin-orig)>-5-1e-8
    return result


def make_availability(R,b,rng):
    h,n=R.shape
    groups=[]; fixed={(i,j,1) for i in range(h) for j in range(b) if R[i,j]==1}
    anchors=[]; doubles=[]; data=[]
    for j in range(b,n):
        p=np.flatnonzero(R[:,j]==1).tolist(); z=np.flatnonzero(R[:,j]==0).tolist()
        assert (len(p)+2*len(z))%3==1
        r=len(z)%3
        data.append((j,p,z,r))
        if r==1: doubles.append((j,p))
        elif p: anchors.append((j,p))
    A=reserve(anchors,h,1); B=reserve(doubles,h,2)
    def options(j,p,z):
        # p and z are disjoint positions of one special group or triple.
        if len(p)==2 and len(z)==1:
            groups.append(([( (p[0],j,1),(p[1],j,1) ),((z[0],j,0),)],[2/3,1/3]))
        elif len(p)==2 and len(z)==2:
            groups.append(([( (p[0],j,1),(p[1],j,1) ),((z[0],j,0),),((z[1],j,0),)],[1/3]*3))
        else:
            assert not p or not z
            cells=[(i,j,1) for i in p]+[(i,j,0) for i in z]
            groups.append(([(c,) for c in cells],[1/len(cells)]*len(cells)))
    for j,p,z,r in data:
        if j in A:
            a=A[j][0];fixed.add((a,j,1));p.remove(a)
        if r==1:
            pp=B[j];p=[i for i in p if i not in pp];options(j,pp,z[:1]);z=z[1:]
        elif r==2:
            if j in A:
                options(j,p[:2],z[:2]);p=p[2:];z=z[2:]
            else:
                options(j,[],z[:2]);z=z[2:]
        assert len(p)%3==len(z)%3==0
        for i in range(0,len(p),3):options(j,p[i:i+3],[])
        for i in range(0,len(z),3):options(j,[],z[i:i+3])
    d=(np.sum(R,axis=1)+4)//3
    def targets(i,typ):
        if d[i]>0:return (2*i,2*i+1) if typ==1 else (2*i+1,)
        return (2*i,) if typ==0 else ()
    avail=group_round(groups,fixed,targets,h,n,rng)
    for j in range(b,n):
        p=int(np.sum(R[:,j]==1));z=int(np.sum(R[:,j]==0));H=(p+2*z+2)//3
        assert sum((1 if typ else 2) for i,c,typ in avail if c==j)<=H
    return avail


def construct(R,b,rng):
    h,n=R.shape;g=n-h;k=n//3;l=(b-1)//3
    assert h>=2 and b%3==1 and n%3==0 and 2*n>=h*(b+19) and b*(h+4)<=2*g
    assert g>=3*h+4 and n-2*b+4>=15
    avail=make_availability(R,b,rng);X=R.copy()
    for i in range(h):
        p=int(np.sum(R[i]==1));q=int(np.sum(R[i]==-1));z=n-p-q
        d=(p-q+4)//3;L=(q+2*z-2)//3
        ap=sorted(j for ii,j,t in avail if ii==i and t==1)
        az=sorted(j for ii,j,t in avail if ii==i and t==0)
        if d>0:
            assert len(ap)+len(az)>=d and len(ap)>=d-L
            a=min(len(ap),d);v=d-a
            X[i,ap[:a]]=-2; X[i,az[:v]]=-3
        else:
            ne=[j for j in range(b,n) if R[i,j]==-1];f=min(len(ne),-d);u=-d-f
            assert len(az)>=u
            X[i,ne[:f]]=2;X[i,az[:u]]=3
    assert np.all(X.sum(axis=1)==-4) and np.all(np.maximum(X,0).sum(axis=1)<=2*k-2)
    # Fill template columns by consecutive cyclic slots; align high row degrees.
    res=X.sum(axis=0);aa=(g+res[:b]+4)//3;ff=(g-4-res[b:])//3
    assert np.all((0<=aa)&(aa<=g)) and np.all((0<=ff)&(ff<=g))
    def block(deg,sign):
        M=np.full((g,len(deg)),sign,dtype=np.int64);s=0
        for j,m in enumerate(deg):
            M[(np.arange(m)+s)%g,j]=-2*sign;s=(s+m)%g
        return M[np.argsort(np.sum(M==-2*sign,axis=1),kind='stable')]
    T=np.hstack([block(aa,1),block(ff,-1)])
    out=np.vstack([T,X]);orig=np.vstack([np.tile(np.r_[np.ones(b,dtype=int),-np.ones(n-b,dtype=int)],(g,1)),R])
    assert np.all((out-orig)%3==0)
    for ax in (0,1):
        assert np.all(out.sum(axis=ax)==-4)
        assert np.all(np.maximum(out,0).sum(axis=ax)<=2*k-2)
    return out


def random_residual(n,h,b,rng,prob):
    R=np.zeros((h,n),dtype=np.int64);R[:-1,:-1]=rng.choice(3,(h-1,n-1),p=prob)
    R[:-1,-1]=(2-R[:-1,:-1].sum(axis=1))%3
    t=np.r_[np.ones(b,dtype=int),-np.ones(n-b,dtype=int)]
    R[-1,:]=(2-(n-h)*t-R[:-1,:].sum(axis=0))%3
    assert np.all(R.sum(axis=1)%3==2)
    R[R==2]=-1;return R


def main():
    p=argparse.ArgumentParser();p.add_argument('--cases',type=int,default=80);p.add_argument('--seed',type=int,default=711206);args=p.parse_args()
    rng=np.random.default_rng(args.seed);done=0;maxh=0;maxn=0;outside=0
    for t in range(args.cases):
        h=int(rng.integers(2,15));b=int(rng.choice([1,4,7]));n0=max(ceil(h*(b+19)/2),ceil(b*(h+4)/2)+h,2*b+11);n=3*ceil(n0/3)+3*int(rng.integers(0,5))
        prob=rng.choice([0,1,2],size=1) # cycle among strongly biased and uniform patterns
        weights=np.ones(3) if t%4==0 else np.roll([1.,1.,30.],t%3);weights/=weights.sum()
        R=random_residual(n,h,b,rng,weights);construct(R,b,rng)
        done+=1;maxh=max(maxh,h);maxn=max(maxn,n);outside+=2*n<6*h*h+h*(b+4)
    print(dict(cases=done,maxh=maxh,maxn=maxn,outside_old_quadratic=outside,seed=args.seed))

if __name__=='__main__':main()
