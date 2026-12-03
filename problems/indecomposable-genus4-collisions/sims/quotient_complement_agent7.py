import sys
def affine_equiv(f,g,k=5):
    n=1<<k
    fb=[(f>>p)&1 for p in range(n)]
    gb=[(g>>p)&1 for p in range(n)]
    def rec(t,d,im,used):
        if d==k:return True
        h=1<<d
        for b in range(1,n):
            if used>>b&1:continue
            ims=[v^b for v in im]
            if any(fb[h+j]!=gb[t^v] for j,v in enumerate(ims)):continue
            if rec(t,d+1,im+ims,used|sum(1<<v for v in ims)):return True
        return False
    for t in range(n):
        if fb[0]==gb[t] and rec(t,0,[0],1):return True
    return False
n=0
for line in open(sys.argv[1]):
    if line.startswith('COMPLEMENT'):
        _,x,y,*_=line.split()
        assert affine_equiv(int(x,16),int(y,16)),line
        n+=1
print('Complement ambiguities resolved as affine equivalent:',n)
