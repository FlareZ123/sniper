#!/usr/bin/env python3
"""Independent exact coverage and smooth-point certificate for <=11-vertex bipartite K2,3-free links.
No external packages. Each row encodes side size, column masks, prime, eleven vectors in base32.
63 maximal realizable representatives, followed by 36 labelled edge deletions.
The row data were obtained by finite-field backtracking, but the checker does not trust that search.
"""
from itertools import combinations, combinations_with_replacement, permutations

DATA = """
11111111111:B:101131A171910151618141
2111111133:B:100181519161312141A111
2111111233:B:1001913171215141A9A111
2111112233:B:10013161512141A6A3A111
2111122233:B:100131612171A2A6A4A111
311111357:B:1001215161418191A13111
311113355:B:10018551913171A1118141
311113567:B:10015421318151A171A611
311123567:B:100134418121A3A161A211
311133556:B:10014A315141A1118161A6
311223567:B:1001752141A2A31161A7A1
311234567:B:1001987151A6A16341A911
311335566:B:1001536131A1115121A4A8
312335566:B:10013631A6A1114181A2A5
411117BD:B:100154282181916111A171
4111359F:B:10017382518131112191A1
411135BD:B:10018621916181A1711131
41117BDE:D:10014A349161A1C11171C7
41127BDE:D:100193A95161C6C11171C7
4113359D:B:100153526141A111513121
4113569F:B:1001288221611171A291A1
41135BDE:B:100159784161A1811191A5
41167ABD:B:100198649151A911A5A141
41247BDE:D:10019AA471C57511C161C6
412579BE:B:1001647861A741A19111A5
41335599:B:10015A6241A11171518191
413359DE:B:1001256241A111518191A9
413569AF:B:10015775511141A561A7A1
41356BDE:B:10016948411131A2A121A6
4135ABCD:B:1001538981A151A7118521
4167ABCD:B:1001394361A4A1A5113291
4335599E:D:100162A6C11191A18141C6
43355ACE:D:1001B614C1116121C8A2CA
433569DE:B:10012559A11151A88191A9
43569ACF:D:10015423C181C291CB7B11
43569ADE:B:10019659A151A881A591A9
5113DLR:B:1001942A734131118121A1
5117BLP:B:1001876451812111A16141
5133DLP:B:1001527A6861A111312151
51359HV:B:100121984371A131419111
51359JT:B:100141972171A151911131
5135BLP:B:100181765A41A191117151
513DELR:B:1001637539511161A791A1
513DLRS:D:10018CB33921114161C156
517BLPU:D:10016845A181C11191B1C5
53359HT:B:1001274A59A11121619181
53359LP:B:1001718A27A11161418121
533DLPU:D:10018A744CC11121A181C7
53569AV:B:1001328754A121A761A211
53569HV:B:1001323423A121A7614111
53569IV:B:10018482751151A991A7A1
53569OV:B:10015775911141A56143A1
53579HP:B:10015724691141A1912131
5359EJT:B:1001629682118151A9A191
5359IKV:B:1001755728116141A237A1
5359JMT:B:1001857264118131A1A541
535AKOV:B:1001891243A121A8466211
535BLPU:B:10013548691171A13121A6
535BMQT:B:1001319849A12111A3A941
535EMQT:D:100196A819C1A1CBC5C361
535ENQS:D:100139C7951161C6C1C874
537DMPQ:D:100139A85A11C161C631C3
53CFLMP:B:1001768953A1391151A421
52DELMR:D:1001993BB3C6B1C941C2C1
51DELMR:D:100149AB23A121C491CB11
53CELMR:B:10015228731167A221A6A1
539ELMR:B:1001599843A141A991A511
535ELMR:B:100163A2751191A361A7A1
53DCLMR:B:1001688976A1213651A411
53DALMR:B:10012539371191A451A9A1
53D6LMR:B:1001499A98A131A341A911
53DEKMR:B:1001627898A191A564A911
53DEHMR:B:10015273931121A671A2A1
53DE5MR:B:1001273212A121A781A811
53DELKR:B:10014293911171A28124A1
53DELIR:B:10012584821151A991A4A1
53DEL6R:B:100172239AA141A931A311
53DELMQ:B:1001587726A191A761A3A2
53DELMP:B:1001855944A181A541A291
53DELMJ:B:1001958A34A121A361A211
53DELMB:B:10016243A8A191A581A911
56BDMQS:B:1001A85672A71181A9A394
55BDMQS:H:10013AC475E1G171GEG469
53BDMQS:H:1001E7C4AC11G171GEG4B8
57ADMQS:B:10013977A3A1A791A4A258
579DMQS:H:1001CDEAA51131A1GDG368
573DMQS:H:100154EA7C11G1A1GDG3B9
57BCMQS:B:1001197697A11187A3A479
57B9MQS:H:10013D7693G11171GDG9F3
57B5MQS:H:1001EDA69E11G191G4G8FE
57BDKQS:H:1001C6786EG11151AFG64C
57BDIQS:H:1001CB796311G1C1G5GBDC
57BD6QS:B:1001463418A11161A7A226
57BDMOS:H:100179CBBEG111C1GB7FDC
57BDMIS:H:10019A2EC811G1B1GCGF76
57BDMAS:B:1001847613A11151A9A496
57BDMQO:H:1001653FFB11G1F1G5G6A5
57BDMQK:H:1001E265FBG111F1G6G57C
57BDMQC:B:1001579859A11141A5A987
"""
ALPHABET='0123456789ABCDEFGHIJKLMNOPQRSTUV'
CERTIFICATES=[]
for line in DATA.split():
    graph,prime,coords=line.split(':')
    p=ALPHABET.index(graph[0]); cols=tuple(map(ALPHABET.index,graph[1:]))
    P=ALPHABET.index(prime); flat=list(map(ALPHABET.index,coords))
    CERTIFICATES.append((p,cols,P,tuple(zip(flat[::2],flat[1::2]))))
BAD=((3,13,14,21,22,27),(7,11,13,22,26,28))

def free(cols,p):
    if any((a&b).bit_count()>2 for a,b in combinations(cols,2)):
        return False
    return all(sum((c & mask)==mask for c in cols)<=2
               for i,j in combinations(range(p),2) for mask in [(1<<i)|(1<<j)])

def maximal(cols,p):
    return not any(free(cols[:j]+(c|(1<<i),)+cols[j+1:],p)
                   for j,c in enumerate(cols) for i in range(p) if not (c>>i)&1)

def canonical(cols,p,maps):
    return min(tuple(sorted(mp[c] for c in cols)) for mp in maps)

def det(a,b,p):
    return (a[0]*b[1]-a[1]*b[0])%p

def rank(matrix,p):
    M=[list(row) for row in matrix]
    r=0
    for j in range(len(M[0])):
        k=next((k for k in range(r,len(M)) if M[k][j]%p),None)
        if k is None:continue
        M[k],M[r]=M[r],M[k]
        x=pow(M[r][j]%p,-1,p)
        M[r]=[(x*v)%p for v in M[r]]
        for k in range(r+1,len(M)):
            a=M[k][j]%p
            M[k]=[(b-a*c)%p for b,c in zip(M[k],M[r])]
        r+=1
        if r==len(M):break
    return r

def check_point(p,cols,prime,V):
    assert prime in (11,13,17,19,23,29) and len(V)==11
    assert all(0<=x<prime for v in V for x in v)
    assert all(det(a,b,prime) for a,b in combinations(V,2))
    J=[]
    for j,c in enumerate(cols):
        for i in range(p):
            if not (c>>i)&1:continue
            a,b=V[i],V[p+j]
            assert det(a,b,prime) in (1,prime-1)
            row=[0]*22
            row[2*i:2*i+2]=b[1],-b[0]
            row[2*(p+j):2*(p+j)+2]=-a[1],a[0]
            J.append(row)
    assert rank(J,prime)==len(J)

def squares(cols,p):
    for i,k in combinations(range(p),2):
        common=[j for j,c in enumerate(cols) if (c>>i)&1 and (c>>k)&1]
        for j,l in combinations(common,2):
            yield ((i,j),(i,l),(k,j),(k,l))

def check_bad():
    for cols in BAD:
        assert free(cols,5) and maximal(cols,5)
        assert sum(c.bit_count() for c in cols)==18
        for A in combinations(range(5),4):
            for B in permutations(range(6),4):
                assert not all(cols[j]>>i&1 for ii,i in enumerate(A)
                               for jj,j in enumerate(B) if ii!=jj)
    Q=list(squares(BAD[0],5))
    neg={(0,0),(0,1),(1,2),(2,2),(0,3),(2,3),(1,4)}
    assert len(Q)==9 and all(sum(e in neg for e in square)%2 for square in Q)
    R=list(squares(BAD[1],5));assert len(R)==9
    assert all(sum((i,j) in square for square in R)==2
               for j,c in enumerate(BAD[1]) for i in range(5) if c>>i&1)

def main():
    check_bad()
    table={(5,cols):None for cols in BAD}
    for p,cols,prime,V in CERTIFICATES[:63]:
        assert (p,cols) not in table and len(cols)==11-p
        assert tuple(sorted(cols))==cols and all(0<c<(1<<p) for c in cols)
        assert free(cols,p) and maximal(cols,p)
        check_point(p,cols,prime,V)
        table[p,cols]=prime
    expected=set()
    for cols in BAD:
        for j,c in enumerate(cols):
            for i in range(5):
                if c>>i&1:expected.add(cols[:j]+(c^(1<<i),)+cols[j+1:])
    assert len(expected)==36
    seen=set()
    for p,cols,prime,V in CERTIFICATES[63:]:
        assert p==5 and cols in expected and cols not in seen and free(cols,p)
        check_point(p,cols,prime,V);seen.add(cols)
    assert seen==expected
    for p in range(1,6):
        q=11-p
        maps=[tuple(sum(1<<perm[j] for j in range(p) if c>>j&1)
                    for c in range(1<<p)) for perm in permutations(range(p))]
        count=valid=mx=0;classes=set()
        for cols in combinations_with_replacement(range(1,1<<p),q):
            count+=1
            if not free(cols,p):continue
            valid+=1
            if not maximal(cols,p):continue
            mx+=1
            rep=canonical(cols,p,maps)
            assert (p,rep) in table
            classes.add(rep)
        assert classes=={cols for pp,cols in table if pp==p}
        print(f'{p}+{q}: {count} multisets, {valid} valid, {mx} maximal, {len(classes)} classes')
    print(f'{len(table)} maximal representatives; 63 smooth maximal witnesses and 36 smooth deletion witnesses; exhaustive coverage passed')

if __name__=='__main__':main()
