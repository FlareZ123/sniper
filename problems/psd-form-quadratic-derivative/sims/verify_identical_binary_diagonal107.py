"""Exact replay of identical-bias six-binary moment lift; Python 3 standard library only.

Each support is 30 zero-based indices, encoded by two base-36 digits per
index. No optimization, floating-point arithmetic, or tolerance is used.
"""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, permutations
from functools import lru_cache
from math import comb, factorial, gcd, lcm, prod

DATA = '''
1/256 1/128 5/18
000102042e31363f3i415e5g5i6t7n949pdmeaebedfdgiikkakckjlelxog
000102041z212s31363f3i415e5g92949pdmeaebedeyfdikkakckjl5leog
000102041z2s363f3g3i41425e5g92bidmebedeyfdikkakckjkpl5leluog
00010204051z2s363f3g3i41425e5g92bidmebedeyhvikkakckjkpleluog
00010204051m2e30363e3f3g3i3m41425g5l92arbidmkakckjkpl7lemjnu
000102041m252e303e3f3g3i3m3w41425g5l92bidmfdkakckjl3l7lemjog
00010204212s31363c3e3f3g3m3n3w41425g5l92dmdteyfcfqkakjl3l7le
1/128 1/64 1/3
00010204173036383e3m3u485l5n7u8s93969va6a7arf0f2fufvh1i2ihjk
000102043036383e3m3u48495l5n7u8s969va4a6arfufvfxgigxh1jkl1ne
00010204053036383e3m3t3u485h5l7u8s969va4a6arfvfxgigxh1jkl1ne
00010204053036383e3m3n3u485h5l5n8s8u969va4ckfvfxgigxjkk4l1ne
0001020405213036383e3k3m3n3t3u48495l5n5s8s8u969va4ckfsfvltne
00010204053036383e3k3l3m3n3u48495l5n5s8s96a4bterevgxhcjtltne
000102040q3036383e3l3m3n3u48495n5s8r8s8v96a4btevgigwhaliltne
1/64 1/32 7/18
000102040n1z3d3z405c5e8h8u94959peaebedfdgiikjjkdkfkmlhlrlxoc
000102041z3d3l3z405c5e8h8u92959peaebedfdgigxikjjkdkfkmlhlxoc
00010204052y3d3e3l3z405c5e8h8u92959pebedeyfdhvikjjkdkfkmlhoc
00010204050q2y3d3e3l3z405c5e5j8h8u9295bie8ebfdfmjjkdkfkmlhn7
00010204052y3d3e3l3z405c5e5j8h8u9295asbie8jjkdkfkmksl8lalhn7
00010204052y3c3d3e3l3z405c5e5j8h8u9295asfdfskdkfkmksl8lalhoc
00010204052y3c3d3e3z40435c5e5j8h8u9295areyfmfqjjkdkfkml8lhoc
1/32 1/16 7/15
00010204173d3z5c5d5e5f8i8p929496aseaebfhgigxikk8l0l4l6l8lalw
000102043d3z405c5e5f8i8o9294969pasbieaebfdgxhvikk2k8l8lalrlw
00010204050q3d3z5c5e5f6l8i8n929496asebedeyfdfhikk2k8l8lalrlw
00010204050q3d3e3z405c5e5f6l8i8n9296asbiebedfdink2k8l4l8lalw
00010204050q3d3e3z405c5e5f5j6l8i8n9296asawbiebedk2k8l4l8lrlw
00010405353d3e3z40435c5e5f5j6l6x8i8n929596awedk2k8kbl4l8lrlw
0001053d3e3z40435e5f5j6l8i8n929596asawd1d5ink2k8kbl8lalrlwma
1/16 3/32 9/17
0001020405333639405d5g6m6n8s9193969oarave8e9gvhtjhjijok6kpnu
00010204053336394042435g6m8s919396a3arave8e9fbhtjhjijok6kpnu
00010204050q33364042435g6m8s91939aaravbhe9fbfohtjhjijok6kpnu
00010204050q33364042435g6m8s91939aavbhe9ebfbfkfojhjijok6kpnu
00010204050q333f4043445g8s8z919aavbhe9fbfki3iljhjijojsk6kpnu
00010204050q333f405g5k8s8z919aavbhe6e9i3iljhjijojsk4k6khkpnu
00010204050q3f40415g5k8s8z9195ave6iljfjhjijojsk4k6khkplflznu
3/32 1/8 4/7
000102040533405g6n8u8z9196989aavbhe9eagwhujsjtk0khkjl2mdmgnv
00010204050q33405g6n8u8z91989aavbhe9eagwhujsjtk0khkjl2mdmgnv
00010204050q33405g6n8u8z91989aavbhe9eagwhujsjtk0khkjl2mdmgnv
00010204050q405g8z919aavbhe6e9eagwhujtk0k4khkjkul2mcmdmgmxnv
00010204050q405g8z919aavbhe6eaexfchujtk0k4khkjkqkul2mcmgmxnv
00010204050q405g5k8z919aavaxbhe6eaexhujfjtk0k4khkjkql2mcmgmx
00010204053f405g5k8z919aavaxe6eximjfjtjzk0k3khkjkql2mcmgmxnf
1/8 3/16 12/19
0002050n3y4d5e6m8r8t8y8zasataue4e6e7eahrjdjhjijojyk4k6kqlzm3
000204050n3y4d5e8t8y8zaudpe4e6e7eahrjdjhjijnjojyk4k6kqlflzm3
000204053y4d5e8t8w8y8zaue3e4e6eagehrjdjhjijnjojrk4k6kokqlfm3
000204053y5e8t8y9eauave3e4e6eagehrjdjhjijnjojrk4k6kokqktlfm3
0002043y5e8t8w8y979a9eauave3e4eafygegthrhsjijnjok4k6kqktlfm3
0002040n3y5e8q8t8w8y979eatauave3e4eaf9fjjijnjok4k6kqktm0m3ng
000204050n0s3y5e5i8q8t8w97aue3eaejeuf9jijok4k6kqktlfm0m3n1ng
3/16 1/4 13/19
0002053z4e6x8q8r8u8x8z90avawdpe3e4ekezfyhpjejhjijnjok6laldli
0002053a3z4e6x8r8u8z9fauavdpe0e3e4ekfyhmhpjejhjijnjok6kqldli
000204050s3a3z4e8r8u8z9fauavdpe0e3e4ekfyhiigjejhjijnjok6ldli
000204050j0s3z4e8r8u8x8z9favcwdpe0e3e4eaekjejhjijnjok2k6lgli
000204050j3z7l8r8u8x989favcwdpe0e3ebejekgejejhjijnjok2k6lblg
000204050j0s3z8r8u8x9f9ravbfdpe0e3ebejgtjejhjijnjok6krlblglw
000204053z8u8xdpdwdze0e3eaebejf9fjg2jejhjijojxk6krktl0lblgli
1/4 3/8 3/4
000102040535394f8w8zdwe2e7ebehf1f2f6fyj6k2kckgkjkrlhltm3m4mq
0001020535394f8w8zdrdwe2e4e7ehf1f2f6gyidk2kckgkjkrlhlpltm4mq
0001020536394f8w8zdwe2e4e7ehetf1f2f6fqgyidk2kckgkjkrlhlpltm4
0001020536394f8w8zdwe2e4e7ehetf1f2f6gyidk2kckgkjlhlpltm0m4m8
0001020539404f8w8zdrdwdxe2e4e7ehetf2gyink2kckgkjlhlpltm0m4m8
00020539404f6y8w8zdre2e4e7ehetewexghgkgyink1k2kckgkjlhlpm4m8
00010204050q3839408w8zdrdxe4e5e7eheiesghgkgogyhdk2kglhlpm5m8
3/8 1/2 13/16
000102040n0q0s34375f8t8w9a9de3f8ikjnjsjtjujwk2k3kgkxl8lilqmc
000102040n0q373d8t8w9a9ddadzfig4jejjjnjsjtjuk2k3kxl8lilqmcms
0102040n0q373d8t8w9d9pdzfig4iyjejfjjjnjtjwk2k3kqkxl8lilnlqmc
01020q373d5f8t8w9d9pdydzfig4iyjejfjjjnjtjujwk3kqkxl8lilnlqmc
010204050q373d8t9ddydzeaf8g4iyjejfjjjnjtjuk3k6k8kxl8lilnlqmc
0102388t8v8w9dbedydzeag4gsh2jfjjjnjtjuk3k6k8kxl6l8lilnlqmcmq
010237383y6w8t8v8wbedzeag4jjjnjtjuk3k5k6k8khl8lelilnlqmcmkmq
1/2 1 13/14
020s33345r8v8y9faycxdze0e1e5ekf1g7jejkjljojqjrkcknlalelhlsmc
02343d5r7k8v8y9c9faycxdwdze0e5ekf1jkjljmjnjojqjrkcknlalelsmc
0204343d3t8v8y9haydwe0e5ekgliijejjjkjljmjojqjrkcknlelnlolsmc
02373d3t3y8v8x8y9faydwe0edemjkjljmjojqjrjtkcknl4l5lblhlnlomc
02378w8xedeeemieiyjkjljmjojqk0kbkcklknktl3l4lblhlnm1mcmgmqmv
02377w8g8w8xeiekiyjjjljmjojqjrk0kckdklknlblhljlnlrm1mcmgmkmq
0208367c8xc0efjljnjojrk0kckdknktl1lflhljlnlrm1m9mcmpmqmynonx
'''


def partitions(n, k, m=6):
    if n == 0:
        yield (0,)*k
        return
    if k == 0:
        return
    for a in range(min(n,m),0,-1):
        for b in partitions(n-a,k-1,a):
            yield (a,)+b


E = [(6-k,)+v for k in range(7) for v in partitions(k,6)]
assert len(E) == 30


def canonical(v):
    g = gcd(*v)
    if not g:
        return None
    a = (v[0]//g,)+tuple(sorted((x//g for x in v[1:]),reverse=True))
    return max(a,(-a[0],)+tuple(-x for x in a[:0:-1]))


def rays(c):
    result = set()
    def add(v):
        den = lcm(*(F(x).denominator for x in v))
        a = canonical(tuple(int(F(x)*den) for x in v))
        if a:
            result.add(a)
    for b in combinations_with_replacement(range(-2,3),6):
        for a in range(4):
            add((a,)+b)
    V = [(F(1),)+(0,)*6]+[((1-k)*c,)+tuple(int(j in S) for j in range(6))
                         for k in range(1,7) for S in combinations(range(6),k)]
    for v in V:
        add(v)
    for i,v in enumerate(V):
        for w in V[:i]:
            for a,b in [(1,1),(1,-1),(2,1),(1,2),(2,-1),(1,-2)]:
                add(tuple(a*x+b*y for x,y in zip(v,w)))
    return sorted(result)


@lru_cache(None)
def moment_column(v):
    """Sum (not average) of moments over all 720 permutations."""
    ans=[]
    for e in E:
        nz = sum(x>0 for x in e[1:])
        s = sum(prod(v[j+1]**e[i+1] for i,j in enumerate(ind))
                for ind in permutations(range(6),nz))
        ans.append(v[0]**e[0]*factorial(6-nz)*s)
    return ans


def layer_moment(e,k,c):
    if k == 0:
        return int(not any(e[1:]))
    j = sum(x>0 for x in e[1:])
    return comb(6-j,k-j)*((1-k)*c)**e[0] if k>=j else 0


def targets(a,b,c):
    """30 rows, seven degree-six Bernstein control columns."""
    m=(a+b)/2
    aw=[F(1)]+[m**(k-1) for k in range(1,7)]
    bern=[[sum(F(comb(k,l)*comb(j,l),comb(6,l))*a**(k-l)*(b-a)**l
                for l in range(min(j,k)+1)) for k in range(7)] for j in range(7)]
    ret=[]
    for e in E:
        t=[F(0)]*7
        for i in range(7):
            for j in range(i,7):
                g=[0]*7; g[i]+=1; g[j]+=1
                if any(g[l]>e[l] for l in range(7)):
                    continue
                f=tuple(e[l]-g[l] for l in range(7))
                factor=F(1,15)*prod(comb(e[l],g[l]) for l in range(7))
                am=sum(aw[k]*layer_moment(g,k,c) for k in range(7))
                for k in range(7):
                    t[k]+=factor*am*layer_moment(f,k,c)/(c**4 if k else 1)
        ret.append([sum(t[k]*bern[j][k] for k in range(7)) for j in range(7)])
    return ret


def solve(M,T):
    n=len(M)
    assert len(T)==n and all(len(row)==n for row in M)
    W=[[F(x) for x in row]+[F(t)] for row,t in zip(M,T)]
    for i in range(n):
        k=next(k for k in range(i,n) if W[k][i])
        W[i],W[k]=W[k],W[i]
        p=W[i][i]; W[i]=[x/p for x in W[i]]
        for k in range(i+1,n):
            v=W[k][i]
            if v:
                W[k][i:]=[x-v*y for x,y in zip(W[k][i:],W[i][i:])]
    x=[F(0)]*n
    for i in range(n-1,-1,-1):
        x[i]=W[i][-1]-sum(W[i][j]*x[j] for j in range(i+1,n))
    return x


def verify():
    lines=DATA.split()
    assert len(lines)%10==0
    end=F(1,256); count=0
    for i in range(0,len(lines),10):
        a,b,c=map(F,lines[i:i+3])
        assert a==end and a<b and c>0
        end=b
        R=rays(c)
        T=targets(a,b,c)
        for j,s in enumerate(lines[i+3:i+10]):
            assert len(s)==60
            inds=[int(s[k:k+2],36) for k in range(0,60,2)]
            assert len(set(inds))==30 and all(0<=k<len(R) for k in inds)
            cols=[moment_column(R[k]) for k in inds]
            M=list(map(list,zip(*cols)))
            t=[row[j] for row in T]
            x=solve(M,t)
            assert all(y>0 for y in x)
            assert all(sum(a*b for a,b in zip(row,x))==v for row,v in zip(M,t))
            count+=1
        print(f'PASS [{a},{b}]: 7 nonsingular bases, 210 strict positive weights')
    assert end==1 and count==77
    print(f'PASS coverage [1/256,1], {count} exact controls, {30*count} exact moment identities.')


if __name__=='__main__':
    verify()
