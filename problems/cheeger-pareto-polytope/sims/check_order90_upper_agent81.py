#!/usr/bin/env python3
"""Independent root+center-conditioned greedy/dual certificate for the literal 281 graph."""
from itertools import product, combinations, combinations_with_replacement
from collections import Counter
from hashlib import sha256

pairs = list(combinations(range(4),2))

def bits(t): return (t&1,(t>>1)&1) # plus, minus

def model(ts,h,mask):
    p = [bits(t) for t in ts]
    h = bits(h)
    z = [(mask>>j)&1 for j in range(6)]
    # only anchor-anchor edges: H root edge and three minus edges per Q center.
    R = sum(map(sum,p))+sum(h)+sum(z)
    B = h[0]^h[1]
    classes = [] # (multiplicity, degree, selected anchor neighbors)
    for t in p: classes.append((10,2,sum(t)))
    classes.append((4,2,sum(h)))
    for k,(i,j) in enumerate(pairs):
        a,b = p[i],p[j]
        minus = a[1]+b[1]+h[1]
        plus = a[0]+b[0]+h[0]
        B += sum(z[k]^v for v in (a[1],b[1],h[1]))
        classes.append((3,7,plus+minus+z[k]))
        classes.append((2,4,plus+z[k]))
    B += sum(m*a for m,d,a in classes)
    M = 30*h[0]+24*h[1]
    return R,B,M,classes

def greedy(cap,classes,scale,shift):
    ans = 0
    for slope,m in sorted((scale*(d-2*a)-shift,m) for m,d,a in classes):
        if slope>=0:break
        used=min(cap,m);cap-=used;ans+=used*slope
    return ans

def dual(cap,classes,scale,shift):
    # λ∈[0,17] covers all negative slopes (d≤7, scale≤2, shift≤3).
    vals = [sum(m*min(0,scale*(d-2*a)-shift+lam) for m,d,a in classes)-lam*cap for lam in range(18)]
    return max(vals),vals.index(max(vals))

def check_model():
    worst_e=10**9; worst_m=10**9; count=0; types=Counter(); digest=sha256(); lam_max=[0,0]; mins=[10**9]*4
    for ts in combinations_with_replacement(range(4),4):
      for h in range(4):
        row=[]
        for mask in range(64):
          R,B,M,C=model(ts,h,mask)
          e0=greedy(45-R,C,2,3);m0=greedy(45-R,C,1,0)
          e,el=dual(45-R,C,2,3);m,ml=dual(45-R,C,1,0)
          assert (e0,m0)==(e,m)
          e+=2*B-3*R;m+=B-M
          assert e>=0 and m>=0,(ts,h,mask,e,m)
          worst_e=min(worst_e,e);worst_m=min(worst_m,m);count+=1
          mins[h]=min(mins[h],m+M)
          lam_max[0]=max(lam_max[0],el);lam_max[1]=max(lam_max[1],ml)
          digest.update(bytes([*ts,h,mask,e, m,el,ml]))
          row.append((el,ml))
        types[(ts,h)]=tuple(row)
    print('states',count,'root tuples',len(types),'worst scaled expansion',worst_e,'mass',worst_m,'min cuts by H bits',mins,'max dual multipliers',lam_max,'digest',digest.hexdigest())
    # independently check all labeled anchor states (no symmetry reduction).
    for ts in product(range(4),repeat=4):
      for h in range(4):
        for mask in range(64):
          R,B,M,C=model(ts,h,mask)
          assert 2*B-3*R+greedy(45-R,C,2,3)>=0
          assert B-M+greedy(45-R,C,1,0)>=0
    print('all 65536 labeled anchor states PASS')

def exgroup(ts,h):
    ts=tuple(sorted(ts))
    if ts==(0,0,1,3) and h==3:return (0,1)
    if ts==(0,0,3,3) and h in (1,2):return (0,3)
    if ts==(0,2,3,3) and h==0:return (2,3)
    return (4,4)

def leaf_dual(n,d,a,sc,sh,lam):
    return sc*n*a+n*min(0,sc*(d-2*a)-sh+lam)

def q_score(a,b,h,z,sc,sh,lam):
    u=a[0]+b[0]+h[0];v=a[1]+b[1]+h[1]
    return sc*(v+3*z-2*v*z)+(lam-sh)*z+leaf_dual(3,7,u+v+z,sc,sh,lam)+leaf_dual(2,4,u+z,sc,sh,lam)

def factored(ts,h,g,k,lam,sc,sh,mw):
    p=[bits(t) for t in ts];hb=bits(h)
    base=sc*(hb[0]^hb[1])+(lam-sh)*(sum(map(sum,p))+sum(hb))-45*lam-mw*(30*hb[0]+24*hb[1])
    base+=sum(leaf_dual(10,2,sum(t),sc,sh,lam) for t in p)+leaf_dual(4,2,sum(hb),sc,sh,lam)
    n=0
    for i,j in pairs:
        if tuple(sorted((ts[i],ts[j])))==g:n+=1
        else:base+=min(q_score(p[i],p[j],hb,0,sc,sh,lam),q_score(p[i],p[j],hb,1,sc,sh,lam))
    return base+(n-k)*q_score(bits(g[0]),bits(g[1]),hb,0,sc,sh,lam)+k*q_score(bits(g[0]),bits(g[1]),hb,1,sc,sh,lam)

def multiplier_table():
    et=[];mt=[];num=0;worst=10**9
    for r in range(1024):
        ts=tuple((r//4**i)%4 for i in range(4));h=r//256
        g=exgroup(ts,h);n=sum(tuple(sorted((ts[i],ts[j])))==g for i,j in pairs)
        le=[]
        for k in range(n+1):
            v=next(lam for lam in range(18) if factored(ts,h,g,k,lam,2,3,0)>=0)
            le.append(v);num+=1;worst=min(worst,factored(ts,h,g,k,v,2,3,0))
        lm=next(lam for lam in range(18) if factored(ts,h,(4,4),0,lam,1,0,1)>=0)
        et.append(sum(lam*18**k for k,lam in enumerate(le)));mt.append(lm)
    print('factored certificate expansion rows',num,'mass rows',len(mt),'minimum certificate',worst)
    return et,mt

def literal_graph():
    edges=set()
    def edge(a,b):
        assert a!=b
        e=tuple(sorted((a,b))); assert e not in edges; edges.add(e)
    roots=[12*i for i in range(4)]+[84]
    for i,root in enumerate(roots):
        for v in range(root+2,root+(12 if i<4 else 6)):
            edge(root,v);edge(root+1,v)
    edge(84,85)
    for j,(a,b) in enumerate(pairs):
        c=48+6*j
        for i in range(1,6):edge(c,c+i)
        for root in (12*a,12*b,84):
            for i in range(1,6):edge(root,c+i)
            for i in (0,1,3,5):edge(root+1,c+i)
    return sorted(edges)

def check_literal(witness=None):
    import json
    es=literal_graph();assert len(es)==281
    anchor=[v for i in range(4) for v in (12*i,12*i+1)]+[84,85]+[48+6*j for j in range(6)]
    ai={v:i for i,v in enumerate(anchor)}
    adj=[[] for _ in range(90)]
    for u,v in es:adj[u].append(v);adj[v].append(u)
    pairs_a=[(ai[u],ai[v]) for u,v in es if u in ai and v in ai]
    groups=Counter()
    for v in range(90):
        if v not in ai:
            assert all(u in ai for u in adj[v])
            groups[sum(1<<ai[u] for u in adj[v])]+=1
    assert len(groups)==17 and sum(groups.values())==74
    # Every literal subset is determined for cut/size/mass by its anchor
    # mask and the number selected from each equal-neighborhood group.
    mins=[1000]*91; hmins=[1000]*4
    for mask in range(1<<16):
        R=mask.bit_count();h=(mask>>8)&3;M=30*(h&1)+24*(h>>1)
        B=sum(((mask>>u)^(mask>>v))&1 for u,v in pairs_a)
        slopes=[]
        for neigh,n in groups.items():
            d=neigh.bit_count();a=(neigh&mask).bit_count();B+=n*a
            slopes.extend([d-2*a]*n)
        assert R<=45
        for q,slope in enumerate([0]+sorted(slopes)[:45-R]):
            B+=slope;k=R+q
            assert 2*B>=3*k and B>=M
            mins[k]=min(mins[k],B);hmins[h]=min(hmins[h],B)
    for k in range(46,91):mins[k]=mins[90-k]
    assert hmins==[0,35,29,54]
    for i in range(4):
        S=set(range(12*i,12*i+12))|set(range(84,90))
        for j,p in enumerate(pairs):
            if i in p:S.update(range(48+6*j,54+6*j))
        assert len(S)==36 and sum((u in S)!=(v in S) for u,v in es)==54
        assert 84 in S and 85 in S
    if witness:
        data=json.load(open(witness));assert data['graph']['edges']==[list(e) for e in es]
        assert data['verification']['minimum_boundary_by_size']==mins
        assert data['graph']['mass_vector']==[30 if i==84 else 24 if i==85 else 0 for i in range(90)]
    print('literal edges',len(es),'anchor masks',1<<16,'twin groups',len(groups),'min cuts by H bits',hmins)
    print('exact minima by size',mins)
    print('canonical edge-list SHA256',sha256(json.dumps(es,separators=(',',':')).encode()).hexdigest())

if __name__=='__main__':
    import argparse,json
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--witness',help='optional original witness JSON for equality comparison')
    parser.add_argument('--multipliers',help='optional output JSON for exact multiplier table')
    args=parser.parse_args()
    check_literal(args.witness)
    check_model()
    et,mt=multiplier_table()
    if args.multipliers:
        with open(args.multipliers,'w') as f:json.dump({'expansion':et,'mass':mt},f)

