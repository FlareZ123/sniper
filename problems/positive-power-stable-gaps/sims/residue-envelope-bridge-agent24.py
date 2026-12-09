ROWS=[
(13,39191575991,13086228285,6202,10311,8097001401,84,228),
(14,235149458579,78383152860,12838,24173,38841219259,95,252),
(15,1410896755421,470298918474,30755,43853,275385994644,107,275),
(17,50783693304947,16939351014438,69162,167746,8171517586555,131,323)]
for k,N,L,t,M,s,expected_cost,expected_h in ROWS:
    w=N-L+1; goal=(16*k)**k; cost=0; b=6
    while w<goal:
        p=b**k-1; assert p<=w
        target=min(goal,(b+1)**k-1)
        j=max(0,(target-w+p-1)//p)
        w+=j*p;cost+=j;b+=1
    h=0
    while 2*k*k**h <= (446*k**6+1)*(k-1)**h: h+=1
    assert (cost,h)==(expected_cost,expected_h)
    assert t+cost+max(h,600)<M
    a,b,c,d,e=[x**k-1 for x in (2,3,5,4,6)]
    assert s<7**k-1
    best=10**99; reps=[]; count=0
    for y in range(s//c+1):
        t0=(s-y*c)*pow(b,-1,a)%a
        for t1 in range(t0,(s-y*c)//b+1,a):
            for z in range(min(t1,(s-y*c-t1*b)//(e-b))+1):
                u=(s-y*c-t1*b-z*(e-b))//a
                q,r=divmod(u,2**k+1)
                v=q+r+y+t1;count+=1
                if v<best:best=v;reps=[]
                if v==best:reps.append((r,t1-z,q,y,z))
    assert count==1 and best==M
    print(k,'extension',cost,'ascent',h,'upper',t+cost+max(h,600),'extremal',reps)
