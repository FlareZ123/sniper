"""Generate exact certificates; the checker does not import this module."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict
from heapq import heappush,heappop
from math import gcd,lcm
import json,sys
from pathlib import Path

def model(n,t,vertices_only=False):
    pairs=[]
    for states in product((-1,0,1),repeat=n):
        support=[i for i,s in enumerate(states) if s]
        if not support or states[support[0]]<0 or 1 not in states or -1 not in states:continue
        P=sum(1<<i for i,s in enumerate(states) if s==1)
        N=sum(1<<i for i,s in enumerate(states) if s==-1)
        p=P.bit_count();q=N.bit_count()
        cut=lambda A:sum(((A>>i)&1)!=((A>>((i+1)%n))&1) for i in range(n))
        c=F(cut(P),2*p)+F(cut(N),2*q)
        if c<=t:pairs.append((p+q,P,N,c))
    pairs.sort()
    if vertices_only:return pairs
    edgekeys=[];w=[];lookup={};up=defaultdict(list)
    for i,(_,P,N,_) in enumerate(pairs):
        for j in range(i+1,len(pairs)):
            _,Q,R,_=pairs[j]
            flip=None
            if P&Q==P and N&R==N:flip=0
            elif P&R==P and N&Q==N:flip=1
            if flip is None:continue
            lookup[i,j]=len(w);edgekeys.append((i,j));w.append(flip);up[i].append(j)
    rows=[];triangles=[]
    for i in range(len(pairs)):
        for j in up[i]:
            for k in up[j]:
                if (i,k) not in lookup:continue
                a,b,c=lookup[i,j],lookup[j,k],lookup[i,k]
                assert not (w[a]^w[b]^w[c])
                rows.append({a:1,b:1,c:-1});triangles.append((i,j,k))
    return pairs,edgekeys,w,rows,triangles

def solve(rows0,w):
    rows=[dict(r) for r in rows0];inc=defaultdict(set);heap=[];versions=[0]*len(rows)
    provenance=list(range(len(rows)));nodes=[None]*len(rows);piv=[]
    for r,row in enumerate(rows):
        for i in row:inc[i].add(r)
        heappush(heap,(len(row),r,0))
    def norm(row):
        g=0
        for x in row.values():g=gcd(g,x)
        if not g:g=1
        return ({i:x//g for i,x in row.items()} if g>1 else row),g
    def witness(badid,R):
        weights={badid:F(1)}
        for v in range(len(nodes)-1,len(rows0)-1,-1):
            weight=weights.pop(v,F(0))
            if not weight:continue
            a,u,b,vv,g=nodes[v]
            weights[u]=weights.get(u,F(0))+weight*a/g
            weights[vv]=weights.get(vv,F(0))+weight*b/g
        weights={i:x for i,x in weights.items() if x}
        den=1
        for x in weights.values():den=lcm(den,x.denominator)
        coeffs=[[i,int(x*den)] for i,x in sorted(weights.items())]
        return {'denominator':den,'combination':coeffs,'row':[[i,x] for i,x in sorted(R.items())]}
    while heap:
        _,r,v=heappop(heap)
        if versions[r]!=v or not rows[r]:continue
        row=rows[r]
        assert gcd(*row.values())==1
        if sum(x*w[i] for i,x in row.items())%2:return False,witness(provenance[r],row)
        opts=[i for i,x in row.items() if x%2]
        i=min(opts,key=lambda i:(abs(row[i])!=1,len(inc[i]),abs(row[i]),i))
        a=row[i];other={j:x for j,x in row.items() if j!=i}
        affected=list(inc[i]);piv.append((i,a,other));pid=provenance[r]
        for s in affected:
            old=rows[s]
            for j in old:inc[j].discard(s)
            if s==r:
                rows[s]={};versions[s]+=1;continue
            b=old[i]
            new={j:a*x for j,x in old.items() if j!=i}
            for j,x in other.items():
                new[j]=new.get(j,0)-b*x
                if not new[j]:del new[j]
            new,g=norm(new)
            if new:
                nid=len(nodes);nodes.append((a,provenance[s],-b,pid,g));provenance[s]=nid
                if sum(x*w[j] for j,x in new.items())%2:return False,witness(nid,new)
            rows[s]=new;versions[s]+=1
            for j in new:inc[j].add(s)
            if new:heappush(heap,(len(new),s,versions[s]))
    values=[F(x) for x in w]
    for i,a,other in reversed(piv):values[i]=-sum(x*values[j] for j,x in other.items())/a
    den=1
    for x in values:den=lcm(den,x.denominator)
    assert den%2
    values=[int(x*den) for x in values]
    assert all((x-y)%2==0 for x,y in zip(values,w))
    assert all(sum(x*values[i] for i,x in row.items())==0 for row in rows0)
    return True,values

def main(n,H,out):
    costs=sorted({v[3] for v in model(n,F(2),vertices_only=True)})
    L=max(c for c in costs if c<H)
    result={'n':n,'value':str(H),'previous_cost':str(L),'all_costs':[str(x) for x in costs]}
    for name,t in [('lower',L),('upper',H)]:
        print('Building',n,name,t,flush=True)
        vs,es,w,rows,tri=model(n,t)
        print('Solving',len(vs),len(es),len(rows),flush=True)
        yes,cert=solve(rows,w)
        assert yes==(name=='lower')
        result[name]={'vertices':len(vs),'edges':len(es),'triangles':len(rows),'certificate':cert}
    out.write_text(json.dumps(result,separators=(',',':'))+'\n')
    print('Wrote',out,'bytes',out.stat().st_size,flush=True)

if __name__=='__main__':
    n=int(sys.argv[1]);H=F(sys.argv[2]);out=Path(sys.argv[3])
    main(n,H,out)
