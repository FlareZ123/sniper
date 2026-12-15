"""Exact scalar compression of the safe affine greedy-prefix DAG."""
from collections import Counter
from hashlib import sha256
import sys
from check_affine_prefix_agent132 import profile, points, need, MASK

DAG_SHA256 = 'b4803bd473e13298abc5279dee6052510e17eb882f62b616ae8720fda31f3f78'

def check_scalar(path):
    with open(path,'rb') as f:
        need(sha256(f.read()).hexdigest()==DAG_SHA256,'not the verified DAG')
    differences = Counter()
    witnesses = {}
    gnodes = 0
    with open(path,encoding='ascii') as f:
        need(f.readline().strip()=='affine-prefix-dag-v1 2','header')
        for line in f:
            tokens=line.split()
            if tokens[1]!='G': continue
            gnodes += 1
            key=int(tokens[0],16); a,b=key&MASK,key>>32
            free,viable,scores=profile(a,b,2)
            need(viable,'not a greedy node')
            best=tuple(max(scores[p] for p in points(free)))
            allowed={p for p in points(free) if tuple(scores[p])==best}
            need(allowed=={int(x,16) for x in tokens[2::2]},'allowed mismatch')
            for p in points(free):
                d=tuple(x-y for x,y in zip(best,scores[p]))
                if d==(0,0,0): continue
                differences[d]+=1
                witnesses.setdefault(d,(key,min(allowed),p))
                i,j,k=d
                need(i>=0 and j>=0,'negative primary or first tie difference')
                need(k>=0 or (k==-1 and (j>=1 or i>=2)),'cone violation')
    need(gnodes==123506 and len(differences)==322 and sum(differences.values())==1075512,'unexpected census')
    for d in [(1,0,0),(0,0,1),(0,1,-1),(2,0,-1)]:
        need(d in witnesses,'missing necessary inequality')
        s,q,p=witnesses[d]
        print('facet',d,'state',hex(s),'max',q,'excluded',p)
    print('PASS scalar cone on',gnodes,'greedy nodes;',len(differences),'distinct differences;',sum(differences.values()),'comparisons')

if __name__=='__main__':
    need(len(sys.argv)==2,'usage: check_affine_scalar_agent132.py VERIFIED_DAG')
    check_scalar(sys.argv[1])
