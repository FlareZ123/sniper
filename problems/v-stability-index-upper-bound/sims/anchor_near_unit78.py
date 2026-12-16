from math import gcd

def ceildiv(x,y): return -(-x//y)
def fstar(s,m,c,delta): return (m+c*(s+1)+delta)//(2*m)+(s>=m-2)
def choose(m,c,delta):
    if m%2==0:
        T=ceildiv(m-delta,c)-1; S=T+m//2; z=2*T
    elif c%4==3:
        T=ceildiv(m-delta,c)-1; S=T+(m-1)//2; z=2*T-1
    else:
        T=ceildiv((c-2)*m-delta,c)-1; S=T-(m+1)//2; z=2*S
    return T,S,z

def check(m,c,delta):
    T,S,z=choose(m,c,delta)
    f=lambda s:fstar(s,m,c,delta)
    assert 1<=T<=m-4 and 1<=S<=m-3,(m,c,delta,T,S,z)
    assert f(T)-f(T-1)==1 and f(T+1)-f(T)==0 and f(S)-f(S-1)==0,(m,c,delta,T,S,z)
    assert T+1!=S and T!=S
    assert 1<=z<=m and gcd(2,m)==gcd(gcd(2,m),z)
    assert sorted([T,S])==[ceildiv(z,2),ceildiv(z+m,2)]
    assert (2*S-z)%m==0
    assert T+S==z+(m+2-gcd(2,m))//2
    return True

if __name__=='__main__':
    n=0
    for m in range(25,1600):
      for c in range(3,(m+1)//2,2):
        if 2*c>=m:continue
        for delta in [0,1]:
          check(m,c,delta);n+=1
    print('anchor merge construction checked:',n,'period/arm/offset triples')
