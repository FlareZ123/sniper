from math import comb

def mul9(a,b):
    a0,a1=a%3,a//3;b0,b1=b%3,b//3
    return (a0*b0-a1*b1)%3+3*((a0*b1+a1*b0)%3)
def sub9(a,b):return (a%3-b%3)%3+3*((a//3-b//3)%3)
def character_matrix(q,sub,mul):
    squares={mul(x,x) for x in range(1,q)}
    assert len(squares)==(q-1)//2
    return [[0 if x==y else 1 if sub(x,y) in squares else -1 for y in range(q)] for x in range(q)]
def hadamard(p):
    C=character_matrix(p,lambda a,b:(a-b)%p,lambda a,b:a*b%p)
    H=[[1]*(p+1)]+[[1]+[x-int(i==j) for j,x in enumerate(row)] for i,row in enumerate(C)]
    assert all(sum(a*b for a,b in zip(u,v))==(p+1 if i==j else 0) for i,u in enumerate(H) for j,v in enumerate(H))
    return H

def grid(p):
    q=9;C=character_matrix(q,sub9,mul9);H=hadamard(p)
    assert all(sum(a*b for a,b in zip(u,v))==(q-1 if i==j else -1) for i,u in enumerate(C) for j,v in enumerate(C))
    rows=[]
    for i in range(q):
        s=C[i]+C[i]+[0]*(p+1)
        d=[int(i==j) for j in range(q)]+[-int(i==j) for j in range(q)]+H[i+1]
        rows.extend([[a+b for a,b in zip(s,d)],[a-b for a,b in zip(s,d)]])
    assert all(abs(x)==1 for row in rows for x in row)
    assert all(sum(row)==0 for row in rows)
    assert all(sum(col)==0 for col in zip(*rows))
    return [[int(x==1) for x in row] for row in rows]

def B(a,b):
    k=(a+1)//2;v=a*(a-1);T=comb(a//2,2)+comb(k,2);q,r=divmod(b*T,v)
    D=(k-1)*(b-1)//2-(2*k-1)*q
    h=max(0,-D,D-k) if b%2 else 0
    return v*comb(q,2)+q*r+(k-1)*h if a%2 else v*comb(q,2)+q*r+k*h+(k*h)%2

def count(rows):
    return sum(comb(sum(x==y==1 for x,y in zip(u,v)),2)+comb(sum(x==y==0 for x,y in zip(u,v)),2) for i,u in enumerate(rows) for v in rows[:i])

def seeds():
    for p in (11,19):
        R=grid(p)
        d=0 if p==11 else 18
        a=18 if p==11 else 0
        yield [r[:d]+r[d+1:] for r in R]
        yield R
        yield [r+[r[a]] for r in R]

if __name__=='__main__':
    expected={29:(5432,6112),30:(5824,6552),31:(6272,7056),37:(9152,10296),38:(9664,10872),39:(10232,11512)}
    for rows in seeds():
        b=len(rows[0]);assert all(sum(col)==9 for col in zip(*rows))
        R=rows[1:]
        assert all(sum(col) in (8,9) for col in zip(*R))
        x,y=count(R),count(rows)
        assert (x,y)==expected[b]==(B(17,b),B(18,b))
        print(b,x,y)
