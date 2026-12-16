"""Polynomial-time f(n,2,t) for every fixed positive t, via clipped cover layers."""
from collections import defaultdict, Counter
from itertools import permutations, combinations

# state = (E, b, q, B, D, U, C, P)
# E: exact durable cross dominating edges (< cap)
# b: one trailing B (0/1)
# q: for each leading T in positional order, last T with label >= its label
# B: latest cap universal B positions; D: same excluding trailing B (if b)
# U[i]: earliest cap universals of T after deleting first i leading T, 0<=i<=r
# C: capped count of same-T dominating pairs by their earlier leading endpoint
# P: cross independent min-max cover intervals in first cap inclusion layers
BT=(0,0,(),(1,),(),((2,),),(),((1,2),))
TB=(1,1,(1,),(2,),(),((1,),()),(0,),())

def layers(P,T):
    # smallest intervals are best; process decreasing left/increasing right.
    P=sorted(set(P),key=lambda p:(-p[0],p[1]));depth=[];out=[]
    for a,b in P:
        d=1+max((d for x,y,d in depth if x>=a and y<=b),default=0)
        if d<=T:
            depth.append((a,b,d));out.append((a,b))
        # A dropped interval has a chain of T retained smaller ones.  It
        # cannot affect the decision to keep a later larger interval.
    return tuple(sorted(out))

def advance(s,j,k,T):
    E,b,q,B,D,U,C,P=s;r=len(q)
    assert 1<=k<=j+1 and len(U)==r+1 and len(C)==r
    def sh(x):return x+(x>=k)
    def shift(a):return tuple(map(sh,a))
    Q={(sh(a),sh(c)) for a,c in P if not a<k<=c}
    if r==0 or b:
        # insert new smallest T (BT or TB)
        leading=k<=r+1
        E2=E+int(b and leading)
        if E2>=T:return None
        last=j-b
        q2=list(shift(q)); C2=[min(T,c+int(x<k)) if i<k else 0 for i,(x,c) in enumerate(zip(q,C),1)]
        if leading:
            q2.insert(k-1,max(sh(last),k))
            C2.insert(k-1,len(U[k-1]))
        r2=len(q2)
        U2=[]
        for i in range(r2+1):
            if leading and i>=k:U2.append(shift(U[i-1]))
            else:
                u=[sh(x) for x in U[i] if x<k]
                if k>last:u.append(k)
                U2.append(tuple(u[:T]))
        if k>last:
            # new max T; old B prefix before it excludes trailing B iff k=j.
            A=D if b and k==j else B
            Q.update((sh(x),k) for x in A)
        b2=int(b and k<=j)
        return (E2,b2,tuple(q2),shift(B),shift(D) if b2 else (),tuple(U2),tuple(C2),layers(Q,T))
    # TT: insert new largest B
    assert r and not b
    E2=E+sum(x<k for x in q)
    if E2>=T:return None
    r2=min(r,k-1)
    if k<=r+1:
        Q.update((k,sh(x)) for x in U[k-1])
    if k==j+1:
        # unique trailing B; nonempty older B and new isolated largest.
        B2=();D2=shift(B);b2=1
    else:
        V=[sh(x) for x in B if x>=k]
        if k<=r+1:V.append(k)
        B2=tuple(sorted(V,reverse=True)[:T]);D2=();b2=0
    return (E2,b2,shift(q[:r2]),B2,D2,tuple(shift(u) for u in U[:r2+1]),C[:r2],layers(Q,T))

def groups(s,j):
    E,b,q,B,D,U,C,P=s;r=len(q)
    # exact special slots in leading run, and last two slots.
    breaks={*range(1,r+3),j,j+1,j+2}
    for x in (*q,*B,*D,*(x for a in U for x in a),*(x for p in P for x in p)):
        breaks.add(x+1)
    a=sorted(x for x in breaks if 1<=x<=j+2)
    return [(x,y-x) for x,y in zip(a,a[1:])]

def extract(s,j,T):
    E,b,q,B,D,U,C,P=s;r=len(q)
    universal=(b and bool(B) and B[0]==j) or (bool(U[0]) and U[0][0]<=r)
    pairs=min(T,E+sum(C)+(len(D) if b else 0)+len(P))
    return universal,pairs

def tables(N,T,grouped=True):
    d={BT:1};out=[None,None]
    if T>1:d[TB]=1
    for j in range(2,N+1):
        c=Counter()
        for s,w in d.items():
            u,m=extract(s,j,T)
            if not u and 0<m<T:c[m]+=w
        out.append((dict(c),len(d),sum(d.values())))
        if j==N:break
        nd=defaultdict(int)
        for s,w in d.items():
            for k,z in (groups(s,j) if grouped else [(k,1) for k in range(1,j+2)]):
                t=advance(s,j,k,T)
                if t is not None:nd[t]+=w*z
        d=nd
    return out

def history(pi,T):
    n=len(pi);pos={x:i for i,x in enumerate(pi)}
    low,high=1,n
    if pos[1]<pos[n]:seen=[1,n];s=BT
    else:
        if T==1:return None
        seen=[n,1];s=TB
    for j in range(2,n):
        E,b,q,*_=s
        if not q or b:high-=1;x=high
        else:low+=1;x=low
        k=1+sum(pos[y]<pos[x] for y in seen)
        seen.insert(k-1,x)
        s=advance(s,j,k,T)
        if s is None:return None
    return s,low,high

def direct_state(pi,low,high,T):
    n=len(pi);pos={x:i+1 for i,x in enumerate(pi)}
    B=[x for x in pi if x<=low];U=[x for x in pi if x>=high]
    assert len(B)+len(U)==n
    r=0
    while r<n and pi[r] in U:r+=1
    b=int(pi[-1] in B)
    assert not b or pi[-2] in U
    if b:assert pi[-1]==max(B)
    assert not b or r
    def univ(v,W):return all(v==x or (v<x)!=(pos[v]<pos[x]) for x in W)
    def bu(W):return tuple(sorted((pos[x] for x in W if univ(x,W)),reverse=True)[:T])
    def tu(W):return tuple(sorted(pos[x] for x in W if univ(x,W))[:T])
    q=tuple(max(pos[y] for y in U if y>=x) for x in pi[:r])
    E=0;P=[];C=[0]*r;bb=0;count=0
    for u,v in combinations(range(1,n+1),2):
        def adj(x,y):return (x<y)!=(pos[x]<pos[y])
        if not all(x in (u,v) or adj(x,u) or adj(x,v) for x in pi):continue
        count+=1
        if u in B and v in U:
            if adj(u,v):E+=1
            else:P.append((pos[u],pos[v]))
        elif u in U and v in U:
            i=min(pos[u],pos[v]);assert i<=r
            C[i-1]+=1
        else:
            assert u in B and v in B and b and max(pos[u],pos[v])==n
            bb+=1
    if E>=T:return None
    D=bu(B[:-1]) if b else ()
    assert min(T,bb)==len(D)
    s=(E,b,q,bu(B),D,tuple(tu(U[i:]) for i in range(r+1)),tuple(min(T,x) for x in C),layers(P,T))
    return s, (any(univ(v,pi) for v in pi),min(T,count))

def brute(N,T):
    out=[None,None]
    for n in range(2,N+1):
        cnt=Counter();states=set();total=0
        for pi in permutations(range(1,n+1)):
            pos=[0]*(n+1)
            for i,x in enumerate(pi):pos[x]=i
            masks=[1<<i for i in range(n)]
            for i,j in combinations(range(1,n+1),2):
                if pos[i]>pos[j]:masks[i-1]|=1<<(j-1);masks[j-1]|=1<<(i-1)
            full=(1<<n)-1;univ=full in masks
            pair=sum(masks[i-1]|masks[j-1]==full for i,j in combinations(range(1,n+1),2))
            if not univ and 0<pair<T:cnt[pair]+=1
            x=history(pi,T)
            if x:
                s,lo,hi=x
                expected,q=direct_state(pi,lo,hi,T)
                assert s==expected,(pi,s,expected)
                assert q==(univ,min(T,pair))==extract(s,n,T),(pi,q,extract(s,n,T))
                states.add(s);total+=1
            else:assert pair>=T,(pi,pair,T)
        out.append((dict(cnt),len(states),total));print('brute',T,n,out[-1],flush=True)
    return out

if __name__=='__main__':
    import sys
    T=int(sys.argv[1]) if len(sys.argv)>1 else 3
    N=int(sys.argv[2]) if len(sys.argv)>2 else 8
    M=int(sys.argv[3]) if len(sys.argv)>3 else 13
    a=brute(N,T);b=tables(M,T);assert a==b[:N+1]
    assert tables(min(M,11),T,False)==b[:min(M,11)+1]
    for j in range(2,M+1):print('dp',j,b[j])
    print('PASS')
