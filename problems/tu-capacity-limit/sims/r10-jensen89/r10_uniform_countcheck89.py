"""Independent exact box-count check of the new parameter restriction."""
import collections, json, pickle, time
from r10_uniform89 import UniformModel, UniformCert
from r10_chambers89 import A

def direct_counts(cap):
    counts={(0,0,0,0,0):1}
    for column in A:
        after=collections.defaultdict(int)
        for b,count in counts.items():
            for value in range(cap+1):
                after[tuple(x+value*a for x,a in zip(b,column))]+=count
        counts=dict(after)
    assert sum(counts.values())==(cap+1)**10
    return counts

if __name__=='__main__':
    m=pickle.load(open('uniform_state/model.pickle','rb'))
    s=UniformCert.__new__(UniformCert);s.m=m;s.n=6;s.Pcache={}
    s.den,s.ct=pickle.load(open('uniform_state/contributions.pickle','rb'))
    for t in range(2,6*m.nf+3):
        k=t**6;h=tuple(k+t**i for i in range(5))+(k,);hd=m.dots(h)
        if all(hd):break
    else:raise AssertionError('no generic interior')
    large=1+max(map(abs,hd));stats=[]
    for cap in (0,1,2):
        counts=direct_counts(cap)
        for b,count in counts.items():
            q=b+(cap,);qd=m.dots(q)
            perturbed=tuple(large*x+y for x,y in zip(qd,hd))
            assert all(perturbed)
            mask=m.mask_from_dots(perturbed);assert mask
            poly=s.poly(mask)
            value=sum(c*__import__('math').prod(x**e for x,e in zip(q,exponent))
                      for exponent,c in poly.items())
            assert value==120*count,(cap,b,count,value)
        row={'common_cap':cap,'demands':len(counts),'assignments':sum(counts.values()),'status':'PASS'}
        stats.append(row);print(row,flush=True)
    result={'status':'PASS','checks':stats,'distinct_formula_masks':len(s.Pcache)}
    open('uniform_state/direct_count_checks.json','w').write(json.dumps(result,sort_keys=True,indent=2)+'\n')
    print(json.dumps(result,sort_keys=True),flush=True)
