# Independent binary polynomial arithmetic and descending-pivot verification.

def mul(a,b,m,p):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a>>m:a^=(1<<m)|p
    return z

def rank(xs):
    piv={}
    for x in xs:
        while x:
            j=x.bit_length()-1
            if j in piv:x^=piv[j]
            else:piv[j]=x;break
    return len(piv)

def check(m,p,r,G):
    a=1;seen=set()
    for _ in range((1<<m)-1):
        assert a and a not in seen;seen.add(a);a=mul(a,2,m,p)
    assert a==1
    assert r not in (0,1)
    def d(x,y):return mul(x[0],y[1],m,p)^mul(x[1],y[0],m,p)
    for mask in range(1,1<<len(G)):
        u=(0,0)
        for i,v in enumerate(G):
            if mask>>i&1:u=(u[0]^v[0],u[1]^v[1])
        assert u!=(0,0)
        v=[d(u,g) for g in G]
        rk=rank(v+[mul(x,r,m,p) for x in v])
        assert rk==2*(len(G)-1),(mask,rk)
    print('PASS',m,p,r,G,'all',2**len(G)-1,'directions')

if __name__=='__main__':
    check(10,9,237,[(383,539),(519,597),(240,869),(823,399),(476,987),(82,585)])
    check(13,27,2,[(1,0),(0,1),(5635,6228),(4706,5866),(4311,1202),(138,325)])
    check(15,3,2,[(1,0),(0,1),(22463,16082),(8937,9561),(8366,18235),(4899,29532)])
