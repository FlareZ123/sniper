"""Exact phase-level exclusion of m=406, using six published prices."""
from collections import defaultdict
from itertools import combinations
from four_nine_fixed_cardinality61 import prices, knots
from four_nine_omission61 import KNOTS
from four_nine_full_resolution61 import CERTS, decode
from four_nine_high_propagation61 import propagate

def run():
    ws=[prices(knots["MIN_KNOTS"],20),prices(knots["MAX_KNOTS"],10),prices(KNOTS,5)]
    ws += [decode(x[4],x[3]) for x in CERTS.values()]
    N=2000;h=94;m=406;middle=set(range(223,501))-{m}
    rows=[(d,a,tuple(range(a,N+1,d))) for d in range(201,630) for a in range(1,d+1) if 4<=len(range(a,N+1,d))<=9 and ((d<=222)==(len(range(a,N+1,d))==9))]
    assert len(rows)==139348
    by=defaultdict(list)
    for i,(d,a,xs) in enumerate(rows):by[d].append(i)
    v=[[sum(w[x-1] for x in xs) for d,a,xs in rows] for w in ws];P=list(map(sum,ws))
    lens={d:sorted({len(rows[i][2]) for i in ids}) for d,ids in by.items()}
    V=[{d:{k:max(q[i] for i in ids if len(rows[i][2])==k) for k in lens[d]} for d,ids in by.items()} for q in v]
    B=[{d:max(b[d].values()) for d in b} for b in V]
    M=[]
    for b in V:
        short=sum(b[d][lens[d][0]] for d in middle);t=1588-sum(lens[d][0] for d in middle)
        ds=sorted((b[d][lens[d][1]]-b[d][lens[d][0]] for d in middle if len(lens[d])==2),reverse=True)
        M.append(short+sum(ds[:t]))
    candidates=[]
    for low in combinations(range(201,223),4):
        q=[p-x-sum(b[d] for d in low) for p,x,b in zip(P,M,B)]
        H=propagate(B,q,94,set(range(501,551)),set(range(551,618)))
        if H is not None:candidates.append((low,H))
    assert len(candidates)==1
    low,(F,O)=candidates[0];assert low==(201,202,203,205)
    assert len(F)==93 and O=={594,595}
    longable={d for d in middle if len(lens[d])==2};LF=set();LO=longable.copy();t=1588-sum(lens[d][0] for d in middle)
    base=[sum(b[d][lens[d][0]] for d in middle) for b in V]
    D=[{d:b[d][lens[d][1]]-b[d][lens[d][0]] for d in longable} for b in V]
    req=[p-b-sum(c[d] for d in low) for p,b,c in zip(P,base,B)]
    while True:
        old=F.copy(),O.copy(),LF.copy(),LO.copy()
        for b,c,q in zip(B,D,req):
            def cap(a,s,o,k):
                assert 0<=k-len(s)<=len(o)
                return sum(a[d] for d in s)+sum(sorted((a[d] for d in o),reverse=True)[:k-len(s)])
            H=propagate([b],[q-cap(c,LF,LO,t)],94,F,O);assert H is not None;F,O=H
            Q=propagate([c],[q-cap(b,F,O,94)],t,LF,LO);assert Q is not None;LF,LO=Q
        if old==(F,O,LF,LO):break
    assert len(LF)==90 and len(LO)==19
    must=set(low)|middle|F;allowed=must|O
    active=[i for d in sorted(allowed) for i in by[d] if d not in middle or ((d not in LF or len(rows[i][2])>lens[d][0]) and (d in LF|LO or len(rows[i][2])==lens[d][0]))]
    for iteration in range(25):
        old=len(active),len(must)
        for w,p in zip(v,P):
            mx=defaultdict(dict)
            for i in active:
                d,a,xs=rows[i];k=len(xs);mx[d][k]=max(mx[d].get(k,w[i]),w[i])
            assert all(d in mx for d in must)
            b={d:max(z.values()) for d,z in mx.items()}
            opt=sorted((d for d in mx if d>500 and d not in must),key=lambda d:(-b[d],d))
            tH=94-sum(d>500 for d in must);assert 0<=tH<=len(opt)
            lamH=b[opt[max(0,tH-1)]] if opt else 0
            C=sum(b[d] for d in must if d not in middle)+sum(b[d] for d in opt[:tH])
            minK={d:min(mx[d]) for d in middle};tM=1588-sum(minK.values())
            dif=sorted((z[k+1]-z[k] for d in middle if len(z:=mx[d])==2 for k in [minK[d]]),reverse=True)
            assert 0<=tM<=len(dif)
            lamM=dif[max(0,tM-1)] if dif else 0
            C+=sum(mx[d][minK[d]] for d in middle)+sum(dif[:tM]);G=C-p;assert G>=0
            adj={d:max(z-lamM*(k-minK[d]) for k,z in mx[d].items()) for d in middle}
            pen={};mins=[None]*(N+1)
            for i in active:
                d,a,xs=rows[i];k=len(xs)
                z=(adj[d]+lamM*(k-minK[d]) if d in middle else b[d] if d in must else max(b[d],lamH))-w[i]
                assert z>=0;pen[i]=z;share=(2520//k)*z
                for x in xs:mins[x]=share if mins[x] is None else min(mins[x],share)
            assert all(q is not None for q in mins[1:])
            R=2520*G-sum(mins[1:]);assert R>=0
            must|={d for d in opt if 2520*max(0,b[d]-lamH)>R}
            active=[i for i in active if 2520*pen[i]-sum(mins[x] for x in rows[i][2])<=R]
        if old==(len(active),len(must)):break
    assert len(active)==15211 and len(must)==374
    assert {rows[i][0] for i in active}-must=={594,595}
    a201=[rows[i] for i in active if rows[i][0]==201]
    a202=[rows[i] for i in active if rows[i][0]==202]
    assert [a for d,a,xs in a201]==[195,196,197,198]
    assert [a for d,a,xs in a202]==[190,191,192,193,194,195]
    # Both moduli are mandatory; no pair of their remaining rows is disjoint.
    assert all(set(xs)&set(ys) for d,a,xs in a201 for e,b,ys in a202)
    print("Omission 406 excluded by all 24 mandatory-row intersections.")
if __name__=="__main__":run()
