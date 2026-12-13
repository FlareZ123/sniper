"""Independent exact residual checks for Bonamy et al., Problem 8.2.
Python 3 standard library only.  No author witness table is imported.
"""
from itertools import combinations, permutations, product


def pairs(n):
    return list(combinations(range(n), 2))


def pair(a, b):
    return tuple(sorted((a, b)))


def decode6(s):
    n = ord(s[0]) - 63
    assert 0 <= n <= 62 and len(s) == 1 + (n*(n-1)//2+5)//6
    stream = [int(x) for c in s[1:] for x in f'{ord(c)-63:06b}']
    order = [(i,j) for j in range(n) for i in range(j)]
    assert not any(stream[len(order):])
    return n, {p for p,b in zip(order,stream) if b}


def check_shape(s, comp, core, attachments, outside_edges):
    n, E = decode6(s)
    if comp:
        E = set(pairs(n)) - E
    assert set(core).isdisjoint(attachments)
    assert set(core) | set(attachments) == set(range(n))
    expected = set(combinations(sorted(core),2)) | set(outside_edges)
    for i, N in attachments.items():
        expected |= {pair(i,j) for j in N}
    assert E == expected, (s,E ^ expected)


def check_ten():
    # Separate target decodings, with all labels checked (also nonedges).
    data = [
        ('G??}^k',1,range(5),{5:(0,1),6:(2,3),7:(4,)},[]),
        ('G??y|[',1,range(5),{5:(0,1),6:(0,2),7:(1,3)},[]),
        ('G?Kyy{',0,range(3,8),{0:(),1:(6,7),2:(4,5)},[]),
        ('H??@}^r',1,range(6),{6:(0,1),7:(2,3),8:(4,5)},[]),
        ('H??x}^N',0,range(4,9),{0:(7,8),1:(7,8),2:(5,6),3:(5,6)},[]),
        ('H??y|^N',0,range(4,9),{0:(7,8),1:(6,8),2:(5,7),3:(5,6)},[]),
        ('I???@~N{w',1,range(7),{7:(0,1),8:(2,3),9:(4,5)},[]),
        ('G?Ku]W',1,range(4),{4:(0,1),5:(0,1),6:(2,3),7:(2,3)},[(4,5),(6,7)]),
        ('G??}^o',1,range(5),{5:(0,1),6:(2,3),7:()},[(5,7),(6,7)]),
        ('H??@}^{',1,range(6),{6:(0,1),7:(2,3),8:()},[(6,8),(7,8)]),
    ]
    for s,c,K,N,E in data:
        check_shape(s,c,K,N,E)
    print('ten residual shape decodings: PASS')


def check_bull():
    target = {(0,1),(0,2),(1,2),(0,3),(1,4)}
    p5 = pairs(5)
    masks = {sum((pair(p[i],p[j]) in target) << b
                 for b,(i,j) in enumerate(p5))
             for p in permutations(range(5))}
    assert len(masks) == 60
    _, G6 = decode6('DBk')
    assert sum((ij in G6)<<b for b,ij in enumerate(p5)) in masks
    F = [set(map(int,s.split())) for s in
         ['2 5 9','3 7 8','0 5 6','1 4 8','3 6 8 9',
          '0 2 6 8 9','2 4 5 7','1 6 8 9','1 3 4 5 7','0 4 5 7']]
    assert all((j in F[i]) == (i in F[j]) for i,j in pairs(10))
    labels = [i for i in range(10) for _ in range(1 if i in (5,8) else 2)]
    pp = pairs(len(labels))
    free = [ij for ij in pp if labels[ij[0]] == labels[ij[1]] or pair(labels[ij[0]],labels[ij[1]]) == (5,8)]
    prot = set(pp)-set(free)
    assert len(labels) == 18 and len(free) == 9 and len(prot) == 144
    assert any(labels[j] in F[labels[i]] for i,j in prot)
    covers = {ij:0 for ij in prot}
    full = (1<<512)-1
    ones = [sum(1<<state for state in range(512) if state>>b&1) for b in range(9)]
    fi = {p:b for b,p in enumerate(free)}
    local = 0
    for S in combinations(range(18),5):
        ep = [(S[i],S[j]) for i,j in p5]
        v = sum((labels[j] in F[labels[i]])<<b
                for b,(i,j) in enumerate(ep) if (i,j) in prot)
        variable = [(b,fi[ij]) for b,ij in enumerate(ep) if ij in fi]
        for bits in product((0,1),repeat=len(variable)):
            vm = v
            states = full
            for (b,k),bit in zip(variable,bits):
                vm |= bit<<b
                states &= ones[k] if bit else full ^ ones[k]
            assert vm not in masks, (S,bits,'bull in protected class')
            local += 1
            for b,ij in enumerate(ep):
                if ij in prot and (vm ^ (1<<b)) in masks:
                    covers[ij] |= states
    assert all(c == full for c in covers.values()), [(p,c.bit_count()) for p,c in covers.items() if c!=full]
    print('bull: PASS; %d local states, %d x 512 protected flip coverage' % (local,len(covers)))

if __name__ == '__main__':
    check_ten()
    check_bull()
