"""Balanced extreme insertion for exact f(n,2,t), cap T=t+1.
Standalone, no dependencies. State q,p ordered from left/right respectively;
U,V are clipped earliest/latest universals after dropping boundary runs.
"""
from collections import Counter, defaultdict
from itertools import permutations, combinations
from math import isqrt

# E, q, p, U, V, C, D, P
BH=(0,(),(),((2,),),((1,),),(),(),((1,2),))
HB=(1,(1,),(2,),((1,),()),((2,),()),(0,),(0,),())

def layers(P,L):
    seen=[]
    for a,c in sorted(set(P),key=lambda p:(-p[0],p[1])):
        d=1+max((d for x,y,d in seen if x>=a and y<=c),default=0)
        if d<=L:seen.append((a,c,d))
    return tuple(sorted((a,c) for a,c,d in seen))

def mirror(state,j):
    E,q,p,U,V,C,D,P=state
    def rev(a):return tuple(j+1-x for x in a)
    return E,rev(p),rev(q),tuple(map(rev,V)),tuple(map(rev,U)),D,C,tuple(sorted((j+1-c,j+1-a) for a,c in P))

def choose_h(r,s):
    return r==0 or (s>0 and r<s)

def advance_h(state,j,k,T):
    E,q,p,U,V,C,D,P=state;r,s=len(q),len(p)
    E2=E+sum(x>=k for x in p)
    if E2>=T:return None
    L=T-E2
    def sh(x):return x+(x>=k)
    def shift(a):return tuple(map(sh,a))
    leading=k<=r+1
    last=j-s
    s2=min(s,j+1-k)
    q2=list(shift(q))
    C2=[min(L,c+int(x<k)) if i<k else 0 for i,(x,c) in enumerate(zip(q,C),1)]
    if leading:
        q2.insert(k-1,max(sh(last),k))
        C2.insert(k-1,min(L,len(U[k-1])))
    U2=[]
    for i in range(len(q2)+1):
        if leading and i>=k: u=shift(U[i-1])
        else:
            u=tuple(sh(x) for x in U[i] if x<k)
            if k>last:u+=(k,)
        U2.append(u[:L])
    V2=tuple(shift(v)[:L] for v in V[:s2+1])
    Q={(sh(a),sh(c)) for a,c in P if not a<k<=c}
    if k>last:Q.update((sh(x),k) for x in V[s2][:L])
    return E2,tuple(q2),shift(p[:s2]),tuple(U2),V2,tuple(C2),tuple(min(L,d) for d in D[:s2]),layers(Q,L)

def advance(state,j,k,T):
    r,s=len(state[1]),len(state[2])
    if choose_h(r,s):return advance_h(state,j,k,T)
    z=advance_h(mirror(state,j),j,j+2-k,T)
    return None if z is None else mirror(z,j+1)

def groups(state,j):
    E,q,p,U,V,C,D,P=state;r,s=len(q),len(p)
    breaks={*range(1,r+3),*range(j-s+1,j+3)}
    for x in (*q,*p,*(x for a in U+V for x in a),*(x for z in P for x in z)):
        breaks.add(x+1)
    a=sorted(x for x in breaks if 1<=x<=j+2)
    return [(x,y-x) for x,y in zip(a,a[1:])]

def extract(state,j,T):
    E,q,p,U,V,C,D,P=state;r,s=len(q),len(p)
    universal=(bool(U[0]) and U[0][0]<=r) or (bool(V[0]) and V[0][0]>=j-s+1)
    return universal,min(T,E+sum(C)+sum(D)+len(P))

def h(e):return (1+isqrt(1+4*e))//2

def w(e):return (1+isqrt(1+8*e))//2

def bound(T,e):
    # e=0 cannot have both runs positive. In general max(r+s) <= 2h.
    b=1 if e==0 else 2*h(e)
    return b+(b+2+2*w(e))*(T-e)

def check_bound(state,T):
    E,q,p,U,V,C,D,P=state;r,s=len(q),len(p);L=T-E
    assert r*s<=E and max(r,s)<=h(E), (state,T)
    ends={x for z in P for x in z}
    assert len(ends)<=2*w(E)*L,(state,T)
    rankset=set(q+p)|{x for a in U+V for x in a}|ends
    assert len(rankset)<=bound(T,E),(state,T)

def direct_state(pi,low,high,T):
    n=len(pi);pos={x:i+1 for i,x in enumerate(pi)}
    B=[x for x in pi if x<=low];H=[x for x in pi if x>=high]
    assert len(B)+len(H)==n
    r=0;s=0
    while r<n and pi[r] in H:r+=1
    while s<n and pi[n-1-s] in B:s+=1
    def adj(x,y):return (x<y)!=(pos[x]<pos[y])
    def uni(v,W):return all(v==x or adj(v,x) for x in W)
    q=tuple(max(pos[y] for y in H if y>=x) for x in pi[:r])
    p=tuple(min(pos[y] for y in B if y<=x) for x in reversed(pi[n-s:]))
    E=0;P=[];C=[0]*r;D=[0]*s;count=0
    for u,v in combinations(pi,2):
        if not all(x in (u,v) or adj(x,u) or adj(x,v) for x in pi):continue
        count+=1
        if u in B and v in B:
            i=n-max(pos[u],pos[v]);assert i<s;D[i]+=1
        elif u in H and v in H:
            i=min(pos[u],pos[v])-1;assert i<r;C[i]+=1
        else:
            b,h0=(u,v) if u in B else (v,u)
            if adj(b,h0):E+=1
            else:P.append((pos[b],pos[h0]))
    if E>=T:return None
    L=T-E
    U=tuple(tuple(pos[x] for x in H[i:] if uni(x,H[i:]))[:L] for i in range(r+1))
    V=tuple(tuple(pos[x] for x in reversed(B[:len(B)-i]) if uni(x,B[:len(B)-i]))[:L] for i in range(s+1))
    state=(E,q,p,U,V,tuple(min(L,c) for c in C),tuple(min(L,d) for d in D),layers(P,L))
    return state,(any(uni(x,pi) for x in pi),min(T,count))

def trace(pi,T,check=True):
    n=len(pi);pos={x:i for i,x in enumerate(pi)};low,high=1,n
    if pos[1]<pos[n]:seen=[1,n];state=BH
    else:seen=[n,1];state=HB if T>1 else None
    for j in range(2,n+1):
        if state is None:return None
        if check:
            check_bound(state,T)
            # Relabel current revealed graph by its sorted labels.
            sorted_seen=sorted(seen);rank={x:i+1 for i,x in enumerate(sorted_seen)}
            di=direct_state(tuple(rank[x] for x in seen),low,low+1,T)
            assert di is not None and di[0]==state,(pi,j,seen,state,di)
            assert di[1]==extract(state,j,T)
        if j==n:return state
        if choose_h(len(state[1]),len(state[2])):high-=1;x=high
        else:low+=1;x=low
        k=1+sum(pos[y]<pos[x] for y in seen)
        seen.insert(k-1,x)
        state=advance(state,j,k,T)

def brute(N,T):
    out=[None,None]
    for n in range(2,N+1):
        c=Counter();states=set();total=0
        for pi in permutations(range(1,n+1)):
            pos=[0]*(n+1)
            for i,x in enumerate(pi):pos[x]=i
            masks=[1<<i for i in range(n)]
            for u,v in combinations(range(1,n+1),2):
                if pos[u]>pos[v]:masks[u-1]|=1<<(v-1);masks[v-1]|=1<<(u-1)
            full=(1<<n)-1;univ=full in masks
            count=sum(masks[i]|masks[j]==full for i,j in combinations(range(n),2))
            if not univ and 0<count<T:c[count]+=1
            state=trace(pi,T)
            if state is None:assert count>=T,(pi,T,count)
            else:
                assert extract(state,n,T)==(univ,min(T,count)),(pi,state)
                states.add(state);total+=1
        out.append((dict(c),len(states),total));print('brute',T,n,out[-1],flush=True)
    return out

def tables(N,T,grouped=True):
    d={BH:1};out=[None,None]
    if T>1:d[HB]=1
    for j in range(2,N+1):
        c=Counter()
        for state,z in d.items():
            check_bound(state,T)
            u,m=extract(state,j,T)
            if not u and 0<m<T:c[m]+=z
        out.append((dict(c),len(d),sum(d.values())))
        if j==N:break
        nd=defaultdict(int)
        for state,z in d.items():
            for k,m in (groups(state,j) if grouped else [(k,1) for k in range(1,j+2)]):
                nxt=advance(state,j,k,T)
                if nxt is not None:nd[nxt]+=z*m
        d=nd
    return out

if __name__=='__main__':
    import sys
    T=int(sys.argv[1]) if len(sys.argv)>1 else 3
    N=int(sys.argv[2]) if len(sys.argv)>2 else 7
    M=int(sys.argv[3]) if len(sys.argv)>3 else 10
    a=brute(N,T);b=tables(M,T);assert a==b[:N+1]
    assert tables(min(M,10),T,False)==b[:min(M,10)+1]
    for j in range(2,M+1):print('dp',j,b[j])
    print('D(T)=',max(bound(T,e) for e in range(T)), 'PASS')
