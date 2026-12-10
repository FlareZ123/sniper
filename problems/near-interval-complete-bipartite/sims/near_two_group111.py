"""Exact group/color certificate for m=2r+e, q=r-d, 0<de<=r."""
from collections import Counter, defaultdict

def construct(r,d,e):
    assert r>=3 and 2<=d<r and 1<=e and d*e<=r
    m=2*r+e;q=r-d;n=q*m+r;L=m+1;s=d+1;t=n+s;a=m-r;H=2*d+1
    # Each group is (start,multiplicity,assigned A-block start/end).
    G=[(0,r,0,r)]
    O=[];E=[]
    v=[m-((k+1)*m//r) for k in range(q)]
    # Note floor((k+1)m/r+1)=floor((k+1)m/r)+1, v=L-C.
    assert v[-1]==H
    for k in range(q):
        O.append(len(G));G.append((k*L+d,a,k*m+r,(k+1)*m))
        E.append(len(G));G.append((k*L+v[k],r,(k+1)*m,(k+1)*m+r))
    assert sum(b for _,b,_,_ in G)==n
    zA={};holes=defaultdict(int)
    for j,(st,b,lo,hi) in enumerate(G):
        assert 0<=st<=lo<hi<=st+L<=t and hi-lo==b
        for c in range(lo,hi):zA[j,c]=r
    # Allocate holes at the overlap colors. Forward x_k unused new windows.
    x=[((k+1)*e)%r for k in range(q)]
    assert x[-1]==r-d*e
    for k in range(q):
        lo=k*L+v[k]; hi=k*L+(L if k==0 else v[k-1]);T=hi-lo
        assert T in (2,3)
        if k==0:
            assert lo==m-2 and hi==m+1
            holes[E[k],lo]=r-e;holes[O[k],lo]=e
            holes[O[k],lo+1]=r;holes[0,lo+2]=r
        else:
            needs=[[O[k],a],[E[k-1],x[k-1]],[E[k],r-x[k]]]
            assert sum(b for _,b in needs)==r*T
            idx=0
            for c in range(lo,hi):
                rem=r
                while rem:
                    j,b=needs[idx];take=min(rem,b)
                    holes[j,c]+=take;needs[idx][1]-=take;rem-=take
                    if needs[idx][1]==0:idx+=1
            assert idx==len(needs) or all(b==0 for _,b in needs[idx:])
        # Repair A allocation at overlaps. All J_k but c=m at k=0 belong
        # to O_k block; c=m has no E0 holes. Swap with distinct E_k block
        # colors inside the ordinary window, outside all overlaps.
        targets=[c for c in range((k+1)*m,min((k+1)*m+r,G[O[k]][0]+L)) if not lo<=c<hi]
        ov=[c for c in range(lo,hi) if G[O[k]][2]<=c<G[O[k]][3]]
        assert len(targets)>=len(ov)
        for c,cp in zip(ov,targets):
            delta=max(0,holes[O[k],c]-e)
            assert delta<=r-holes[E[k],c]
            assert zA.get((O[k],c),0)==r and zA.get((E[k],cp),0)==r
            assert zA.get((E[k],c),0)==0 and zA.get((O[k],cp),0)==0
            zA[O[k],c]-=delta;zA[E[k],c]=delta
            zA[E[k],cp]-=delta;zA[O[k],cp]=delta
    holes[E[-1],t-1]+=x[-1]
    # Exact per-group and per-color certificate, no numerical solver.
    rowA=Counter();rowB=Counter(); Z=[]
    for j,(st,b,lo,hi) in enumerate(G):
        A=B=hc=0
        for c in range(st,st+L):
            h=holes[j,c];u=zA.get((j,c),0);w=b-h-u
            assert min(h,u,w)>=0 and h<=b
            assert (not u or 0<=c<n) and (not w or d<=c<t)
            A+=u;B+=w;hc+=h;rowA[c]+=u;rowB[c]+=w
            if u or w:Z.append((j,c,u,w))
        assert A==r*b and B==a*b and hc==b
    assert all(0<=rowA[c]<=r and 0<=rowB[c]<=a and rowA[c]+rowB[c]>0 for c in range(t))
    assert all(rowA[c]==r for c in range(n))
    assert all(G[j][0]<=c<G[j][0]+L for (j,c),h in holes.items() if h)
    return (m,n,t,G,Z)

if __name__=='__main__':
    ct=0
    for r in range(3,56):
        for d in range(2,r):
            for e in range(1,r//d+1):
                construct(r,d,e);ct+=1
    print('PASS',ct,'exact group/color certificates')
