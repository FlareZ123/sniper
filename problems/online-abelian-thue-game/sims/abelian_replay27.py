#!/usr/bin/env python3
"""Exact independent replay of bounded abelian-square insertion certificates.
Previous-occurrence distances test equality pattern, including reversals.
Parikh comparisons use integer Counters, not the discovery automaton.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from pathlib import Path
import argparse, hashlib

def blob(data):return hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()
@lru_cache(maxsize=300_000)
def signature(w):
    seen={};out=[]
    for i,a in enumerate(w):
        out.append(i-seen[a] if a in seen else 0);seen[a]=i
    return tuple(out)
@lru_cache(maxsize=300_000)
def abelian(w,p):
    return any(Counter(w[i:i+h])==Counter(w[i+h:i+2*h])
               for h in range(1,p+1) for i in range(len(w)-2*h+1))
def replay(rows,q,p):
    alphabet='01234567'[:q]; index=defaultdict(list); ranks=[];deps=[]; counts=Counter()
    for k,(w,g) in enumerate(rows):
        assert w and set(w)<=set(alphabet) and 0<=g<=len(w) and not abelian(w,p),(k,w,g)
        ds=[]
        for a in alphabet:
            child=w[:g]+a+w[g:]
            if abelian(child,p):ds.append(-1);counts['abelian_square']+=1;continue
            hits=[]
            for i in range(len(child)):
                for j in range(i+1,len(child)+1):hits.extend(index.get(signature(child[i:j]),()))
            assert hits,(k,w,g,a,child)
            ds.append(min(hits,key=lambda j:(ranks[j],len(rows[j][0]),j)));counts['earlier_factor']+=1
        ranks.append(1+max(0 if i<0 else ranks[i] for i in ds));deps.append(ds)
        for sig in {signature(w),signature(w[::-1])}:index[sig].append(k)
    print('q',q,'p',p,'rows',len(rows),'max_word',max(len(w) for w,g in rows),'root',rows[-1],'rank',ranks[-1],dict(counts),flush=True)
    used=set();todo=[len(rows)-1]
    while todo:
        i=todo.pop()
        if i<0 or i in used:continue
        used.add(i);todo.extend(deps[i])
    return [rows[i] for i in sorted(used)],ranks[-1]
def main():
    a=argparse.ArgumentParser();a.add_argument('q',type=int);a.add_argument('p',type=int);a.add_argument('cert',type=Path);a.add_argument('--extract',type=Path);args=a.parse_args()
    data=args.cert.read_bytes();rows=[(w,int(g)) for w,g in (line.split() for line in data.decode().splitlines())]
    assert rows[-1]==('0',0);print('input blob',blob(data));result,rank=replay(rows,args.q,args.p)
    if args.extract:
        args.extract.write_text(''.join(f'{w} {g}\n' for w,g in result));print('extracted blob',blob(args.extract.read_bytes()));assert replay(result,args.q,args.p)[1]==rank
if __name__=='__main__':main()
