#!/usr/bin/env python3
"""Exact new closed-interval certificates for the reflected-row plateau core.

Only rational arithmetic is used. Import the unchanged geometric and Bernstein
constraint builder from verify_param_plateau33.py (Git blob
3802cc81156d14f00755a19f82b881d6c880e625). The literal masks select a full
rank system; verification checks EVERY original equality and inequality.
"""
from fractions import Fraction as Q
import base64,gzip
from sympy import QQ
from sympy.polys.matrices import DomainMatrix
from verify_param_plateau33 import build

CASES=[
("57/10","23/4",2040,882,3882,1665,
"H4sIAAAAAAAC/5O+wGQ/wWu5Crv9gkZ7BXb7KeIrE5h5DJKEHrQKKzLZJzCbTeA2vuTxIoFdR3JijEGCsKDkzoR2uQlchj8nqB/hEzrJrWYw83hHuvRMxadfnn+uuXXj/////X9BKD+/fqa3/Qdm4wIm+4bGoksRsy9otYl227dM88lQ3znxtDqPu/QJZmOLg/UKrUKWaf99DsyW6XmpkR9V1fZ5vof0t9Nrv2zfv1fW8Z9/xc//B4HGyv8BIfv/ub/z6+2OFym7AA0v+8DudE/vjMZUCZ2py6/N+lyS58ssut/G/8z/hu4ZSR80btRbTM+1a0/f8rG44ty3/5MPqiz//z+FwYBJgKGFTYFB+cP/2/dznqod3az492b9oQ6dtGi2B5ZySZumnPE55aapM1dyWe+Tyqg0qcqg38YvTSYvPiC+8s92IwYmAWYmHiZGBw7Db//9i1cvXbpxqrDHtoJJPAuMHxgV35h4V62IifebwCnBxOluWzz9Zp7eaDJDQaCBgYGRh4nJ/t//tYqfWRXPHGFo+6Do9kBk5lu2p8KSXkGe0w9wMADRIQ4Ghg/ef+zPLz3Su3QaExPLhE5BgxMK4rwMDAwcDJfPH1rg0DCZmUFBiYXRrAMkxMAwQVeAQYCjgIGBk4PBgYGFARUAAHc+RsLmAQAA"),
("23/4","6",2040,882,3882,1673,
"H4sIAAAAAAAC/5O+wGR/gWt/ArP9gkb7BHb1CewrE5j5DJIEH7QYK7DZA8UncBtf4qpIYNcRFKwxSBAWFNyZwG4/gUtwx0T1Fj6hDn41g4nHO9Rn/2B++uX55XqvA////+f/A0L5////PG3/gdm4gMmegbsoKGLyBa122cn2LfN8MtR3TvRX53GX7mAysjppr9AaZKn23+fAbBmWl5rZUdVsn+d7SHzyXvthu/3euQe/+f+o/PcQaKz8PxD6/z/39/96u+NFyk/4PzCXfGB3uqd2RmPqDJ6py6/N+lyS58osu9/Gv2NvY/+NpB8aN4qt5uf+nq6+5aJxyblv/ycfVNn+/7+LgAATQxMbrwCD4gegefZPlY9uVvx/s5KpUyctWuyApU3SpglnfA6n6erMlFQ7mZIZlSb9J+incafJ7P4DLEu/zDdyYJBgYWBwaspocPz23794t+rSjS3CHv8KLvUtMnpgVFgkeF0tiKn3m8ApwcxtLl+83Wae2ijQIiHAwuDAwNDEaP/v/9rczSyKZ46w8D1Q8HsgMvNpw1Nhyaxgz+kHOBiAyJmBgeGD93/7/0uPtLdOZWJi2dApsemEyWReBhD43P9ohUfDZ34OBTYWRvubYDGGDbpCDCIcBQwMnBwMDBwMaAAAyttML+YBAAA="),
("6","49/8",2415,966,4572,2048,
"H4sIAAAAAAAC/1O/wGT/gRmIOhOY7YHoAtNOIGmQJPyixawAJKXOwGx8kelEBru9wcQaAyVFwZkbE0HqjTYwqh/hC9rJyLCtkT3LWVrCZ2lKr3Fg3rOChvoNf599Of7x////8mAEBkWTmKQnMNkbMO9vEQnQmP5phgerD7tUB7dwgZE9g3CAherlNh5+gRnPTQSDfk3ffOHPyTtSiyXZ3yZsbv77/Ee9Q/CpE8//3Lafcsbs3///3/5X1v07DDTU/g8IgcFTfdfLP5ntRZzsOSeqq+jfKGByl0haUvrEX+N2jVrr8p6Nadl+37Y45mpurbyjtTmX/b/lobfT/r6VlP12Zdv//Z7/86XrbbbZ/M9nY2BiYGEAAoUPIGPrf21eO4VnW6bfhZWNuhYb1U+zryg7Fehx7q39xhW2NsWa4pemTLt0c0Nu51Mea7ca47z/FhP/3/hn9u385/wmhqQmoGFAk0DmnPvPr/kniGm7splA54KphhPPPvmjLNR04s3P85O/Fj8RmbjGYqHhpqUFX7jrjZj38zA0JDg1cDAwMHH8/3/7//6NJTe9ktmmLjTxKJjhJez8p9HXq8ai1TjZsNPlcKECawMjAwNjAwNDB8OH//a//69kcd0ceMJF2kGFpUdReGa6YtrBfOkGTgYlBqYH/89vjJkUacBxg4HJTKSH4diSpjkmDEAZhpbZe1U2MLA4MHApMjC5cDBM4OhkUFIz4mFwAAWGAQODwALGDnDAQAEbAwDtxKaiPAIAAA==")
]

def verify_case(case):
    a,b,nv,ne,nu,na,mask=case
    A,B=Q(a),Q(b)
    n,EQ,rhs,UB,upper=build(A,B,Q(1,2),4)
    assert (n,len(EQ),len(UB))==(nv,ne,nu)
    bits=gzip.decompress(base64.b64decode(mask))
    assert len(bits)==(nu+7)//8
    active=[i for i in range(nu) if bits[i//8] & (1<<(i%8))]
    assert len(active)==na
    q=lambda x: QQ(x.numerator,x.denominator)
    rows=EQ+[UB[i] for i in active]
    right=rhs+[upper[i] for i in active]
    M=DomainMatrix({i:{**{j:q(v) for j,v in row.items() if v},
                   **({nv:q(r)} if r else {})}
                    for i,(row,r) in enumerate(zip(rows,right))},
                    (len(rows),nv+1),QQ)
    rr,piv=M.rref(method="GJ")
    assert tuple(piv)==tuple(range(nv))
    dd=rr.to_dod()
    vals=[]
    for i in range(nv):
        assert set(dd[i])<= {i,nv} and dd[i][i]==1
        x=dd[i].get(nv,QQ.zero)
        vals.append(Q(int(x.numerator),int(x.denominator)))
    assert all(sum(a*vals[j] for j,a in row.items())==r
               for row,r in zip(EQ,rhs))
    assert all(sum(a*vals[j] for j,a in row.items())<=r
               for row,r in zip(UB,upper))
    print("PASS",A,B,nv,"coefficients;",ne,"Bernstein equalities;",
          nu,"Bernstein inequalities")

if __name__=="__main__":
    for case in CASES:verify_case(case)
