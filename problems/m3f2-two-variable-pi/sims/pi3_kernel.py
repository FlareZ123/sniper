from time import monotonic

def table(a):
    t=[0]*8
    for x in range(1,8):
        h=x&-x;t[x]=t[x^h]^((a>>(3*(h.bit_length()-1)))&7)
    return t
T=[table(a) for a in range(512)]
def mul(a,b):
    t=T[b];return t[a&7]|t[(a>>3)&7]<<3|t[a>>6]<<6
I=273
GL=[(a,b) for a in range(512) for b in range(512) if mul(a,b)==I]
assert len(GL)==168

def orbit_pairs():
    seen=set()
    for a in range(512):
        if a in seen:continue
        C=[]
        for s,t in GL:
            z=mul(mul(t,a),s);seen.add(z)
            if z==a:C.append((s,t))
        seenb=set()
        for b in range(512):
            if b in seenb:continue
            for s,t in C:seenb.add(mul(mul(t,b),s))
            yield a,b

def kernel(d):
    N=(1<<(d+1))-1;start=monotonic();piv={}
    # reverse word order: highest bit corresponds to shortest word
    for k,(a,b) in enumerate(orbit_pairs(),1):
        v=[0]*(N+1);v[1]=I
        ta,tb=T[a],T[b]
        for j in range(1,(N+1)//2):
            z=v[j];r,s,t=z&7,(z>>3)&7,z>>6
            v[2*j]=ta[r]|ta[s]<<3|ta[t]<<6
            v[2*j+1]=tb[r]|tb[s]<<3|tb[t]<<6
        rows=[0]*9
        for j,z in enumerate(v[1:],1):
            h=1<<(N-j)
            while z:
                bit=z&-z;z^=bit;rows[bit.bit_length()-1]|=h
        for row in rows:
            while row:
                p=row.bit_length()-1
                if p not in piv:piv[p]=row;break
                row^=piv[p]
        if k%200==0:print('pairs',k,'rank',len(piv),'sec',round(monotonic()-start,2),flush=True)
    print('FINAL',k,len(piv),N,'sec',round(monotonic()-start,2),flush=True)
    assert k==1744
    free=[q for q in range(1,N+1) if N-q not in piv]
    freeset=set(free);minwords=[]
    for q in free:
        w=q>>1;ismin=True
        while w:
            if w in freeset:ismin=False;break
            w>>=1
        if ismin:minwords.append(q)
    print('right basis counts',[(j,sum(q.bit_length()-1==j for q in minwords)) for j in range(d+1)])
    print('kernel dims',[(j,sum(q.bit_length()-1<=j for q in free)) for j in range(d+1)])
    pp=sorted(piv.items())
    with open('/tmp/pi3_kernel_d'+str(d)+'.txt','w') as out:
        for i,q in enumerate(free):
            v=1<<(N-q)
            for p,row in pp:
                if p>N-q and (v&row).bit_count()&1:v|=1<<p
            assert v.bit_length()<=N and all(not ((v&row).bit_count()&1) for p,row in pp)
            ww=[]
            while v:
                b=v&-v;v^=b;ww.append(N-(b.bit_length()-1))
            assert ww[0]==q
            out.write(' '.join(map(str,ww))+'\n')
            if i%500==0:print('relations',i,'sec',round(monotonic()-start,2),flush=True)
    print('candidate product counts',[(D,sum(sum(q.bit_length()-1<=D-(p.bit_length()-1) for q in free) for p in minwords)) for D in range(14,20)])
if __name__=='__main__':kernel(12)
