"""Feasible five-selected-colour C4 subgame at q=8, total 82 A guesses.
This is NOT a witness for the target total 80, nor for the full C4 game.
R/S store miss masks for B/D, U/V guess masks for A/C.
Only rows a<5 of R/S matter."""
from itertools import product
R = [206,212,202,198,198,198,166,114,60,185,57,101,169,89,57,57,202,209,203,195,195,195,163,51,54,177,51,87,163,83,51,51,204,201,202,197,206,204,172,108,202,85,83,198,139,91,15,83,142,153,43,163,142,150,55,23,58,120,120,99,78,27,54,79]
S = [118,60,114,54,166,150,54,54,92,61,120,53,172,156,60,60,202,169,203,147,139,139,139,27,116,53,113,55,165,149,53,23,106,45,105,39,173,141,45,45,198,197,154,147,78,211,149,89,60,165,184,163,141,15,55,27,116,113,51,113,15,75,45,61]
U = [12,4,10,6,10,10,0,4,12,5,9,4,9,9,0,4,16,1,17,16,1,17,0,0,16,0,18,18,2,18,0,4,8,0,10,2,10,10,0,0,10,0,10,2,10,10,0,0,20,5,17,20,1,17,0,4,20,5,17,20,1,17,0,4]
V = [10,136,10,6,136,10,6,48,20,136,17,20,136,20,5,48,10,9,9,3,9,9,3,48,6,5,3,5,5,5,5,48,130,136,130,130,130,130,5,34,192,192,192,192,192,192,5,80,40,9,40,34,40,10,5,48,18,9,18,18,10,18,5,48]
def check():
    for a,c in product(range(8),repeat=2):
        mask=255^((1<<a)|(1<<c))
        if a<5:
            for x in (R[8*a+c],S[8*a+c]):
                assert x&~mask==0 and (mask^x).bit_count()==2
    for b,d in product(range(8),repeat=2):
        mask=255^((1<<b)|(1<<d))
        assert U[8*b+d]&~(31&mask)==0 and U[8*b+d].bit_count()<=2
        assert V[8*b+d]&~mask==0 and V[8*b+d].bit_count()==2
    n=0
    for a,b,c,d in product(range(8),repeat=4):
        if a>=5 or a==b or b==c or c==d or d==a:
            continue
        assert not (R[8*a+c]>>b&1 and S[8*a+c]>>d&1 and not (U[8*b+d]>>a&1) and not (V[8*b+d]>>c&1))
        n+=1
    assert n==1505 and sum(x.bit_count() for x in U)==82
    print(n,"proper selected-colour words; 82 A memberships: PASS")
if __name__=="__main__":
    check()
