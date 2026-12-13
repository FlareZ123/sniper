#!/usr/bin/env python3
"""Exact two-block DDI construction and finite degree-sequence certificate.

Usage:
  python ddi_two_block24.py --certify
  python ddi_two_block24.py 104 --all
  python ddi_two_block24.py 300 --all
  python ddi_two_block24.py d --params t k rA rB [--fixed] [--all]

Imports the independently tested Havel-Hakimi, bipartite realization and
literal BFS primitives from ddi_matching24.py (same directory).
"""
import argparse, math, sys, random, struct
from ddi_matching24 import realize_bipartite, havel_hakimi, bfs

def balanced_pairs(m,S1,S2,h):
    # smallest total mass pairs in [0,h]^2, balanced at boundary
    if m>(h+1)**2:return None
    arr=[]
    for l in range(2*h+1):
        layer=[(i,l-i) for i in range(max(0,l-h),min(h,l)+1)]
        rem=m-len(arr)
        if rem>=len(layer):arr.extend(layer)
        else:
            # select symmetric pairs from ends, diagonal for odd if possible
            if rem<=0:break
            k=rem//2
            arr.extend(layer[:k]);arr.extend(layer[len(layer)-k:])
            if rem%2:arr.append(layer[len(layer)//2])
            break
        if len(arr)==m:break
    assert len(arr)==m and len(set(arr))==m
    rows=[list(z) for z in arr]
    for a,S in enumerate((S1,S2)):
        rem=S-sum(z[a] for z in rows)
        if rem<0:return None
        q,r=divmod(rem,m)
        for z in rows:z[a]+=q
        order=sorted(range(m),key=lambda j:(-rows[j][a],j))
        for j in order[:r]:rows[j][a]+=1
    if any(max(z)>h or min(z)<0 for z in rows):return None
    if len(set(map(tuple,rows)))!=m:return None
    return rows

def EG(ds):
    # Linear after degree sorting, verify all inequalities.
    n=len(ds);c=[0]*n
    for d in ds:
        if not 0<=d<n:return False
        c[d]+=1
    v=[]
    for i in range(n-1,-1,-1):v.extend([i]*c[i])
    total=sum(v)
    if total%2:return False
    p=[0]
    for d in v:p.append(p[-1]+d)
    j=n
    for k in range(1,n+1):
        while j>k and v[j-1]<k:j-=1
        j=max(j,k)
        if p[k]>k*(k-1)+k*(j-k)+total-p[j]:return False
    return True

def GR(rows,cols):
    # Gale-Ryser for row degrees; sorted by size.
    if sum(rows)!=sum(cols) or min(cols)<0 or min(rows)<0 or max(cols)>len(rows) or max(rows)>len(cols):return False
    rows=sorted(rows,reverse=True);cols=sorted(cols);s=0;j=0;p=0
    for k,r in enumerate(rows,1):
        s+=r
        while j<len(cols) and cols[j]<k:p+=cols[j];j+=1
        if s>p+(len(cols)-j)*k:return False
    return True

def target_set(t,k):
    T=[]
    for i in range(1,k//2+1):T.extend([i,t+1-i])
    if k%2:T.append(t//2)
    return sorted(T)

def splits(t):
    h=t//2;j=h//2
    if h%2:return (j,j+1),(j-1,j+2)
    return (j-1,j+1),(j-2,j+2)

def pair_rows(m,S1,S2,k,l,tries=15):
    if m>(k+1)*(l+1):return None
    # Cheap necessary coordinate sums: fill the smallest first coordinates.
    a,b=divmod(m,l+1);mn1=(l+1)*a*(a-1)//2+a*b
    a,b=divmod(m,k+1);mn2=(k+1)*a*(a-1)//2+a*b
    if not mn1<=S1<=m*k-mn1 or not mn2<=S2<=m*l-mn2:return None
    pts=[(i,j) for i in range(k+1) for j in range(l+1)]
    # Build small weighted-sum ideal, then increase coordinates exactly.
    weights=[(1,1),(S2 or 1,S1 or 1),(2*(S2 or 1),S1 or 1),(S2 or 1,2*(S1 or 1)),(3,2),(2,3),(3,1),(1,3),(4,1),(1,4),(5,4),(4,5),(5,3),(3,5),(1,2),(2,1)]
    for a,b in weights[:tries]:
        rows=sorted(pts,key=lambda z:(a*z[0]+b*z[1],abs(z[0]-z[1]),z[0],z[1]))[:m]
        if sum(x for x,y in rows)>S1 or sum(y for x,y in rows)>S2:continue
        # First use monotone coordinate increments (fast, preserves injectivity).
        out=[list(z) for z in rows]
        ok=True
        for t,(S,cap) in enumerate(((S1,k),(S2,l))):
            rem=S-sum(z[t] for z in out);q,r=divmod(rem,m)
            if max(z[t] for z in out)+q+(r>0)>cap:ok=False;break
            for z in out:z[t]+=q
            order=sorted(range(m),key=lambda j:(-out[j][t],j))
            for j in order[:r]:out[j][t]+=1
        if ok and len(set(map(tuple,out)))==m:return out
        # More general unit moves into vacant cells, preserving other sum.
        for order in [(0,1),(1,0)]:
            U=set(rows);cur=[sum(z[0] for z in U),sum(z[1] for z in U)]
            for t in order:
                cap=(k,l)[t];S=(S1,S2)[t]
                while cur[t]<S:
                    cand=[]
                    for p in U:
                        if p[t]>=cap:continue
                        q=(p[0]+(t==0),p[1]+(t==1))
                        if q not in U:cand.append((p,q))
                    if not cand:break
                    # Spread the rows among both coordinate values.
                    cnt={}
                    for p in U:cnt[p[t]]=cnt.get(p[t],0)+1
                    p,q=min(cand,key=lambda pq:(cnt.get(pq[1][t],0)-cnt.get(pq[0][t],0),pq[0][t],pq[0]))
                    U.remove(p);U.add(q);cur[t]+=1
            if cur==[S1,S2]:return sorted(U)
    return None

def params(d,t,k,r,isa,make=False,fixed=False):
    h=t//2;n=d+1+r;m=n-t-2-k
    if m<=0 or (d*r)%2:return None
    T=target_set(t,k);TS=set(T);O=[i for i in range(1,t+1) if i not in TS]
    base=r-t-k
    c=[base+(i if isa else t-i)+(i in TS) for i in range(1,t+1)]
    if min(c)<0 or max(c)>m:return None
    c1=[c[i-1] for i in T];c2=[c[i-1] for i in O]
    rows=balanced_pairs(m,sum(c1),sum(c2),k) if fixed else pair_rows(m,sum(c1),sum(c2),k,t-k)
    if rows is None:return None
    if not GR([z[0] for z in rows],c1) or not GR([z[1] for z in rows],c2):return None
    ab=((1,h-1),(2,h-2))[not isa] if fixed else splits(t)[not isa];z=[base+a+2 for a in ab]
    if min(z)<0 or sum(z)>m:return None
    deg=[r-t-1]*k+[r-i-j-(b<sum(z)) for b,(i,j) in enumerate(rows)]
    if not EG(deg):return None
    return (T,O,rows,c1,c2,z,deg,ab) if make else True

def side(d,t,k,r,isa,fixed=False):
    n=d+1+r;h=t//2;s0=t;s1=t+1;start=t+2+k;m=n-start
    T,O,rows,c1,c2,z,deg,ab=params(d,t,k,r,isa,True,fixed)
    a=[0]*n
    def edge(i,j):a[i]|=1<<j;a[j]|=1<<i
    for i in range(t):
        for j in range(i+1,t):
            if (i+j>=t-1)==isa:edge(i,j)
    edge(s0,s1);grp=list(range(h,t)) if isa else list(range(h))
    for j,i in enumerate(grp):edge(i,s0 if j<ab[0] else s1)
    for j,i in enumerate(T):edge(i-1,t+2+j)
    mm1=realize_bipartite([x for x,y in rows],c1);mm2=realize_bipartite([y for x,y in rows],c2)
    for j,(b1,b2) in enumerate(zip(mm1,mm2)):
        b=start+j
        for p,i in enumerate(T):
            if not (b1>>p)&1:edge(b,i-1)
        for p,i in enumerate(O):
            if not (b2>>p)&1:edge(b,i-1)
        if j>=z[0]:edge(b,s0)
        if j<z[0] or j>=z[0]+z[1]:edge(b,s1)
    comp=havel_hakimi(deg);full=(1<<len(deg))-1
    for i,x in enumerate(comp):a[t+2+i]|=(full^x^(1<<i))<<(t+2)
    for i,x in enumerate(a):assert x.bit_count()==d-(1 if i<t else 2 if i<t+2 else 0)
    return a,rows,T,ab

def build(d,t,k,rA,rB,fixed=False):
    A,pa,T,aa=side(d,t,k,rA,True,fixed);B,pb,TB,ab=side(d,t,k,rB,False,fixed);assert T==TB
    na=len(A);n=na+len(B);h=t//2;a=A+[x<<na for x in B]
    for i in range(t):a[i]|=1<<(na+i);a[na+i]|=1<<i
    for i in range(t,t+2):
        for j in range(t,t+2):a[i]|=1<<(na+j);a[na+j]|=1<<i
    p={}
    for off,r,other,isa,rows,alpha in ((0,rA,rB,True,pa,aa),(na,rB,rA,False,pb,ab)):
        for i in range(1,t+1):
            g=i-(i>h)
            if not isa:g=t-1-g
            p[off+i-1]=(d+r+g+2*((i>h)==isa),0)
        for j,s in enumerate(alpha):p[off+t+j]=(d+1+rA+rB-h-k+s,0)
        for j,i in enumerate(T):p[off+t+2+j]=(r+1,other-i if isa else other-t+i)
        for j,(i,l) in enumerate(rows):p[off+t+2+k+j]=(r+t+2-i-l,i)
    assert len(set(p.values()))==n
    assert all(x.bit_count()==d for x in a)
    return a,p

FLEX_PARAMS = {
    104: (34,13,100,64),
    106: (36,13,102,64),
    107: (36,13,102,64),
    108: (38,14,104,64),
    109: (38,14,104,64),
    110: (38,14,106,66),
    111: (38,14,106,66),
    112: (40,12,108,66),
    113: (38,14,108,68),
    114: (42,11,110,66),
    115: (42,10,110,66),
    116: (42,13,112,68),
    117: (42,13,112,68),
    118: (44,10,114,68),
    119: (44,10,114,68),
    120: (44,12,116,70),
    121: (44,12,116,70),
    122: (44,14,118,72),
    123: (46,10,118,70),
    124: (46,12,120,72),
    125: (46,12,120,72),
    126: (46,14,122,74),
    127: (46,14,122,74),
    128: (48,11,124,74),
    129: (48,11,124,74),
    130: (48,13,126,76),
    131: (48,13,126,76),
    132: (48,15,128,78),
    133: (50,11,128,76),
    134: (50,13,130,78),
    135: (50,13,130,78),
    136: (50,15,132,80),
    137: (50,15,132,80),
    138: (52,12,134,80),
    139: (52,12,134,80),
    140: (52,14,136,82),
    141: (52,14,136,82),
    142: (52,16,138,84),
    143: (54,12,138,82),
    144: (54,14,140,84),
    145: (54,14,140,84),
    146: (54,16,142,86),
    147: (54,16,142,86),
    148: (56,13,144,86),
    149: (56,13,144,86),
    150: (56,15,146,88),
    151: (56,15,146,88),
    152: (56,17,148,90),
    153: (58,13,148,88),
    154: (58,15,150,90),
    155: (58,15,150,90),
    156: (58,17,152,92),
    157: (58,17,152,92),
    158: (60,14,154,92),
    159: (60,14,154,92),
    160: (60,16,156,94),
    161: (60,16,156,94),
}

def chosen(d):
    if d in FLEX_PARAMS:return (*FLEX_PARAMS[d],False)
    if d>=162:
        t=2*((d-6)//6);return t,t//2,3*t+2,2*t,True
    raise ValueError(f'No deterministic parameters recorded for degree {d}')

def check_params(d,t,k,rA,rB,fixed):
    h=t//2
    assert t%2==0 and h>=3 and 1<=k<t
    assert not fixed or (k==h and h>=5)
    ab=((1,h-1),(2,h-2)) if fixed else splits(t)
    vals=ab[0]+ab[1]
    assert len(set(vals))==4 and min(vals)>=0 and sum(ab[0])==sum(ab[1])==h
    assert rA==rB+t+2 and rB>=t+1 and d>=rA+4
    assert rB>=t+h+k-min(vals)+1
    assert (d*rA)%2==(d*rB)%2==0
    assert params(d,t,k,rA,True,fixed=fixed) and params(d,t,k,rB,False,fixed=fixed)

def certify():
    ds=[104]+list(range(106,2406))
    for d in ds:check_params(d,*chosen(d))
    print(f'PASS {len(ds)} degrees: 104 and 106..2405, exact Gale-Ryser and Erdos-Gallai')

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('d',type=int,nargs='?');ap.add_argument('--certify',action='store_true');ap.add_argument('--params',nargs=4,type=int);ap.add_argument('--fixed',action='store_true');ap.add_argument('--all',action='store_true');ap.add_argument('--dump')
    x=ap.parse_args()
    if x.certify:certify();return
    d=x.d;assert d is not None
    t,k,ra,rb,fixed=(*x.params,x.fixed) if x.params else chosen(d)
    check_params(d,t,k,ra,rb,fixed)
    a,p=build(d,t,k,ra,rb,fixed);n=len(a)
    if x.dump:
        nb=((n+63)//64)*8
        with open(x.dump,'wb') as f:
            f.write(struct.pack('<III',n,d,nb))
            for i,z in enumerate(a):f.write(z.to_bytes(nb,'little'));f.write(struct.pack('<II',*p[i]))
    test=range(n) if x.all else random.Random(24).sample(range(n),min(n,100))
    for i in test:
        prof=bfs(a,i);assert len(prof)<=4,(i,prof)
        z=(prof[1],prof[3] if len(prof)==4 else 0);assert z==p[i],(d,i,z,p[i],prof)
    print('PASS d',d,'t',t,'k',k,'rA',ra,'rB',rb,'n',n,'BFS',len(test),'unique',len(set(p.values())))
if __name__=='__main__':main()
