"""Independent exact specified-row distance tests.
Uniform formula 2*d-m and general static-assignment lower bound ceil((3*d-m)/2).
The uniform matching algorithm does not call the quota flow code.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations, product
from quota_row_flow_agent28 import assignment, exact_d_path, legal


def uniform_matching(B, T, pivot=0):
    P = B[pivot]
    A, Z = P - T, T - P
    adj = {a: [z for z in Z if any(z in R and a not in R
                                  for j, R in enumerate(B) if j != pivot)] for a in A}
    match = {}
    def dfs(a, seen):
        for z in adj[a]:
            if z in seen: continue
            seen.add(z)
            if z not in match or dfs(match[z], seen):
                match[z] = a
                return True
        return False
    for a in A: dfs(a, set())
    return match


def uniform_path(B, T, pivot=0):
    """Construct the exact optimal path for a compatible uniform target row."""
    B = list(map(set,B)); d = len(B[pivot]-T)
    match = uniform_matching(B,T,pivot)
    path = []
    def swap(i,a,j,b):
        assert i != j and a in B[i] - B[j] and b in B[j] - B[i]
        B[i].remove(a); B[j].remove(b)
        B[i].add(b); B[j].add(a)
        path.append((i,a,j,b))
    for z,a in match.items():
        j = next(j for j,R in enumerate(B) if j != pivot and z in R and a not in R)
        swap(pivot,a,j,z)
    while B[pivot] != T:
        a = min(B[pivot]-T); z = min(T-B[pivot])
        js = [j for j,R in enumerate(B) if j != pivot and z in R]
        j = next((j for j in js if a not in B[j]),None)
        if j is None:
            j = js[0]
            h = next(h for h,R in enumerate(B) if h != pivot and a not in R)
            b = min(B[h]-B[j])
            swap(j,a,h,b)
        swap(pivot,a,j,z)
    assert len(path) == 2*d-len(match)
    return path


def bits(mask):
    while mask:
        a = mask & -mask; yield a; mask ^= a


def toset(mask):
    return {a.bit_length()-1 for a in bits(mask)}


def exhaustive(n,r,k,caps,col,uniform):
    bb = [sum(1<<a for a in R) for R in combinations(range(n),r)
          if legal(R,caps,col)]
    bs = set(bb); data = defaultdict(list)
    for X in product(bb,repeat=k):
        key = tuple(sum(bool(R & (1<<a)) for R in X) for a in range(n))
        data[key].append(X)
    st = Counter()
    for Xs in data.values():
        idx = {X:i for i,X in enumerate(Xs)}
        adj = [[] for _ in Xs]; sets=[list(map(toset,X)) for X in Xs]
        for i,X in enumerate(Xs):
            for p,q in combinations(range(k),2):
                for a in bits(X[p] & ~X[q]):
                    for b in bits(X[q] & ~X[p]):
                        P,Q = X[p]^a^b,X[q]^a^b
                        if P in bs and Q in bs:
                            Y=list(X);Y[p],Y[q]=P,Q
                            adj[i].append(idx[tuple(Y)])
        starts=defaultdict(list)
        for i,X in enumerate(Xs): starts[X[0]].append(i)
        for tm,src in starts.items():
            T=toset(tm);dist=[-1]*len(Xs);Q=deque(src)
            for i in src:dist[i]=0
            while Q:
                i=Q.popleft()
                for j in adj[i]:
                    if dist[j]<0:dist[j]=dist[i]+1;Q.append(j)
            for i,B in enumerate(sets):
                assert dist[i]>=0  # these quota classes are connected
                d=len(B[0]-T)
                if uniform:
                    m=len(uniform_matching(B,T));v=2*d-m
                    assert dist[i]==v,(B,T,dist[i],v)
                    assert len(uniform_path(B,T))==v
                    st['uniform_exact']+=1
                    st['uniform_positive_extra']+=v>d
                else:
                    m=assignment(B,T,caps,col,respect_lock=False)[0]
                    v=(3*d-m+1)//2
                    assert dist[i]>=v,(B,T,dist[i],v)
                    assert (dist[i]==d)==(exact_d_path(B,T,caps,col) is not None)
                    st['quota_bound']+=1
                    st['quota_bound_tight']+=dist[i]==v
                    st['quota_positive_extra']+=dist[i]>d
                st['max_extra']=max(st['max_extra'],dist[i]-d)
    print('PASS',n,r,k,caps,dict(st),flush=True)
    return st


def tests():
    # One exchange can improve unrestricted donor flow by TWO in strict
    # quotas, so the uniform exact lower bound 2*d-m does not extend.
    caps=[4,4,4];col=[0,1,2,2,0,0,1,1]+[0]*4+[1]*4
    B=[{0,1,4,5,6,7},{1,2,8,9,10,11},{0,3,12,13,14,15}]
    T={2,3,4,5,6,7}
    assert assignment(B,T,caps,col,respect_lock=False)[0]==0
    B1=[B[0],(B[1]-{8})|{12},(B[2]-{12})|{8}]
    assert all(legal(R,caps,col) for R in B+B1+[T])
    assert assignment(B1,T,caps,col,respect_lock=False)[0]==2
    assert len(exact_d_path(B1,T,caps,col))==2
    print('PASS two-deficiency repair, exact distance 3 not 4',flush=True)
    st=Counter()
    for args in [(6,2,4,[2],[0]*6,True),(6,3,3,[3],[0]*6,True),
                 (5,3,4,[3],[0]*5,True),(6,3,3,[1,2,2],[0,0,1,1,2,2],False),
                 (6,3,3,[2,2,2],[0,0,1,1,2,2],False),
                 (7,4,3,[2,2,2],[0,0,0,1,1,1,2],False)]:
        st.update(exhaustive(*args))
    print('TOTAL',dict(st))


if __name__=='__main__':tests()
