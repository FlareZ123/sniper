from primal_lift101 import *
import random,time
rng=random.Random(101)
B=[33,33792,14661,27593,19671];R=[11030,64922,26747]
def random_gl(n):
    b=[];s=[0]
    while len(b)<n:
        v=rng.randrange(1,1<<n)
        if v not in s:b.append(v);s+=[v^x for x in s]
    return s

def instance(typ):
    a,b=TYPES[typ];V=random_gl(8)
    E=[[1<<j for j in range(4)],[16<<j for j in range(4)],[mv(a,1<<j)|(mv(b,1<<j)<<4) for j in range(4)]]
    J=[[V[combine([e[j] for e in E],x)] for j in range(4)] for x in range(1,8)]
    return dict(B=B,R=R,J=J)

def checkB():
    BW=span(B);assert sorted(rank(b) for b in BW)==[0,2,2]+[3]*9+[4]*20
    assert all(len({mv(b,p) for b in BW})==16 for p in range(1,16))
    assert all(len({tuple(dot(l,v) for v in cols(b)) for b in BW})==16 for l in range(1,16))
    assert not any(all(rank(b)==4 for i,b in enumerate(BW) if i and not dot(i,l)) for l in range(1,32))
    assert all(rank(r)==4 for r in span(R)[1:])
checkB()
st=time.time();T=list(graph_templates());hist={};saved={}
for i in range(50):
    ins=instance(i%7);D=prepare(B,R,ins['J']);assert D is not None
    if not matching(D['allowed']):s='Hall'
    else:
        G=list(compatible_graphs(D,T))
        s='zero graph' if not G else 'graph'
        print(i,s,'graphs',len(G),'edges',sum(map(len,D['allowed'])),flush=True)
        if G:
            r=test_instance(ins,T);print('full',r,flush=True);s=r['status']
    hist[s]=hist.get(s,0)+1
    if s not in saved:
        saved[s]=ins
        with open('/tmp/primal101_fixture_'+s.replace(' ','_')+'.json','w') as f:json.dump(ins,f,indent=2);f.write('\n')
    if i%10==0:print('at',i,hist,'secs',time.time()-st,flush=True)
print(hist,'secs',time.time()-st)
