"""Exact midpoint profile cut, with the fourteen A61 weights, for m=405."""
from itertools import combinations
from four_nine_combined_prices61 import weights, joint
from four_nine_omission61 import row_maxima
N=2000
def top(values,k):
    assert 0<=k<=len(values)
    return sum(sorted(values,reverse=True)[:k])
def dist(d,k): return d*(k*k//4)
def moment(d,k):return k*(k*k-1)*d*d
def main():
    ws=weights();P=list(map(sum,ws));V=[row_maxima(w) for w in ws]
    B=[{d:max(q.values()) for d,q in v.items()} for v in V]
    lens={d:sorted(V[0][d]) for d in range(201,630)}
    mid=set(range(223,501))-{405}
    LO0={d for d in mid if len(lens[d])==2}
    t0=N-36-4*94-sum(lens[d][0] for d in mid)
    delta=[{d:v[d][lens[d][1]]-v[d][lens[d][0]] for d in LO0} for v in V]
    base=[sum(v[d][lens[d][0]] for d in mid) for v in V]
    F0=set(range(501,551));O0=set(range(551,618))
    valid=[]
    for low in combinations(range(201,223),4):
        req=[p-b-sum(bd[d] for d in low) for p,b,bd in zip(P,base,B)]
        q=joint(B,delta,req,94,t0,F0,O0,set(),LO0)
        if q is not None:valid.append((low,q))
    assert len(valid)==1
    low,(F,O,LF,LO)=valid[0]
    assert low==(201,202,203,205) and F==set(range(501,595)) and not O
    assert LF==set(range(286,297))|{404}|set(range(406,417))
    assert LO==set(range(251,271))|set(range(297,319))|set(range(334,382))|set(range(401,404))|set(range(417,453))
    G={d:[9] for d in low}|{d:[4] for d in F}
    for d in mid:G[d]=lens[d] if d in LO else [lens[d][d in LF]]
    t=N-sum(min(ks) for ks in G.values())
    o0=sum(min(ks)%2 for ks in G.values())
    A=sorted(d for d in LO if lens[d][0]%2==0);C=sorted(LO-set(A))
    assert (t,o0,len(A),len(C))==(77,129,61,68)
    S0=sum(dist(d,min(ks)) for d,ks in G.items())
    Q0=sum(moment(d,min(ks)) for d,ks in G.items())
    ds={d:dist(d,lens[d][1])-dist(d,lens[d][0]) for d in LO}
    dq={d:moment(d,lens[d][1])-moment(d,lens[d][0]) for d in LO}
    bases=[sum(v[d][min(ks)] for d,ks in G.items()) for v in V]
    baseline=[];midpoint=[];joint_cut=[]
    for a in range(max(0,t-len(C)),min(t,len(A))+1):
        b=t-a;o=o0+2*a-t;assert o%2==0
        U=N*N//4-o*o//4
        Smin=S0-top([-ds[d] for d in A],a)-top([-ds[d] for d in C],b)
        # Each of the odd centers is distinct. At least weight 5 on each;
        # four weight-9 centers supply the extra 240 on the doubled scale.
        qcap=N*(N*N-1)-30*sum((2*j-1)**2 for j in range(1,o//2+1))-240
        Qmin=Q0-top([-dq[d] for d in A],a)-top([-dq[d] for d in C],b)
        if Smin>U:midpoint.append(a)
        if any(v+top([dv[d] for d in A],a)+top([dv[d] for d in C],b)<p for v,dv,p in zip(bases,delta,P)):
            baseline.append(a);continue
        if Smin>U or Qmin>qcap:joint_cut.append((a,"moment",0));continue
        # Exact Lagrangian combination of each price with either profile cap.
        # Multipliers are nonnegative; all arithmetic below is integer.
        def separates(v,dv,p,cap0,X0,dx):
            q=1024
            def eval_at(lam):
                aa=sorted(A,key=lambda d:(q*dv[d]-lam*dx[d],d),reverse=True)[:a]
                cc=sorted(C,key=lambda d:(q*dv[d]-lam*dx[d],d),reverse=True)[:b]
                W=v+sum(dv[d] for d in aa+cc)
                X=X0+sum(dx[d] for d in aa+cc)
                return q*(W-p)+lam*(cap0-X),cap0-X
            lo,hi=0,1
            g,der=eval_at(0)
            if g<0:return 0
            if der>=0:return None
            for _ in range(70):
                g,der=eval_at(hi)
                if g<0:return hi
                if der>=0:break
                lo,hi=hi,hi*2
            else:return None
            while hi-lo>1:
                x=(lo+hi)//2;g,der=eval_at(x)
                if g<0:return x
                if der<0:lo=x
                else:hi=x
            return None
        found=False
        for j,(v,dv,p) in enumerate(zip(bases,delta,P)):
            for kind,cap0,X0,dx in (("S",U,S0,ds),("Q",qcap,Q0,dq)):
                lam=separates(v,dv,p,cap0,X0,dx)
                if lam is not None:
                    joint_cut.append((a,kind,j,lam));found=True;break
            if found:break
    assert midpoint==[9,10,11,12]
    print("m405 exact fourteen-price masks: 375 groups, 23 forced long, 129 optional, 77 residual long")
    print("Midpoint-alone exclusions",midpoint,"=> odd count at least 78")
    print("Parity-count price-only exclusions",baseline)
    print("Additional joint exact exclusions",joint_cut)
    survivors=sorted(set(range(9,62))-set(baseline)-{x[0] for x in joint_cut})
    print("Surviving A counts",survivors)
if __name__=="__main__":main()
