"""Independent exact small-field check of the trace-dual quotient.
Only T=V^perp is checked: the analytic incidence lemma is what permits this
reduction. Tests the radius-five criterion, avoiding cosets, and every
rank-one representative fiber size in the trace-dual quotient.
"""
import itertools,collections

def run(q,poly):
    n=6; N=q**n
    dig=[tuple((x//q**i)%q for i in range(n)) for x in range(N)]
    def code(v): return sum(x*q**i for i,x in enumerate(v))
    def add(a,b):return code([(x+y)%q for x,y in zip(dig[a],dig[b])])
    def sc(a,c):return code([(x*c)%q for x in dig[a]])
    def mul(a,b):
        c=[0]*11
        for i,x in enumerate(dig[a]):
            for j,y in enumerate(dig[b]):c[i+j]=(c[i+j]+x*y)%q
        for i in range(10,5,-1):
            for j,v in enumerate(poly):c[i-6+j]=(c[i-6+j]-c[i]*v)%q
        return code(c[:6])
    def powr(a,e):
        z=1
        while e:
            if e%2:z=mul(z,a)
            a=mul(a,a);e//=2
        return z
    assert all(powr(a,N-1)==1 for a in range(1,N))
    def tr(a):
        s=0
        for i in range(6):s=add(s,a);a=powr(a,q)
        assert s<q
        return s
    trace=[tr(a) for a in range(N)]
    # full multiplication table manageable for q<=3
    M=[[mul(a,b) for b in range(N)] for a in range(N)]
    def echelon(rows,ncols):
        piv={}
        for row in rows:
            r=list(row)
            for p,b in sorted(piv.items()):
                c=r[p]
                if c:r=[(x-c*y)%q for x,y in zip(r,b)]
            if not any(r):continue
            p=next(i for i,x in enumerate(r) if x);c=pow(r[p],-1,q);r=[x*c%q for x in r]
            piv[p]=r
        return piv
    def space(basis):
        S={0}
        for b in basis:S={add(x,sc(b,c)) for x in S for c in range(q)}
        return tuple(sorted(S))
    def basis(S):
        B=[];span={0}
        for s in S:
            if s not in span:B.append(s);span={add(x,sc(s,c)) for x in span for c in range(q)}
        return B
    def rrefspaces():
        for piv in itertools.combinations(range(6),3):
            free=[(i,j) for i in range(3) for j in range(piv[i]+1,6) if j not in piv]
            for a in itertools.product(range(q),repeat=len(free)):
                rows=[[int(j==piv[i]) for j in range(6)] for i in range(3)]
                for (i,j),v in zip(free,a):rows[i][j]=v
                yield space([code(r) for r in rows])
    # enumerate RREF spaces, testing one representative of each scalar orbit
    seen=set();counts=collections.Counter(); examples={};records=[]
    proj=[v for v in itertools.product(range(q),repeat=3) if any(v) and next(x for x in v if x)==1]
    allv=list(itertools.product(range(q),repeat=3))
    for S in rrefspaces():
        if S in seen:continue
        orb={tuple(sorted(M[a][x] for x in S)) for a in range(1,N)}
        seen.update(orb)
        b=basis(S)
        T=tuple(x for x in range(N) if all(trace[M[x][v]]==0 for v in b))
        c=basis(T);assert len(c)==3
        bprod=[M[x][y] for x in b for y in c]
        piv=echelon([[trace[M[x][y]] for y in bprod] for x in [q**i for i in range(6)]],9)
        free=[i for i in range(9) if i not in piv]
        def red(r):
            r=list(r)
            for p,a in sorted(piv.items()):
                t=r[p]
                if t:r=[(x-t*y)%q for x,y in zip(r,a)]
            return tuple(r[i] for i in free)
        # Test exact rank-one fiber sizes as well as existence.  The nonzero
        # projective relation matrices have rank >=2 by the product argument.
        reps=collections.Counter(red([x*y%q for x in u for y in v])
                                 for u in proj for v in allv if any(v))
        zero=(0,)*len(free)
        covered=set(reps)|{zero}
        missing=q**len(free)-len(covered)
        dual_columns=[red([int(i==j) for i in range(9)]) for j in range(9)]
        relation_rank2=[]
        for a in itertools.product(range(q),repeat=len(free)):
            if not any(a) or next(x for x in a if x)!=1:continue
            row=[sum(x*y for x,y in zip(a,col))%q for col in dual_columns]
            rank=len(echelon([row[i:i+3] for i in (0,3,6)],3))
            assert rank>=2
            if rank==2:relation_rank2.append(a)
        P=q*q+q+1;r=len(relation_rank2)
        for z in itertools.product(range(q),repeat=len(free)):
            rh=sum(sum(x*y for x,y in zip(a,z))%q==0 for a in relation_rank2)
            assert q**len(free)*(reps[z]+(P if z==zero else 0))==q**3*(P+q*rh-r),(q,b,z,reps[z],r,rh)
        sqdim=len(echelon([dig[M[x][y]] for x in b for y in b],6))
        # count ratios with multiplicity > q-1 (dimension intersection >=2)
        rs=collections.Counter(M[x][powr(y,N-2)] for x in S[1:] for y in S[1:]);bad=sum(t>=q*q-1 for a,t in rs.items() if a>=q)
        # count projective orbits etc
        E={a for a in range(N) if powr(a,q**3)==a}; escat=all(t==0 for a,t in rs.items() if a in E and a>=q);key=(sqdim,len(piv),missing,bad,escat)
        predicted=(q**3-1)*(q**3-q**2-q) if sqdim==3 else (q-1 if sqdim==6 and escat else 0)
        assert missing==predicted,(q,b,key,predicted)
        assert len(piv)==(3 if sqdim==3 else 5)
        counts[key]+=1;examples[key]=b
        records.append((b,key,len(orb)))
    assert len(seen)=={2:1395,3:33880}[q]
    assert sum(counts.values())=={2:23,3:94}[q]
    assert sum(n for k,n in counts.items() if k[2])==q**4-2*q**3+(2 if q%2 else 1)
    print('q',q,'spaces',len(seen),'orbits',sum(counts.values()),'keys',counts,'examples',examples,flush=True)
    return records
if __name__=='__main__':
    run(2,[1,1,0,0,0,0]);run(3,[2,1,0,0,0,0])
