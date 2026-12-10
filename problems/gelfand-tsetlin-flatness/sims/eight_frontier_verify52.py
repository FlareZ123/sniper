#!/usr/bin/env python3
"""Exact replay of remaining-shape four-part elimination and 431 recurrence."""
import collections as co, math, gzip, base64, json
import numpy as np
from nonhook8_verify52 import character_rows, full_groups, localpart
from eight_alt_verify52 import verify
from eight_frontier_data52 import DATA

CERTS = [
 (7479360,[(0,102612),(1,-296811),(2,-356399),(3,2886),(5,-13367),(6,445035),(8,1021980),(11,91875),(14,-493065),(15,970615),(21,460775),(30,784270),(38,1278230),(45,-2906360),(2469,-4273920),(3356,4790040),(18012,3688800),(19445,9035940),(21678,17847060),(26174,-3189060)]),
 (26293399680,[(0,1494233293),(366,-35509747540),(390,-13706147940),(1440,14655224090),(1642,-25067979900),(5336,-8482049670),(6969,-51685936410),(11188,-128364175260),(12023,-195213159360),(14298,3634443120),(14600,100420277550),(16065,-16777246560),(16954,254875419240),(18478,-420917110770),(26894,-5408162160),(27504,7526772580),(30431,-128329541790),(31349,-305886038370),(34990,-85113579810),(38825,34702391100)])]

def recurrence():
    one=(1,0,0)
    arcs=[one]*5+[(2,0,0),(1,1,0),(1,0,1)]
    def gx(i):return tuple(sorted([one]*4+[(1+i,1,0),(4-i,0,1)]))
    def gc(i):return tuple(sorted([one]*4+[(i,0,0),(5-i,1,1)]))
    target={gx(0):1,gx(1):-2,gx(2):1,gc(3):-1,gc(2):2}
    rows=character_rows((4,3,1),{t for d,c in CERTS for t,w in c})
    keys,ids=full_groups(arcs)
    for den,cert in CERTS:
        out=co.Counter()
        for t,w in cert:
            r=np.zeros(len(keys),np.int64);np.add.at(r,ids,rows[t])
            for i,a in enumerate(r):
                if a:out[keys[i]]+=int(a)*w
        kept={v:c for v,c in out.items() if c and len(v)>=6 and not(len(v)==6 and v.count(one)>=5)}
        assert kept=={v:c*den for v,c in target.items()}
        print('PASS 431 second difference',den,'weighted rows',len(cert))
    g=math.gcd(*(d for d,c in CERTS));assert localpart(g)==1
    print('PASS localized recurrence gcd',g)

if __name__=='__main__':
    for rec in json.loads(gzip.decompress(base64.b64decode(DATA))):verify(rec)
    recurrence()
