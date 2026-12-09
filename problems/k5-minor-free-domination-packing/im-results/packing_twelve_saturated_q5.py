import packing_twelve_rotation_extension as r
from itertools import product
from collections import Counter
import sys,time

def forest(lengths,h):
    n=0;es=[]
    for ell in lengths:
        es += [(n+i,n+i+1) for i in range(ell-1)];n+=ell
    assert n<=h
    return tuple(es)

def exact_bound(h,es,prof,p,safe,clean,general):
    pure=sum((x[2]==0 or x[5])<<i for i,x in enumerate(prof));T=sum(x[5]<<i for i,x in enumerate(prof))
    U=sum(x[3] for x in prof);ne=r.neighbors(h,es);best=0;bestinfo=None
    assert all(x[2]<=1 for x in prof)
    for H,m in r.indsets(h,es,pure):
        up=sum(x[3] for i,x in enumerate(prof) if m>>i&1 and not(T>>i&1))
        N=max(0,r.cd(2*p+U-2*up+safe,2))
        if H+r.cd(3*N,8)>=13:return 13,(H,m,N,0)
        leaf_o=0;leaf_n=0;count=[0]*h
        for j,(a,b) in enumerate(es):
            for v,w in ((a,b),(b,a)):
                if m>>v&1 or (m&T)>>w&1:continue
                if general:
                    ok=not(T>>v&1) and not(prof[v][6]>>j&1)
                else:ok=bool(prof[v][7]>>j&1)
                if ok:count[v]+=1
            if prof[a][6]>>j&1 and bool(m>>a&1)!=bool(m>>b&1):
                selected=a if m>>a&1 else b;v=b if selected==a else a
                if not(T>>selected&1):
                    if prof[v][9]>>j&1:leaf_o+=1
                    else:leaf_n+=1
        for a,b in clean:
            if not(m>>a&1):count[a]+=1
            elif not(m>>b&1):count[b]+=1
            else:raise AssertionError('not independent')
        L=max(r.cd(sum(count),2),max(count))
        L+=sum(1 for v in range(h) if T>>v&1 and not(m>>v&1) and not(ne[v]&m&T))
        lo=r.cd(leaf_o,2);ln=r.cd(leaf_n,2);l=lo+ln
        score=max(H+r.cd(3*(N+L),8),H+l+r.cd(3*max(0,N-2*l),8),H+lo+r.cd(3*max(0,N+L-2*lo),8))
        if score>best:best=score;bestinfo=(H,m,N,L,lo,ln)
        if best>=13:return best,bestinfo
    return best,bestinfo

def run(h,q,es,Bwant,Wwant):
    k=len(es);extra=q-k;R=4*h;d=[sum(v in e for e in es) for v in range(h)];nb=[set() for _ in range(h)]
    for a,b in es:nb[a].add(b);nb[b].add(a)
    ts=(0,)*h;ss=es
    opts=r.patterns(h,es,ss,q,nb,ts)
    if Bwant==2*q:
        opts=[tuple(x for x in a if x[1]==0 and d[v]<=x[0]<=min(2,d[v]+extra)) for v,a in enumerate(opts)]
    else:
        assert Bwant==2*q-1 and Wwant==1 and k==q and d.count(2)==1
        opts=[tuple(x for x in a if x[0]==int(d[v]>0) and x[1]==int(d[v]==2)) for v,a in enumerate(opts)]
    p=R-2*k-Bwant;ct=0;fails=0;filt=Counter();sigs=Counter()
    nz=1+max(max(e) for e in es)
    for prof,B in r.profiles(h,nz,es,ss,q,opts,ts):
        if B!=Bwant or sum(x[1] for x in prof)!=Wwant:continue
        ct+=1
        # All active square U bits and overlap parity already checked by profiles.
        clean=[];safe=0;doubles=0;bad_u=0
        for j,(a,b) in enumerate(es):
            if d[a]==d[b]==prof[a][0]==prof[b][0]==1:
                v=prof[a][3]+prof[b][3]-2*int(bool(prof[a][6]>>j&1))
                if v==0:clean.append((a,b))
                elif v==1:safe+=1
                elif v==2:doubles+=1
                else:raise AssertionError(v)
        if extra:
            # Exactly one extra face with two corners, from saturated budget.
            ex=[(v,b) for v,x in enumerate(prof) for b in x[8] if b[0]>=h]
            assert len(ex)==2*extra
            if doubles>min(extra,sum(b==(h,h) for v,b in ex)//2):filt['double-Y']+=1;continue
            if extra==1:
                (v,b),(w,c)=ex
                if v==w:filt['face-simple']+=1;continue
                if b==c==(h,h+1) and tuple(sorted((v,w))) in es:filt['short-SOO']+=1;continue
                if b==c==(h,h) and any(d[i]==0 and prof[i][3]>1 for i in (v,w)):filt['common-low']+=1;continue
            general=False
        else:
            if doubles:filt['double-Y']+=1;continue
            endpoint_bad=sum(x[3]-x[6].bit_count() for v,x in enumerate(prof) if d[v]==1)
            u_T=sum(x[3] for x in prof if x[5]);gu=sum(x[10] for x in prof)
            oo=sum(all(prof[v][9]>>j&1 for v in e) for j,e in enumerate(es))
            safe=max(safe,endpoint_bad-u_T-2*(gu-oo),0)
            general=True
        score,info=exact_bound(h,es,prof,p,safe,clean,general)
        if score<13:
            # The only exceptional signature is the all-T C5 with no U.
            # Its additional packing vertex is proved in the companion note:
            # use a pure high, or in the all-impure case its O-neighbor.
            if k==5 and d.count(2)==5 and all(x[5]==int(d[v]==2) and x[3]==0 for v,x in enumerate(prof)):
                filt['all-T-C5']+=1;continue
            fails+=1
            sig=(tuple(x[5] for x in prof),tuple(x[3] for x in prof),tuple(x[6] for x in prof),tuple(x[0] for x in prof),safe,tuple(clean))
            sigs[sig]+=1
            if fails<=20:print('SURVIVOR',es,Bwant,p,prof,'safe',safe,'clean',clean,'score',score,'info',info,flush=True)
    print('RESULT',es,Bwant,Wwant,'profiles',ct,'filters',dict(filt),'failures',fails,'sigs',dict(sigs),flush=True)
    return ct,fails

CASES=[(forest((2,2,2,2),9),10,0),(forest((2,2,3),9),10,0),(forest((2,2,2,3),9),10,0),(forest((2,2,2,3),9),9,1),(forest((2,2,4),9),10,0),(forest((2,3,3),9),10,0),(forest((2,5),9),10,0),(forest((3,4),9),10,0),(((0,1),(1,2),(2,3),(3,4),(0,4)),10,0)]
EXPECTED=[347136,199032,896,128,928,1568,992,1624,1475]
if __name__=='__main__':
    for i,(es,B,W) in enumerate(CASES):
        if len(sys.argv)>1 and i!=int(sys.argv[1]):continue
        assert run(9,5,es,B,W)==(EXPECTED[i],0)
    print('PASS: all near-saturated D=h=9,q=5 cases excluded')
