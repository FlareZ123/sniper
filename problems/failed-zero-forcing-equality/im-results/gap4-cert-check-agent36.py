import json,itertools,sys,math
from pathlib import Path

def decode6(s):
    n=ord(s[0])-63
    bits=[(ord(ch)-63)>>j&1 for ch in s[1:] for j in range(5,-1,-1)]
    H=[0]*n
    for k,(i,j) in enumerate((i,j) for j in range(1,n) for i in range(j)):
        if bits[k]:H[i]|=1<<j;H[j]|=1<<i
    return H

def certify(s):
    H=decode6(s);n=len(H);U=(1<<n)-1;G=[U^H[i]^(1<<i) for i in range(n)]
    seen=1
    while True:
        t=seen
        for i in range(n):
            if seen>>i&1:t|=G[i]
        if t==seen:break
        seen=t
    assert seen==U
    def forces(W):
        while W:
            blue=U^W; nextw=W
            while blue:
                bit=blue&-blue;blue^=bit;i=bit.bit_length()-1
                t=G[i]&W
                if t and t&(t-1)==0:nextw&=~t
            if nextw==W:return False
            W=nextw
        return True
    # Downward closure of peelability makes checking white sizes 1..5 sufficient.
    for k in range(1,6):
        count=0
        for T in itertools.combinations(range(n),k):
            W=sum(1<<x for x in T)
            count+=forces(W)
        if k<=3:assert count==math.comb(n,k),(n,k,count)
        elif k==4:assert 0<count<math.comb(n,k),(n,k,count)
        else:assert count==0,(n,k,count)
        if k==4:good4=count
    return n,good4

if __name__=='__main__':
    D=json.loads(Path(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('gap4-certificates-agent36.json')).read_text())
    for key,s in D.items():
        n,good4=certify(s);assert n==int(key);print(n,good4,flush=True)
