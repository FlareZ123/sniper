from itertools import product
N=((1,0),(-1,0),(0,1),(0,-1))
D2=tuple((a,b) for a in range(-2,3) for b in range(-2,3) if abs(a)+abs(b)==2)
def rows(top, phases):
    p=5 if top==0 else 10
    r=15^p
    a=[p,0,r]
    for t in phases:
        q=[x for x in range(4) if not (r>>x&1)]
        u=1<<q[t];v=1<<q[1-t]
        a.extend([u,v,r,0,15^r]);r^=15
    return a

def check(a):
    w=len(a)
    def valid(x,y):return 0<=y<w
    def code(x,y):return valid(x,y) and a[y]>>(x%4)&1
    def sig(x,y):return {(x+dx,y+dy) for dx,dy in N if code(x+dx,y+dy)}
    assert sum(s.bit_count() for s in a)*10==4*(3*w+1)
    n=0
    for y in range(w):
        for x in range(4):
            if code(x,y):continue
            s=sig(x,y);assert s,(a,x,y)
            for dx,dy in D2:
                xx,yy=x+dx,y+dy
                if valid(xx,yy) and not code(xx,yy):assert sig(xx,yy)!=s,(a,x,y,xx,yy,s)
            n+=1
    return n
count=0
for k in range(1,4):
    for top in (0,1):
        for phases in product((0,1),repeat=k):count+=check(rows(top,phases))
print('checked',count,'outside centers in 28 phase representatives')
