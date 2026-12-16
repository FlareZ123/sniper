"""Independent, dependency-free disproof certificate for Vesti Conjecture 2.3.
Run: python3 counterexample13-agent44.py
No search algorithm or earlier extremal values are used.
"""
from itertools import takewhile
import hashlib

# Literal strings and (zero-based start, signed length) copies of an
# already constructed prefix. Negative length means reverse the copy.
OPS = [
    '0102320234', (0,-9), '2015', (0,-22), '6', (0,45), (3,9),
    '347', (46,-56), (91,22), (97,10), '8', (0,-191), (91,55),
    '9', (0,-438), (91,145), (168,46), ':', (0,-1068),
    (877,382), (967,200), '47;', (1901,-820), (2282,878),
    '<', (878,-3542), (2519,3800), (2719,4),
]

def witness():
    w = ""
    for op in OPS:
        if isinstance(op,str):
            w += op
        else:
            start,signed_length = op
            length=abs(signed_length)
            assert 0<=start and 0<length and start+length<=len(w)
            segment=w[start:start+length]
            w += segment if signed_length>0 else segment[::-1]
    return w

def source_lengths():
    # A_i and B_i are distinct atomic letters, not character strings.
    # This is a literal tuple-word translation of Vesti's Section 2.1.
    A=lambda n:(f"A{n}",)
    B=lambda n:(f"B{n}",)
    rev=lambda s:s[::-1]
    w={1:A(1),2:A(0)+A(2)+A(0)}
    v={3:(),4:A(0),5:A(5)+A(3)+A(1)+A(3),
       6:A(0)+A(6)+A(0)+A(4)+A(0)+A(2)+A(0)+A(4)+A(0)}
    u={3:(),4:A(0),5:B(3)+A(1)+A(3)+A(1),
       6:A(0)+B(4)+A(0)+A(2)+A(0)+A(4)+A(0)+A(2)+A(0)}
    print("n LCP len(v_n) len(u_n) len(w_n) conjectured")
    for n in range(3,14):
        p=None
        if n>=7:
            left=rev(v[n-4])+A(n-2)
            right=w[n-6]+B(n-4)
            p=sum(1 for _ in takewhile(lambda xy:xy[0]==xy[1],zip(left,right)))
            P=left[:p]
            c=left[p:p+1]
            d=right[p:p+1]
            assert len(c)==len(d)==1 and c!=d
            V=(rev(v[n-4])+A(n-2)+rev(v[n-2])+A(n)+v[n-2]
               +A(n-2)+v[n-4]+A(n-4)+w[n-6]+B(n-4)
               +rev(w[n-6])+A(n-4)+rev(v[n-4])+A(n-2)+rev(v[n-2]))
            U=(rev(u[n-2])+B(n-2)+rev(w[n-4])+A(n-2)+w[n-4]
               +B(n-2)+rev(u[n-4])+B(n-4)+rev(w[n-6]))
            assert V[:p+1]==P+c and U[-p-1:]==d+rev(P)
            v[n]=V[p+1:]
            u[n]=U[:-p-1]
        w[n]=v[n]+A(n)+w[n-2]+B(n)+rev(w[n-2])+A(n)+w[n-2]+B(n)+u[n]
        assert len(set(w[n]))==n
        print(n,p,len(v[n]),len(u[n]),len(w[n]),max(len(w[n]),2*len(w[n-1])+1))
    assert len(w[12])==5443 and len(w[13])==11765
    return max(len(w[13]),2*len(w[12])+1)

def check():
    predicted=source_lengths()
    W=witness()
    assert len(W)==11767 and len(set(W))==13 and len(W)>predicted
    assert hashlib.sha256(W.encode()).hexdigest()=="f4d7e094db253fe442f72561f2a15c71cc6cc7854110a2ea0e8408b1d54c9613"
    # Enumerate every palindrome by its center, including even centers.
    # Set equality is exact; hashes do not stand in for string equality.
    pal={""}
    occurrences=0
    for c in range(len(W)):
        for a,b in ((c,c),(c,c+1)):
            while a>=0 and b<len(W) and W[a]==W[b]:
                pal.add(W[a:b+1])
                occurrences+=1
                a-=1
                b+=1
    assert len(pal)==len(W)+1
    # A square of half-length p exists exactly when some run of p
    # consecutive equalities W[i]==W[i+p] exists. Check every diagonal.
    comparisons=0
    for p in range(1,len(W)//2+1):
        run=0
        for a in range(len(W)-p):
            comparisons+=1
            if W[a]==W[a+p]:
                run+=1
                assert run<p,(a-p+1,p)
            else:
                run=0
    print("PASS",len(W),len(set(W)),len(pal),occurrences,comparisons,"no square")
    print("Conjecture predicts",predicted,"but witness has length",len(W))

if __name__=="__main__":
    check()
