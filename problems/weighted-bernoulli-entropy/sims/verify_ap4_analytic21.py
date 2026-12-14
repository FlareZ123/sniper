from itertools import product

def fibers(t):
    weights=[t+i for i in range(4)]
    out={}
    for bits in product((0,1),repeat=4):
        s=sum(x*y for x,y in zip(weights,bits)); k=sum(bits)
        out.setdefault(s,[0]*5)[k]+=1
    return sorted(tuple(c) for c in out.values())

expected={
 1:sorted([(1,0,0,0,0)]+[(0,1,0,0,0)]*2+[(0,1,1,0,0)]*2+[(0,0,1,1,0)]*2+[(0,0,2,0,0)]+[(0,0,0,1,0)]*2+[(0,0,0,0,1)]),
 2:sorted([(1,0,0,0,0)]+[(0,1,0,0,0)]*3+[(0,1,1,0,0)]+[(0,0,1,0,0)]*2+[(0,0,1,1,0)]+[(0,0,2,0,0)]+[(0,0,0,1,0)]*3+[(0,0,0,0,1)])
}
for t in range(1,21):
    f=fibers(t)
    if t in expected: assert f==expected[t],(t,f)
    else:
        assert len(f)==15 and f.count((0,0,2,0,0))==1,(t,f)
        assert f.count((0,1,0,0,0))==4
        assert f.count((0,0,1,0,0))==4
        assert f.count((0,0,0,1,0))==4
        assert f.count((0,0,0,0,1))==1
print("PASS: exact 16-subset collision partitions for integer ratios 1..20")
