from itertools import product, combinations

for d in range(5, 10):
    pairs = [({i, (i+1)%d}, i) for i in range(d)]
    triples = [({i, (i+1)%d, (i+2)%d}, i) for i in range(d)]
    failing = 0
    for w in product((0,1,3), repeat=d):
        if sum(w) <= 3*(2*d-10):
            continue
        failing += 1
        available = [s for s,i in pairs if w[i]]
        if d <= 7:
            k=d-4
            assert any(len(set.union(*cs))==2*k and 2*k<d
                       for cs in combinations(available,k)), (d,w)
        else:
            available += [s for s,i in triples if w[i]==w[(i+1)%d]==3]
            assert any(sum(map(len,cs))==d and len(set.union(*cs))==d
                       for cs in combinations(available,3)), (d,w)
    print(d,3**d,failing)
