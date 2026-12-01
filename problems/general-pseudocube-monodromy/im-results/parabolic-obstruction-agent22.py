import itertools,collections

def compose(a,b):return tuple(a[i] for i in b)
def inverse(a):return tuple(sorted(range(len(a)),key=a.__getitem__))
def power(a,k):
    p=tuple(range(len(a)))
    while k:
        if k&1:p=compose(a,p)
        a=compose(a,a);k//=2
    return p

def evalword(gens,w):
    p=tuple(range(len(gens[0])))
    for i in w:p=compose(gens[int(i)],p)
    return p

def build(d,q,mask,n):
    pts=list(itertools.product(range(q),repeat=d))
    if q==3:
        ix={x:i for i,x in enumerate(pts)};m=0
        for k,a in enumerate(itertools.product(range(2),repeat=d)):
            if mask>>k&1:
                for x in itertools.product(*[(b,2) for b in a]):m^=1<<ix[x]
        mask=m
    B=[x for k,x in enumerate(pts) if mask>>k&1];assert len(B)==n
    gens=[]
    for i in range(d):
        p=collections.defaultdict(list)
        for k,b in enumerate(B):p[b[:i]+b[i+1:]].append(k)
        assert all(len(v)==2 for v in p.values());g=[None]*n
        for a,b in p.values():g[a]=b;g[b]=a
        gens.append(tuple(g))
    seen={0};Q=[0]
    for a in Q:
        for g in gens:
            b=g[a]
            if b not in seen:seen.add(b);Q.append(b)
    assert len(seen)==n
    return B,gens

def cert_blocks(gens,j,w,e,h,t):
    gs=[g for k,g in enumerate(gens) if k!=j];n=len(gens[0])
    assert all(int(a)!=j for a in w+h)
    a=power(evalword(gens,w),e)
    if h:
        h=evalword(gens,h);b=compose(h,compose(a,inverse(h)))
        a=compose(a,compose(b,compose(inverse(a),inverse(b))))
    assert tuple(i for i,x in enumerate(a) if i!=x)==t and len(t)==3
    assert power(a,3)==tuple(range(n))
    # Enumerate support triples of all conjugates, not group elements.
    seen={t};Q=[t];parents=list(range(n))
    def root(x):
        while x!=parents[x]:x=parents[x]
        return x
    def union(x,y):parents[root(y)]=root(x)
    for x in Q:
        union(x[0],x[1]);union(x[0],x[2])
        for g in gs:
            y=tuple(sorted(g[z] for z in x))
            if y not in seen:seen.add(y);Q.append(y)
    blocks=collections.defaultdict(set)
    for x in range(n):blocks[root(x)].add(x)
    return [b for b in blocks.values() if len(b)>1],len(seen)

CASES=[
    (4,4,0xa60c0303a00a05055a9605500cc05306309aa65990a30660cc00a00a3c695063,86,3,[(10,11),(12,13),(18,19),(20,21)],[
        (0,'1323123213212323213123123213231312131',1320,'1231',(3,4,8)),
        (1,'30230302320202020320230302302323203023203202323202023232323030302323232032302023230323023020323230203230320203023030202302020320230303232303230202303032020320320230303',1064,'',(19,65,80)),
        (1,'230320323032302023032020303030203232023030202030232303202032030230232032023202323203202302320323030302020303020323230320203203020320203203032323202032032320203032320203020303023230',180,'0323203032032303232032',(29,30,74)),
        (2,'301030130103030101313103031301303013101030101031303103010',1008,'3031310130131010',(19,36,64)),
        (2,'0131013010130301031313010313010313',7752,'31301313',(44,51,85)),
    ]),
    (5,3,0xf54d35bf,116,0,[(10,92),(12,54),(52,93),(55,94)],[
        (1,'3240230343242303403232040434340420240204242340424343042303024302304040234303403404032030402032304203420230423423243423234340404242043403034020304303023234032302302342323402402430',50160,'032',(0,40,46)),
        (2,'31040343140434314301343101010413041430313401414130431403404301310304303414030410430134013401404131',2520,'34313143413',(51,55,100)),
        (3,'0401201212020214012424240420141014101404141020201214212141420214202010414012124142014020121042041',252,'02021204204041',(32,33,42)),
        (3,'042410141212121241014124204040424204240124210402420412024214101',468,'1010201201402142121242',(48,111,114)),
        (4,'23021021320102301303030230313202320310130302012131301212131232',35496,'232012320103101021230',(60,62,98)),
        (4,'012101231210231020203010230302131212013230131312121213202120131012031012103013232010323202',360,'310320313',(30,64,103)),
    ]),
]
for d,q,mask,n,i,flips,records in CASES:
    B,gens=build(d,q,mask,n)
    assert len({x for p in flips for x in p})==2*len(flips)
    assert all(gens[i][a]==b for a,b in flips);assert 0<len(flips)<n//2
    for j in range(d):
        if j==i:continue
        bs=[];orbits=[]
        for k,w,e,h,t in records:
            if k!=j:continue
            blocks,orb=cert_blocks(gens,j,w,e,h,t);orbits.append(orb)
            for b in blocks:
                new=set(b);keep=[]
                for old in bs:
                    if new&old:new|=old
                    else:keep.append(old)
                bs=keep+[new]
        assert all(any(a in b and v in b for b in bs) for a,v in flips)
        assert all(sum(a in b for a,v in flips)%2==0 for b in bs)
        print('rank',d,'omitted',j,'triple orbit sizes',orbits,'block sizes',list(map(len,bs)),'flip counts',[sum(a in b for a,v in flips) for b in bs])
    print('PASS: rank',d,'words',n,'direction',i,'nontrivial proper panel-swap product belongs to all required parabolics')
