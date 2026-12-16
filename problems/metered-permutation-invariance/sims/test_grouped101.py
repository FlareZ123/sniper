import itertools,random,subprocess,os,math
from functools import lru_cache
CAP=32763

def queues(caps,p):
    if p==0: yield ();return
    for j,c in enumerate(caps):
        if c:
            cs=list(caps);cs[j]-=1
            for tail in queues(tuple(cs),p-1): yield (j,)+tail

def naive(caps,t,H,sign,a,b):
    n=sum(caps); qs=[list(queues(caps,p)) for p in range(t+1)]
    S=CAP//max(a,abs(a-b*t));f={}
    for qq in qs:
        for q in qq:
            R=0
            for j,B in enumerate(caps):
                c=q.count(j)
                if c==B: R+=c
                else:
                    if sign==1:R+=c
                    break
            f[q]=S*sign*(a-b*R)
    results=[]
    for h in range(1,H+1):
        D=max(1,(n*max(map(abs,f.values()))+CAP-1)//CAP);g={}
        for qq in qs:
            for q in qq:
                c=[q.count(j) for j in range(len(caps))]
                tail=q[1:] if len(q)==t else q
                total=0;prev=0
                for j,B in enumerate(caps):
                    if c[j]==B:total+=B*prev
                    else:
                        val=f[tail+(j,)]
                        total+=min(B*val,(B-c[j])*val+c[j]*prev)
                        prev=val
                g[q]=total//D
        f=g
        mn=min(f.values());results.append((h,mn,f[()],D,max(map(abs,f.values()))))
        if mn>0 and h>=t:break
    return results

def replay(exe):
    rng=random.Random(10120261211);cnt=0
    for n in range(2,9):
        for t in range(1,min(n,5)):
            for _ in range(8):
                cuts=[0]+sorted(rng.sample(range(1,n),rng.randrange(n)))+[n]
                caps=tuple(y-x for x,y in zip(cuts,cuts[1:]))
                for sign in (-1,1):
                    a,b=rng.randint(1,20),rng.randint(1,10)
                    want=naive(caps,t,8,sign,a,b)
                    proc=subprocess.run([exe,str(t),'8',str(sign),str(a),str(b),*map(str,caps)],env=dict(os.environ,OMP_NUM_THREADS='1'),capture_output=True,check=True,text=True)
                    got=[tuple(map(int,l.split())) for l in proc.stdout.splitlines()]
                    assert got==want,(caps,t,sign,a,b,want,got)
                    cnt+=1
    print('Independent naive exact transfer comparisons PASS:',cnt)
if __name__=='__main__':replay(__import__('sys').argv[1])
