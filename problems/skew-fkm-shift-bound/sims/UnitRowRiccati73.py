"""Exact integer checks for the homogeneous-unit cross-label Riccati proof."""
from math import comb, factorial
from RefinementLayers73 import aggregate

def add(out,p,scale=1):
    for ij,v in p.items():
        out[ij]=out.get(ij,0)+scale*v
    return out

def mul(a,b):
    out={}
    for (i,j),v in a.items():
        if v:
            for (k,l),w in b.items():
                if w:
                    q=(i+k,j+l)
                    out[q]=out.get(q,0)+v*w
    return out

def trim(p):
    return {ij:v for ij,v in p.items() if v}

def check(m,B):
    # Integer scale: coefficient d_k and f_k times (2k)! B^k.
    # B=None is infinity; in that case scale uses 1.
    b=1 if B is None else B
    c={(0,0):b} if B is None else {(0,0):b,(0,1):-1}
    D=[{(0,0):1}]
    F=[{(0,0):1}]
    L=[] # ell_n times (2n+2)! B^(n+1)
    for k in range(1,m+1):
        vert=add({(0,1):-b},c,k-1)
        D.append(trim(mul(mul(D[-1],{(0,0):k,(1,0):1}),vert)))
        f={}
        for i in range(1,k+1):
            add(f,mul(D[i],F[k-i]),-comb(2*k,2*i))
        F.append(trim(f))
        ell={}
        for i in range(1,k+1):
            add(ell,mul(D[i],F[k-i]),-i*comb(2*k,2*i))
        ell=trim(ell); L.append(ell)
        assert all(v>=0 for v in ell.values()),(m,B,k,ell)
        assert all(j>=1 for i,j in ell)
        assert all(v>=0 for v in F[k].values())
        assert all(j>=1 for i,j in F[k])
        if k==1:
            assert ell=={(0,1):b,(1,1):b}
            continue
        n=k-1; scale=(2*k)*(2*k-1)
        lin=add(mul(c,{(0,0):n+1,(1,0):1}),{(0,1):-b})
        rhs=add({},mul(lin,L[n-1]),scale)
        for i in range(n):
            j=n-1-i
            add(rhs,mul(L[i],L[j]),4*comb(2*k,2*i+2))
        for i in range(n-1):
            j=n-2-i
            add(rhs,mul(c,mul(L[i],L[j])),-scale*comb(2*n,2*i+2))
        assert trim(rhs)==trim(add({},ell,4*n+2)),(m,B,n)
        reserve=add(add({},ell,4),L[n-1],-scale*b)
        assert all(v>=0 for v in reserve.values()),(m,B,n)
    # Independent cut-composition DP. F_m is B*z times the scaled aggregate.
    P=aggregate((1,)*m,B,m-1)
    expected={(i,j+1):b*v for j,row in enumerate(P) for i,v in enumerate(row) if v}
    assert F[m]==expected,(m,B)
    if B is None:
        assert all(F[m].get((i,j),0)>0 for i in range(m+1) for j in range(1,m+1))
    return len(F[m])

if __name__=="__main__":
    total=0; cases=0
    for m in range(1,19):
        for B in (None,m,2*m+1):
            total+=check(m,B); cases+=1
    print("PASS homogeneous unit rows:",cases,"profile/cap pairs;",total,"exact final coordinates")
