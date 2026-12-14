"""Exact witness generator and tests for binary rank-two completion.
No external packages. Each None denotes an independent free entry.
"""
from fractions import Fraction as F
from itertools import product
from random import Random

def rank(a):
    a = [list(map(F, row)) for row in a]
    if not a: return 0
    r = 0
    for j in range(len(a[0])):
        k = next((i for i in range(r, len(a)) if a[i][j]), None)
        if k is None: continue
        a[r], a[k] = a[k], a[r]
        v = a[r][j]
        a[r] = [x/v for x in a[r]]
        for i in range(r+1, len(a)):
            v = a[i][j]
            if v: a[i] = [x-v*y for x,y in zip(a[i],a[r])]
        r += 1
    return r

def make_instance(variables, gates, witness=None):
    # Row/column coordinates: first two entries of rank-two factors.
    # Coordinates are independent stars; witness is used ONLY to test.
    rows = [('d', (1,None))]
    cols = [('e', (1,1)), ('m',(0,None))]
    cells = {('d','e'):0, ('d','m'):1}
    rv = {'d':(F(1),F(-1))}
    cv = {'e':(F(1),F(1)), 'm':(F(0),F(-1))}
    for x in variables:
        d,p,q = [('D',x),('P',x),('Q',x)]
        u,v = [('U',x),('V',x)]
        rows += [(u,(None,0)),(v,(0,None))]
        cols += [(d,(None,None)),(p,(None,0)),(q,(0,None))]
        for i,j,z in [('d',d,0),(u,d,1),(v,d,1),(u,p,1),(v,q,1)]:
            cells[i,j] = z
        if witness is not None:
            a = F(witness[x]); assert a
            rv[u],rv[v] = (1/a,F(0)),(F(0),1/a)
            cv[d],cv[p],cv[q] = (a,a),(a,F(0)),(F(0),a)
    ones = {g[1] for g in gates if g[0]=='one'}
    cols = [(c,(1,0) if isinstance(c,tuple) and c[0]=='P' and c[1] in ones else p) for c,p in cols]
    for t,g in enumerate(gates):
        if g[0]=='one': continue
        op,x,y,z = g
        a,b = ('A',t),('B',t)
        cols.append((a,(None,None)))
        rows.append((b,(None,None)))
        if op=='add':
            for i,j,v in [(('U',x),a,1),(('V',y),a,1),(b,('P',z),1),(b,('Q',z),1),(b,a,1)]: cells[i,j]=v
            if witness is not None:
                xx,yy,zz = map(lambda j:F(witness[j]),(x,y,z))
                cv[a],rv[b]=(xx,yy),(1/zz,1/zz)
        elif op=='mul':
            for i,j,v in [(('U',z),a,1),(('V',y),a,1),(b,('P',x),1),(b,'m',1),(b,a,0)]: cells[i,j]=v
            if witness is not None:
                xx,yy,zz = map(lambda j:F(witness[j]),(x,y,z))
                cv[a],rv[b]=(zz,yy),(1/xx,F(-1))
        else: raise ValueError(op)
    # M = [ I_2, X ; Y, Z ]; Z observed cells enforce dot products.
    M = [[int(i==j) for j in range(2)]+[p[i] for c,p in cols] for i in range(2)]
    M += [list(p)+[cells.get((r,c)) for c,_ in cols] for r,p in rows]
    assert all(v in (None,0,1) for row in M for v in row)
    if witness is None: return M,None
    X = [(F(1),F(0)),(F(0),F(1))]+[cv[c] for c,_ in cols]
    Y = [(F(1),F(0)),(F(0),F(1))]+[rv[r] for r,_ in rows]
    W = [[a*c+b*d for c,d in X] for a,b in Y]
    assert all(M[i][j] is None or M[i][j]==v for i,row in enumerate(W) for j,v in enumerate(row))
    assert rank(W)==2
    return M,W

def pair_encode(variables, gates, witness):
    """Produce nonzero arithmetic with positive witness from arbitrary values."""
    vals = {'one':F(1)}
    out = [('one','one')]
    for x in variables:
        # For bounded source [-2,2], this common offset is exactly 3.
        b = max(F(3), 1-F(witness[x]))
        vals['a',x],vals['b',x]=b+F(witness[x]),b
    def fresh(tag,v):
        k = (tag,len(vals)); vals[k] = v; return k
    def mul(x,y):
        z=fresh('mul',vals[x]*vals[y]);out.append(('mul',x,y,z));return z
    def same_sum(l,r):
        a=fresh('sum',vals[l[0]]+vals[l[1]])
        b=fresh('sum',vals[r[0]]+vals[r[1]])
        c=fresh('sum',vals[a]+vals[l[2]])
        out.extend([('add',l[0],l[1],a),('add',r[0],r[1],b),('add',a,l[2],c),('add',b,r[2],c)])
        assert vals[a]+vals[l[2]]==vals[b]+vals[r[2]]
    for g in gates:
        if g[0]=='one':
            x=g[1]; out.append(('add',('b',x),'one',('a',x)));continue
        op,x,y,z=g
        a,b,c,d,e,f=('a',x),('b',x),('a',y),('b',y),('a',z),('b',z)
        if op=='add': same_sum((a,c,f),(b,d,e))
        else: same_sum((mul(a,c),mul(b,d),f),(mul(a,d),mul(b,c),e))
    assert all(v>0 for v in vals.values())
    return list(vals),out,vals

def maxrank_formula(L,U):
    m,n=len(L),len(L[0]); ans=m
    for mask in range(1<<m):
        I=[i for i in range(m) if mask>>i&1]
        free={j for i in I for j in range(n) if L[i][j]!=U[i][j]}
        J=[j for j in range(n) if j not in free]
        ans=min(ans,m-len(I)+len(free)+rank([[L[i][j] for j in J] for i in I]))
    return ans

def check():
    rng=Random(531214)
    cells=0
    for t in range(40):
        a,b=F(rng.randint(-2,2)),F(rng.randint(-2,2))
        # Keep multiplication and addition outputs in [-2,2].
        if abs(a+b)>2 or abs(a*b)>2: b=F(0)
        w={'a':a,'b':b,'s':a+b,'p':a*b,'one':F(1),'two':F(2)}
        gates=[('one','one'),('add','a','b','s'),('mul','a','b','p'),('add','one','one','two')]
        vs,gs,vals=pair_encode(list(w),gates,w)
        M,W=make_instance(vs,gs,vals)
        assert max(abs(v) for row in W for v in row)<=128
        cells+=len(W)*len(W[0])
    checks=0
    for m,n in [(2,3),(3,2),(3,3),(4,3)]:
        for _ in range(40):
            L=[[rng.choice([-1,0,1]) for j in range(n)] for i in range(m)]
            U=[[L[i][j]+rng.choice([0,0,0,1,2]) for j in range(n)] for i in range(m)]
            free=[(i,j) for i in range(m) for j in range(n) if L[i][j]!=U[i][j]]
            best=0
            for bits in product([0,1],repeat=len(free)):
                A=[row[:] for row in L]
                for bit,(i,j) in zip(bits,free):
                    if bit:A[i][j]=U[i][j]
                best=max(best,rank(A))
                if best==min(m,n):break
            assert best==maxrank_formula(L,U),(L,U,best)
            checks+=1
    print('PASS: 40 exact rational witness matrices,',cells,'entries;',checks,'exhaustive small interval rank tests')
if __name__=='__main__':check()
