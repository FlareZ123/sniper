from verify_orbit39 import verify,brute
import random,subprocess,json,time
rng=random.Random(394129)
count=pos=neg=0
for k in range(2,5):
    p=subprocess.Popen(['./orbit39',str(k)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=open(f'test-k{k}.log','w'),text=True,bufsize=1)
    for t in range(250):
        n=rng.randrange(1,8)
        a=[rng.randrange(1,5) for _ in range(n)];b=a.copy();rng.shuffle(b)
        m=[0]*16
        for x,y in zip(a,b):m[(x-1)*4+y-1]+=1
        p.stdin.write(' '.join(map(str,m))+'\n');p.stdin.flush()
        c=json.loads(p.stdout.readline())
        truth=brute(k,m)
        assert (c is not None)==truth,(k,m,c,truth)
        if c is not None:
            assert verify(k,m,c),(k,m,c)
            pos+=1
        else:neg+=1
        count+=1
    p.stdin.close();assert p.wait()==0
print(f'PASS {count} literal brute graph decisions, {pos} positive certificates, {neg} negatives')
