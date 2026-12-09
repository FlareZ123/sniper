"""Exact rotation/port certificate for D=h=8,q=4,k=2,3 at a=12.
No external dependencies, floating-point arithmetic, or host-size cutoff.
Run Python 3.10+; mathematical completeness is proved in the companion note.
"""
from itertools import product, permutations, combinations, combinations_with_replacement
from collections import Counter
from functools import lru_cache

def cd(n,d):return -(-n//d)
GRAPHS={2:[((0,1),(2,3)),((0,1),(1,2))],3:[((0,1),(2,3),(4,5)),((0,1),(1,2),(3,4)),((0,1),(1,2),(2,3)),((0,1),(0,2),(0,3))]}

def squares(es):
    n=8; nb=[set() for _ in range(n)]
    for a,b in es:nb[a].add(b);nb[b].add(a)
    opts=[(a,b) for a,b in es]+[(a,v,b) for v in range(n) for a,b in combinations(sorted(nb[v]),2)]
    for f in range(0,len(es)+1):
      for ss in combinations_with_replacement(opts,f):
        sc=Counter(v for sq in ss for v in sq)
        if any(sc[v]>len(nb[v]) for v in sc):continue
        side=Counter(tuple(sorted((v,w))) for sq in ss for v,w in zip(sq,sq[1:]))
        if any(x>2 for x in side.values()):continue
        f3=sum(len(sq)==3 for sq in ss);q=4-f3
        A=2*len(es)-sum(side.values())
        if A>q:continue
        yield ss,q,nb

# local profile (bad count, HH+OO bad count, O degree, U count, overlap U count,
# T flag, active square bit mask, available good-square-port bit mask,
# bad corner stubs, active-overlap square mask, good corners with two U arms).
# Direction labels 0..7 are high S neighbors, 8 is low S, 9 is O.
@lru_cache(None)
def local(v,nbr,spec,q):
    d=len(nbr);out=set()
    dirs=set(permutations(nbr+(8,)*(4-d)))
    for dd in dirs:
        if d and dd[0]!=nbr[0]:continue
        ls=[i for i in range(4) if dd[i]==8]
        for ob in product((8,9),repeat=len(ls)):
            ds=list(dd)
            for i,a in zip(ls,ob):ds[i]=a
            if not d and tuple(ds)!=min(tuple(ds[i:]+ds[:i]) for i in range(4)):continue
            cs=[tuple(sorted((ds[i],ds[(i+1)%4]))) for i in range(4)]
            cands=[[i for i,c in enumerate(cs) if c==req] for j,req,kind in spec]
            if any(not a for a in cands):continue
            for assign in product(*cands):
                if len(set(assign))<len(assign):continue
                lab={i:(j,kind) for i,(j,req,kind) in zip(assign,spec)}
                opt=[i for i,c in enumerate(cs) if i not in lab and c==(8,8)]
                for gbits in product((0,1),repeat=len(opt)):
                    good={i for i,b in zip(opt,gbits) if b}
                    bad=tuple(sorted(cs[i] for i in range(4) if i not in good and i not in lab))
                    B=len(bad)
                    if B>q:continue
                    hhoo=sum(c==(9,9) or c[1]<8 for c in bad)
                    ue=[];T=0
                    # U possible iff low S arm has some nongood side, not shared between squares, not in 3-high square.
                    for i,x in enumerate(ds):
                        if x!=8:continue
                        sides=((i-1)%4,i);sq=[lab[k] for k in sides if k in lab];ng=sum(k in good for k in sides)
                        if len(sq)==2 and all(kind==2 for j,kind in sq):T=1
                        if len(sq)==2 or ng==2 or any(kind==3 for j,kind in sq):continue
                        ue.append((i,ng,tuple(j for j,kind in sq)))
                    for ub in product((0,1),repeat=len(ue)):
                        U=sum(ub);O=sum(b and ng for b,(i,ng,sq) in zip(ub,ue));act=0;port=0;ao=0
                        uidx={i for bit,(i,ng,sq) in zip(ub,ue) if bit}
                        gu=sum(i in uidx and (i+1)%4 in uidx for i in good)
                        for bit,(i,ng,sq) in zip(ub,ue):
                            if sq:
                                if bit:
                                    act|=1<<sq[0]
                                    if ng:ao|=1<<sq[0]
                                elif ng==1:port|=1<<sq[0]
                        out.add((B,hhoo,ds.count(9),U,O,T,act,port,bad,ao,gu))
    return tuple(sorted(out))

def patterns(es,ss,q,nb):
    spec=[[] for _ in range(8)]
    for j,sq in enumerate(ss):
        for i,v in enumerate(sq):
            req=tuple(sorted((sq[i-1] if i>0 else 8,sq[i+1] if i<len(sq)-1 else 8)))
            spec[v].append((j,req,len(sq)))
    return [local(v,tuple(sorted(nb[v])),tuple(spec[v]),q) for v in range(8)]

@lru_cache(None)
def indsets(es,pure):
    return [(m.bit_count(),m) for m in range(1<<8) if m&~pure==0 and not any(m>>a&1 and m>>b&1 for a,b in es)]

def bound(es,ss,prof,p,safe=0,clean=()):
    pure=sum((x[2]==0 or x[5])<<i for i,x in enumerate(prof))
    T=sum(x[5]<<i for i,x in enumerate(prof));U=sum(x[3] for x in prof);E=sum(max(0,x[2]-3) for x in prof)
    best=0;bestinfo=None
    for h,m in indsets(es,pure):
        up=sum(x[3] for i,x in enumerate(prof) if m>>i&1 and not(T>>i&1))
        N=max(0,cd(6*p+3*U-6*up-4*E+3*safe,6))
        L=0;leaf_o=0;leaf_n=0
        count=[0]*8
        for j,sq in enumerate(ss):
            if len(sq)!=2:continue
            a,b=sq
            for v,w in ((a,b),(b,a)):
                if not(m>>v&1) and not((m&T)>>w&1) and prof[v][7]>>j&1:
                    count[v]+=1
            if prof[a][6]>>j&1 and bool(m>>a&1)!=bool(m>>b&1):
                v=b if m>>a&1 else a
                if prof[v][9]>>j&1:leaf_o+=1
                else:leaf_n+=1
        for a,b in clean:
            v=b if m>>a&1 else a
            count[v]+=1
        L=max(cd(sum(count),2),max(count))
        L+=sum(1 for v in range(8) if T>>v&1 and not(m>>v&1) and not any(m>>w&1 and T>>w&1 for a,b in es for w in ([b] if a==v else [a] if b==v else [])))
        lo=cd(leaf_o,2);ln=cd(leaf_n,2);l=lo+ln
        score=max(h+cd(3*(N+L),8),h+l+cd(3*max(0,N-2*l),8),h+lo+cd(3*max(0,N+L-2*lo),8))
        if score>best:best=score;bestinfo=(h,m,N,L)
        if best>=13:return best,bestinfo
    return best,bestinfo

def profiles(es,ss,q,opts):
    nz=1+max(v for e in es for v in e)
    # symmetry among isolated highs (local rotation signatures same)
    assert all(opts[v]==opts[nz] for v in range(nz,8))
    prof=[]
    def rec(v,B,HH,O,act):
        if v==8:
            if O%2 or B<q:return
            if act:return
            oo=sum(len(sq)==2 and all(prof[v][9]>>j&1 for v in sq) for j,sq in enumerate(ss))
            if oo>sum(x[10] for x in prof):return
            yield tuple(prof),B
            return
        cap=2*q-B-HH
        start=opts[v].index(prof[-1]) if v>nz else 0
        for x in opts[v][start:]:
            if x[0]+x[1]>cap:continue
            # ensure active status matches when second endpoint reached
            mask=sum(1<<j for j,sq in enumerate(ss) if len(sq)==2 and v==sq[1])
            if (act^x[6])&mask:continue
            prof.append(x)
            yield from rec(v+1,B+x[0],HH+x[1],O+x[4],act^x[6])
            prof.pop()
    yield from rec(0,0,0,0,0)

def refine(es,ss,q,prof,p):
    d=Counter(v for e in es for v in e)
    assert tuple(es)==tuple(ss) and sum(x[0] for x in prof)==8 and q==4
    k=len(es);extra=4-k
    if any(x[0]>d[v]+extra for v,x in enumerate(prof)):return 'extra'
    # all extra-face high corners with no high-S neighbor; each has types SS or SO.
    ex=[v for v,x in enumerate(prof) for b in x[8] if b[0]>=8]
    if len(ex)!=2*extra:return 'count'
    dy=sum(b==(8,8) for v,x in enumerate(prof) for b in x[8])//2
    dy=min(dy,extra)
    clean=[];s=0;r2=0
    for j,(a,b) in enumerate(es):
        if d[a]==d[b]==prof[a][0]==prof[b][0]==1:
            r=prof[a][3]+prof[b][3]-2*(prof[a][6]>>j&1)
            if r==0:clean.append((a,b))
            elif r==1:s+=1
            elif r==2:r2+=1
            else:raise ValueError(r)
    if r2>dy:return 'double-Y'
    val,_=bound(es,ss,prof,p,s,clean)
    if val>=13:return 'packing'
    # The last six signatures have one extra face. Both SO corners
    # force a common O neighbor, impossible for an S-adjacent high pair.
    # Both SS corners force a common S neighbor, not U. If an isolate
    # has just that bad corner, at most one other U arm is possible.
    exstubs=[(v,b) for v,x in enumerate(prof) for b in x[8] if b[0]>=8]
    if extra==1:
        (v,b),(w,c)=exstubs
        assert v!=w
        if b==c==(8,9) and tuple(sorted((v,w))) in es:return 'OO-short-cycle'
        if b==c==(8,8) and any(d[x]==0 and prof[x][3]>1 for x in (v,w)):
            return 'SS-common-low'
    raise AssertionError(('unclosed profile',es,ss,q,prof,p))


def main():
    expected=[(208226,4),(44413,0),(44576,348),(27624,8),(11027,0),(66,0)]
    total=0;ordinary=0;refined=Counter();idx=0
    for k in (2,3):
        for es in GRAPHS[k]:
            ct=nf=0
            for ss,q,nb in squares(es):
                opts=patterns(es,ss,q,nb)
                for prof,B in profiles(es,ss,q,opts):
                    ct+=1
                    p=32-sum(map(len,ss))-B
                    val,_=bound(es,ss,prof,p)
                    if val<13:
                        nf+=1
                        refined[refine(es,ss,q,prof,p)]+=1
                    else:ordinary+=1
            assert (ct,nf)==expected[idx],(es,ct,nf)
            idx+=1;total+=ct
            print(es,ct,nf,flush=True)
    assert total==335932 and ordinary==335572
    assert refined==Counter({'extra':92,'double-Y':145,'packing':117,
                             'OO-short-cycle':5,'SS-common-low':1}),refined
    print('PASS:',total,'profiles;',ordinary,'initial packing exclusions;',dict(refined))

if __name__=='__main__':
    main()
