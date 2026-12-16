from itertools import product

def intervals(q,i,Q):
    a,b=i*Q,(i+1)*Q
    return max(a-q,q-b,0), q<b, max(abs(q-a),abs(q-b))

def stats(x,y,Q,metric,R):
    F=P=0
    for i,j in product(range(-2,3),repeat=2):
        dx,ax,mx=intervals(x,i,Q); dy,ay,my=intervals(y,j,Q)
        near=metric(dx,dy); far=metric(mx,my)
        hit=near<R or near==R and ax and ay
        if far<=R:
            assert hit
            F+=1
        elif hit: P+=1
    return F,P

def check():
    Q=120
    maxima=[0,0,0]; witnesses=[None]*3
    for x,y in product(range(Q),repeat=2):
        f,p=stats(x,y,Q,lambda a,b:a*a+b*b,2*Q*Q)
        assert f>=1 and f+p<=14 and p<=12,(x,y,f,p)
        w=2*f+8*p
        if w>maxima[0]:maxima[0]=w;witnesses[0]=(x,y,f,p)
        f,p=stats(x,y,Q,lambda a,b:a+b,2*Q)
        assert f>=1 and f+p<=17,(x,y,f,p)
        if f+p>maxima[1]:maxima[1]=f+p;witnesses[1]=(x,y,f,p)
        w=2+8*(f+p-1)
        if w>maxima[2]:maxima[2]=w;witnesses[2]=(x,y,f,p)
    print('exact rational center pairs:',Q*Q,'per body; maxima',maxima,'witnesses',witnesses)

def quadrant_color(ys,k):
    top=[]; colors=[]
    for i,y in enumerate(ys):
        if len(top)<k:
            colors.append(len(top));top.append(i)
        else:
            low=min(top,key=lambda j:(ys[j],j))
            if (y,i)>(ys[low],low):
                colors.append(colors[low]);top.remove(low);top.append(i)
            else:colors.append(0)
        if len(top)==k:
            assert len({colors[j] for j in top})==k
            assert sorted(top,key=lambda j:(ys[j],j))==sorted(range(i+1),key=lambda j:(ys[j],j))[-k:]
    return colors

def check_quadrants():
    from itertools import permutations
    from random import Random
    cases=0
    for n in range(1,8):
        for ys in permutations(range(n)):
            for k in range(1,n+1):
                quadrant_color(ys,k);cases+=1
    rng=Random(20261203)
    for _ in range(2000):
        n=rng.randrange(1,31);ys=[rng.randrange(6) for _ in range(n)]
        quadrant_color(ys,rng.randrange(1,n+1));cases+=1
    print('quadrant sweep checks:',cases)

if __name__=='__main__':
    check()
    check_quadrants()
