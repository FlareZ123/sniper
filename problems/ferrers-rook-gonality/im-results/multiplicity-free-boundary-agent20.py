"""One discriminating boundary check for the universal MF theorem.

Rows (6,2,2,2,1,1) have lambda_2=2, p=4, mu_2=4 and
lambda_(p+1)=1. The borderline first-row contribution p+c=5
strictly exceeds lambda_2+1=3; both first-arm tests are absent.
Predicted ordinary gonality 8 (prior interior theorem), MF gonality 9.

The full effective degree classes are computed before testing binary
divisors, so positive rank is not mistakenly restricted to binary
equivalent representatives.
"""
import importlib.util, json, time
from itertools import combinations
from pathlib import Path

src=Path(__file__).with_name('check-interior-agent17.py')
spec=importlib.util.spec_from_file_location('prior',src)
prior=importlib.util.module_from_spec(spec);spec.loader.exec_module(prior)

def census(data,d):
    cells,sig,mod=data;n=len(cells);allmask=(1<<n)-1;classes={};count=0
    def visit(left,start,key,support):
        nonlocal count
        if left==0:
            count+=1;classes[key]=classes.get(key,0)|support;return
        for v in range(start,n):
            visit(left-1,v,tuple((x+y)%q for x,y,q in zip(key,sig[v],mod)),support|(1<<v))
    visit(d,0,(0,)*(n-1),0)
    mf_count=positive=0;first=None
    for chips in combinations(range(n),d):
        mf_count+=1
        key=tuple(sum(sig[v][i] for v in chips)%q for i,q in enumerate(mod))
        if classes[key]==allmask:
            positive+=1
            if first is None:first=[cells[v] for v in chips]
    return dict(degree=d,effective_divisors=count,classes=len(classes),positive_classes=sum(v==allmask for v in classes.values()),multiplicity_free_divisors=mf_count,positive_multiplicity_free_divisors=positive,first_mf_witness=first)

def main():
    rows=(6,2,2,2,1,1);data=prior.graph_signatures(rows);out=[]
    for degree in (8,9):
        started=time.monotonic();result=census(data,degree)
        result.update(rows=rows,seconds=time.monotonic()-started);out.append(result)
        print(json.dumps(result),flush=True)
    assert out[0]['positive_classes']>0 and out[0]['positive_multiplicity_free_divisors']==0
    assert out[1]['positive_multiplicity_free_divisors']>0
    Path('/workspace/scratch/546933faaf60/ferrers_mf_boundary_check.json').write_text(json.dumps(out,indent=2))

if __name__=='__main__':main()
