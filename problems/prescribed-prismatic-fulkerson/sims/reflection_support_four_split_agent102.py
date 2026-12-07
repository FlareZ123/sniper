"""Direct prescribed cover using the sharp reflection support; weak h >= r condition."""
from pentagon_phase_reflection_mix_agent102 import path

def cover(n,s):
    assert n>=5 and n%2==1 and 0<=s<=(n-1)//2
    R=path(n,0,1);B=path(n,s,s+1)
    h=(n+2*(s+1))//(2*(s+1));r=(2*(s+1)*h-1-n)//2
    if s<=1 or h==1:
        E={frozenset((u,v)) for u,v in zip(R,R[1:]+R[:1])}&{frozenset((u,v)) for u,v in zip(B,B[1:]+B[:1])}
        W=None
        for e in E:
            f=next((f for f in E if not e&f),None)
            if f is not None:W=e|f;break
        assert W is not None
        return [{x} for x in sorted(W)]+[set(R)-W]
    if r>h:return None
    W=[0,1]
    for j in range(1,h):
        z=2*(s+1)*j-2*min(j,r)-1
        W.extend((z,n-z))
    assert len(set(W))==2*h
    if r==0:C=[{W[i]} for i in [0,1,2]]+[set(W[3:])]
    elif r==h:C=[{W[0]},{W[2]},{W[-1]},{W[1]}|set(W[3:-1])]
    else:C=[{W[0]},{W[2]},{W[1]}|set(W[3:2*r+1]),set(W[2*r+1:])]
    return C+[set(R)-set(W)]

def check(n,s,C):
    assert all(C) and len(C)==5 and set.union(*C)==set(range(n)) and sum(map(len,C))==n
    for P in [path(n,0,1),path(n,s,s+1)]:
        pos={x:i for i,x in enumerate(P)}
        for S in C:
            a=sorted(pos[x] for x in S)
            assert all((v-u)%2 for u,v in zip(a,a[1:]+[a[0]+n]))

if __name__=='__main__':
    ct=eq=small=0
    for n in range(5,502,2):
        for s in range((n-1)//2+1):
            C=cover(n,s)
            if C is None:continue
            check(n,s,C)
            h=(n+2*(s+1))//(2*(s+1));r=(2*(s+1)*h-1-n)//2
            if s<=1 or h==1:small+=1
            elif n>=7:ct+=1;eq+=r==h
    assert ct==4899 and eq==468
    print(ct,'sharp-support covers including',eq,'r=h; common-edge cases',small,'PASS')
