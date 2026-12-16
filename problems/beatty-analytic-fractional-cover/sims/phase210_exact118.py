#!/usr/bin/env python3
"""Exact certificate for the 210-phase offset law (Agent 118).
No LP solver, third-party packages, or floating point operations are used.
All exhaustive branches and all linear certificates are checked below.
"""
from fractions import Fraction as F
from itertools import product

N, M = 210, 105
PS = (2, 3, 5, 7)
ROWS = [(p, i) for p in (3, 5, 7) for i in range(M // p)]
S0 = [M + 2*j for j in range(M)]

# If 0 <= U <= 1 and C >= 91, S_j = S0_j + U + N k_j.
# These are necessary (conservative) lift and capacity bounds.
K = [[k for k in (-1, 0, 1)
      if 91 <= s + 1 + N*k and s + N*k <= 2*N - 91] for s in S0]


def choices(i, d, ks, caps):
    """All possible integral line totals divided by M."""
    k = sum(v for j, v in ks.items() if j % d == i)
    cap = sum(v for j, v in caps.items() if j % d == i)
    return [z for z in range(-(cap//M), cap//M+1)
            if (z - (2*(i % 2)-1) + 2*k) % 4 == 0]


def local_configs(a):
    J = list(range(a, M, 7))
    rs = sorted({j % 35 for j in J})
    cs = sorted({j % 21 for j in J})
    cuts = []
    for rb in range(1 << len(rs)):
        I = [i for t, i in enumerate(rs) if rb >> t & 1]
        for cb in range(1 << len(cs)):
            H = [i for t, i in enumerate(cs) if cb >> t & 1]
            plus = [j for j in J if j % 35 in I and j % 21 not in H]
            minus = [j for j in J if j % 35 not in I and j % 21 in H]
            cuts.append((I, H, plus, minus))
    out = []
    for vals in product(*(K[j] for j in J)):
        ks = dict(zip(J, vals))
        # S0_j + N k is odd. Over U in [0,1] the tent function
        # min(S-91, 420-91-S) is affine (its only kink is S=210).
        caps = {j: max(min(S0[j]+u+N*ks[j]-91,
                            2*N-91-S0[j]-u-N*ks[j]) for u in (0,1))
                for j in J}
        assert min(caps.values()) >= 0
        for rv in product(*(choices(i, 35, ks, caps) for i in rs)):
            R = dict(zip(rs, (M*v for v in rv)))
            for cv in product(*(choices(i, 21, ks, caps) for i in cs)):
                C = dict(zip(cs, (M*v for v in cv)))
                if sum(rv) != sum(cv):
                    continue
                if any(abs(sum(R[i] for i in I)-sum(C[h] for h in H)) >
                       sum(caps[j] for j in plus+minus)
                       for I,H,plus,minus in cuts):
                    continue
                # Individual bounds obtained by deleting one cell from a cut.
                lo = {j: -caps[j] for j in J}
                hi = caps.copy()
                for I,H,P,Q in cuts:
                    D = sum(R[i] for i in I)-sum(C[h] for h in H)
                    cap = sum(caps[j] for j in P+Q)
                    for j in P:
                        lo[j] = max(lo[j], D-cap+caps[j])
                        hi[j] = min(hi[j], D+cap-caps[j])
                    for j in Q:
                        lo[j] = max(lo[j], -D-cap+caps[j])
                        hi[j] = min(hi[j], -D+cap-caps[j])
                out.append((ks,R,C,caps,lo,hi))
    return out


def global_configs():
    local = [local_configs(a) for a in range(7)]
    assert [len(x) for x in local] == [4,1,1,1,1,1,1]
    result = {}
    for g in product(*(range(len(c)) for c in local)):
        ks,R,C,caps,lo,hi = ({ } for _ in range(6))
        for a,b in enumerate(g):
            for dst,src in zip((ks,R,C,caps,lo,hi),local[a][b]):
                dst.update(src)
        opts = []
        for i in range(15):
            J = range(i,M,15)
            l,h = sum(lo[j] for j in J),sum(hi[j] for j in J)
            opts.append([t for t in choices(i,15,ks,caps) if l<=M*t<=h])
        for t in product(*opts):
            # Both partitions of each mod-5/mod-3 aggregate must agree.
            if any(sum(v for j,v in R.items() if j%5==i)!=M*sum(t[i::5])
                   for i in range(5)):
                continue
            if any(sum(v for j,v in C.items() if j%3==i)!=M*sum(t[i::3])
                   for i in range(3)):
                continue
            result[g[0],t] = (ks, [R[i] for i in range(35)]+[C[i] for i in range(21)]+[M*v for v in t])
    return result

# Each certificate contains a key, denominator D, signed equality weights,
# and nonnegative inequality weights. The inequality row numbers are 4*j+k,
# with k=0,1,2,3 denoting (+z,-U),(-z,-U),(+z,+U),(-z,+U),
# all with coefficient +1 of C. They have RHS S0+Nk or 420-S0-Nk.
CERTS = [
    ((1,(-1,-1,1,-1,-3,-1,1,3,-1,3,1,-1,-3,-1,1)),21,
     [(1,1),(9,-1),(16,1),(19,-1),(31,1),(34,-1),(47,1),(60,1),(62,-1)],
     [(i,1) for i in (7,19,26,36,49,65,84,125,133,176,197,259,278,287,303,326,347,358,379,405,416)], (21,1,1870)),
    ((1,(-1,-1,1,-1,1,-1,1,-1,-1,-1,1,-1,1,-1,1)),2,
     [],[(30,1),(31,1)],(2,2,182)),
    ((2,(1,-1,1,-1,1,-1,1,1,1,-1,1,-1,1,-1,1)),10,
     [(2,1),(4,-1),(5,1),(8,-1),(12,1),(13,-1),(14,-1),(16,1),(24,-1),(26,1),(28,-1),(29,-1),(30,1),(33,1),(34,-1),(36,1),(37,-1),(39,1),(40,-1),(42,1),(44,-1),(45,1),(47,-1),(48,1),(57,-1),(59,1),(63,-1),(65,1),(66,-1),(70,1)],
     [(i,1) for i in (15,32,73,92,133,295,334,355,392,413)],(10,-2,912)),
    ((2,(1,-1,1,3,1,-1,-3,1,-3,-1,1,3,1,-1,1)),42,
     [(0,1),(4,-2),(5,2),(6,-1),(9,1),(10,2),(11,-2),(13,-1),(14,1),(16,1),(18,-1),(20,1),(22,-1),(24,1),(26,1),(27,-1),(30,1),(32,-2),(33,1),(34,-1),(36,1),(37,-1),(39,2),(40,-1),(41,1),(44,-1),(48,1),(49,-1),(50,1),(52,-1),(53,2),(56,-2),(58,1),(59,-1),(60,-1),(64,1),(66,-2)],
     [(i,2 if i in (44,120,298,374) else 1) for i in (2,7,14,18,23,33,44,60,65,76,81,97,120,128,136,145,164,173,192,226,247,254,275,282,290,298,323,339,342,355,358,374,387,397,400,404,413,416)],(42,0,3742)),
]


def verify_upper():
    configs = global_configs()
    assert set(configs) == {cert[0] for cert in CERTS}
    for key,D,eq,ineq,expected in CERTS:
        ks,rhs = configs[key]
        coeff = [0]*M
        u = c = bound = 0
        for i,a in eq:
            p,j = ROWS[i]
            for k in range(j,M,M//p): coeff[k] += a
            bound += a*rhs[i]
        for i,a in ineq:
            assert a >= 0
            j,k = divmod(i,4)
            coeff[j] += a*(1 if k%2==0 else -1)
            u += a*(-1 if k<2 else 1)
            c += a
            s = S0[j]+N*ks[j]
            bound += a*(s if k<2 else 2*N-s)
        assert coeff == [0]*M
        assert c == D and (c,u,bound) == expected, (key,(c,u,bound),expected)
        print('upper certificate',key[0],c,'C +',u,'U <=',bound)
    print('All four necessary global branches covered.')

# Endpoint coordinate numerators, with denominators 2,8,10 respectively.
A = [
    329,323,309,329,329,329,329,140,149,155,113,109,91,160,109,
    91,91,148,91,91,91,91,92,91,91,104,91,99,231,235,
    239,243,211,251,255,168,160,144,162,160,116,156,245,256,273,
    224,222,259,277,228,212,214,306,218,226,222,269,281,276,230,
    303,298,287,196,202,208,214,168,226,232,329,329,329,329,329,
    287,329,189,193,206,201,205,262,213,217,221,225,262,233,243,
    241,290,303,301,257,319,329,312,91,95,99,103,91,111,115,
    301,311,329,313,317,321,325,98,93,91,137,145,167,102,157,
    179,183,130,191,195,199,203,206,211,215,206,223,219,91,91,
    91,91,127,91,91,182,194,214,200,206,254,218,133,126,113,
    166,172,139,125,178,198,200,112,204,200,208,165,157,166,216,
    147,156,171,266,264,262,260,310,256,254,161,165,169,173,177,
    223,185,329,329,320,329,329,276,329,329,329,329,296,329,323,
    329,284,275,281,329,271,265,286,91,91,91,91,107,91,91,
]
B = [
    1315,1303,1239,1315,1315,1287,1315,559,605,621,457,539,365,631,365,
    365,365,589,365,365,365,365,465,365,365,377,389,389,925,867,
    957,973,989,1005,1021,669,649,577,645,637,427,621,981,1035,1089,
    903,993,1097,1101,843,851,859,1217,875,899,891,1147,1135,1101,923,
    1211,1215,1147,785,735,833,857,817,905,929,1315,1315,1315,1315,1315,
    1141,1315,759,775,821,807,823,1109,855,871,887,903,1045,935,967,
    967,1231,1127,1201,1031,1315,1315,1255,365,381,397,413,365,445,461,
    1207,1235,1315,1255,1271,1315,1303,395,365,365,545,479,669,419,701,
    717,733,525,765,781,797,813,729,845,861,865,869,885,365,439,
    365,365,365,365,365,733,769,857,805,829,1055,877,533,495,457,
    659,585,497,509,783,791,799,457,815,807,831,591,619,669,863,
    591,603,687,1065,1131,1049,1041,1097,1025,1017,647,663,679,695,711,
    901,743,1315,1315,1285,1315,1315,1045,1315,1315,1315,1315,1189,1315,1299,
    1315,1067,1187,1129,1315,1047,1063,1139,365,365,365,365,429,365,365,
]
D = [
    1643,1643,1557,1643,1643,1643,1643,701,763,783,587,655,457,785,457,
    457,457,731,457,457,457,457,621,457,457,501,457,481,1163,1071,
    1203,1223,1199,1263,1283,831,821,725,801,791,559,771,1233,1305,1359,
    1149,1227,1313,1377,1059,1069,1079,1507,1099,1129,1119,1433,1433,1371,1159,
    1519,1485,1433,991,909,1051,1081,981,1141,1171,1643,1643,1643,1643,1643,
    1421,1643,957,977,1021,1017,1037,1331,1077,1097,1117,1137,1301,1177,1217,
    1217,1541,1387,1499,1297,1623,1643,1577,463,483,503,523,457,563,583,
    1517,1537,1643,1577,1597,1617,1637,499,457,457,673,625,843,535,883,
    903,923,669,963,983,1003,1023,879,1063,1083,1059,1123,1119,457,569,
    457,457,501,457,457,929,959,1075,1019,1049,1301,1109,667,615,581,
    811,753,687,643,981,991,1001,593,1021,1011,1041,747,767,849,1081,
    741,795,867,1329,1431,1309,1299,1419,1279,1269,817,837,857,877,897,
    1139,937,1643,1643,1619,1643,1643,1369,1643,1643,1643,1643,1499,1643,1623,
    1643,1339,1513,1421,1643,1337,1337,1423,457,457,457,457,543,457,457,
]


def verify_lower():
    lifts = None
    for a,d,u,c in [(A,2,F(0),F(91,2)),(B,8,F(1,8),F(365,8)),(D,10,F(1,2),F(457,10))]:
        w = [F(v,d) for v in a]
        assert len(w) == N and min(w) >= c and max(w) <= N-c
        ks = []
        for p in PS:
            for j in range(N//p):
                k = (sum(w[j::(N//p)])-p*(j+u)-F(N*(p-1),2))/N
                assert k.denominator == 1
                ks.append(int(k))
        if lifts is None: lifts = ks
        assert ks == lifts # allows interpolation along both intervals
        print('lower endpoint',u,c,'all',len(ks),'cycle sums and bounds exact')
    print('All endpoint lifts agree.')


if __name__ == '__main__':
    verify_upper()
    verify_lower()
    print('PASS: exact C210(u) = 91/2 + min(d, (1+2*d)/10), d=dist(u,Z).')
