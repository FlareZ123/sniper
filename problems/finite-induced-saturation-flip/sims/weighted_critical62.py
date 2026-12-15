# GF(4) = F2[w]/(w^2+w+1), with w=2.
def mul(a,b):
    z=0
    while b:
        if b&1:z^=a
        b>>=1;a<<=1
        if a&4:a^=7
    return z

def inv(a):
    assert a
    return next(b for b in range(1,4) if mul(a,b)==1)

def rank(rows):
    piv={}
    for row in rows:
        v=list(row)
        for i in range(len(v)):
            if not v[i]:continue
            if i in piv:
                c=v[i];w=piv[i]
                for j in range(i,len(v)):v[j]^=mul(c,w[j])
            else:
                c=inv(v[i]);piv[i]=[mul(c,w) for w in v];break
    return len(piv)

def test(t,deftri,lambda_):
    d=4*t;n=1<<d;r=d+1
    triangles=[tuple(a<<(4*i) for a in tri) for i in range(t) for tri in ((3,13,14),(7,11,12))]
    labels=[(a,b) for tri in triangles for a in tri for b in (0,1)];m=len(labels)
    a,c,s=triangles[deftri];y=labels.index((s,1));j1=labels.index((a,0));j2=labels.index((c,0))
    def evaluate(vals):
        out=[]
        for i,(A,C) in enumerate(vals):
            T=1^mul(lambda_,A) if i==deftri else 1
            out.extend((A,A^T,C,C^T,A^C,A^C^T))
        return out
    good=[]
    for x in range(1,n):
        vals=[]
        for i,(a,c,s) in enumerate(triangles):
            aa=(x&a).bit_count()&1;cc=(x&c).bit_count()&1
            T=inv(1^mul(lambda_,aa)) if i==deftri else 1
            vals.append((mul(aa,T),mul(cc,T)))
        row=evaluate(vals)
        assert all(bool(v)==bool(((x&a).bit_count()&1)^b) for v,(a,b) in zip(row,labels))
        good.append(row)
    u=inv(lambda_);vals=[(0,0)]*len(triangles);vals[deftri]=(u,u)
    projected=evaluate(vals);defect=projected.copy();defect[j1]=defect[j2]=0
    assert all(bool(v)==(bool(b) and j!=y) for j,(v,(a,b)) in enumerate(zip(defect,labels)))
    assert rank(good)==r and rank(good+[projected])==r
    M=[defect]+good
    assert rank(M)==r+1
    extra=[0]*m;extra[j1]=extra[j2]=u
    assert rank(M+[extra])==r+1
    if t==2:
        A=[[0]*n+row for row in M]
        for j in range(m):
            q=[0]*m;q[j]=int(j in (j1,j2))
            A.append([row[j] for row in M]+q)
        assert rank(A)==2*r+2
    return 1
count=sum(test(t,i,lam) for t in (2,3) for i in range(2*t) for lam in (2,3))
assert count==20
print('PASS GF4 sharp exceptional witness constructions',count)
