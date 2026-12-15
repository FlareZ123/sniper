#!/usr/bin/env python3
"""Exact four-position anchored weighted-template exclusion (Agent 55).

Standard library only. Integer certificate: no numerical solver is used.
See ../im-results/anchor-atom-exclusion-agent55.md.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations, permutations, product
import argparse

CP = tuple(permutations(range(3)))
EDGES = {n: tuple(combinations(range(n), 2)) for n in (3, 4)}
PERMS = {
    flag: tuple(q for q in permutations(range(3))
                if flag == 0 or (flag == 1 and q[0] == 0)
                or (flag == 2 and set(q[:2]) == {0, 1}))
    for flag in range(3)
}

# Sparse weights, indexed by sorted canonical root keys.
WEIGHTS = [
 (0,566),(1,755),(2,580),(3,170),(4,166),(6,394),(7,1472),(8,1755),
 (9,379),(10,1147),(11,1564),(12,394),(13,2096),(14,1357),(15,687),
 (16,659),(18,1724),(19,716),(20,348),(21,1105),(22,135),(23,1116),
 (24,251),(25,1012),(27,1519),(28,52),(29,501),(32,1197),(34,843),
 (35,505),(36,1360),(37,1562),(38,1783),(39,388),(40,313),(41,388),
 (43,296),(45,1543),(46,1385),(47,1437),(48,1638),(50,1568),
 (51,1622),(53,318),(54,1050),(56,1137),(57,2512),(59,1232),
 (60,754),(63,1246),(64,89),(65,1197),(68,1742),(69,818),(71,523),
 (72,2468),(73,845),(74,302),(75,403),(76,2148),(77,1098),(78,678),
 (83,743),(84,2100),(85,149),(86,984),(87,934),(88,149),(89,616),
 (91,8),(92,78),(93,41),(94,575),(95,328),(96,1360),(97,1427),
 (98,600),(99,153),(100,1422),(101,489),(102,1773),(107,668),
 (108,1289),(109,919),(110,398),(111,359),(112,303),(113,1261),
 (114,1332),(115,1249),(116,316),(117,1573),(121,483),(122,87),
 (123,1789),(126,1629),(127,1393),(128,436),(131,92),(132,1486),
 (133,1408),(134,172),(276,111),(298,133),(299,617),(307,128),
 (396,751),(402,192),(420,430),(425,1234),(430,104),(446,187),
 (474,108),(482,257),(483,477),(645,666),(648,223),(655,921),
 (666,121),(674,385),(682,61),(690,294),(704,433),(716,350),
 (717,1252),(718,1077),(719,1135),(720,1087),(722,727),(724,819),
 (725,1301),(726,1030),(729,515),(730,210),(731,350),(733,202),
 (734,1095),(735,995),(738,3134),(739,10),(740,687),(741,449),
 (742,891),(744,2159),(745,291),(747,832),(748,1215),(749,1631),
 (750,949),(751,446),(753,576),(755,463),(757,203),(758,1825),
 (759,157),(760,93),(761,66),(762,1233),(763,5),(764,873),
 (766,1239),(767,685),(768,1108),(769,259),(771,2227),(773,1768),
 (774,1297),(776,517),(777,1303),(780,679),(782,433),(787,1014),
 (788,189),(789,1190),(792,596),(793,413),(794,134),(795,2361),
 (796,282),(797,836),(798,226),(799,134),(800,557),(802,407),
 (803,704),(804,118),(805,1960),(806,1050),(807,1819),(808,775),
 (809,1435),(810,1482),(811,1351),(812,134),(813,1613),(814,677),
 (815,53),(816,1242),(817,1),(819,469),(822,1601),(826,171),
 (827,399),(828,1223),(831,480)
]

def code(ds):
    return sum(c * 3**i for i, c in enumerate(ds))

def orbit_reps():
    ed=EDGES[4]; ip={e:i for i,e in enumerate(ed)}
    vp=tuple(permutations(range(4)))
    remap=tuple(tuple(ip[tuple(sorted((p[i],p[j])))] for i,j in ed)
                for p in vp)
    seen=set(); reps=[]
    for x in range(3**10):
        if x in seen:
            continue
        es=tuple(x//3**i%3 for i in range(6))
        ls=tuple(x//3**(6+i)%3 for i in range(4))
        orb={code(tuple(c[es[j]] for j in q)+tuple(c[ls[j]] for j in p))
             for p,q in zip(vp,remap) for c in CP}
        assert min(orb)==x and seen.isdisjoint(orb)
        seen.update(orb)
        reps.append((es,ls))
    assert seen==set(range(3**10)) and len(reps)==534
    return reps

@lru_cache(None)
def root_key(kind,c,ce,cl,flag):
    dd=dict(zip(EDGES[3],ce))
    return min((kind,tuple(p[dd[tuple(sorted((q[i],q[j])))]] for i,j in EDGES[3]),
                tuple(p[cl[i]] for i in q))
               for p in CP if p[c]==0 for q in PERMS[flag])

def terms(es,labs):
    d=dict(zip(EDGES[4],es))
    def col(i,j):return d[tuple(sorted((i,j)))]
    ans=defaultdict(int)
    for z in range(4):
        U=[i for i in range(4) if i!=z]
        def key(kind,c,order,flag):
            ce=tuple(col(order[i],order[j]) for i,j in EDGES[3])
            cl=tuple(labs[i] for i in order)
            return root_key(kind,c,ce,cl,flag)
        for i,j in combinations(U,2):
            for c in range(3):
                if col(i,j)!=c and not(labs[i]==labs[j]==c):
                    order=[i,j]+[k for k in U if k not in (i,j)]
                    ans[key('pair',c,order,2)]+=1-7*int(col(i,z)==c==col(j,z))
        for i in U:
            for c in range(3):
                order=[i]+[j for j in U if j!=i]
                if c!=labs[i]:
                    ans[key('anchor',c,order,1)]+=1-7*int(labs[z]==c==col(i,z))
                ans[key('deglo',c,order,1)]+=1-7*int(col(i,z)==c)
                if c==labs[i]:
                    ans[key('ownhi',c,order,1)]+=7*int(col(i,z)==c)-3
                else:
                    ans[key('otherhi',c,order,1)]+=3*int(col(i,z)==c)-2
        for c in range(3):
            ans[key('masslo',c,U,0)]+=3-14*int(labs[z]==c)
            ans[key('masshi',c,U,0)]+=7*int(labs[z]==c)-3
    return ans

def main(literal=False):
    reps=orbit_reps()
    ts=[terms(es,ls) for es,ls in reps]
    keys=sorted(set().union(*(t.keys() for t in ts)))
    assert len(keys)==832
    assert len(WEIGHTS)==205 and len({i for i,w in WEIGHTS})==205
    assert all(0<=i<len(keys) and isinstance(w,int) and w>0 for i,w in WEIGHTS)
    wd={keys[i]:w for i,w in WEIGHTS}
    kinds=Counter(k[0] for k in wd)
    assert kinds=={'anchor':102,'pair':82,'ownhi':8,'masslo':6,'deglo':4,'masshi':3}
    def score(a):
        return sum(wd.get(k,0)*v for k,v in a.items())
    vals=[score(t) for t in ts]
    assert (min(vals),max(vals))==(88,51112)
    print("orbit representatives",len(reps),"root keys",len(keys),
          "positive weights",len(wd),"min/max",min(vals),max(vals))
    print("weight kinds",dict(kinds))
    if literal:
        lo,hi=10**100,-10**100
        for es,ls in product(product(range(3),repeat=6),product(range(3),repeat=4)):
            v=score(terms(es,ls))
            lo=min(lo,v); hi=max(hi,v)
        assert (lo,hi)==(88,51112)
        print("all 59049 literal patterns min/max",lo,hi)
    print("ANCHOR ATOM CERTIFICATE PASS")

if __name__=="__main__":
    assert __debug__
    ap=argparse.ArgumentParser()
    ap.add_argument("--literal",action="store_true")
    main(ap.parse_args().literal)
