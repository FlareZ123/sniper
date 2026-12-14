"""The complete unique-C4 stratum of the C=2 receiver graph."""
import sys, itertools as it, hashlib, json
from c2_patterns_agent101 import bipartitions, legal_merge, mixed_u, check

def cyclic_patterns(s):
    incoming=[tuple(b for b in range(8) if b!=z and s[b]>>z&1) for z in range(8)]
    if any(not a for a in incoming):return set()
    full=[sum(1<<b for b in a) for a in incoming];out=set()
    for z,w in it.combinations(range(8),2):
        if s[z]>>w&1 or s[w]>>z&1:continue
        for (a,b),(c,d) in it.product(bipartitions(incoming[z],1),bipartitions(incoming[w],1)):
            for c,d in ((c,d),(d,c)):
                G=((z,a),(w,c));H=((z,b),(w,d))
                if legal_merge(G) and legal_merge(H):
                    pattern=tuple(((v,full[v]),) for v in range(8) if v not in (z,w))+(G,H)
                    out.add(mixed_u(pattern))
    return out

if __name__=='__main__':
    total=0;sup=0;digest=hashlib.sha256()
    for i,line in enumerate(open(sys.argv[1])):
        s=tuple(map(int,line.split()));P=cyclic_patterns(s);sup+=bool(P)
        for u in sorted(P):
            check(s,u);total+=1
            data=(' '.join(map(str,(i,*s,*it.chain.from_iterable(u))))+'\n').encode();digest.update(data)
            sys.stdout.buffer.write(data)
    print(json.dumps({'stratum':'C=2 unique C4','patterns':total,'supports':sup,'sha256':digest.hexdigest()},sort_keys=True),file=sys.stderr)
