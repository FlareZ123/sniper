"""Targeted new rectangular-core plus column-tail experiment.
Not a re-run of the audited one-interior-row census.
"""
import sys, importlib.util, time, json
from math import comb
from pathlib import Path
src=Path(__file__).resolve().with_name('check-interior-agent17.py')
spec=importlib.util.spec_from_file_location('prior',src)
prior=importlib.util.module_from_spec(spec);spec.loader.exec_module(prior)

def rank_one(data,degree):
    cells,sig,mod=data
    n=len(cells);target=(1<<n)-1;seen={}
    count=0
    def visit(k,start,key,support,chips):
        nonlocal count
        if k==0:
            count+=1
            old=seen.get(key)
            if old is None:
                seen[key]=(support,tuple(chips))
            else:
                union=old[0]|support
                if union==target:
                    return (key,tuple(chips))
                seen[key]=(union,old[1])
            return None
        for v in range(start,n):
            key2=tuple((a+b)%m for a,b,m in zip(key,sig[v],mod))
            found=visit(k-1,v,key2,support|(1<<v),chips+[v])
            if found:return found
        return None
    found=visit(degree,0,(0,)*(n-1),0,[])
    return {'degree':degree,'count':count,'classes':len(seen),'positive':bool(found),'representative':[cells[v] for v in found[1]] if found else None}

def main():
    tests=[(3,3,m) for m in range(1,6)]+[(4,3,m) for m in range(1,4)]+[(3,4,m) for m in range(1,4)]
    out=[]
    for a,r,m in tests:
        rows=(a,)*r+(1,)*m;n=sum(rows)
        U=min((r-1)*a+m,r*max(a-1,m))
        lower=max(a-1,r+m-1)
        data=prior.graph_signatures(rows)
        for degree in range(lower,U+1):
            if comb(n+degree-1,degree)>3500000:
                print('SKIP',a,r,m,degree,comb(n+degree-1,degree),flush=True);break
            t=time.monotonic();result=rank_one(data,degree)
            result.update(a=a,r=r,m=m,seconds=time.monotonic()-t,upper=U)
            out.append(result);print(json.dumps(result),flush=True)
            Path(__file__).resolve().with_suffix('.json').write_text(json.dumps(out,indent=2))
            if result['positive']:break

if __name__=='__main__':main()
