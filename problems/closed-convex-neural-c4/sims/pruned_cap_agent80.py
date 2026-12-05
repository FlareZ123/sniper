from protected_hull_agent80 import F, hull, poly, box, inside, code, words

def base(q, stage):
    a0=[(-4,0),(0,0),(0,4),(-4,4)]
    patch=[(-1,0),(0,0),(0,1),(-1,1)]
    di=[((-3+F(2*i-1,2*q+1),F(2)),(-3+F(2*i,2*q+1),F(2))) for i in range(1,q+1)]
    a1=patch+[(-2,2)]+[p for seg in di for p in seg]
    b1=[(-x,-y) for x,y in patch+[(-2,2)]]
    h=[(x,y) for x in (-F(1,10),F(1,10)) for y in (-F(1,10),F(1,10))]
    if stage==0: a=a0;b=[(-x,-y) for x,y in a]
    elif stage==1: a=a1;b=b1
    else: a=a1+h;b=b1+h
    k=box(-1,1,-1,1)
    fs={'a':poly(a),'b':poly(b),'k':k,
        'x':box(-5,1,-1,5)+[(1,-1,-1)],
        'y':box(-1,5,-5,1)+[(-1,1,-1)]}
    for i,seg in enumerate(di,1): fs[f'd{i}']=box(seg[0][0],seg[1][0],2,2)
    if stage==1:
        for pset in (a,b):
            v=hull(pset)
            for u,w in zip(v,v[1:]+v[:1]):
                normal=(w[1]-u[1],u[0]-w[0]); c=normal[0]*u[0]+normal[1]*u[1]
                if not inside(u,k) or not inside(w,k):
                    assert all(normal[0]*x+normal[1]*y<=c for x,y in h)
                if c==0: assert inside(u,k) and inside(w,k)
    return fs

def run():
    exp=words(';k;x;y;a,k;b,k;a,x;b,y;a,k,x;b,k,y;a,b,k')
    for q in (0,1,2,4,8):
        wanted=exp|{frozenset(('a','x',f'd{i}')) for i in range(1,q+1)}
        counts=[]
        for stage in range(3):
            c,n=code(base(q,stage))
            assert c==wanted,(q,stage,c-wanted,wanted-c)
            counts.append(n)
        print(q,'branches;',len(wanted),'labels;',counts,'reps; all three stages PASS')
if __name__=='__main__': run()
