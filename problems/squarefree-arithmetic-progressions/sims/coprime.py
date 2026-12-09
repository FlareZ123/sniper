from itertools import product
from math import gcd
A=range(3)
HBASE='012021201210201021012102012021012102120102012102120210'
LEECH='0121021201210'
GUIDE={k:'012102120210'+s+'021201210' for k,s in [(23,'12'),(24,'201'),(25,'2012'),(26,'20121')]}

def add(w,a): return ''.join(str((int(x)+a)%3) for x in w)
def image(base,w): return ''.join(add(base,int(x)) for x in w)
def sf(w): return all(w[i:i+d]!=w[i+d:i+2*d] for d in range(1,len(w)//2+1) for i in range(len(w)-2*d+1))
def morph_sf(base): return all(sf(image(base,''.join(map(str,t)))) for t in product(A,repeat=3) if t[0]!=t[1] and t[1]!=t[2])

def interpolate(f,q,forced):
    # f: normalized base of a circular square-free morphism, len floor(q/24).
    assert len(f)==q//24 and f[0]=='0'
    assert forced[0]==(0,'0') and all(y-x>=250 for (x,_),(y,_) in zip(forced,forced[1:])) and q-forced[-1][0]>=249
    lengths=[25]*(q%24)+[24]*(len(f)-q%24)
    B=[add(GUIDE[l],int(a)) for l,a in zip(lengths,f)]
    assert sum(map(len,B))==q
    owner=[b for b,w in enumerate(B) for _ in w]
    base=''.join(B)
    used=set()
    for j,v in forced[1:]:
        d=next(d for d in range(4) if base[j+d]==v)
        left=owner[j];right=owner[j+d]
        short=list(range(left-d,left));long=list(range(right+1,right+d+1))
        assert all(0<=i<len(f) and i not in used for i in short+long)
        used.update(short+long)
        for i in short:lengths[i]-=1
        for i in long:lengths[i]+=1
    h=''.join(add(GUIDE[l],int(a)) for l,a in zip(lengths,f))
    assert len(h)==q and all(h[j]==v for j,v in forced)
    return h

def main():
    L=len(HBASE);a=1
    assert L==54 and morph_sf(HBASE) and morph_sf(HBASE[a::3])
    assert morph_sf(LEECH)
    f='0'
    for _ in range(3): f=image(LEECH,f)
    q=24*len(f)+1
    assert q>=250*L and gcd(q,L)==1
    d=add(HBASE,int(HBASE[a])-int(HBASE[0]))
    forced=[]
    for i in range(L):
        j,r=divmod(a+i*q,L)
        forced.append((j,str((int(d[i])-int(HBASE[r]))%3)))
    h=interpolate(f,q,forced)
    sampled=''.join(str((int(HBASE[r])+int(h[j]))%3) for j,r in (divmod(a+i*q,L) for i in range(L)))
    assert sampled==d and morph_sf(sampled)
    print('seed length:',L,'step 3 projection:',HBASE[a::3])
    print('new step:',q,'new base length:',L*q,'q-projection:',sampled)
    print('forced letters:',len(forced),'all exact checks passed')
if __name__=='__main__':main()
