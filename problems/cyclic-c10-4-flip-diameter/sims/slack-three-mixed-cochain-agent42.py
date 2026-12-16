"""Integer local-pattern cochain for the mixed shortest-gap cut, slack three.
No solver or external package required. Run with optional odd n values for direct checks.
"""
from itertools import combinations, permutations, product
from collections import Counter
from math import comb
import base64,zlib,struct
W,B,D=2,4,6
K=38
# Inert certificate: records are little-endian uint32 keys and int8 values.
# Decode and print TABLE to inspect the integer overrides. All other weights use the baseline.
DATA=(
    'eNod1kGIXdUZAOCZaOq5yUROLl3ce08Xo6ClCho3mm6qWSgzi+rwWuub96SFRujElkKji8mkm0oC85oI02eC773rohRNsYWazqLG'
    'BCRdNCWL2IJKXUQLVagpnUCjm4yG6fmy+Tj/Of//n3Pee/dxwy1TU1Phjkx8IlMhvmzugtFfzSH8Tfh3ow+wYeHzTEK1ezpTZmLC'
    'w5jLFIuZGgnzWEQfVS8Tfih5v+Qfm0ONhA2UP7GABh2sIDyvbDA9tZUwjz6qX2bCMFNkpivUSFjCASzjEA4jvpQrypdUoMECOuii'
    'h9kTOrc2Qo2EDZSvWECDDlYQXlX2qvaoMYd5dLGI+FqmRIUGCQvooIse+jfz3nQCVOfti3jRwkf2/djoEykI/81hgQo1EuYwjy4W'
    '0UfccCBUaLCADrroYfaq9tPbcl5mK+zIowIVaiQsYRlXcB1xZ64od0pGgwV00EUPy1hB3K39XbmsRsI8FtFHdTfu0/l+Keigj+Ih'
    'tUjYwA1UezMN4r5t+de5hJOZcApvZCrE05kSHYQz5t6yinAJl4WIHwo3t/nF3jo1NUB8BeczJeJFI4SPMwXiJ5kKYXp7JmYKxN3b'
    'PXnm7sJ9FhAesoC4N1OifmR7/gb3ZaonMwnnUH0/U6P8QaZBwjrO4hyKH0lGjQHGiEvb86e7pBYJ6ziLcEhtZqtCjYRVDDDCGC3i'
    'irOsqECDNQwxwuTm6gvaH9P+mBA1ElYxwAhjtIjHHRcVGqxhiBEmmH3RfU/gpGudyrQof+uqGGKCeFrT0/IwRIvijAYoLhkhvJuT'
    'C1SokbCKAUYYo0V8T3tUaLCGIUaYIFzW6rLNEf5nI1SosYoBRhgjXnOta/LQIGENQ4wwQYvZz7Tf1H7TpTFAi2rmK/nfGy3KXZl4'
    'Z6a4J1OhRsIAY5T3Zhqs4yzCHmWIDwgf1QDxMRUIj0tBeAoHrD4r76CU5zRFwhATtAiH1R6RfJOjal/H22oRr8r7Es1tOQXxQVy8'
    'zWOK6eBpDJ5Go334XqY4ZA41EuaxiD7KFSlo0EEP4QUNjqlFwgZuoDou5YSNThqdwhs4Y+4tKQiXhO8I38V7wg+NrmmKPsItRf7e'
    'MlthJo8KVKiRMId5dLGIPuKuXFbuUoEGC+igix5mb9f+Dv3uzKM+wj12Q4UaCUtYxhVcR7w3U6JCgwV00EXv5uqe3LlG+UCmQkIH'
    'fRSPSkHCIvqoHss0iE842lPykHADVVeDA0aokTCPRfRRPqsVOughHFR70CFRYwkHsIxDiM+5Kio0SFhAB130sIzDmH1e+8MOhA1U'
    'P7fvEQtH9EONhDnMo4tF9BGPusJRFWiwgA666CG+LOXXNnrdvugjXCi8QBZeIAsvkPgAG+YQr2ZKdBC+RLPDU7bDqyQexMPYnwn/'
    '2pn5fKeXz0xRzOR/EMSv4ZFMiTifqRD2C58RIvwCa5kC8VcWEF7DH/CmOcQz+qE+P5O/jz9nqvczCS2qjyz8M9MgYYgJWhT/loca'
    'A4wRP53JH/GnapEwxAQtwnUNMlsVaiSsYoARxmgRNx1oUwUarGGIESaY/UL7bbtye1QIO4WZrRoJqxhghDFaxJlMiQoN1jDECBOE'
    'r2qKCunuzDmUX880WMdZFPfLQ9yj/R4VWMc5FHuloPym8NtClI+7wndyWYEKNRJWMcAIY7SI37URKjRYwxAjTDD7pI2ediC0CD9T'
    'hhqrGGCEMeJBRzsoDw0S1jDECBO0KFZshIQB2ptzx3fl/2y0KF/MxN9kit9lKtRIGGCMFuXvMw2GmCCcVov4R+FfdEG8oALhHSkI'
    '/8AVq/8xd00yys90RsI6zuIcwheSb709J6PcnonfwLeEiD/FnzLF25n/A6UcER4='
)
COUNT=746
TABLE=dict(struct.iter_unpack('<Ib',zlib.decompress(base64.b64decode(DATA))))
assert len(TABLE)==COUNT and all(q in (-1,0,1) for q in TABLE.values())

def base(t):return (t<0)-(t>0)

def encode(nmod,j,t,p,mi,flags):
    pm=sum(x<<(2*i) for i,x in enumerate(p))
    return (((((nmod//2)*2+j-1)*5+t+2)*64+pm)*3+mi)*256+flags

def value(n,j,Y,t):
    a,b,c=sorted(Y);g=(b-a,c-b,n+a-c);gm=min(g);mi=g.index(gm)
    flags=sum((x<=B)<<i for i,x in enumerate(g))
    flags+=sum((x-gm<=D)<<(i+3) for i,x in enumerate(g))
    flags+=(a<=B)<<6;flags+=(n-c<=B)<<7
    return TABLE.get(encode(n%4,j,t,(a%4,b%4,c%4),mi,flags),base(t))

def gap_triples():
    for x in range(K+13):
      for d in range(K+13):
        for e in range(K+13):
          yield from set(permutations((x,x+d,x+d+e)))

def verify():
    count=Counter()
    for g1,g2,g3 in gap_triples():
        n=g1+g2+g3
        if n<11 or n%2==0:continue
        for j in (1,2):
            num=j*n+2-2*g1-g2
            if num%3:continue
            u=num//3;Y=(u,u+g1,u+g1+g2)
            if not (0<=Y[0] and Y[-1]<=n):continue
            for i,x0 in enumerate(Y):
                if not W+1<=x0<=n-W-1:continue
                A=Y[:i]+Y[i+1:]
                if not 1<=A[0]<A[1]<n:continue
                r=1 if x0 not in A else (2 if (x0-1-sum(a<x0 for a in A))%2 else 0)
                for t in range(-W,W+1):
                    x=x0+t
                    if x in A:continue
                    e=(-1)**((x-1-sum(a<x for a in A))%2)
                    r+=e*(value(n,j,A+(x,),t)-base(t))
                assert abs(r)<=1,(n,j,Y,i,r)
                count['interior']+=1
        x0=2-g1+g3
        if -W<=x0<=W and min(g1,g2,g3)>=1:
            A=(g1,g1+g2);r=0
            for rank,x in enumerate(x for x in range(1,n) if x not in A):
                t=x-x0;u=t-n
                if abs(t)<=W:w=value(n,1,A+(x,),t)
                elif abs(u)<=W:w=-value(n,2,A+(x,),u)
                else:w=1 if t<0 or u>0 else -1
                r+=(-1)**rank*w
            assert abs(r)<=1,(n,A,x0,r)
            count['boundary']+=1
    assert count=={'interior':371440,'boundary':12847}
    for n in range(11,45,2):
        for A in [(1,2),(1,3)]:
            assert abs(sum((-1)**i*z(A+(x,),n) for i,x in enumerate(x for x in range(1,n) if x not in A)))<=1
            count['one_band_boundary']+=1
    for nmod,j,t,mi,p in product((1,3),(1,2),range(-W,W+1),range(3),product(range(4),repeat=3)):
        if (sum(p)-j*nmod-2-t)%4:continue
        P=tuple(x%2 for x in p)
        if P not in ((0,1,0),(1,0,1)):continue
        g=(p[1]-p[0],p[2]-p[1],nmod+p[0]-p[2])[mi]%4
        assert g%2==1;f=(g-1)//2
        target=-1 if P==(0,1,0) and t>=1-f else 1 if P==(1,0,1) and t<=-f else None
        if target is not None:
            assert TABLE.get(encode(nmod,j,t,p,mi,1<<(3+mi)),base(t))==target
            count['saturation']+=1
    return count

def z(Y,n):
    S=sum(Y);h=(S-2)//n
    for j in (h,h+1):
        if j in (1,2):
            t=S-j*n-2
            if abs(t)<=W:return (-1)**j*value(n,j,Y,t)
    return (-1)**(h+1)

def shape_parity(ds,n):
    g=[b-a for a,b in zip(ds,ds[1:]+(ds[0]+n,))]
    assert all(x>0 and x%2 for x in g)
    return ((min(g)-1)//2)%2

def support(Y,n):
    O=(0,)+Y+(n,);g=list(zip(O,O[1:]));even=[(p,q) for p,q in g if (q-p)%2==0]
    if len(even)!=1:return 0
    p,q=even[0];S=sum(Y);lo=tuple(a for a,b in g if (b-a)%2);hi=tuple(b-1 for a,b in g if (b-a)%2)
    f0=shape_parity(lo,n);f1=shape_parity(hi,n)
    for h in range(3):
        if p+3-f0<=S-h*n<=q+2-f1:return (-1)**(h+1)
    return 0

def finite(n):
    assert n%2 and n>=11
    rows=Counter();obj=cnt=0
    for Y in combinations(range(1,n),3):
        w=z(Y,n);c=support(Y,n);obj+=w*c;cnt+=abs(c)
        for i,y in enumerate(Y,1):rows[Y[:i-1]+Y[i:]]+=(-1)**(y-i)*w
    assert max(map(abs,rows.values()))<=1
    L=(n-3)//2;k=comb(L+2,3)
    print(n,'k',k,'support',cnt,'potential',obj,'fan upper',k+3*k//n)

if __name__=='__main__':
    import sys
    print('exact unbounded certificate',verify())
    for n in map(int,sys.argv[1:]):finite(n)
