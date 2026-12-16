#!/usr/bin/env python3
"""Independent exact source/subfield arithmetic for Fernando--Kousik Q6.5.
The literal defining exponent at (q,e)=(4,5) is checked as a binary
polynomial identity; finite-field collision checks evaluate the source
expression before Frobenius rather than the author's transformed function.
"""
from functools import reduce
from operator import xor

def require(b,msg):
    if not b: raise AssertionError(msg)

def rawmul(a,b):
    r=0
    while b:
        m=b&-b
        r ^= a << (m.bit_length()-1)
        b ^= m
    return r

def rem(a,b):
    while a and a.bit_length()>=b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def gcd(a,b):
    while b:a,b=b,rem(a,b)
    return a

def mul(p,a,b):return rem(rawmul(a,b),p)
def power(p,a,n):
    r=1
    while n:
        if n&1:r=mul(p,r,a)
        n>>=1
        if n:a=mul(p,a,a)
    return r

def powpoly(a,n):
    r=1
    while n:
        if n&1:r=rawmul(r,a)
        n>>=1
        if n:a=rawmul(a,a)
    return r

def divisors(n):
    return [l for l in range(2,n+1) if n%l==0 and all(l%j for j in range(2,int(l**.5)+1))]
def rabin(p):
    d=p.bit_length()-1
    return power(p,2,2**d)==2 and all(gcd(p,power(p,2,2**(d//l))^2)==1 for l in divisors(d))

def source(p,d,r,e,x):
    q=1<<r
    # q-Frobenius is 2^r-Frobenius on the embedded field. All positive
    # powers q-2 specialize modulo 2^d-1, except a zero base stays zero.
    a=x; t=0
    for _ in range(e):
        y=a; t^=a; a=power(p,a,q)
    require(a==x,'q^e period')
    w=x^power(p,x,q)
    c=0 if w==0 else power(p,w,(q-2)%((1<<d)-1))
    return y^mul(p,mul(p,t^x,t^y),c)

# (e,d,r,modulus,first,second,expected qth power of source output)
ROWS=[
(4,4,1,19,6,8,7),(4,4,3,19,2,9,8),(4,8,2,283,4,33,243),(4,8,6,283,15,20,211),
(4,16,4,65579,104,232,34466),(4,16,12,65579,91,305,10034),(4,32,8,4294967437,336412070,2021045118,1926479381),(4,32,24,4294967437,2151641217,3608333028,3430397227),
(5,5,1,37,6,8,17),(5,5,3,37,11,12,24),(5,5,4,37,2,10,8),(5,15,12,32771,201,302,3171),(5,20,12,1048585,785749,938506,822617),(5,25,5,33554441,18422557,22518995,28660301),(5,25,10,33554441,14757912,15280883,20403569),(5,25,15,33554441,4723905,8408358,13971897),(5,25,20,33554441,6673768,32171303,6577355),
(6,3,1,11,1,2,1),(6,3,2,11,0,3,0),(6,9,3,515,3,7,439),(6,9,6,515,12,29,10),(6,27,9,134217767,706647,57705403,103468327),(6,27,18,134217767,35274595,115017236,62562917),
(7,7,1,131,5,12,69),(7,7,2,131,17,28,119),(7,7,3,131,10,20,54),(7,7,4,131,9,20,103),(7,7,5,131,0,12,0),(7,7,6,131,5,12,116),
(8,8,1,283,47,48,37),(8,8,2,283,9,32,94),(8,8,3,283,15,52,26),(8,8,5,283,33,38,41),(8,8,6,283,8,24,250),(8,8,7,283,3,15,172),(8,16,4,65579,132,169,3772),(8,16,12,65579,222,239,36001),(8,32,8,4294967437,1705509212,1775129468,1406288036),(8,32,24,4294967437,2618133811,4205767558,2172700809),
(9,9,1,515,3,8,11),(9,9,2,515,13,50,394),(9,9,4,515,24,38,307),(9,9,5,515,28,38,406),(9,9,7,515,12,22,47),(9,9,8,515,16,74,494),(9,27,3,134217767,86113770,130407075,82015117),(9,27,6,134217767,94556925,99687034,47425630),(9,27,12,134217767,59452022,71859611,72963627),(9,27,15,134217767,8692640,85228292,102459936),(9,27,21,134217767,84149075,98119594,131211126),(9,27,24,134217767,10596357,118053896,15755441),
(10,5,1,37,7,17,3),(10,5,2,37,2,10,20),(10,5,3,37,2,3,20),(10,5,4,37,6,18,31),(10,25,5,33554441,23990171,27148522,30812010),(10,25,10,33554441,254357,12974575,2728860),(10,25,15,33554441,7147156,23976176,8843557),(10,25,20,33554441,3906244,4093246,23147033),
(11,11,1,2053,19,164,593),(11,11,2,2053,21,62,1415),(11,11,3,2053,128,176,642),(11,11,4,2053,30,56,140),(11,11,5,2053,31,122,360),(11,11,6,2053,60,66,1177),(11,11,7,2053,14,42,353),(11,11,8,2053,13,70,862),(11,11,9,2053,33,76,482),(11,11,10,2053,30,86,1555),
(13,13,1,8219,106,134,4426),(13,13,2,8219,3,84,3955),(13,13,3,8219,158,174,2005),(13,13,4,8219,80,184,1922),(13,13,5,8219,277,308,6343),(13,13,6,8219,99,148,1175),(13,13,7,8219,231,244,841),(13,13,8,8219,89,128,6226),(13,13,9,8219,81,110,6287),(13,13,10,8219,18,172,5800),(13,13,11,8219,9,74,5648),(13,13,12,8219,35,94,5377)]

GEXPS=[1,4,16,34,40,130,136,256,259,262,265,268,274,280,322,328,1024,1027,1030,1033,1036,1042,1048,1090,1096]

def positive():
    n=4387
    S=reduce(xor,(1<<(n-i) for i in range(1,n+1) if i&n==i and i%3==0),0)
    require(reduce(xor,(powpoly(18,i) for i in GEXPS),0)==S,'literal substitution')
    p=1153 # reciprocal of x^10+x^3+1, an independent field model
    require(rabin(p),'positive modulus')
    vals=[]
    for x in range(1024):
        v=source(p,10,2,5,x)
        require(v==reduce(xor,(power(p,x,i) for i in GEXPS),0),'source expression vs defining polynomial')
        vals.append(v)
    require(sorted(vals)==list(range(1024)),'full permutation')
    return vals

def main():
    ps={p for e,d,r,p,a,b,z in ROWS}
    require(all(rabin(p) for p in ps),'Rabin tests')
    for e,d,r,p,a,b,z in ROWS:
        require(p.bit_length()==d+1 and e*r%d==0 and 0<=a<b<1<<d,'field bounds')
        x,y=source(p,d,r,e,a),source(p,d,r,e,b)
        require(x==y and power(p,x,1<<r)==z,('source collision',e,d,r))
    print('PASS',len(ROWS),'literal-source collisions and',len(ps),'Rabin tests')
    vals=positive();print('PASS literal n=4387 substitution, 1024 original outputs, reciprocal field modulus')
    # Finite residue coverage needed for the independent proof.
    from math import lcm
    necessary={4:lambda k:k%16==0,5:lambda k:k%25==0 or k%5==2 and k%3 and k%4,
               7:lambda k:k%7==0,8:lambda k:k%16==0,9:lambda k:k%9==0,
               10:lambda k:k%25==0,11:lambda k:k%11==0,13:lambda k:k%13==0}
    for e,pred in necessary.items():
        classes=[(d,r) for f,d,r,*_ in ROWS if e==f]
        M=lcm(*(d for d,r in classes))
        require(all(pred(k) for k in range(M) if all(k%d!=r for d,r in classes)),('residue coverage',e))
    print('PASS 8 residue implications')
if __name__=='__main__':main()
