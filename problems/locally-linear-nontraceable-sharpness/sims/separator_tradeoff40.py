"""Deterministic certificates for the separator edge/order tradeoff.
No random search and no numerical approximations. The large-k formulas are
proved in the companion note; finite exceptions use literal positive moves.
Run: python3 separator_tradeoff40.py [max_k] (default 50).
"""
from collections import Counter, defaultdict
import sys
def canon(f):
    f=tuple(f); n=len(f)
    return min(tuple(g[i:]+g[:i]) for g in (f,f[::-1]) for i in range(n))

def edge(a,b): return tuple(sorted((a,b)))

def face_edges(f): return [edge(a,b) for a,b in zip(f,f[1:]+f[:1])]

def system_check(A,B,faces,designated,marks,missing=None):
    n=A+B
    assert all(len(f)==4 and len(set(f))==4 for f in faces)
    assert len(designated)==len(marks)
    assert Counter(f[i] for f,m in zip(designated,marks) for i in m)==Counter(range(n))
    for f,m in zip(designated,marks):
        assert len(f)%2==0 and len(m)>=2 and len(set(m))==len(m)
        for i,j in zip(m,m[1:]+m[:1]):
            d=(j-i)%len(f)
            assert d in [1,2] and len({f[(i+t)%len(f)] for t in range(d+1)})==d+1
    mult=Counter(e for f in faces+designated for e in face_edges(f))
    assert all(v==2 and a<A<=b for (a,b),v in mult.items())
    if missing is not None: assert len(mult)==A*B-missing
    corners=defaultdict(list)
    for f in faces+designated:
        for i,v in enumerate(f): corners[v].append((f[i-1],f[(i+1)%len(f)]))
    H=[set() for _ in range(n)]
    for a,b in mult: H[a].add(b); H[b].add(a)
    for v in range(n):
        adj=defaultdict(list)
        for a,b in corners[v]: adj[a].append(b); adj[b].append(a)
        assert set(adj)==H[v] and all(len(x)==2 for x in adj.values()), (v,corners[v])
        assert adj
        seen={next(iter(adj))}; stack=list(seen)
        while stack:
            for w in adj[stack.pop()]:
                if w not in seen: seen.add(w); stack.append(w)
        assert seen==set(adj), ('corner disconnected',v,adj)
    seen={0}; stack=[0]
    while stack:
        for w in H[stack.pop()]:
            if w not in seen: seen.add(w); stack.append(w)
    assert len(seen)==n
    return H

def lift_check(A,B,faces,designated,marks):
    H=system_check(A,B,faces,designated,marks)
    s=A+B; G=[set(x) for x in H]
    def addv(): G.append(set()); return len(G)-1
    def connect(a,b): G[a].add(b); G[b].add(a)
    for f in faces:
        ys=[addv() for _ in range(4)]
        for i,x in enumerate(f):
            connect(ys[i],ys[(i+1)%4]); connect(x,ys[i]); connect(x,ys[(i+1)%4])
    for f,m in zip(designated,marks):
        for i,j in zip(m,m[1:]+m[:1]):
            w=addv(); d=(j-i)%len(f)
            for t in range(d+1): connect(w,f[(i+t)%len(f)])
    for v,ne in enumerate(G):
        degrees=[len(G[w]&ne) for w in ne]
        assert len(ne)>=2 and degrees.count(1)==2 and all(d in [1,2] for d in degrees), (v,ne,degrees)
        seen={next(iter(ne))}; stack=list(seen)
        while stack:
            for w in (G[stack.pop()]&ne)-seen: seen.add(w); stack.append(w)
        assert seen==ne
    unseen=set(range(s,len(G))); c=0
    while unseen:
        c+=1; q=[unseen.pop()]
        while q:
            for w in G[q.pop()]&unseen: unseen.remove(w); q.append(w)
    h=len(faces); e=h-A+1+(A!=B); n=len(G); m=sum(map(len,G))//2
    assert c==s+h and n==4*h+2*s and m==2*n+3*(h-1+e),(A,h,e,n,m)
    return n,m,c

def surgery(faces, designated, B, a, b, Bl, Br, c, d):
    old=[canon((a,Bl,b,B)),canon((a,B,c,Br)),canon((b,B,d,Br))]
    new=[canon((a,Bl,b,Br)),canon((c,B,d,Br))]
    assert len(set(old))==3 and len(set([a,b,c,d]))==4 and len(set([B,Bl,Br]))==3
    assert all(f in faces for f in old)
    out=list(faces)
    for f in old: out.remove(f)
    out.extend(new)
    return out

def surgeries_for_pairs(faces,designated,k,j,pairs):
    B=k+j; Bl=k+(j-1)%k; Br=k+(j+1)%k
    for a,b in pairs:
        def partner(x):
            fs=[f for f in faces if x in f and B in f and Br in f]
            assert len(fs)==1, (x,B,Br,fs)
            return next(y for y in fs[0] if y<k and y!=x)
        c,d=partner(a),partner(b)
        faces=surgery(faces,designated,B,a,b,Bl,Br,c,d)
    return faces

def odd_system(k,d):
    assert k>=3 and k%2
    l=k//2; q=k//4
    order=[]
    for i in range(q): order.extend([4*i,4*i+1,4*i+3,4*i+2])
    order.extend(range(4*q,k))
    assert sorted(order)==list(range(k))
    matchings=[[(x,(2*a-x)%k) for x in range(k) if x<(2*a-x)%k] for a in order]
    des=[tuple(x for j,a in enumerate(order) for x in (k+j,a))]
    faces=[canon((a,k+j,b,k+(j+1)%k)) for j,P in enumerate(matchings) for a,b in P]
    system_check(k,k,faces,des,[list(range(len(x))) for x in des],0)
    rem=d
    for i in range(q):
        j=4*i+1; b=order[j]
        pairs=[((b-4*p)%k,(b-4*(l+1-p))%k) for p in range(1,l//2+1)]
        t=min(rem,len(pairs)); faces=surgeries_for_pairs(faces,des,k,j,pairs[:t]); rem-=t
    assert rem==0
    system_check(k,k,faces,des,[list(range(len(x))) for x in des],2*d)
    return faces,des

def even_system(k,d):
    assert k>=4 and k%2==0
    l=k//2; q=k//4
    Q=[(2*i,2*i+1) for i in range(l)]
    R=[(2*i+1,2*((i+1)%l)) for i in range(l)]
    matchings=[Q if j%2==0 else R for j in range(k)]
    ops=[]
    for z in range(q):
        j=4*z; reserve=j//2; path=[(reserve+a)%l for a in range(1,l)]
        blocks=list(zip(path[::2],path[1::2])); rev={i for i,b in blocks}
        en=[2*i+1 if i in rev else 2*i for i in range(l)]
        ex=[2*i if i in rev else 2*i+1 for i in range(l)]
        P=[(ex[i],en[(i+1)%l]) for i in range(l)]
        matchings[(j-1)%k]=P
        ops.append((j,[(2*i,2*b) for i,b in blocks]))
    faces=[canon((a,k+j,b,k+(j+1)%k)) for j,P in enumerate(matchings) for a,b in P]
    des=[canon((2*i,k+2*i,2*i+1,k+2*i+1)) for i in range(l)]
    for f in des: faces.remove(f)
    system_check(k,k,faces,des,[list(range(len(x))) for x in des],0)
    rem=d
    for j,pairs in ops:
        t=min(rem,len(pairs)); faces=surgeries_for_pairs(faces,des,k,j,pairs[:t]); rem-=t
    assert rem==0
    system_check(k,k,faces,des,[list(range(len(x))) for x in des],2*d)
    return faces,des

def paired_cycle(M,N):
    ad=defaultdict(list)
    for a,b in M+N: ad[a].append(b);ad[b].append(a)
    seen={next(iter(ad))};stack=list(seen)
    while stack:
        for w in ad[stack.pop()]:
            if w not in seen:seen.add(w);stack.append(w)
    return len(seen)==len(ad)

def common_neighbor(M,N):
    # Start R by connecting consecutive oriented M-pairs.
    R=[(M[i][1],M[(i+1)%len(M)][0]) for i in range(len(M))]
    def components(R):
        ad=defaultdict(list)
        for a,b in R+N: ad[a].append(b);ad[b].append(a)
        unseen=set(ad); comp={};n=0
        while unseen:
            start=unseen.pop();comp[start]=n; stack=[start]
            while stack:
                for w in ad[stack.pop()]:
                    if w in unseen:unseen.remove(w);comp[w]=n;stack.append(w)
            n+=1
        return comp,n
    while True:
        c,n=components(R)
        if n==1: break
        i,j=next((i,j) for i in range(len(R)) for j in range(i+1,len(R)) if c[R[i][0]]!=c[R[j][0]])
        a,b=R[i];x,y=R[j]
        for p,q in [((a,x),(b,y)),((a,y),(b,x))]:
            C=R.copy();C[i]=p;C[j]=q
            if paired_cycle(M,C):
                assert components(C)[1]==n-1
                R=C;break
        else: raise AssertionError('no switch')
    return R

def unbal_even(k,d):
    assert k>=6 and k%2==0
    r=k//2; B=k-1
    Q=[(2*i,2*i+1) for i in range(r)]
    # First and last designated squares use complementary cross-pairs
    # of Q-blocks 0 and 1, all other designated squares use Q-blocks 2..r-1.
    # P first contains (0,2), and puts 1 and 3 in different P-pairs.
    P=[(0,2),(1,4),(3,5)]+Q[3:]
    # R last is a Hamilton-cycle mate of P containing (1,3).
    # Choose cyclic order of P-pairs [1,2,0,3,4,...].  Orient first
    # pair to end at 1, second to start at 3.
    order=[(4,1),(3,5),(0,2)]+P[3:]
    R=[(order[i][1],order[(i+1)%r][0]) for i in range(r)]
    assert (1,3) in R and paired_cycle(P,R)
    matchings=[None]*B
    matchings[0]=P;matchings[-1]=R
    for j in range(2,B-1,2):matchings[j]=Q
    for j in range(1,B-1,2):matchings[j]=common_neighbor(matchings[j-1],matchings[j+1])
    # Two independent operation slots for k>=14 (j=4 and 8).
    ops=[]
    for j in [4,8]:
        if j+2>B-3: continue
        reserve=j//2+1
        path=[(reserve+a)%r for a in range(1,r)]
        blocks=list(zip(path[::2],path[1::2]));rev={i for i,b in blocks}
        en=[2*i+1 if i in rev else 2*i for i in range(r)]
        ex=[2*i if i in rev else 2*i+1 for i in range(r)]
        matchings[j-1]=[(ex[i],en[(i+1)%r]) for i in range(r)]
        matchings[j+1]=[(2*i+1,2*((i+1)%r)) for i in range(r)]
        ops.append((j,[(2*i,2*b) for i,b in blocks]))
    faces=[canon((a,k+j,b,k+(j+1)%B)) for j,Pj in enumerate(matchings) for a,b in Pj]
    des=[(0,k,2,k+1)]
    for j in range(2,B-1,2):
        i=j//2+1; des.append((2*i,k+j,2*i+1,k+j+1))
    des.append((1,k+B-1,3,k))
    for f in des:faces.remove(canon(f))
    marks=[list(range(4)) for f in des];marks[-1]=[0,1,2] # unmark repeated B0
    system_check(k,B,faces,des,marks,0)
    rem=d
    for j,pairs in ops:
        t=min(rem,len(pairs)); middle=k+j;left=k+(j-1)%B;right=k+(j+1)%B
        for a,b in pairs[:t]:
            def partner(x):
                ff=[f for f in faces if x in f and middle in f and right in f]
                assert len(ff)==1
                return next(y for y in ff[0] if y<k and y!=x)
            faces=surgery(faces,des,middle,a,b,left,right,partner(a),partner(b))
        rem-=t
    assert rem==0
    system_check(k,B,faces,des,marks,2*d)
    return faces,des,marks

def unbal_odd(k,d):
    assert k>=5 and k%2
    B=k-1;l=k//2;q=B//4
    order=[];ops=[]
    for i in range(q):
        special=(B%4==0 and i==q-1)
        if special:
            order.extend([4*i,4*i+2,4*i+1,4*i+3]);j=4*i+2;sign=1
        else:
            order.extend([4*i,4*i+1,4*i+3,4*i+2]);j=4*i+1;sign=-1
        if i>0:
            b=order[j];pairs=[((b+sign*4*p)%k,(b+sign*4*(l+1-p))%k) for p in range(1,l//2+1)]
            ops.append((j,pairs))
    order.extend(range(4*q,B))
    if k==5:order=[0,1,2,3] # no surgery needed; wrap difference 2 mod 5
    assert sorted(order)==list(range(B)) and order[:2]==[0,1]
    matchings=[[(x,(2*a-x)%k) for x in range(k) if x<(2*a-x)%k] for a in order]
    orig=tuple(x for j,a in enumerate(order) for x in (k+j,a))
    faces=[canon((a,k+j,b,k+(j+1)%B)) for j,P in enumerate(matchings) for a,b in P]
    faces.remove(canon((1,k,k-1,k+1)))
    # replace B1-1 by B1-(k-1)-B0-1; new B0 occurrence unmarked
    f=orig[:3]+(k-1,k)+orig[3:]
    des=[f];marks=[[i for i in range(len(f)) if i!=4]]
    system_check(k,B,faces,des,marks,1)
    rem=d
    for j,pairs in ops:
        t=min(rem,len(pairs));middle=k+j;left=k+(j-1)%B;right=k+(j+1)%B
        for a,b in pairs[:t]:
            def partner(x):
                ff=[f for f in faces if x in f and middle in f and right in f]
                assert len(ff)==1,(x,middle,right)
                return next(y for y in ff[0] if y<k and y!=x)
            faces=surgery(faces,des,middle,a,b,left,right,partner(a),partner(b))
        rem-=t
    assert rem==0
    system_check(k,B,faces,des,marks,1+2*d)
    return faces,des,marks


BALANCED_MOVES = {
    5: [[6, 3, 2, 5, 7, 4, 0], [8, 1, 0, 7, 9, 3, 4]],
    6: [[7, 3, 4, 8, 6, 2, 5], [10, 2, 1, 9, 11, 3, 0], [11, 3, 0, 10, 6, 1, 5]],
    7: [[12, 1, 2, 13, 11, 0, 6], [9, 2, 4, 10, 8, 0, 5], [10, 5, 6, 11, 9, 1, 0], [8, 2, 4, 10, 7, 5, 3]],
    8: [[8, 2, 4, 15, 9, 3, 5], [10, 7, 0, 9, 11, 6, 1], [10, 4, 5, 11, 9, 3, 6], [9, 3, 6, 10, 8, 5, 7], [14, 4, 3, 13, 15, 5, 2]],
    9: [[12, 6, 0, 11, 13, 7, 4], [9, 2, 7, 10, 17, 5, 0], [14, 8, 0, 13, 15, 2, 1], [12, 5, 8, 13, 11, 1, 7], [13, 3, 1, 12, 14, 5, 7], [11, 2, 4, 12, 10, 0, 7]],
    10: [[19, 4, 2, 10, 18, 5, 3], [11, 7, 8, 12, 10, 6, 9], [11, 3, 4, 12, 10, 2, 5], [15, 1, 2, 16, 14, 0, 3], [15, 7, 8, 16, 14, 6, 9], [13, 1, 9, 14, 12, 0, 8], [17, 3, 2, 16, 18, 4, 1]],
    11: [[13, 2, 4, 14, 12, 0, 9], [12, 6, 5, 11, 13, 7, 8], [17, 6, 4, 16, 18, 8, 10], [17, 8, 2, 16, 18, 10, 1], [16, 3, 7, 17, 15, 5, 1], [14, 5, 10, 15, 13, 1, 7], [16, 2, 8, 18, 15, 6, 0], [14, 6, 9, 15, 13, 0, 8]],
    12: [[12, 6, 8, 23, 13, 7, 9], [15, 5, 7, 16, 14, 4, 6], [13, 3, 4, 14, 12, 2, 5], [19, 2, 4, 20, 18, 3, 5], [19, 9, 11, 20, 18, 8, 10], [20, 3, 1, 19, 21, 2, 0], [17, 3, 2, 16, 18, 4, 1], [15, 0, 10, 16, 14, 1, 11], [17, 11, 10, 16, 18, 0, 9]],
    13: [[16, 12, 7, 15, 17, 5, 10], [14, 10, 3, 13, 15, 5, 12], [20, 1, 11, 21, 19, 0, 3], [16, 6, 11, 17, 15, 0, 8], [18, 7, 1, 17, 19, 3, 9], [15, 2, 4, 16, 14, 0, 11], [24, 8, 12, 25, 23, 1, 10], [16, 10, 9, 15, 17, 5, 8], [13, 2, 9, 25, 14, 11, 4], [24, 5, 4, 23, 25, 2, 3]],
    14: [[23, 1, 2, 24, 22, 0, 3], [15, 11, 12, 16, 14, 10, 13], [15, 5, 6, 16, 14, 4, 7], [27, 4, 2, 14, 26, 5, 3], [19, 7, 8, 20, 18, 6, 9], [19, 1, 2, 20, 18, 0, 3], [20, 4, 3, 19, 21, 5, 2], [17, 6, 8, 18, 16, 7, 9], [18, 1, 2, 20, 17, 13, 0], [18, 12, 10, 17, 19, 13, 11], [20, 2, 1, 17, 21, 5, 0]],
    15: [[28, 3, 8, 29, 27, 6, 1], [18, 0, 4, 19, 17, 6, 2], [16, 9, 6, 15, 17, 8, 11], [22, 2, 10, 23, 21, 12, 4], [22, 1, 11, 23, 21, 13, 3], [19, 3, 5, 20, 18, 1, 14], [18, 7, 12, 19, 17, 14, 9], [26, 7, 13, 27, 25, 0, 9], [20, 6, 2, 19, 21, 4, 8], [28, 2, 9, 29, 27, 7, 0], [26, 14, 8, 25, 27, 6, 12], [20, 8, 0, 19, 21, 4, 10]],
    16: [[31, 7, 5, 16, 30, 6, 4], [19, 9, 11, 20, 18, 8, 10], [17, 5, 6, 18, 16, 4, 7], [24, 15, 13, 23, 25, 14, 12], [23, 9, 11, 24, 22, 8, 10], [24, 3, 1, 23, 25, 2, 0], [21, 11, 10, 20, 22, 12, 9], [19, 0, 14, 20, 18, 1, 15], [23, 1, 3, 25, 22, 0, 2], [21, 1, 0, 20, 22, 2, 15], [16, 10, 12, 31, 17, 11, 13], [18, 12, 13, 19, 17, 11, 14], [18, 8, 7, 17, 19, 10, 6]],
}

UNBALANCED_MOVES = {
    5: [],
    6: [[8, 2, 1, 7, 9, 3, 0]],
    7: [[8, 5, 2, 7, 9, 4, 0]],
    8: [[14, 6, 2, 8, 13, 5, 1], [13, 1, 0, 12, 14, 5, 7]],
    9: [[12, 5, 1, 11, 13, 8, 3], [11, 2, 4, 12, 10, 0, 7]],
    10: [[12, 9, 0, 11, 13, 8, 1], [13, 8, 1, 12, 14, 0, 3], [11, 3, 4, 12, 10, 5, 1]],
    11: [[20, 7, 0, 11, 19, 9, 5], [18, 3, 9, 19, 17, 0, 5], [12, 4, 9, 13, 11, 7, 2]],
    12: [[21, 1, 0, 20, 22, 9, 11], [15, 1, 11, 16, 14, 0, 10], [12, 10, 11, 13, 22, 9, 4], [13, 5, 3, 12, 14, 6, 4]],
}


def balanced(k,d):
    if k==2:
        assert d==0
        f,g=[(0,2,1,3)],[(0,2,1,3)]
    elif k==4 and d==1:
        f=[(0,4,2,7),(1,4,3,6),(1,6,2,7),(1,5,3,7),(2,4,3,5)]
        g=[(0,4,1,5,2,6,3,7)]
    elif k in BALANCED_MOVES:
        f,g=(odd_system if k%2 else even_system)(k,0)
        assert d<=len(BALANCED_MOVES[k])
        for op in BALANCED_MOVES[k][:d]:
            f=surgery(f,g,*op)
            system_check(k,k,f,g,[list(range(len(x))) for x in g])
    else:
        f,g=(odd_system if k%2 else even_system)(k,d)
    m=[list(range(len(x))) for x in g]
    assert len(f)==k*(k-1)//2-d
    system_check(k,k,f,g,m,2*d)
    return f,g,m


def unbalanced(k,d):
    if k==4:
        assert d==0
        f=[(0,4,3,5),(1,4,2,6),(0,5,1,6),(2,5,3,6)]
        g=[(0,4,1,5,2,4,3,6)];m=[[0,1,2,3,4,6,7]]
    elif k in UNBALANCED_MOVES:
        f,g,m=(unbal_odd if k%2 else unbal_even)(k,0)
        assert d<=len(UNBALANCED_MOVES[k])
        for op in UNBALANCED_MOVES[k][:d]:
            f=surgery(f,g,*op)
            system_check(k,k-1,f,g,m)
    else:
        f,g,m=(unbal_odd if k%2 else unbal_even)(k,d)
    assert len(f)==k*(k-2)//2-d
    system_check(k,k-1,f,g,m,k%2+2*d)
    return f,g,m


if __name__=='__main__':
    K=int(sys.argv[1]) if len(sys.argv)>1 else 50
    count=[0,0]
    for k in range(2,K+1):
        for d in range(max(0,k-3)+1):
            f,g,m=balanced(k,d);lift_check(k,k,f,g,m);count[0]+=1
        if k>=4:
            for d in range(k//2-1):
                f,g,m=unbalanced(k,d);lift_check(k,k-1,f,g,m);count[1]+=1
    print('balanced / unbalanced exact witnesses:',count,'PASS')
