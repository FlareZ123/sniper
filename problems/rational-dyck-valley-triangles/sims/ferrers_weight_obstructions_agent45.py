"""Exact arithmetic checks for Ferrers weight obstructions (Agent 45, 2026-12-06)."""
from itertools import combinations
from math import comb, prod

def add(p,q):
    out=[0]*max(len(p),len(q))
    for k,c in enumerate(p): out[k]+=c
    for k,c in enumerate(q): out[k]+=c
    while len(out)>1 and out[-1]==0: out.pop()
    return out

def heights(word, weights=None):
    g=[[1]]
    ws=iter(weights if weights is not None else [1]*word.count('D'))
    for c in word:
        if c=='U':
            g=[add(p,q) for p,q in zip(g+[[0]],[[0]]+g)]
        else:
            w=next(ws)
            g=[add(p,[0]+[w*v for v in q]) for p,q in zip(g,g[1:]+[[0]])]
    return g

def val(a,x):
    g=[1]*(len(x)+1)
    for r in a:
        prev=1
        for j in range(1,r+1):
            old=g[j]
            g[j]=old+g[j-1]+(x[j-1]-1)*prev
            prev=old
        g[r+1:]=[g[r]]*(len(x)-r)
    return g[-1]

def brute_columns(a,x):
    total=0
    for k in range(min(len(a),len(x))+1):
        for I in combinations(range(len(a)),k):
            for J in combinations(range(1,len(x)+1),k):
                if all(j<=a[i] for i,j in zip(I,J)):
                    total+=prod(x[j-1] for j in J)
    return total

def main():
    word='UU'+'DD'+'U'+'D'*9+'U'*12
    g=heights(word)
    assert g[9]==[5005,31867,63085,36300]
    # independent row/column subset enumeration of the first eleven rows
    a=[2]*2+[3]*9
    f=[[0]*4 for _ in range(4)]
    for k in range(4):
        for I in combinations(range(len(a)),k):
            for J in combinations(range(1,4),k):
                if all(j<=a[i] for i,j in zip(I,J)):
                    f[J[-1] if J else 0][k]+=1
    assert f==[[1,0,0,0],[0,11,0,0],[0,11,55,0],[0,9,108,165]]
    assert [sum(comb(15-c,9)*f[c][k] for c in range(4)) for k in range(4)]==g[9]
    D,C,B,A=g[9]
    disc=B*B*C*C-4*A*C**3-4*B**3*D-27*A*A*D*D+18*A*B*C*D
    assert disc==-545203374582075
    p=heights(word+'D'*9,[1]*11+[1000]*9)[0]
    q=[0]*13
    for h in range(10):
        for k,c in enumerate(g[h]):
            q[h+k]+=comb(9,h)*1000**h*c
    assert p==q and len(p)==13
    n=len(p)-1
    S=[sum(c*prod(range(k-j+1,k+1))*(-3)**(k-j)*8**(n-k)
           for k,c in enumerate(p) if k>=j) for j in range(3)]
    assert S==[-66414689941739246276712205754826752,
               174613905059891957170230574941470720,
               -7272924199582784648976416345776193536]
    assert S[1]**2-S[0]*S[2]==-452538989844797764115734419985346098619625008679913521709306289084956672
    a=[3,5,10,10,11,11,12,12,12,12]
    vals={}
    for i in range(2):
        for j in range(2):
            x=[-2,i,-2,-2,-2,1,1,1,1,j,1,1]
            vals[i,j]=val(a,x)
            assert vals[i,j]==brute_columns(a,x)
    A=vals[0,0]; B=vals[1,0]-A; C=vals[0,1]-A; D=vals[1,1]-A-B-C
    assert (A,B,C,D)==(-16275,-5063,295,40)
    assert B*C-A*D==-842585
    print('PASS: height cubic, weighted Laguerre, multivariate Rayleigh')

if __name__=='__main__': main()
