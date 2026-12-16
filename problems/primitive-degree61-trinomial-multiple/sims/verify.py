f=(1<<61)|(1<<45)|(1<<32)|5
def mod(a,b):
    while a.bit_length()>=b.bit_length(): a^=b<<(a.bit_length()-b.bit_length())
    return a
def mul(a,b):
    c=0
    while b:
        if b&1:c^=a
        b>>=1;a<<=1
    return mod(c,f)
def powx(k):
    a=1;b=2
    while k:
        if k&1:a=mul(a,b)
        b=mul(b,b);k>>=1
    return a
def gcd(a,b):
    while b:a,b=b,mod(a,b)
    return a
assert powx(1<<61)==2 and gcd(6,f)==1
M=(1<<61)-1;s=4
for i in range(59):s=(s*s-2)%M
assert s==0
assert powx(2**31)==263596493844334377
for a,b in [(301682885,848144186),(452471585,1293170928),(603365770,1696288372)]:
    x,y=powx(a),powx(b)
    assert x^y==1
    print(a,b,x,y)
print("PASS")
