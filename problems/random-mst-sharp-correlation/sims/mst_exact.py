from fractions import Fraction as F
from functools import lru_cache

def eval_mst(n,edges,e,f):
    edges=tuple((a,b,F(w)) for a,b,w in edges if w)
    @lru_cache(None)
    def go(p):
        d=F(0);a=b=c=F(0)
        for i,j,w in edges:
            if p[i]==p[j]:continue
            d+=w
            q=tuple(p[i] if z==p[j] else z for z in p)
            mp={};q=tuple(mp.setdefault(z,len(mp)) for z in q)
            A,B,C=go(q)
            a+=w*A;b+=w*B;c+=w*C
            if (i,j)==e:a+=w;c+=w*B
            if (i,j)==f:b+=w;c+=w*A
        if not d:return F(0),F(0),F(0)
        return a/d,b/d,c/d
    a,b,c=go(tuple(range(n)))
    return a,b,c,c/(a*b),go.cache_info()

def hub(k,a,b):
    n=k+4
    E=[(0,1,a),(2,3,a)]+[(i,j,b) for i in range(4) for j in range(4,n)]
    return eval_mst(n,E,(0,1),(2,3))

def adjacent(a,b,c):
    return eval_mst(4,[(0,1,a),(0,2,a),(0,3,b),(1,3,c),(2,3,c)],(0,1),(0,2))

if __name__=='__main__':
    a,b,c,r,info=hub(3,1,1)
    assert r==F(13938405,13872419) and a==b==F(1123,2730) and c==F(71479,420420)
    a,b,c,r,info=hub(3,65,48)
    assert a==b==F(16451319538754244901766527687,32906826337912868243442816199)
    assert c==F(260384679578532737896663546224412765,1036656477714648409529297237854717021)
    assert r==F(1609406888774141899085916048242294618530590225525174985,1601455115776314681788793021745342581138329660762944201)
    assert r>F(13938405,13872419) and info.currsize==535
    print('weighted hub',r,float(r),info)
    a,b,c,r,info=hub(3,4,3)
    assert r==F(1198188487699528745083660,1192269207152372078973049)
    print('small hub',r,float(r),info)
    a,b,c,r,info=adjacent(3,2,1)
    assert a==b==F(697,840) and c==F(1157,1680) and r==F(485940,485809)
    a,b,c,r,info=adjacent(9,6,2)
    assert a==b==F(2271099,2586584) and c==F(2745252,3556553) and r==F(573804032256,573098963089)
    print('adjacent',r,float(r),info)
