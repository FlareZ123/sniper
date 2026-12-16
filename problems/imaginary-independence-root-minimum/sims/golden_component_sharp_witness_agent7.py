from math import comb

def decode(n,kind,g,e):
    if kind==0:return g
    if kind==1:
        h=g&((1<<36)-1)
        for j in range(3):h|=((g>>(36+9*j))&511)<<comb(9+j,2)
        return h
    assert kind==2
    return ((1<<comb(n,2))-1)^(g|(e<<comb(n-1,2)))
def clique(n,g):
    nb=[0]*n
    for j in range(n):
        for i in range(j):
            if g>>(comb(j,2)+i)&1:nb[j]|=1<<i
    C=[0]*(n+1);C[0]=1
    for x in range(1,1<<n):
        y=x;ok=True
        while y:
            j=y.bit_length()-1;y^=1<<j
            if y&~nb[j]:ok=False;break
        if ok:C[x.bit_count()]+=1
    return C
W={11:[(11,0,18014260529429249,0),(11,0,18014398509465566,0),(11,0,36028797018963967,0),(8,0,6799296,0)]+[(1,0,0,0)]*19,12:[(12,1,4611686018427371486,0),(12,2,0,31),(2,0,1,0),(11,0,8129728643857408,0)]+[(1,0,0,0)]*14}
for cap,L in W.items():
    C=[1]+[0]*cap
    for n,k,g,e in L:
        b=decode(n,k,g,e);assert b.bit_length()<=comb(n,2)
        v=clique(n,b);print(cap,n,b,v) if n>1 else None
        for i in range(1,n+1):C[i]+=v[i]
    r=C.copy()
    for i in range(cap,3,-1):r[i-2]-=3*r[i];r[i-4]-=r[i];r[i]=0
    assert not any(r);assert C[1]=={11:60,12:51}[cap]
    print('EXACT',cap,C)
