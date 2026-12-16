"""Independent chronological bitmask checker for TheoremDB P3750, Agent 74."""
ROUNDS = [
    [(0,1),(2,7),(3,4),(5,10),(6,11),(8,13),(9,14),(12,17),(15,16),(18,23),(19,24),(20,21)],
    [(0,4),(1,6),(3,8),(5,9),(7,12),(10,11),(13,14),(15,20),(16,21),(17,22),(18,19),(23,24)],
    [(0,5),(1,21),(2,22),(3,23),(4,9),(7,8),(10,15),(11,16),(12,17),(13,18),(14,19),(20,24)],
    [(0,20),(1,2),(3,4),(5,10),(6,11),(7,8),(9,14),(12,13),(15,19),(16,17),(21,22),(23,24)],
    [(0,4),(1,6),(2,3),(5,9),(8,13),(10,15),(11,12),(14,19),(16,21),(17,18),(20,24),(22,23)],
    [(0,1),(3,4),(5,6),(7,12),(8,9),(10,11),(13,14),(15,16),(17,22),(18,19),(20,21),(23,24)],
]

def check(rounds, n=5):
    state = [1 << i for i in range(n*n)]
    table = []
    for t, edges in enumerate(rounds, 1):
        previous = state[:]
        endpoints = set()
        for a,b in edges:
            assert 0 <= a < n*n and 0 <= b < n*n
            assert a != b and a not in endpoints and b not in endpoints
            endpoints.update([a,b])
            x,y = a%n, a//n
            u,v = b%n, b//n
            d1,d2 = abs(x-u),abs(y-v)
            assert min(d1,n-d1)+min(d2,n-d2)==1
            state[a] = state[b] = previous[a] | previous[b]
        sizes=[s.bit_count() for s in state]
        table.append((t,len(edges),min(sizes),max(sizes),sum(s==2**(n*n)-1 for s in state)))
    return state, table

if __name__ == '__main__':
    state, table = check(ROUNDS)
    assert len(ROUNDS)==6 and state == [2**25-1]*25
    print('round calls min max complete')
    for row in table: print(*row)
    print('All 625 ordered rumor pairs verified; 72 legal simultaneous calls.')
