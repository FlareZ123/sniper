"""Fourteen-price joint high/length cardinality propagation, exact arithmetic."""
from itertools import combinations
from four_nine_fixed_cardinality61 import prices, knots
from four_nine_omission61 import KNOTS, row_maxima
from four_nine_full_resolution61 import CERTS, decode

SCALE = (4096,256,16,128,1,16)
COEFFICIENTS = (
    (0,8,-5,0,0,0),(0,0,0,0,3,4),(0,0,0,0,-1,1),
    (0,0,0,0,-3,4),(0,0,0,0,-1,2),(0,4,0,0,0,1),
    (0,0,8,0,0,7),(0,0,0,4,0,5),
)

def weights():
    ws=[prices(knots["MIN_KNOTS"],20),prices(knots["MAX_KNOTS"],10),prices(KNOTS,5)]
    ws += [decode(x[4],x[3]) for x in CERTS.values()]
    base=tuple(ws)
    return ws+[[sum(c*s*w[x] for c,s,w in zip(co,SCALE,base)) for x in range(2000)] for co in COEFFICIENTS]

def capacity(b,F,O,k):
    t=k-len(F)
    if not 0<=t<=len(O):return None
    order=sorted(O,key=lambda d:(-b[d],d))
    return sum(b[d] for d in F)+sum(b[d] for d in order[:t]),order[:t],order[t:]

def update(b,F,O,A,B,G):
    if not B:
        F.update(O);O.clear()
    elif not A:O.clear()
    else:
        f={d for d in A if b[d]-b[B[0]]>G}
        x={d for d in B if b[A[-1]]-b[d]>G}
        F.update(f);O.difference_update(f|x)

def joint(B,D,req,h,t,F,O,LF,LO):
    F,O,LF,LO=map(set,(F,O,LF,LO))
    while True:
        old=F.copy(),O.copy(),LF.copy(),LO.copy()
        for b,d,q in zip(B,D,req):
            u=capacity(b,F,O,h);v=capacity(d,LF,LO,t)
            if u is None or v is None:return None
            G=u[0]+v[0]-q
            if G<0:return None
            update(b,F,O,u[1],u[2],G)
            update(d,LF,LO,v[1],v[2],G)
        if old==(F,O,LF,LO):return F,O,LF,LO

EXPECTED=[0,0,0,0,0,1,0,0,0,2,1,0,0,2,2,0,0,3,4,0,0,3,6,0,0,2,9,2,0,1,10,10,0,1,8,15,3,0,6,17,14,0,2,12,23,14,1,8,22,24,11,3,15,29,28,5,7,19,34,28,6,11,26,39,34,9,14,29,46,38,14,17,34,49,51,25,17,36,54,61,42,26,36,58,70,69,50,41,59,77,82,79,61,60,78,95,94,89,78,75,96]

def main():
    ws=weights();P=list(map(sum,ws));V=[row_maxima(w) for w in ws]
    B=[{d:max(q.values()) for d,q in v.items()} for v in V]
    lens={d:sorted(V[0][d]) for d in range(201,630)}
    assert all(len(lens[d])==1 for d in list(range(201,223))+list(range(501,630)))
    lowsets=list(combinations(range(201,223),4))
    scores=[[sum(b[d] for d in s) for b in B] for s in lowsets]
    for h in (93,94):
        counts=[]
        for m in ([0] if h==93 else range(400,501)):
            mid=set(range(223,501))-{m}
            LO={d for d in mid if len(lens[d])==2}
            assert all(lens[d][1]==lens[d][0]+1 for d in LO)
            t=2000-36-4*h-sum(lens[d][0] for d in mid)
            base=[sum(v[d][lens[d][0]] for d in mid) for v in V]
            D=[{d:v[d][lens[d][1]]-v[d][lens[d][0]] for d in LO} for v in V]
            F=set() if h==93 else set(range(501,551))
            O=set(range(501,630)) if h==93 else set(range(551,618))
            cap=[capacity(b,F,O,h)[0]+capacity(d,set(),LO,t)[0] for b,d in zip(B,D)]
            n=0
            for L in scores:
                req=[p-x-l for p,x,l in zip(P,base,L)]
                if any(c<q for c,q in zip(cap,req)):continue
                if joint(B,D,req,h,t,F,O,set(),LO) is not None:n+=1
            counts.append(n)
            print(h,m,n,flush=True)
        if h==93:assert counts==[3155]
        else:assert counts==EXPECTED and sum(counts)==2432
    print("Exact frontier: H93 3155 low sets, H94 2432 omission/low-set pairs.")
if __name__=="__main__":main()
