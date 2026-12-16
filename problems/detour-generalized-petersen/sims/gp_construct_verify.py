#!/usr/bin/env python3
"""Independent positive-witness and all-order DDD verification for GP(n,k).
Run gp_construct k 2k (2k+1) 10000 witness > output, then this script k output.
No rejected Hamilton-path search is used as a nonexistence certificate.
"""
import argparse
import hashlib
from pathlib import Path


def require(x, msg):
    if not x:
        raise ValueError(msg)


def edges(n, k):
    return ([(i, (i+1) % n) for i in range(n)] +
            [(i, n+i) for i in range(n)] +
            [(n+i, n+(i+k) % n) for i in range(n)])


def check_strip(k, Q, mask, spokes):
    p = k+1
    require(0 <= mask < 1 << p and 0 <= spokes < 1 << Q, ('bad pump bits', mask, spokes))
    # Explicit graph with left/right terminals and the selected edges.
    a = [[] for _ in range(2*Q+2*p)]
    def add(u,v):
        a[u].append(v); a[v].append(u)
    left = lambda j: 2*Q+j
    right = lambda j: 2*Q+p+j
    # The incoming boundary plus already constructed edges determine the
    # degree deficit of each column vertex; no cut-state DP is used.
    for j in range(p):
        if mask >> j & 1:
            add(left(j), 0 if j == 0 else Q+j-1)
    for t in range(Q):
        if spokes >> t & 1:
            add(t,Q+t)
        for v,w in [(t,t+1 if t+1<Q else right(0)),
                    (Q+t,Q+t+k if t+k<Q else right(1+t+k-Q))]:
            require(len(a[v]) in (1,2), ('bad strip degree before outgoing',mask,t,v,len(a[v])))
            if len(a[v]) == 1: add(v,w)
    require(all(len(a[v])==2 for v in range(2*Q)), ('strip degree',mask))
    for j in range(p):
        expected = mask >> j & 1
        require(len(a[left(j)])==len(a[right(j)])==expected, ('strip terminal degree',mask,j))
    vis=set()
    for j in range(p):
        if not (mask >> j & 1): continue
        prev=-1; v=left(j)
        while v != right(j):
            require(v not in vis, ('strip cycle/intersection',mask,j,v))
            vis.add(v)
            nxt=[w for w in a[v] if w!=prev]
            require(len(nxt)==1, ('strip wrong terminal',mask,j,v))
            prev,v=v,nxt[0]
        require(v not in vis, ('strip intersection',mask,j,v));vis.add(v)
    require(all(v in vis for v in range(2*Q)), ('uncovered strip vertex',mask))


def cut_mask(n,k,s,t):
    t %= n
    m=int(s[(t-1)%n]=='1')
    for j in range(1,k+1):
        if s[2*n+(t+j-1-k)%n]=='1':m|=1<<j
    return m


def check_path(k,Q,L,pumps,key,record):
    a,b,x,y=key;n,c1,c2,s=record
    require(n==(y+1 if x==-1 else x+y+2) and n>2*k, ('bad order',key,n))
    require(len(s)==3*n and set(s)<=set('01'), ('bad path word',key))
    require(0<=a<=b<=1 and -1<=x<L+Q and 0<=y<L+Q and (a!=b or 0<=x<=y), ('bad rep key',key))
    require(x>=0 or (a,b)==(0,1), ('bad same-col key',key))
    ep=(a*n,b*n+x+1)
    require(ep[0]!=ep[1], ('coincident endpoints',key))
    adj=[[] for _ in range(2*n)]
    for flag,(u,v) in zip(s,edges(n,k)):
        if flag=='1':adj[u].append(v);adj[v].append(u)
    require(all(len(adj[u])==(1 if u in ep else 2) for u in range(2*n)), ('wrong path degree',key))
    vis=set();prev=-1;v=ep[0]
    while True:
        require(v not in vis, ('path cycle',key,v));vis.add(v)
        nxt=[w for w in adj[v] if w!=prev]
        if not nxt:break
        require(len(nxt)==1, ('path branches',key,v));prev,v=v,nxt[0]
    require(v==ep[1] and len(vis)==2*n, ('not Hamilton path',key))
    arcs=[(1,y,c1)] if x==-1 else [(1,x,c1),(x+2,y,c2)]
    require(x>=0 or c2==-2, ('extra common-column arc',key))
    for start,length,cut in arcs:
        if length<L:
            require(cut==-2, ('short cut flag',key));continue
        require(cut in {(start+i)%n for i in range(length+1)}, ('invalid cut position',key,cut))
        require(cut_mask(n,k,s,cut) in pumps, ('missing pump strip',key,cut))


def parse(k,path,Q,L):
    pumps={};paths={};miss=set();total=None
    for line in Path(path).read_text().splitlines():
        t=line.split()
        if not t:continue
        if t[0]=='P':
            m,w=map(int,t[1:]);require(m not in pumps, ('duplicate pump',m));pumps[m]=w
        elif t[0]=='W':
            n,a,b,x,y,c1,c2=map(int,t[1:8]);key=(a,b,x,y)
            require(key not in paths, ('duplicate path',key));paths[key]=(n,c1,c2,t[8])
        elif t[0]=='MISS':
            n,a,b,d,x,y,_=map(int,t[1:]);require(d==x+1 and n==(y+1 if x==-1 else x+y+2), ('bad miss',line));miss.add((a,b,x,y))
        elif t[0]=='TOTAL':
            require(total is None, 'duplicate TOTAL');total=dict(zip(t[1::2],map(int,t[2::2])))
        else:raise ValueError(('unknown record',line))
    require(total is not None, 'incomplete output')
    require((total['k'],total['Q'],total['L'])==(k,Q,L), 'wrong parameters')
    require(total['PASS']==len(paths) and total['MISS']==len(miss) and total['pump_yes']==len(pumps), 'wrong record counts')
    expected=set()
    for y in range(L+Q):
        if y+1>2*k:expected.add((0,1,-1,y))
    for a in range(2):
        for b in range(a,2):
            for x in range(L+Q):
                for y in range(L+Q):
                    n=x+y+2
                    if n<=2*k or (a==b and x>y):continue
                    if n%2==0 and k%2==1 and (a+b+x+1)%2==0:continue
                    expected.add((a,b,x,y))
    require(not(set(paths)&miss) and set(paths)|miss==expected, 'incomplete representative census')
    for m,w in pumps.items():check_strip(k,Q,m,w)
    for key,rec in paths.items():check_path(k,Q,L,pumps,key,rec)
    return set(paths),total


def endpoint_graph(k,Q,L,keys,n):
    def red(z):return z if z<L else L+(z-L)%Q
    def has(a,b,d):
        if d==0:return a!=b and (0,1,-1,red(n-1)) in keys
        x,y=red(d-1),red(n-d-1)
        if a>b:a,b=b,a;x,y=y,x
        if a==b and x>y:x,y=y,x
        return (a,b,x,y) in keys
    # Only two rows are needed before cyclic translation.
    base=[[has(a,b,d) for b in range(2) for d in range(n)] for a in range(2)]
    adj=[]
    for a in range(2):
        for i in range(n):
            mask=0
            for b in range(2):
                for d in range(n):
                    if base[a][b*n+d]:mask|=1<<(b*n+(i+d)%n)
            adj.append(mask)
    for v in range(2*n):
        require(not (adj[v]>>v&1), ('self loop',n,v))
        for u in range(v):require((adj[v]>>u&1)==(adj[u]>>v&1), ('asymmetric H',n,u,v))
    if n%2==0 and k%2==1:
        for v in range(2*n):
            for u in range(v):
                if adj[v]>>u&1:require(((u//n+u%n)-(v//n+v%n))%2!=0, ('bipartite parity',n,u,v))
    return adj


def closure(adj,a,b):
    allv=(1<<len(adj))-1
    s=(1<<a)|(1<<b)|(adj[a]&adj[b])
    while s!=allv:
        old=s;z=allv^s
        while z:
            bit=z&-z;z^=bit;v=bit.bit_length()-1
            if (adj[v]&s).bit_count()>=2:s|=bit
        if s==old:break
    return s==allv


def finite_closure(k,Q,L,keys,n):
    adj=endpoint_graph(k,Q,L,keys,n)
    bip=n%2==0 and k%2==1
    count=0;bad=[]
    for a in range(2):
        for b in range(a,2):
            for d in range(n):
                if a==b and (d==0 or d>n//2):continue
                if a!=b and d>n//2:continue # reflection also for mixed types
                if bip and (a+b+d)%2==1:continue # opposite colors already DDD by parity
                count+=1
                if not closure(adj,a*n,b*n+d):bad.append((n,a,b,d))
    return count,bad


def prove_ddd(k,Q,L,keys):
    # On a fixed order residue r mod Q, n>=2L+2, each source-layer
    # degree increases by a constant per Q. See theorem proof.
    # Calculate the threshold for each residue from the exact first two rows.
    thresholds={};slopes=[]
    for r in range(Q):
        n0=2*L+2+(r-(2*L+2))%Q
        d0=endpoint_graph(k,Q,L,keys,n0);d1=endpoint_graph(k,Q,L,keys,n0+Q)
        bip=n0%2==0 and k%2==1
        req0=2*n0+2 if bip else 4*n0-1
        reqs=2*Q if bip else 4*Q
        step=0
        for a in range(2):
            old=d0[a*n0].bit_count();new=d1[a*(n0+Q)].bit_count();s=new-old
            margin=3*old-req0;gain=3*s-reqs
            require(gain>=0 and (gain>0 or margin>=0), ('no eventual density certificate',k,r,a,old,s,margin,gain))
            if margin<0:step=max(step,(-margin+gain-1)//gain)
            slopes.append((r,a,s,gain))
        thresholds[r]=n0+step*Q
    # Exact finite forcing for all n below the relevant density threshold.
    count=0;bad=[];orders=0
    for n in range(2*k+1,max(thresholds.values())):
        if n>=thresholds[n%Q]:continue
        c,b=finite_closure(k,Q,L,keys,n);count+=c;bad+=b;orders+=1
    return dict(orders=orders,pair_cases=count,failed=bad,threshold=max(thresholds.values()),min_gain=min(t[3] for t in slopes))


def main():
    p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('file');p.add_argument('--Q',type=int);p.add_argument('--L',type=int);a=p.parse_args();k=a.k;Q=a.Q or 2*k;L=a.L or 2*k+1
    require(Q>=k and Q%2==0 and L>=2*k+1,'invalid parameters')
    keys,total=parse(k,a.file,Q,L)
    res=prove_ddd(k,Q,L,keys)
    print('VERIFIED',k,'paths',len(keys),'strips',total['pump_yes'],'missing',total['MISS'],'finite_orders',res['orders'],'finite_pair_cases',res['pair_cases'],'max_threshold',res['threshold'],'min_gain',res['min_gain'],'failed',len(res['failed']),'sha256',hashlib.sha256(Path(a.file).read_bytes()).hexdigest())
    if res['failed']:
        print('UNCOVERED',res['failed'][:30]);raise SystemExit(1)

if __name__=='__main__':main()
