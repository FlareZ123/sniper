"""Finite constructive extension of the sharp clique saturation theorem.
Each exceptional graph is verified from its explicit adjacency, independently
of the heuristic that discovered some of the witnesses. No heuristic output
or nonexistence inference is used in the theorem.
"""
from itertools import combinations

# Complement adjacency: each row lists only neighbors of larger index.
COMPLEMENTS = {
    (10,3): [[1,3,5,8],[3,6,9],[3,4,5,9],[7],[5,6,7],[8],[7,9],[8],[9],[]],
    (15,4): [[1,11,12,14],[10,12,14],[4,5,6,9],[6,7,8,14],[5,8,9],[9,13],[7,11],[11,13],[9,10],[],[12,13],[13],[14],[],[]],
    (16,5): [[4,5,6],[9,11,12],[5,12,13],[8,10,14],[7,13],[6],[15],[13,15],[10,14],[11,15],[14],[12],[],[],[],[]],
    (19,6): [[5,8,10,18],[2,5,15,17],[8,9,12],[6,7,8,18],[9,11,14,17],[6,16],[10,12],[11,15,18],[13],[11,17],[17,18],[15],[14,16],[14,15,16],[16],[],[],[],[]],
}
# Steps of the SATURATED graph, not its complement. Symmetrize modulo m.
CIRCULANTS = {
    (12,2): (2,3),
    (15,2): (1,4,6),
    (17,4): (1,2,3,5,6),
    (23,4): (1,2,3,5,7,8,11),
    (24,2): (1,4,7,9,12),
    (25,3): (1,3,4,9,10),
    (25,6): (1,2,3,4,5,7,8,11,12),
    (29,3): (1,2,4,5,10,12),
    (31,3): (1,2,5,6,10,12),
    (35,4): (1,2,3,5,6,9,10,11,14,17),
    (37,4): (1,2,3,5,6,7,9,10,11,14,15),
    (41,4): (1,2,3,5,6,7,9,11,13,16,17,20),
}

def complement_graph(m,rows):
    assert len(rows)==m
    H=[0]*m
    for u,row in enumerate(rows):
        assert len(row)==len(set(row)) and all(u<v<m for v in row)
        for v in row:
            H[u]|=1<<v; H[v]|=1<<u
    return [((1<<m)-1)^H[u]^(1<<u) for u in range(m)]

def circulant(m,steps):
    return [sum(1<<j for j in {(i+d)%m for d in steps}|{(i-d)%m for d in steps}) for i in range(m)]

def check_module(adj,s):
    m=len(adj); mask=(1<<m)-1
    deg=adj[0].bit_count()
    assert all(a.bit_count()==deg and not (a>>i&1) and a<=mask for i,a in enumerate(adj))
    assert all((adj[i]>>j&1)==(adj[j]>>i&1) for i in range(m) for j in range(m))
    def contains_clique(S,k):
        if k==0:return True
        if S.bit_count()<k:return False
        if k==1:return True
        while S.bit_count()>=k:
            b=S&-S; S^=b; v=b.bit_length()-1
            if contains_clique(S&adj[v],k-1):return True
        return False
    assert contains_clique(mask,s)
    assert not contains_clique(mask,s+1)
    for i,j in combinations(range(m),2):
        if not (adj[i]>>j&1):assert contains_clique(adj[i]&adj[j],s-1),(m,s,i,j)
    return m-deg

# Capacity/deficit data from sharp-existence-agent20.md.
def old_types(R,k):
    out={(s,k*(s-1)) for s in range(1,R+1)}|{(2,k+t) for t in range((k-1)//3+1)}
    if k==2:out|={(4,7),(6,13)}
    if k==3:out.add((2,4))
    return out

def attainable(R,q,types):
    e=[{0}]
    for s in range(1,R+1):
        e.append({d+x for w,d in types if w<=s for x in e[s-w]})
    return {q*R-d for d in e[R]}

def main():
    new={}
    for (m,s),rows in COMPLEMENTS.items():
        q=check_module(complement_graph(m,rows),s)
        new.setdefault(q,set()).add((s,q*s-m))
        print('explicit',m,s,q)
    for (m,s),steps in CIRCULANTS.items():
        q=check_module(circulant(m,steps),s)
        new.setdefault(q,set()).add((s,q*s-m))
        print('circulant',m,s,q)
    expected={2:[7,9],3:[10,20,25,29],4:[15,17,23,35,37,41,47],5:[16],6:[19,25,43,47,79]}
    for R in range(2,7):
        N=29*(R//2) if R%2==0 else 37*(R//2)+27
        old=set(range(R,N+1,R)); enlarged=set(old)
        for q in range(2,N+1):
            ts=old_types(R,(q-1)//2) if q%2 else {(1,0)}
            old.update(attainable(R,q,ts))
            enlarged.update(attainable(R,q,ts|new.get(q,set())))
        def holes(base):return [n for n in range(2*R,N) if not any(b>0 and n%b==0 for b in base)]
        before=holes(old); after=holes(enlarged)
        assert before==expected[R],(R,before)
        assert after==([7,9] if R==2 else []),(R,after)
        print('R,N,old holes,new holes:',R,N,before,after)
    print('Exact existence spectrum certificates PASS')

if __name__=='__main__':main()
