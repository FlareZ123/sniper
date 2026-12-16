"""Exact group/color certificate for m=r+a<2r with h=d-floor(r/a)>=2,
h(r-a)<=r, q=r-d, n=q*m+r.  Optimal excess is h+1."""
from collections import Counter, defaultdict

def construct(r,a,d):
    assert 1<=a<r and 1<=d<r
    g,u=divmod(r,a);h=d-g
    assert h>=2 and h*(r-a)<=r
    m=r+a;q=r-d;n=q*m+r;L=m+1;s=h+1;t=n+s;H=d+s
    reserve=h*(r-a)
    G=[(0,r,0,r)]
    O=[];E=[]
    C=[((k+1)*m+r-reserve)//r for k in range(q)]
    x=[((k+1)*m+r-reserve)%r for k in range(q)]
    v=[L-c for c in C]
    assert v[-1]==H and x[-1]==u
    for k in range(q):
        O.append(len(G));G.append((k*L+h,a,k*m+r,(k+1)*m))
        E.append(len(G));G.append((k*L+v[k],r,(k+1)*m,(k+1)*m+r))
    assert sum(b for _,b,_,_ in G)==n
    zA={};holes=defaultdict(int)
    for j,(st,b,lo,hi) in enumerate(G):
        assert 0<=st<=lo<hi<=st+L<=t and hi-lo==b
        for c in range(lo,hi):zA[j,c]=a
    for c in range(h):holes[0,c]=r-a
    for k in range(q):
        lo=k*L+v[k]; hi=k*L+(L if k==0 else v[k-1]);T=hi-lo
        assert T in (1,2)
        end=(k+1)*m
        old=0 if k==0 else E[k-1]
        oldquota=r-reserve if k==0 else x[k-1]
        enew=r-x[k]
        assert oldquota+a+enew==r*T
        # When overlap includes first E-block color, reserve its A capacity.
        if lo<=end<hi:
            assert end==hi-1
            he=min(enew,r-a)
            holes[E[k],end]=he
            if T==1: assert he==enew
            else: holes[E[k],lo]=enew-he
        else:
            holes[E[k],lo]=enew
        # Fill remaining capacity with the old and ordinary group quotas.
        needO=a;needOld=oldquota
        for c in range(lo,hi):
            rem=r-holes[E[k],c]
            take=min(needO,rem);holes[O[k],c]=take;needO-=take;rem-=take
            assert rem<=needOld
            holes[old,c]+=rem;needOld-=rem
        assert needO==needOld==0
        targets=[c for c in range(end,min(end+r,G[O[k]][0]+L)) if not lo<=c<hi]
        ov=[c for c in range(lo,hi) if G[O[k]][2]<=c<G[O[k]][3]]
        assert len(targets)>=len(ov)
        for c,cp in zip(ov,targets):
            delta=holes[O[k],c]
            assert delta<=r-holes[E[k],c]
            assert zA.get((O[k],c),0)==a and zA.get((E[k],cp),0)==a
            assert zA.get((E[k],c),0)==0 and zA.get((O[k],cp),0)==0
            zA[O[k],c]-=delta;zA[E[k],c]=delta
            zA[E[k],cp]-=delta;zA[O[k],cp]=delta
    holes[E[-1],t-1]+=x[-1]
    rowA=Counter();rowB=Counter(); Z=[]
    for j,(st,b,lo,hi) in enumerate(G):
        A=B=hc=0
        for c in range(st,st+L):
            hz=holes[j,c];u=zA.get((j,c),0);w=b-hz-u
            assert min(hz,u,w)>=0 and hz<=b
            assert (not u or 0<=c<n) and (not w or h<=c<t)
            A+=u;B+=w;hc+=hz;rowA[c]+=u;rowB[c]+=w
            if u or w:Z.append((j,c,u,w))
        assert A==a*b and B==r*b and hc==b
    assert all(0<=rowA[c]<=a and 0<=rowB[c]<=r and rowA[c]+rowB[c]>0 for c in range(t))
    assert all(rowA[c]==a for c in range(n))
    assert all(G[j][0]<=c<G[j][0]+L for (j,c),hz in holes.items() if hz)
    return m,n,t,G,Z

if __name__=='__main__':
    import sys
    ct=0;limit=int(sys.argv[1]) if len(sys.argv)>1 else 60
    for r in range(2,limit+1):
        for a in range(1,r):
            for d in range(1,r):
                h=d-r//a
                if h>=2 and h*(r-a)<=r:
                    construct(r,a,d);ct+=1
    print('PASS',ct,'exact group/color certificates')
