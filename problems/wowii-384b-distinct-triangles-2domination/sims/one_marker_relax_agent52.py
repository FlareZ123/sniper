#!/usr/bin/env python3
"""One-marker side-conditioned local rank relaxation; exact standard-library replay.
Search is separate and floating-point results are never used as evidence.
"""
from collections import Counter
from functools import lru_cache
from itertools import product, combinations_with_replacement
from math import comb, lcm
from pathlib import Path
import gzip, json, sys
from check_regular_two_marker_agent52 import records

C=lambda a,b:comb(a,b) if 0<=b<=a else 0
# A,B,M: nonempty A only, nonempty B only, or both.
BRANCHES=('AA','AB','AM','BB','BM','MM')
AOK=lambda x:x!='B'
BOK=lambda x:x!='A'

# W classes a,u,z,heavy,ordinary,b,heavy,ordinary; P endpoints 8,9;
# distinguished A blocker 10 and B ordinary guard 11.
BASE=(0,1,2,3,4,5,6,7,8,9,3,7)
FIXED={0:(1,2,0),1:(1,1,1),2:(2,2,0),5:(1,2,0)}

@lru_cache(None)
def edgecap(n, H,O,L,U,Z,M,used,needtight,needtied):
    """Max upper bound for side-induced edges and edges to M marked neighbors.
    H heavy, O ordinary, L strict tight, U u-tight, Z z-tight slots.
    used=0 opposite W, 1 same-side W, 2 marked center.
    needtight=0 no restriction,1 some tight,2 strict tight.
    needtied requires all available tied tights among neighbors.
    """
    if n<0 or n>H+O+L+U+Z or min(H,O,L,U,Z,M)<0:return -1
    mx=-1
    for kH in range(min(n,H)+1):
      for kL in range(min(n-kH,L)+1):
        for kU in range(min(n-kH-kL,U)+1):
          for kZ in range(min(n-kH-kL-kU,Z)+1):
            kO=n-kH-kL-kU-kZ
            if not 0<=kO<=O:continue
            if needtight==1 and kL+kU+kZ==0:continue
            if needtight==2 and kL==0:continue
            if needtied and (kU!=U or kZ!=Z):continue
            if used==2 and kL+kZ:continue # no P edges at strict or z tights
            # residual W/P budgets. Ordinary: combined budget one.
            ow=1-int(used!=0)
            lr=1-int(used==1)
            zr=2-int(used==1)
            uw=1-int(used==1)
            up=1-int(used==2)
            R=kO*ow+kL*lr+kZ*zr+kU*(uw+min(up,M))
            V=kO*min(ow,kH+M)+kL*min(lr,kH)+kZ*min(zr,kH)+kU*(min(uw,kH)+min(up,M))
            nn=kO+kL+kU+kZ
            mx=max(mx,C(kH,2)+kH*M+min((R+V)//2,C(nn,2)+V))
    return mx


def branch_reason(prof,br):
    a,u,z,b,s,t=prof
    regular=u==0 and a+b==2
    if br=='BB':return 'no A endpoint'
    if br=='BM' and not u:return 'no A blocker'
    if br=='MM' and not u and not s:return 'no heavy blocker'
    if br=='MM' and regular and (z or a==2):return 'regular blocker flip'
    if br=='AA' and z:return 'unguarded z'
    if br=='AM' and z>=2:return 'two z guards'
    if br=='AM' and z and regular:return 'no degree-three guard label'
    return None


def families(h):
    q=(h-1)//2
    return tuple((p,x,y) for p,x,y in product(range(2),range(q+1),range(q)) if q<p+x+y<=q+3)

@lru_cache(None)
def sample_numerator(q,side,na,nb,e,p,x,y):
    # W role 0=A, 1=B. Marked role 2. Unconditional failure count numerator.
    if side==2:
        if p==0:return 0
        return C(q-na,x-na)*C(q-1-nb,y-nb)
    a=q-int(side==0);b=q-1-int(side==1)
    X=x-int(side==0);Y=y-int(side==1)
    lim=1-e*(1-p)
    if lim<0:return 0
    return sum(C(na,da)*C(nb,db)*C(a-na,X-na+da)*C(b-nb,Y-nb+db)
               for da in range(lim+1) for db in range(lim-da+1))


def denominator(q,f):
    p,x,y=f
    return C(q,x)*C(q-1,y)*(p+x+y-q)


def options(h,prof,br):
    """Returns slots, list of local options per slot type, and guard applicability.
    Each option: (rank cap, role, A-neighbor count, B-neighbor count,
                  number of P-neighbors, 5 exact balance entries, guard score).
    """
    if branch_reason(prof,br):return None
    a,u,z,b,s,t=prof;q=(h-1)//2
    slots=[a,u,z,s,q-a-u-z-s,b,t,q-1-b-t,1,1,0,0]
    if br=='MM' and not u:
        slots[3]-=1;slots[10]=1
    if br=='AM' and z:
        slots[7]-=1;slots[11]=1
    if min(slots)<0:return None
    assert sum(slots)==h
    guard=br in ('AA','AM')
    allowedA=sum(1<<j for j in range(2) if AOK(br[j]))
    allowedB=sum(1<<j for j in range(2) if BOK(br[j]))
    rows=[[] for _ in slots]
    tight3=a+u+b
    # capacity order H,O,L,U,Z
    origA=(s,q-a-u-z-s,a,u,z)
    origB=(t,q-1-b-t,b,0,0)
    idx={0:2,1:3,2:4,3:0,4:1,5:2,6:0,7:1}
    for typ,number in enumerate(slots):
        if not number:continue
        base=BASE[typ]
        if base<8:
            side=int(base>=5)
            own0,opp0=(origA,origB) if side==0 else (origB,origA)
            own=list(own0);opp=list(opp0);own[idx[base]]-=1
            # Two degree-three tight vertices have labels 2,3 and are nonadjacent.
            if tight3==2 and base in (0,1,5):
                own[2]=own[3]=opp[2]=opp[3]=0
            ma,mb=(allowedA,allowedB)
            allowed=ma if side==0 else mb
            for i,c,mask in product(range(sum(own)+1),range(sum(opp)+1),range(4)):
                if mask&~allowed:continue
                e=mask.bit_count();d=i+c+e
                if d<3 or c<i+side or c+e<2:continue
                if base in FIXED:
                    if (i,c,e)!=FIXED[base]:continue
                else:
                    if c+e<3:continue
                    if (i+e>=2)!=(base in (3,6)):continue
                if tight3==2 and base not in (0,1,5) and d==3:continue
                if typ==10 and not(c==1 and e==2 and i<=1):continue
                if typ==11 and not(i==0 and c==2 and mask==2):continue
                tied=(side==0 and c==i)
                if tied and base==3:
                    # Flipping a non-tight A tie keeps it heavy.  New B-side tights
                    # have degree at most four, so all old and new tight labels lie 2..6.
                    g0=a+u+z-b;gmax=min(c,5-(a+u+z+b))
                    if gmax<g0 or (gmax==g0 and s>t+c-g0+1):continue
                ob=opp[:];ne=0
                if tied:ob[2]=0 # no B tight (margin one) adjacent to an A tie
                if side==1 and c==i+1:ob[3]=ob[4]=0 # no tied A neighbor
                if base==6:ne=2 if c==i+1 else 1
                ownP=(mask&allowed).bit_count()
                oppP=(mask&(mb if side==0 else ma)).bit_count()
                E1=edgecap(i,*own,ownP,1,0,int(tied))
                E2=edgecap(c,*ob,oppP,0,ne,0)
                if E1<0 or E2<0:continue
                cap=min(C(d,2),i*c+E1+E2+C(e,2),h+1)
                if base==2:cap=min(cap,4 if u else 5 if z>=2 else 6)
                if typ==10 and i==1 and z:cap=min(cap,4)
                if typ==11:cap=min(cap,2)
                if cap<2:continue
                na,nb=(i,c) if side==0 else (c,i)
                bal=(c,int(mask&1!=0),int(mask&2!=0),0,0) if side==0 else (-c,0,0,int(mask&1!=0),int(mask&2!=0))
                gs=-int(i>=2) if side==0 else 2*int(c==2)
                rows[typ].append((cap,side,na,nb,e,bal,gs if guard else 0))
        else:
            j=typ-8
            for na,nb in product(range(q+1),range(q)):
                if (na>0)!=AOK(br[j]) or (nb>0)!=BOK(br[j]):continue
                E1=edgecap(na,*origA,int(AOK(br[1-j])),2,0,0)
                E2=edgecap(nb,*origB,int(BOK(br[1-j])),2,0,0)
                if E1<0 or E2<0:continue
                cap=min(h+1,C(na+nb+1,2)+1,na*nb+E1+E2+1)
                if cap<2:continue
                bal=(0,-na,0,-nb,0) if j==0 else (0,0,-na,0,-nb)
                gs=int(na==1) if guard else 0
                rows[typ].append((cap,2,na,nb,0,bal,gs))
        rows[typ]=sorted(set(rows[typ]))
    return slots,rows,guard


def capok(h,slots,rows):
    cs=sorted(max((r[0] for r in row),default=0) for n,row in zip(slots,rows) for _ in range(n))
    return all(c>=r for c,r in zip(cs,range(2,h+2)))


def exact_gap(h,slots,rows,guard,cert):
    """Return exact integer gap max-score minus weighted required score.
    cert = (rank_weights, [[p,x,y,w],...], guard_weight, 5 balance weights).
    Rank weights indexed by r=3,...,h+1. All inequality weights nonnegative.
    Scores use rational sample probabilities; LCM clears denominators.
    """
    rw,sw,gw,bw=cert;q=(h-1)//2
    assert len(rw)==h-1 and len(bw)==5
    assert all(type(w)==int and w>=0 for w in rw+[gw])
    assert all(type(w)==int for w in bw)
    assert guard or not gw
    fam=set(families(h));seen=set();ds=[]
    for p,x,y,w in sw:
        assert (p,x,y) in fam and (p,x,y) not in seen and type(w)==int and w>0
        seen.add((p,x,y));ds.append(denominator(q,(p,x,y)))
    L=lcm(*ds) if ds else 1
    rankcum=[0]*(h+2)
    for r,w in enumerate(rw,3):rankcum[r]=rankcum[r-1]+w
    target=L*(sum((h+2-r)*w for r,w in enumerate(rw,3))+sum(w for p,x,y,w in sw))
    ws=[(p,x,y,w*(L//d)) for (p,x,y,w),d in zip(sw,ds)]
    val=0
    for n,row in zip(slots,rows):
        if not n:continue
        vals=[]
        for cap,side,na,nb,e,bal,gs in row:
            v=L*(rankcum[cap]+gw*gs+sum(x*y for x,y in zip(bal,bw)))
            v+=sum(w*sample_numerator(q,side,na,nb,e,p,x,y) for p,x,y,w in ws)
            vals.append(v)
        assert vals
        val+=n*max(vals)
    return val-target


def verify(path):
    with gzip.open(path,'rt') as f:certs=json.load(f)
    mp={}
    for h,pr,br,cert in certs:
        key=(h,tuple(pr),br);assert key not in mp;mp[key]=cert
    used=set();counts=Counter();profile_rem=Counter();branch_rem=Counter();rankrem=[]
    for h,pr in records(1):
        remains=[]
        for br in BRANCHES:
            counts['branches']+=1
            key=(h,pr,br);O=options(h,pr,br)
            if O is None:
                assert key not in mp;counts['structural']+=1;continue
            slots,rows,guard=O
            if not capok(h,slots,rows):
                assert key not in mp;counts['cap']+=1;continue
            if key in mp:
                assert exact_gap(h,slots,rows,guard,mp[key])<0,key
                used.add(key);counts['integer']+=1
            else:
                remains.append(br);branch_rem[br]+=1;counts['open branches']+=1
        if remains:profile_rem[h]+=1;rankrem.append((h,pr,remains))
        else:counts['excluded profiles']+=1
    assert used==set(mp)
    print(dict(counts));print('remaining branches',dict(branch_rem));print('remaining profiles',dict(profile_rem));print('remaining total',sum(profile_rem.values()))
    return rankrem

if __name__=='__main__':
    verify(sys.argv[1])
