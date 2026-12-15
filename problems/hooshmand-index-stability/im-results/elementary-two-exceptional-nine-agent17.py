#!/usr/bin/env python3
"""Exhaustive rank-6 nine-set classification and remaining rank-7 seeds."""
import itertools, json, pathlib, random, importlib.util
root=pathlib.Path(__file__).parent
spec=importlib.util.spec_from_file_location("seed",root/"elementary-two-sharp-rank-agent17.py")
S=importlib.util.module_from_spec(spec);spec.loader.exec_module(S)
def spectra(n,A):
    D={a^b for a in A for b in A}
    adj=[((1<<n)-1)^S.mask(x^d for d in D) for x in range(n)]
    found={}
    def bk(P,X,L):
        if not(P|X):
            found.setdefault(len(L),L);return
        if len(found)>1:return
        cand=P|X;pivot=-1;score=-1
        while cand:
            b=cand&-cand;cand^=b;i=b.bit_length()-1
            q=(P&adj[i]).bit_count()
            if q>score:score=q;pivot=i
        cand=P&~adj[pivot]
        while cand:
            b=cand&-cand;cand^=b;i=b.bit_length()-1
            bk(P&adj[i],X&adj[i],L+(i,))
            if len(found)>1:return
            P^=b;X|=b
    bk(adj[0],0,(0,))
    return found
def main():
    base=[0,1,2,4,8,16,32]
    extra=[x for x in range(64) if x not in base]
    cached={};bad=0;counts={}
    for a,b in itertools.combinations(extra,2):
        A=base+[a,b]
        D=frozenset(x^y for x in A for y in A)
        if D not in cached:cached[D]=spectra(64,A)
        out=cached[D]
        if len(out)>1:
            B,C=list(out.values())[:2]
            S.check(64,A,B);S.check(64,A,C)
            if not bad:print("NINE COUNTEREXAMPLE",A,B,C,flush=True)
            bad+=1
        else:
            k=next(iter(out))
            counts[k]=counts.get(k,0)+1
    print("RANK6 NINE-SETS",len(extra)*(len(extra)-1)//2,"distinct D",len(cached),"unstable",bad,"stable pack sizes",counts,flush=True)
    rng=random.Random(170063)
    recs=[]
    for k in (9,17,18):
        for i in range(30000):
            if i%2==0:A=[0]+rng.sample(range(1,128),k-1)
            else:
                A=[4*x+rng.randrange(4) for x in rng.sample(range(32),k)]
                a=A[0];A=[a^b for b in A]
            ans=S.examine(128,A,50,rng)
            if ans:
                B,C=ans
                rec=dict(n=128,k=k,A=A,B=B,C=C)
                recs.append(rec)
                print("RANK7 WITNESS",json.dumps(rec,separators=(",",":")),"trials",i+1,flush=True)
                break
        else:print("RANK7 NO WITNESS",k,flush=True)
    open("elementary-two-rank7-witnesses17.json","w").write(json.dumps(recs,separators=(",",":")))
    print("RANK7 TOTAL",len(recs),"/3",flush=True)
if __name__=="__main__":main()
