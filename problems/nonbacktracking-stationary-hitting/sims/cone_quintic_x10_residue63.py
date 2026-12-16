"""Complete five-regular order-ten supported-residue check at ell=71,x=9."""
from itertools import combinations,permutations,product
from pathlib import Path
import json
ELL=71;XX=9
assert all(ELL%d for d in range(2,9))
E5=list(combinations(range(5),2));I5={e:i for i,e in enumerate(E5)}
E4=list(combinations(range(4),2));E10=list(combinations(range(10),2));I10={e:i for i,e in enumerate(E10)}
REP=[21,59,220,223]

def rank(rows,ncols,p=ELL):
    rows=[r[:] for r in rows if any(r)];j=0
    for col in range(ncols):
        pivot=next((i for i in range(j,len(rows)) if rows[i][col]%p),None)
        if pivot is None:continue
        rows[j],rows[pivot]=rows[pivot],rows[j]
        a=pow(rows[j][col]%p,-1,p);rows[j]=[(v*a)%p for v in rows[j]]
        for i in range(j+1,len(rows)):
            a=rows[i][col]%p
            if a:rows[i]=[(u-a*v)%p for u,v in zip(rows[i],rows[j])]
        j+=1
        if j==len(rows):break
    return j

def local_mask(A,v):
    ns=[w for w in range(10) if A[v][w]]
    assert len(ns)==5
    return sum(1<<i for i,(a,b) in enumerate(E5) if A[ns[a]][ns[b]])

# All nonzero known-sum kernels at x=9 have precisely these local types.
T=json.loads(Path(__file__).with_name('cone_quintic_known_sum63_output.json').read_text())
active_masks=set();all_masks=set();mask_rep={}
for rec in T['integer_identity_records']:
    g=0
    for c in rec['polynomial_coefficients']:g=(g*XX+c)%ELL
    assert rec['integer_denominator']%ELL
    orbit=set()
    for perm in permutations(range(5)):
        mm=0
        for i,(a,b) in enumerate(E5):
            if rec['representative_mask']>>i&1:mm|=1<<I5[tuple(sorted((perm[a],perm[b])))]
        orbit.add(mm)
    all_masks.update(orbit)
    if g==0:
        assert rec['representative_mask'] in REP
        active_masks.update(orbit)
        for mm in orbit:mask_rep[mm]=rec['representative_mask']
assert len(all_masks)==1024 and len(active_masks)==192

counts={};survivors=[];total=0;ranked=0
for local in REP:
    le=[e for i,e in enumerate(E5) if local>>i&1];nedge=len(le)
    needs=[4-sum(v in e for e in le) for v in range(5)]
    graphs=0;nonempty_active=0;tested=0
    if nedge>6:
        counts[local]={'graphs':0,'reason':'outside edge count would exceed six'};continue
    for omask in range(64):
        oe=[e for i,e in enumerate(E4) if omask>>i&1]
        if len(oe)!=nedge:continue
        colneed=[5-sum(v in e for e in oe) for v in range(4)]
        options=[list(combinations(range(5),c)) for c in colneed]
        def visit(j,rem,cols):
            global total,ranked,graphs,nonempty_active,tested
            if j<4:
                for col in options[j]:
                    rr=rem[:]
                    for v in col:rr[v]-=1
                    if min(rr)<0 or max(rr)>3-j:continue
                    yield from visit(j+1,rr,cols+[col])
                return
            if any(rem):return
            A=[[0]*10 for _ in range(10)]
            def add(a,b):A[a][b]=A[b][a]=1
            for a in range(1,6):add(0,a)
            for a,b in le:add(a+1,b+1)
            for a,b in oe:add(a+6,b+6)
            for k,col in enumerate(cols):
                for v in col:add(v+1,k+6)
            assert all(sum(row)==5 for row in A)
            yield A
        for A in visit(0,needs,[]):
            graphs+=1;total+=1
            active={v for v in range(10) if local_mask(A,v) in active_masks}
            assert 0 in active
            # A nonzero column in each local kernel has at least four
            # nonzero coordinates; the certificate below checks this.
            while True:
                bad={v for v in active if sum(A[v][w] for w in active)<4}
                if not bad:break
                active-=bad
            if not active:continue
            nonempty_active+=1
            vars=[(a,b) for a,b in E10 if A[a][b] and a in active and b in active]
            vi={e:i for i,e in enumerate(vars)};rows=[]
            for a in range(10):
                row=[0]*len(vars)
                for (v,w),i in vi.items():
                    if a in (v,w):row[i]=1
                rows.append(row)
            for a,b in product(range(10),repeat=2):
                row=[0]*len(vars)
                for c in range(10):
                    coef=(XX if a==c else 0)+A[a][c]
                    if not coef or c==b:continue
                    key=tuple(sorted((c,b)))
                    if key in vi:row[vi[key]]=(row[vi[key]]+coef)%ELL
                rows.append(row)
            rk=rank(rows,len(vars));tested+=1;ranked+=1
            if rk<len(vars):
                mask=sum(1<<i for i,(a,b) in enumerate(E10) if A[a][b])
                survivors.append({'mask':mask,'local_type':local,'variables':len(vars),'rank':rk})
    counts[local]={'graphs':graphs,'nonempty_active_core':nonempty_active,'rank_tests':tested}

# Verify the four-coordinate lower bound without assuming a graph lemma:
# every nonzero kernel vector has some support set of size<=3 iff one of
# the ten 5x3 column submatrices has a nontrivial kernel.
for local in REP:
    A=[[0]*5 for _ in range(5)]
    for i,(a,b) in enumerate(E5):
        if local>>i&1:A[a][b]=A[b][a]=1
    M=[[A[a][b]+(XX if a==b else 0) for b in range(5)] for a in range(5)]+[[1]*5]
    for cols in combinations(range(5),3):
        assert rank([[row[c] for c in cols] for row in M],3)==3
report={'prime':ELL,'x_residue':XX,'local_active_types':REP,'active_labeled_neighborhoods':192,
        'completion_count':total,'rank_tests':ranked,'counts':counts,'nonzero_residue_completions':survivors}
Path(__file__).with_name('cone_quintic_x10_residue63_output.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps(report,indent=2))
assert not survivors
print('PASS: no nonzero supported residue for any simple five-regular graph on ten vertices')
