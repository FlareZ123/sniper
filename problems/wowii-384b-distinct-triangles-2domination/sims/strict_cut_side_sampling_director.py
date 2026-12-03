"""Director follow-up for WOWII 384b: exact side-conditioned even profiles.
Run beside strict_cut_director.py. This tightens profile exclusions, not h.
Modes 0,1,2: low-only triangle value(s) {0}, {1}, {0,1}.
If 1 occurs only at low vertices, a low triangle has two opposite-side
high endpoints (low-low edges are impossible in the even failure case).
Its endpoints must each have >=1 low neighbor; neither is strict tight.
Saturation s=2b uses every cross edge of the b opposite tight vertices,
one per own heavy vertex; an ordinary vertex cannot meet any of them,
and a heavy vertex meets exactly one. Use the resulting cross-degree cap.
"""
from strict_cut_director import *


@lru_cache(None)
def opts(K,s,t,kind,b):
    h=2*K
    if kind=='T':
        return ((1,2,0,3),)
    res={(0,0,2,h+1)} if kind=='H' else set()
    for a in range(K):
        for c in range(a+1,(K-b+(kind=='H') if s==2*b and b else K)+1):
            for l in range(2):
                if a+c+l<3 or c+l<3 or (a+l>=2)!=(kind=='H'):
                    continue
                u=min(C(a+c,2),a*c+edge_bound(c,t,0)+own_bound(a,max(0,s-(kind=='H')),0))+l
                res.add((a,c,l,u))
    return tuple(res)


@lru_cache(None)
def w2(K,m,n,s,t,kind,b,L,mode):
    h=2*K
    D=C(K,m)*C(K,n)
    W=[(h+1)*D]*(h+2)
    base=C(K-1,m)*C(K,n)
    # Choose m of the own side and n of the opposite side.
    # Count choices with the center unselected and >=2 selected neighbors
    # (all low neighbors are already selected).
    for i,c,l,u in opts(K,s,t,kind,b):
        if l<L:
            continue
        w=base
        if l<2:
            w-=C(K-1-i,m)*C(K-c,n)
        if l==0:
            w-=i*C(K-1-i,m-1)*C(K-c,n)+c*C(K-1-i,m)*C(K-c,n-1)
        for j in range(min(h+1,u)+1):
            W[j]=min(W[j],w)
    labels=list(range(1,h+1)) if mode==0 else [0]+list(range(2,h+1)) if mode==1 else [2]+list(range(2,h+1))
    return tuple(W[i] for i in labels)


def calc(h):
    K=h//2
    worst=None
    count=0
    bad=[]
    choices=sorted([(m,n) for m in range(1,K) for n in range(1,K)],key=lambda p:(abs(sum(p)-.36*h),abs(p[0]-p[1])))
    for a in range(4):
        for b in range(4-a):
            for s in range(min(2*b,K-a)+1):
                for t in range(min(2*a,K-b)+1):
                    sizes=[a,b,s,t,K-a-s,K-b-t]
                    for mode in range(3):
                        cases=[[]] if mode==0 else [[i,j] for i in [2,4] for j in [3,5]]
                        for mod in cases:
                            remaining=sizes[:]
                            for i in mod:
                                remaining[i]-=1
                            if min(remaining)<0:
                                continue
                            best=None
                            count+=1
                            for m,n in choices:
                                D=C(K,m)*C(K,n)
                                specs=[(m,n,s,t,'T',b),(n,m,t,s,'T',a),(m,n,s,t,'H',b),(n,m,t,s,'H',a),(m,n,s,t,'O',b),(n,m,t,s,'O',a)]
                                cols=[w2(K,*specs[i],0,mode) for i in range(6) for _ in range(remaining[i])]+[w2(K,*specs[i],1,mode) for i in mod]
                                low=assignment_bound(cols)
                                bound=Fraction(low,D)
                                if best is None or bound>best:
                                    best=bound
                                    opt=(m,n)
                                if bound>K:
                                    break
                            if best<=K:
                                bad.append((a,b,s,t,mode,mod,best,opt))
                            if worst is None or best<worst:
                                worst=best
                                profile=(a,b,s,t,mode,mod,opt)
    print(h,count,len(bad),worst,float(worst),profile,'bad first 10',bad[:10],flush=True)


if __name__=='__main__':
    for h in (30,28):
        calc(h)

# Actual local results (2026-12-03):
# h=30: 410 profile/attachment cases, 402 excluded, 8 residual.
# Up to exchanging sides, residual (a,b,s,t,mode,mod) are
# (1,2,4,1,0,[]); (1,2,4,2,0,[]);
# (1,2,4,2,1,[2,5]); (1,2,4,2,2,[2,5]).
# Slots 2,5 denote A-heavy, B-ordinary, respectively.
# Their optimal lower bounds over tested (m,n) respectively:
# 3092429/207025, 564589/38025, 3098814/207025, 3098814/207025.
# h=28: 410 cases, 366 excluded, 44 residual.
# All assignment bounds use the integer dual check in the base script.
# Residuals are relaxation failures, not graph witnesses.
