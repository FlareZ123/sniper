#!/usr/bin/env python3
"""Direct rank checks over the actual prime or quadratic ground field.
Coefficients encoded low digit first; F4 uses u^2+u+1.
"""
def verify(q,p,B):
    def add(a,b):return a^b if q==4 else (a+b)%q
    def mul(a,b):
        if q==4:
            return (a if b&1 else 0)^(((a<<1)^(7 if a&2 else 0)) if b&2 else 0)
        return a*b%q
    def neg(a):return a if q==4 else (-a)%q
    def inv(a):return next(b for b in range(1,q) if mul(a,b)==1)
    def digs(a,n=7):
        v=[]
        for _ in range(n):v.append(a%q);a//=q
        assert a==0
        return v
    def trim(v):
        while v and v[-1]==0:v.pop()
        return v
    def rem(a,b):
        a=trim(a[:]);b=trim(b[:]);assert b
        while len(a)>=len(b):
            c=mul(a[-1],inv(b[-1]));i=len(a)-len(b)
            for j,u in enumerate(b):a[i+j]=add(a[i+j],neg(mul(c,u)))
            trim(a)
        return a
    for d in range(1,4):
        for a in range(q**d):assert rem(p,digs(a,d)+[1]),('reducible',d,a)
    def fm(a,b):
        c=[0]*13
        for i,u in enumerate(a):
            for j,v in enumerate(b):c[i+j]=add(c[i+j],mul(u,v))
        c=rem(c,p);return c+[0]*(7-len(c))
    def rank(rows):
        piv={}
        for row in rows:
            for i in range(len(row)):
                a=row[i]
                if not a:continue
                if i not in piv:piv[i]=[mul(v,inv(a)) for v in row];break
                row=[add(x,neg(mul(a,y))) for x,y in zip(row,piv[i])]
        return len(piv)
    V=[[digs(c) for c in row] for row in B]
    W=[sum(row,[]) for row in V];assert rank(W)==10
    for a in range(q,q**7):
        mu=digs(a)
        T=[sum([fm(c,mu) for c in row],[]) for row in V]
        assert rank(W+T)==20,(q,a)
    print('PASS q',q,'modulus',p,'basis',B,'trial divisors',sum(q**d for d in range(1,4)),'ranks',q**7-q)
if __name__=='__main__':
    verify(3,[1,2,1,0,0,0,0,1],[(1,927,581),(3,1197,1538),(9,1602,1043),(27,306,2140),(81,1341,244),(243,126,2095),(729,2025,1723),(0,505,1604),(0,957,1965),(0,873,2003)])
    verify(4,[1,1,0,0,0,0,0,1],[(1,14896,10156),(4,11424,549),(16,384,13431),(64,10912,2493),(256,15056,11762),(1024,4288,15737),(4096,2368,15943),(0,1745,3590),(0,6260,2223),(0,10768,4593)])
