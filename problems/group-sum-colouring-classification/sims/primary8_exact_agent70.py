"""Exact order-eight primary cap proof. Run: python primary8_exact_agent70.py 8
or 42, in this directory (requires numpy, sympy, and a C++17 compiler).
The default run recomputes all matrices and checks without a cache.
"""
from primary8_cap_interpolation_agent70 import *
BITS=280; BASE=1<<BITS
def decode(v,bits=BITS):
    # Balanced coefficient extraction. All callers have proved |coefficient|<base/2.
    base=1<<bits;mask=base-1;half=base>>1;ans={};i=0
    while v:
        c=v&mask
        if c>=half:c-=base
        if c:ans[i,]=c
        v=(v-c)>>bits;i+=1
    return R.from_dict(ans)

def encode(p,bits):
    return sum(int(c)<<(bits*i[0]) for i,c in R(p).items())

def setup(mode):
    with tempfile.TemporaryDirectory()as d:
        exe=str(Path(d)/'cap');src=Path(__file__).with_name('primary8_cap_profiles_agent70.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',exe],check=True)
        m=Model(mode,subprocess.check_output([exe,str(mode)],text=True).splitlines())
    assert all(P%d for d in range(2,isqrt(P)+1))
    sample=m.cols(SAMPLE,P);keys=sorted(set().union(*(set(w)for r,w in sample)));A=matrix(sample,keys);tar=m.target(P)
    inds,_=independent_rows(A.T,P);reps=[sample[i][0]for i in inds];A=A[:,inds]
    sigs={};rowmap={}
    for i,k in enumerate(keys):
        sig=tuple(A[i]);assert any(sig);rowmap[k]=sigs.setdefault(sig,k)
    classes=sorted(set(rowmap.values()));A=A[[keys.index(k)for k in classes],:]
    inds,_=independent_rows(A,P);assert len(inds)==len(reps)
    coef=matmul(A,inverse(A[inds],P),P);deps=[i for i in range(len(classes))if i not in set(inds)]
    targets=np.array([[tar.get(k,0)]for k in classes],dtype=np.int64)
    assert np.array_equal(matmul(coef,targets[inds],P),targets)
    assert set(tar)<=set(keys) and all(tar.get(k,0)==tar.get(rowmap[k],0)for k in keys)
    print('SETUP',mode,len(reps),len(keys),len(classes),len(deps),flush=True)
    assert (len(sample),len(m.T),len(reps),len(keys),len(classes),len(deps),max(map(size,reps))) == (
        (1497,22,778,1684,806,28,39) if mode==8 else (1497,19,737,1549,773,36,39))
    return m,reps,keys,rowmap,classes,inds,A,coef,deps,tar

def packed_columns(m,reps,keys,rowmap,classes,A):
    v=m.profiles(a,None)
    norms=[sum(sum(abs(int(c))for c in R(p).values())for p in v(i).values())for i in range(4)]
    assert len(m.T)<=22 and max(norms)<2**40
    # ||join||_1 <= 2^18||left||_1||right||_1, hence <=2^272 for <=5 leaves.
    assert BITS>5*40+4*18+1
    cs=[];keyset=set(keys)
    for offset in range(0,len(reps),100):
        cols=m.cols(BASE,None,reps[offset:offset+100])
        for r,w in cols:
            assert set(w)<=keyset
            assert all(w.get(k,0)==w.get(rowmap[k],0)for k in keys)
            col=[w.get(k,0)for k in classes]
            # Cross-check the independently computed packed coefficients.
            assert all(evaluate(decode(v),SAMPLE,P)==int(x)for v,x in zip(col,A[:,len(cs)]))
            cs.append(col)
        print('exact packed columns',len(cs),'of',len(reps),flush=True)
    return cs

def l1(p):return sum(abs(int(c))for c in R(p).values())
def primitive(row):
    g=zero
    for x in row:
        if x:g=g.gcd(x) if g else x
        if g==R.one:return row
    assert g
    return [x.exquo(g)if x else zero for x in row]

def solve_relation(A,Y):
    # Sparse fraction-free rational elimination, primitive at each step.
    # The final identities are checked independently, so pivot heuristics
    # cannot authorize a false relation.
    n=len(A);assert n==len(Y)
    B=[primitive(list(row)+[Y[i]])for i,row in enumerate(A)]
    order=list(range(n))
    for k in range(n-1):
        rn=[sum(bool(x)for x in row[k:n])for row in B]
        cn=[sum(bool(B[i][j])for i in range(k,n))for j in range(k,n)]
        _,_,i,j=min(((rn[i]-1)*(cn[j-k]-1),B[i][j].degree(),i,j)for i in range(k,n)for j in range(k,n)if B[i][j])
        B[i],B[k]=B[k],B[i]
        if j!=k:
            for row in B:row[k],row[j]=row[j],row[k]
            order[k],order[j]=order[j],order[k]
        piv=B[k][k]
        for i in range(k+1,n):
            c=B[i][k]
            if not c:continue
            g=piv.gcd(c);p=piv.exquo(g);q=c.exquo(g)
            row=[B[i][j]*p-q*B[k][j]for j in range(k+1,n+1)]
            B[i][k]=zero;B[i][k+1:]=primitive(row)
    d=R.one;N=[zero]*n
    for i in range(n-1,-1,-1):
        x=d*B[i][-1]-sum((B[i][j]*N[j]for j in range(i+1,n)),zero)
        piv=B[i][i];assert piv
        g=piv.gcd(x);p=piv.exquo(g);N[i]=x.exquo(g)if x else zero
        if p!=R.one:
            for j in range(i+1,n):N[j]*=p
            d*=p
        g=d
        for x in N[i:]:
            if x:g=g.gcd(x)
            if g==R.one:break
        if g!=R.one:d=d.exquo(g);N=[x.exquo(g)if x else zero for x in N]
    result=[zero]*n
    for j,k in enumerate(order):result[k]=N[j]
    for row,y in zip(A,Y):assert sum((x*v for x,v in zip(row,result)),zero)==d*y
    return d,result

def check_relations(reps,classes,inds,A,coef,deps,tar,cs):
    rels=[]
    for i in deps:
        st=time.time();support=[inds[j]for j in np.flatnonzero(coef[i])]
        # Prefer earliest low-leaf columns (pivot sample).
        columns,_=independent_rows(A[support].T,P);assert len(columns)==len(support)
        B=[[decode(cs[col][j])for j in support]for col in columns];Y=[decode(cs[col][i])for col in columns]
        d,N=solve_relation(B,Y)
        print("solve seconds",time.time()-st,flush=True)
        assert evaluate(d,SAMPLE,P) and all(evaluate(n,SAMPLE,P)==int(coef[i,inds.index(j)])*evaluate(d,SAMPLE,P)%P for j,n in zip(support,N))
        # The target is constant in a; check the same exact polynomial relation.
        assert d*tar.get(classes[i],0)==sum((n*tar.get(classes[j],0)for j,n in zip(support,N)),zero)
        # Re-encode with enough headroom for products by the recovered relation.
        # If every coefficient of F is smaller than B'/2, F(B')=0 implies F=0.
        l=l1(d)+sum(map(l1,N));bits=272+l.bit_length()+2
        dd=encode(d,bits);NN=[encode(n,bits)for n in N]
        for col in cs:
            assert dd*encode(decode(col[i]),bits)==sum(nn*encode(decode(col[j]),bits)for j,nn in zip(support,NN)),(classes[i],support)
        rels.append((i,support,dict(d),[dict(n)for n in N]))
        print('relation',len(rels),'of',len(deps),'support',len(support),'degree',max([d.degree()]+[n.degree()for n in N if n]),'L1bits',l.bit_length(),'seconds',time.time()-st,flush=True)
    assert len(rels)==len(deps)
    print('PASS all exact row relations, full support, target, nested safety and sample rank',flush=True)
    return rels

def verify(mode):
    m,reps,keys,rowmap,classes,inds,A,coef,deps,tar=setup(mode)
    cs=packed_columns(m,reps,keys,rowmap,classes,A)
    return check_relations(reps,classes,inds,A,coef,deps,tar,cs)

if __name__=='__main__':
    mode=int(sys.argv[1]);assert mode in (8,42);verify(mode)
