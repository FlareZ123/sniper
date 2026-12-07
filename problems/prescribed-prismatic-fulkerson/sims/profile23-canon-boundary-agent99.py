from pathlib import Path
import sys

def transform(order,flags,start,d):
    n=len(order)
    oo=tuple(order[(start+d*i)%n] for i in range(n))
    pp=0
    for i in range(n//2):
        u=(start+d*(2*i+1))%n
        e=u if d==1 else (u-1)%n
        assert e%2==1
        pp|=((flags>>(e//2))&1)<<i
    return oo,pp

def canonical(r,p,b,q):
    n=len(r);res=[]
    for R,P,B,Q in [(r,p,b,q),(b,q,r,p)]:
        for d in [1,-1]:
            for i in range(n//2):
                rr,pp=transform(R,P,2*i+(d==-1),d)
                idx={x:j for j,x in enumerate(rr)}
                b0=B.index(rr[0]);db=1 if b0%2==0 else -1
                bb,qq=transform(B,Q,b0,db)
                res.append((pp,qq,*(idx[x] for x in bb)))
    return min(res)

if __name__=='__main__':
    root=Path(sys.argv[1])
    for w in [6,10]:
        f=root/f'badboundary{w}.txt'
        out={}
        for s in f.read_text().splitlines():
            p,q,*b=map(int,s.split());k=canonical(tuple(range(w)),p,tuple(b),q)
            out[k]=out.get(k,0)+1
        (root/f'badboundary{w}canon.txt').write_text('\n'.join(' '.join(map(str,k)) for k in sorted(out))+'\n')
        assert len(out)=={6:1,10:36}[w]
        print(w,len(out),sorted(out.values()))
