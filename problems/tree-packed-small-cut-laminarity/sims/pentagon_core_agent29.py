"""Exact finite certificate for hub-free pentagon core three-colouring.
Python 3 standard library only. 2 = split atom. Atom order Q0,...,Q4,R_i.
The literal type table is an upper bound, not an assertion of realizability.
"""
from itertools import product, combinations
from functools import lru_cache

TABLE = {
    (): "000012 000102 000110 000120 000210 001002 001101 001112 001201 002101 010001 011000 011101 011110 011121 012000 021000 021112 200011 201112",
    (0,): "0000012 0000102 0000111 0000121 0000211 0001000 0001100 0001110 0001120 0001200 0002100 0010000 0011001 0011100 0011110 0011120 0012001 0021001 0100000 0110002 0111001 0111102 0111112 0111121 0111201 0120002 0210002 0211110 2000011 2000111 2011110",
    (0, 1): "00000012 00000102 00001002 00001101 00001201 00002101 00010000 00011000 00011100 00011200 00012000 00100000 00110002 00111000 00111100 00111200 00120002 00210002 01000002 01000010 01000020 01100001 01100011 01100021 01110001 01110011 01110021 01111011 01111100 01111112 01111120 01111211 01112011 02000010 02100001 02111100 20001101 20111100",
    (0, 2): "00000012 00000101 00001001 00001101 00001200 00002100 00010000 00011002 00011102 00011202 00012002 00100002 00100012 00100020 00110001 00110011 00110021 00111012 00111101 00111111 00111121 00111212 00200010 00210001 01000002 01000020 01100010 01110010 01111112 01111210 02100010 02111111 20001100 20111111",
    (0, 1, 2): "000000012 000001002 000010002 000011001 000012001 000021001 000100000 000110000 000111000 000112000 000120000 001000002 001000010 001000020 001100001 001100011 001100021 001110012 001111002 001111012 001111022 001112012 002000010 002100001 010000001 010000102 010000202 011000010 011000110 011000210 011100011 011100111 011100211 011111012 011111110 011111212 021000010 021111012 200011001 201111012",
}


def cross(P, i, j):
    return len({(p >> i & 1, p >> j & 1) for p in P}) == 4


def atom_masks(S):
    return [(1 << i) | (1 << ((i+1) % 5)) for i in range(5)] + [1 << i for i in S]


def bits(x):
    return (0, 1) if x == 2 else (x,)


def singles(A, a):
    return tuple(x | (b << 5) for x,v in zip(A,a) for b in bits(v))


def neighbors(P):
    return frozenset(i for i in range(5) if cross(P,i,5))


def triangle_free(N):
    return all((i+1)%5 not in N for i in N)


def proper_local(a):
    return 2 in a and (sum(x != 0 for x in a) == 1 or sum(x != 1 for x in a) == 1)


def joints(A,a,b):
    # The table has at most one split atom per cut.
    common = [j for j in range(len(A)) if a[j] == b[j] == 2]
    assert len(common) <= 1
    if not common:
        yield tuple(x | (u<<5) | (v<<6) for x,p,q in zip(A,a,b)
                    for u,v in product(bits(p),bits(q)))
        return
    j = common[0]
    for mask in range(1,16):
        J = [(p&1,p>>1) for p in range(4) if mask>>p&1]
        if len({u for u,v in J}) != 2 or len({v for u,v in J}) != 2:
            continue
        yield tuple(x | (u<<5) | (v<<6) for i,x in enumerate(A)
                    for u,v in (J if i==j else product(bits(a[i]),bits(b[i]))))


@lru_cache(None)
def weight_vectors(k, level):
    return sorted((w for w in product(range(level+1), repeat=k) if max(w)==level),
                  key=lambda w:(sum(w),w))


@lru_cache(None)
def projected_edges(P):
    return [(i,j,P[i]^P[j]) for i,j in combinations(range(len(P)),2)]


def mst(P,w):
    # Integer weighted Hamming metric, allowing zero-length edges.
    d={m:sum(w[i] for i in range(len(w)) if m>>i&1)
       for _,_,m in projected_edges(P)}
    e=sorted(projected_edges(P),key=lambda a:d[a[2]])
    parent=list(range(len(P)))
    def root(i):
        while i!=parent[i]:
            parent[i]=parent[parent[i]]
            i=parent[i]
        return i
    total=0; used=0
    for i,j,m in e:
        i,j=root(i),root(j)
        if i!=j:
            parent[i]=j; total+=d[m]; used+=1
            if used==len(P)-1:break
    assert used==len(P)-1
    return total


def impossible(P,k):
    # Only an exact strict integer inequality is accepted as evidence.
    for level in (1,2,3):
        for w in weight_vectors(k,level):
            if 3*mst(P,w)>5*sum(w):
                return w
    raise AssertionError(("no separating witness",P,k))


def verify():
    totals=[0,0,0]
    for S,row in TABLE.items():
        A=atom_masks(S)
        D={tuple(map(int,t[:-1])):int(t[-1]) for t in row.split()}
        assert len(D)==len(row.split())
        assert all(len(a)==len(A) and a.count(2)<=1 for a in D)
        seen=set(); excluded=0; pair_excluded=0; joint_excluded=0
        for a in product(range(3),repeat=len(A)):
            # Canonical orientation: first unsplit atom is 0.
            if next((x for x in a if x!=2),0)!=0 or not any(a):continue
            P=singles(A,a)
            if not triangle_free(neighbors(P)):continue
            if proper_local(a):continue
            if a in D:seen.add(a)
            else:
                impossible(P,6); excluded+=1
        assert seen==set(D)
        T=sorted(D)
        Ns={a:neighbors(singles(A,a)) for a in T}
        for i,a in enumerate(T):
            for b in T[i:]:
                if D[a]!=D[b] or Ns[a]&Ns[b]:continue
                if a==b and 2 not in a:continue # unique whole-atom split
                count=0
                for P in joints(A,a,b):
                    if cross(P,5,6):
                        impossible(P,7); count+=1
                if count:
                    pair_excluded+=1; joint_excluded+=count
        print(S, 'types',len(D),'excluded single',excluded,
              'same-color pairs',pair_excluded,'joint exclusions',joint_excluded)
        totals[0]+=excluded; totals[1]+=pair_excluded; totals[2]+=joint_excluded
    print('PASS',totals)

def pure_interface():
    A=atom_masks(())
    count=0
    for mask in range(1,256):
        J=[(k&1,(k>>1)&1,k>>2) for k in range(8) if mask>>k&1]
        if any(a and b for a,b,c in J):continue
        if not any(a and c for a,b,c in J):continue
        if not any(b and c for a,b,c in J):continue
        if not any(not c for a,b,c in J):continue
        P=tuple(x|((i==4)<<5)|((i==1)<<6) for i,x in enumerate(A) if i!=0)
        P+=tuple(A[0]|(a<<5)|(b<<6)|(c<<7) for a,b,c in J)
        impossible(P,8); count+=1
    assert count==14
    print('pure proper local two-arm exclusions',count)

if __name__=='__main__':
    verify()
    pure_interface()
