# Exact weighted growth-tree upper bound. Python 3 + NumPy.
# No numerical eigenvalue or floating-point comparison is used.
import numpy as np
K=6
t=2
labels=('A','B','BR','C','CR')
roots=[(1,1,(),None),(1,1,(1,),None),(1,2,(),None)]
def cap(x):
    return x if x<=K else K-((K-x)%2)
def flags(x):
    return int(x==1),int(x>1 and x%2==1)
def hide(I):
    if len(I)<=2*t:return I,None
    return I[:t]+I[-t:],tuple(sum(flags(x)[j] for x in I[t:-t]) for j in range(2))
def trans(s):
    b,d,I,H=s; a=cap(b+d)
    yield 'A',d,(a,d,I,H)
    for rev in (False,True):
        x,y,J=(b,a,I[::-1]) if rev else (a,b,I)
        B='BR' if rev else 'B'; C='CR' if rev else 'C'
        if H is None:
            if J:u=J[0];JJ=J[1:]+(y,)
            else:u=y;JJ=()
            yield B,u,(u,cap(x+u),*hide(JJ))
            yield C,x,(x,x,*hide(J+(y,)))
        else:
            L,R=J[:t],J[t:]; u=L[0]
            for z in (1,2,3):
                h=flags(z)
                if any(h[j]>H[j] for j in range(2)):continue
                H2=tuple(H[j]-h[j]+flags(R[0])[j] for j in range(2))
                yield B,u,(u,cap(x+u),L[1:]+(z,)+R[1:]+(y,),H2)
            H2=tuple(H[j]+flags(R[0])[j] for j in range(2))
            yield C,x,(x,x,L+R[1:]+(y,),H2)
def build():
    states=list(roots);lookup={s:i for i,s in enumerate(states)}
    E=[];D=[[] for _ in labels];C=[[] for _ in labels]
    for s in states:
        ee={l:[] for l in labels}
        for name,c,z in trans(s):
            if z not in lookup:lookup[z]=len(states);states.append(z)
            ee[name].append((c,lookup[z]))
        E.append(ee)
        for k,l in enumerate(labels):
            e=ee[l];assert len(set(c for c,j in e))==1
            C[k].append(e[0][0]);inds=[j for c,j in e]
            D[k].append(inds+[inds[-1]]*(3-len(inds)))
    return states,E,np.array(D,dtype=np.int32),np.array(C,dtype=np.int8)
def main():
    S,E,dest,cost=build()
    assert len(S)==31281 and int(cost.max())==6
    p,q=11,20
    D=q**K; ww=[p**j*q**(K-j) for j in range(K+1)]
    W=np.array(ww,dtype=np.int64)[cost]
    lim=(2**63-1)//(10*D)
    V=np.ones(len(S),dtype=np.int64)
    for i in range(4000):
        assert 1<=int(V.min())<=int(V.max())<=lim
        U=1+(np.sum(W*np.max(V[dest],axis=2),axis=0)+D-1)//D
        if np.array_equal(U,V):break
        V=U
    else: raise RuntimeError('No certificate')
    v=list(map(int,V))
    assert i==655 and max(v)==4058 and v[:3]==[233,4058,167]
    for j,ee in enumerate(E):
        assert D+sum(ww[e[0][0]]*max(v[k] for c,k in e)
                     for e in ee.values())<=D*v[j]
    print('PASS states, fixed-point index, max, roots:',len(S),i,max(v),v[:3])
if __name__=='__main__':main()
