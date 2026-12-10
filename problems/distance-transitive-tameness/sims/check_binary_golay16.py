from collections import Counter, deque

G = (1<<11)|(1<<9)|(1<<7)|(1<<6)|(1<<5)|(1<<1)|1
EXPECTED = {
    2: [(0,0,21),(1,0,20),(2,3,16),(6,9,6),(16,3,2),(20,0,1),(21,0,0)],
    4: [(0,0,21),(1,0,20),(2,3,16),(3,9,9),(16,3,2),(20,0,1),(21,0,0)],
}
EXPECTED_LAYERS = {2:[1,21,210,560,210,21,1],4:[1,21,210,1120,630,63,3]}
EXPECTED_E = {2:[0,0,2,4,0,0,0],4:[0,0,2,2,0,0,0]}

def basis(words):
    piv = {}
    for w in words:
        while w:
            h = w.bit_length()-1
            if h in piv:
                w ^= piv[h]
            else:
                piv[h] = w
                break
    return piv

def coset_graph(r):
    code = [0]
    for i in range(12):
        code += [x ^ (G << i) for x in code]
    assert len(set(code)) == 4096
    assert min(x.bit_count() for x in code if x) == 7
    assert all(x.bit_count()%4 in (0,3) for x in code)
    extended = [x | ((x.bit_count()&1)<<23) for x in code]
    assert min(x.bit_count() for x in extended if x) == 8
    assert all(x.bit_count()%4 == 0 for x in extended)
    if r == 2:
        full = [x>>2 for x in code]
        C = [x>>2 for x in code if (x&3) in (0,3)]
        assert all((x&3)==(0 if (x>>2).bit_count()==7 else 3)
                   for x in code if (x&3) in (0,3)
                   and 5 <= (x>>2).bit_count() <= 7)
    elif r == 4:
        full = [x>>3 for x in extended]
        C = [x>>3 for x in extended if (x&7) in (0,7)]
        assert all(x.bit_count()%4 in (0,1) for x in C)
    else:
        raise ValueError(r)
    assert len(set(full)) == 4096
    assert len(C)==4096//r and len(set(C))==len(C)
    assert min(x.bit_count() for x in C if x)==5
    piv = basis(C)
    free = [i for i in range(21) if i not in piv]
    def syndrome(x):
        for h in sorted(piv,reverse=True):
            if x>>h&1:
                x ^= piv[h]
        return sum(((x>>h)&1)<<i for i,h in enumerate(free))
    assert all(syndrome(x)==0 for x in C)
    S = [syndrome(1<<i) for i in range(21)]
    assert len(set(S))==21 and 0 not in S
    N=1<<len(free)
    D=[-1]*N
    D[0]=0
    Q=deque([0])
    while Q:
        x=Q.popleft()
        for s in S:
            y=x^s
            if D[y]<0:
                D[y]=D[x]+1
                Q.append(y)
    assert min(D)==0 and max(D)==6
    assert [D.count(i) for i in range(7)]==EXPECTED_LAYERS[r]
    for x,d in enumerate(D):
        vals=tuple(sum(D[x^s]==d+delta for s in S) for delta in (-1,0,1))
        assert vals==EXPECTED[r][d]
    F=[0]+[x for x in range(N) if D[x]==6]
    assert len(F)==r and all(x^y in F for x in F for y in F)
    assert set(F)=={syndrome(w) for w in full}
    for x in range(N):
        distances=sorted(D[x^f] for f in F)
        q=distances[0]
        assert q<=3 and distances==[q]+[6-q]*(r-1)
    print("r",r,"generators",S,"antipodal subgroup",F)
    print("weights",sorted(Counter(x.bit_count() for x in C).items()))
    return S,D

def match(rows):
    active=[i for i,R in enumerate(rows) if R]
    V={j for row in rows for j in row}
    assert len(V)==len(active)
    mate={}
    def dfs(i,seen):
        for j in rows[i]:
            if j in seen:
                continue
            seen.add(j)
            if j not in mate or dfs(mate[j],seen):
                mate[j]=i
                return True
        return False
    for i in active:
        assert dfs(i,set())
    assert len(mate)==len(active) and all(j in rows[i] for j,i in mate.items())
    return mate

def main():
    differences=0
    for r in (2,4):
        S,D=coset_graph(r)
        stats=Counter()
        for x,d in enumerate(D):
            if d==0:
                continue
            M=[s for s in S if D[x^s]==d]
            P=[s for s in S if D[x^s]==d+1]
            rows=[[j for j,t in enumerate(M) if D[x^s^t]==d-1] for s in M]
            assert all(len(row)==EXPECTED_E[r][d] for row in rows)
            mat=match(rows)
            assert all(D[x^s^s]==d for s in P)
            stats[d,len(M),len(P),len(mat)]+=1
            differences+=1
        print("r",r,"profiles",sorted(stats.items()))
    assert differences==3070
    print("PASS",differences,"nonzero endpoint differences")

if __name__=="__main__":
    main()
