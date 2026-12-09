from itertools import product

def edges(d):
    return [tuple(range(d))]+[tuple(j for j in range(d) if j!=i)+(d+i,) for i in range(d)]

def check(d,k):
    es=edges(d)
    spectrum=set()
    count=0
    for a in product(range(k+1), repeat=2*d):
        sums=[sum(a[v] for v in e) for e in es]
        if min(sums)<k: continue
        tight={v for e,s in zip(es,sums) if s==k for v in e}
        if any(x and v not in tight for v,x in enumerate(a)): continue
        spectrum.add(sum(a));count+=1
    target=set(range(k+(k+d-2)//(d-1),2*k+1))
    assert spectrum==target,(d,k,spectrum,target)
    print(d,k,count,sorted(spectrum),flush=True)

def jet_brute(d,k):
    es=edges(d)
    masks=[sum(1<<(v*k+j) for v,j in zip(e,levels)) for e in es for levels in product(range(k),repeat=d) if sum(levels)<k]
    result=set();count=0
    for mask in range(1<<(2*d*k)):
        intersections=[mask&m for m in masks]
        if 0 in intersections:continue
        private=0
        for m in intersections:
            if m&(m-1)==0:private|=m
        if private==mask:result.add(mask.bit_count());count+=1
    assert result==set(range(k+(k+d-2)//(d-1),2*k+1))
    print('jet_brute',d,k,count,sorted(result),flush=True)

if __name__=='__main__':
    for d,ks in [(3,range(1,6)),(4,range(1,4)),(5,range(1,3))]:
        for k in ks:check(d,k)
    jet_brute(3,2);jet_brute(4,2)
