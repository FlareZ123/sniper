"""Exact order-16 extension of codimension_three_seventeen_agent23.py.
Standard library only. Fixed integer dual multipliers are stored in the
adjacent dual16_agent23.txt; no numerical optimization at replay time.
"""
from codimension_three_seventeen_agent23 import *
from itertools import combinations
from pathlib import Path
import json,base64,zlib
n=16
y=F(1,3)


def configs(stars, tw, h, I):
    lower = []
    sinks = []
    pairs = []
    starverts = []
    isoverts = []
    twverts = []
    p = 0
    for l in stars:
        inds = tuple(range(p, p + l + 1))
        starverts.append(inds)
        sinks.append(p)
        pairs.extend(((p, j) for j in inds[1:]))
        p += l + 1
    for _ in range(I):
        sinks.append(p)
        isoverts.append(p)
        p += 1
    for _ in range(tw):
        pairs.append((p, p + 1))
        twverts.append(p)
        p += 2
    pairs.extend(combinations(sinks, 2))
    opts = {1: [tuple(x) for x in pairs], 2: [(x,) for x in sinks], 3: [()]}
    for g in range(1, h + 1):
        for groups in partitions(h, g, 3):
            if groups[-1] == 0:
                continue
            seen = set()
            for reqs in product(*(opts[a] for a in groups)):
                if any((groups[j] == groups[j + 1] and reqs[j] > reqs[j + 1] for j in range(len(groups) - 1))):
                    continue
                labels = [0] * p
                for j, r in enumerate(reqs):
                    for v in r:
                        labels[v] |= 1 << j
                star_sig = tuple(sorted(((len(v) - 1, labels[v[0]], tuple(sorted((labels[k] for k in v[1:])))) for v in starverts), reverse=True))
                iso_sig = tuple(sorted((labels[k] for k in isoverts)))
                tw_sig = tuple(sorted((labels[k] for k in twverts)))
                sig = (star_sig, tw_sig, iso_sig)
                if sig in seen:
                    continue
                seen.add(sig)
                yield (groups, sig)

@lru_cache(None)
def req(sig, mask):
    ss, ts, ii = sig
    sr = tuple(((bool(c & mask), sum((bool(x & mask) for x in ls))) for _, c, ls in ss))
    return (sr, sum((bool(x & mask) for x in ts)), sum((bool(x & mask) for x in ii)))

@lru_cache(None)
def corners(groups, sig):
    ss, ts, ii = sig
    out = []
    for G in range(1 << len(groups)):
        sr, tr, ir = req(sig, G)
        for ds in product(*(range(0 if c else -1, l + 1) if r == 0 else range(r, l + 1) for (l, _, _), (c, r) in zip(ss, sr))):
            for t in range(tr, len(ts) + 1):
                for i in range(ir, len(ii) + 1):
                    out.append((G, ds, t, i))
    return tuple(out)

@lru_cache(None)
def wt_lower(ds, t, i, sr, tr, ir):
    w = (1 + y) ** (i - ir) * y ** ir * (1 + y * y) ** (t - tr) * y ** (2 * tr)
    for l, (c, r) in zip(ds, sr):
        if l < 0:
            continue
        w *= y ** (r + 1) * (1 + y) ** (l - r) if c else 1 + y * (1 + y) ** l
    return w

def high_score(groups, sig, G, ds, t, i):
    h = sum((g for j, g in enumerate(groups) if G >> j & 1))
    rho = F(h, 4)
    if not h:
        return 0
    pos = F(0)
    mask = G
    while mask:
        g = sum((v for j, v in enumerate(groups) if mask >> j & 1))
        if g > rho:
            pos += y ** g * (g - rho) * wt_lower(ds, t, i, *req(sig, mask))
        mask = mask - 1 & G
    s = sum((l >= 0 for l in ds)) + i
    ell = sum((max(0, l) for l in ds))
    neg = rho * (1 + s * y + (ell + t) * y * y) + sum((max(0, rho - g) * y ** 3 for j, g in enumerate(groups) if G >> j & 1))
    return pos - neg

def high_check(groups, sig):
    for G, ds, t, i in corners(groups, sig):
        if high_score(groups, sig, G, ds, t, i) > 0:
            return False
    return True

@lru_cache(None)
def actual_options(ds, t, i, groups, sig, G, leaf, center, twcoef, hcoef, iso):
    out = {}
    mask = G
    while True:
        sr, tr, ir = req(sig, mask)
        g = sum((v for j, v in enumerate(groups) if mask >> j & 1))
        gc = mask.bit_count()
        arr = {(g + ir, gc, g * hcoef + ir * iso, 0): 1}
        for l, (c, r) in zip(ds, sr):
            if l < 0:
                continue
            opts = []
            if not c:
                opts.append((0, 0, 0, 0, 1))
            for j in range(l - r + 1):
                k = r + j
                extra = int(not c or j > 0)
                ng = j if j else int(not c)
                status = 0 if not extra else 1 if k <= 1 and (not c) else 2
                opts.append((k + 1, ng, k * leaf + center, status, comb(l - r, j)))
            arr = merge(arr, opts)
        if t:
            arr = merge(arr, [(2 * (tr + j), j, 2 * (tr + j) * twcoef, min(2, j), comb(t - tr, j)) for j in range(t - tr + 1)])
        for (r, ng, w, status), v in arr.items():
            mandatory = (2 if status == 0 else 1 if status == 1 else 0) if gc == 0 else 1 if gc == 1 and status == 0 else 0
            key = (r, ng, w, mandatory, i - ir)
            out[key] = out.get(key, 0) + v
        if not mask:
            break
        mask = mask - 1 & G
    return tuple(((*key, v) for key, v in out.items()))

def actual_score(groups, sig, G, ds, t, i, W):
    leaf, center, twcoef, hcoef, iso = W
    total = leaf * sum((max(0, l) for l in ds)) + center * sum((l >= 0 for l in ds)) + 2 * t * twcoef + sum((v for j, v in enumerate(groups) if G >> j & 1)) * hcoef + i * iso
    if not total:
        return 0
    return sum((v * envelope(n, u, r, 3 - g, n * w - 4 * total, n * iso, mandatory) for r, g, w, mandatory, u, v in actual_options(ds, t, i, groups, sig, G, *W)))

def actual_check(groups, sig, W):
    for G, ds, t, i in sorted(corners(groups, sig), key=lambda t: sum((max(0, l + 1) for l in t[1])) + 2 * t[2] + t[3] + sum((g for j, g in enumerate(groups) if t[0] >> j & 1)), reverse=True):
        v = actual_score(groups, sig, G, ds, t, i, W)
        if v > 0:
            return False
    return True

@lru_cache(None)
def giant_system(groups, sig):
    _, cl, ls = sig[0][0]
    marks = tuple((x for x in ls if x))
    free = 12 - len(marks)
    isolabel = sig[2][0]
    r = len(marks)
    bits = r + 2 + len(groups)
    K = [1] + [1 | 1 << j for j in range(1, r + 1)] + [1 << r + 1]
    sizes = [1] * (r + 2) + list(groups)
    for j, g in enumerate(groups):
        k = 1 << r + 2 + j | (1 if cl >> j & 1 else 0)
        for i, mask in enumerate(marks):
            if mask >> j & 1:
                k |= 1 << i + 1
        if isolabel >> j & 1:
            k |= 1 << r + 1
        K.append(k)
    allowed = []
    for S in range(1 << bits):
        if any((S >> j & 1 and S & K[j] != K[j] for j in range(bits))):
            continue
        g = sum((bool(S >> j & 1) and (not any((k != j and S >> k & 1 and K[k] >> j & 1 for k in range(bits)))) for j in range(bits)))
        if S & 1 and (not any((S >> k & 1 and K[k] & 1 for k in range(1, bits)))):
            h = 3 - (g - 1) if g <= 3 else -1
        else:
            h = 3 - g
        mandatory = 2 if S == 1 else 1 if S in K or S == 0 else 0
        allowed.append((S, g, h, mandatory, sum((sizes[j] for j in range(bits) if S >> j & 1))))
    return (free, r, bits, K, sizes, tuple(allowed))

@lru_cache(None)
def giant_score(groups, sig, A, l, W):
    free, r, bits, K, sizes, allowed = giant_system(groups, sig)
    wl, wc, wm, wi, wh = W
    weights = [wc] + [wm] * r + [wi] + [wh * g for g in groups]
    total = wl * l + sum((weights[j] for j in range(bits) if A >> j & 1))
    if not total:
        return 0
    out = 0
    for S, g, h, mandatory, rank in allowed:
        if S & A != S:
            continue
        Wsel = sum((weights[j] for j in range(bits) if S >> j & 1))
        u = l if S & 1 else 0
        out += envelope(n, u, rank, h, n * Wsel - 4 * total, n * wl, mandatory)
    return out

def giant_check(groups, sig, W):
    free, r, bits, K, sizes, allowed = giant_system(groups, sig)
    for A, g, h, mandatory, rank in sorted(allowed, key=lambda x: x[4], reverse=True):
        for l in range(free if A & 1 else 0, -1, -1):
            v = giant_score(groups, sig, A, l, W)
            if v > 0:
                return (False, (A, l, float(v / powers(n)[0])))
    return (True, None)

def system(n, stars, tw=0, I=None):
    bits = sum(stars) + len(stars) + 2 * tw
    if I is None:
        I = n - bits
    m = bits + I
    K = []
    off = 0
    for l in stars:
        K.append(1 << off)
        for j in range(1, l + 1):
            K.append(1 << off | 1 << off + j)
        off += l + 1
    for j in range(tw):
        K += [3 << off] * 2
        off += 2
    masks = 1 << bits
    P = I + 1
    N = masks * P

    def idx(s, t):
        return s * P + t
    allowed = [all((not s >> j & 1 or s & K[j] == K[j] for j in range(bits))) for s in range(masks)]
    bounds = []
    for s in range(masks):
        for t in range(P):
            upper = comb(I, t)
            lo = 0
            if not allowed[s]:
                lo = upper
            if s == 0 and t <= 1 or (s in K and t == 0):
                upper = 0
            bounds.append((lo, upper))
    rows = []
    rhs = []
    for s in range(masks):
        if not allowed[s]:
            continue
        js = [j for j in range(bits) if not s >> j & 1 and allowed[s | 1 << j]]
        for t in range(P):
            for subset in range(1 << len(js)):
                J = [j for k, j in enumerate(js) if subset >> k & 1]
                row = {idx(s, t): I - t - 1 + len(J)}
                if t < I:
                    row[idx(s, t + 1)] = -(t + 1)
                for j in J:
                    row[idx(s | 1 << j, t)] = -1
                rows.append(row)
                rhs.append(0)
    return (m, bits, I, rows, rhs, bounds)

# Explicit dual certificates for the coupled missing-cylinder rank constraints.
def dual_check():
    cert=json.loads(zlib.decompress(base64.b64decode(Path(__file__).with_name('dual16_agent23.txt').read_text())))
    Q=10**9; p=powers(n); seen=set(); smallest=None
    for kind,ss,I,virt,dual in cert:
        stars=tuple(ss); key=(kind,stars,I,virt); assert key not in seen; seen.add(key)
        m,bits,I,rows,rhs,bounds=system(n,stars,0,I)
        if kind==1:
            assert stars==(1,) and virt in (0,1)
            weights=[0,20,6]; virtual={1} if virt else set()
        else:
            assert kind==2 and not virt
            weights=[1]*(bits+1); virtual=set()
        total=sum(weights[j] for j in range(bits) if j not in virtual)+I*weights[-1]
        vtotal=sum(weights[j] for j in virtual)
        c=[];const=0
        for S in range(1<<bits):
            gen=0;off=0
            for l in stars:
                leaves=((S>>off)&((1<<(l+1))-1))>>1
                gen+=max(leaves.bit_count(),(S>>off)&1);off+=l+1
            vs=[j for j in virtual if S>>j&1]
            w=sum(weights[j] for j in range(bits) if j not in virtual and S>>j&1)
            for t in range(I+1):
                g=(n-4)*weights[vs[0]] if vs else n*(w+t*weights[-1])-4*(total+vtotal)
                z=p[S.bit_count()+t]*g
                if z<0 and gen+t>3:
                    const+=comb(I,t)*z;z=0
                c.append(Q*z)
        used=set()
        for j,v in dual:
            assert 0<=j<len(rows) and j not in used and isinstance(v,int) and v<=0
            used.add(j); assert rhs[j]==0
            for k,a in rows[j].items():c[k]-=v*p[0]*a
        assert all(lo<=hi for lo,hi in bounds)
        lower=Q*const+sum(v*(lo if v>=0 else hi) for v,(lo,hi) in zip(c,bounds))
        assert lower>=0,(key,F(lower,Q*p[0]))
        v=F(lower,Q*p[0]);smallest=v if smallest is None else min(smallest,v)
    expected={(1,(1,),I,v) for I in range(15) for v in (0,1)}
    expected|={(2,rs,I,0) for rs in reduced((1,1)) if sum(rs) for I in range(13)}
    assert seen==expected
    print('coupled duals',len(seen),'minimum floor',smallest.numerator//smallest.denominator,flush=True)

SMALL16={(): (15,15),(2,):(5,15),(2,1):(5,10),(3,):(2,10),(3,1):(5,12),
 (4,):(2,9),(4,1):(1,6),(4,1,1):(2,5),(4,2):(2,5),
 (5,):(1,11),(5,1):(2,8),(5,1,1):(2,5),(5,2):(2,5),
 (6,):(1,14),(6,1):(2,10),(6,1,1):(2,5),(6,2):(2,5),
 (7,):(0,13),(7,1):(2,12),(7,1,1):(2,5),(7,2):(2,5)}
L=(8,8,10,13,13)
# A fixed finite list of candidate directions, each tested at ALL corners.
# The list was found in the discovery phase; replay does not trust a solver.
DIRS=sorted(set([
 (20,0,20,0,0),(20,0,20,20,0),(20,2,20,0,5),(20,1,20,0,6),
 (20,2,20,0,8),(20,5,20,0,12),(20,3,20,0,5),(20,11,20,0,11),
 (20,5,20,20,9),(20,9,20,20,14),(20,5,20,20,15),(20,0,20,0,13),
 (20,2,20,20,5),(20,4,20,10,14),(20,6,20,20,16),(20,0,20,20,12),
 (20,0,20,20,6),(20,1,20,20,5),
]+[(20, 0, 20, 0, 0), (20, 4, 20, 10, 14), (20, 6, 20, 20, 12), (20, 6, 20, 20, 16), (20, 7, 20, 20, 11), (20, 9, 20, 20, 14)]))

def check_small16():
    count,bad,_=small_check(n,7,9,20)
    full=set()
    for stars,tw,h in fullpatterns(n,7):
        if any(extends(stars,tw,h,small,st,0) for small,st,_ in bad):
            full.add((tuple(x for x in stars if x),tw,stars.count(0)))
    ct=0
    for stars,tw,I in sorted(full):
        if stars in ((1,),(1,1)):
            assert not tw;continue
        c,i=(2,5) if tw and stars else SMALL16[stars]
        ok,x,a=special_check(n,stars,tw,0,I,20,c,20,0,i)
        assert ok,(stars,tw,I,x);ct+=a
    print('max2',count,len(bad),len(full),ct,flush=True)


def check_high16():
    count,ex=max_closure_three(n);tested=large=bad=0;full=set()
    for s,ell,b,c1,c2,c3,_ in ex:
        m=c1+2*c2+3*c3;active=s+ell+2*b+m;hmax=m+n-active;cap=L[hmax]-1
        for stars in partitions(ell,s,ell or 1):
            if max(stars,default=0)>cap:large+=1;continue
            tested+=1
            if max3_score(n,stars,b,c1,c2,c3)<=0:continue
            bad+=1
            for fs,ft,fh in fullpatterns(n,cap,hmax):
                if fh and extends(fs,ft,fh,stars,b,m):full.add((tuple(x for x in fs if x),ft,fh,fs.count(0)))
    abstract=actual=highonly=conditional=giant=0
    for stars,tw,h,I in sorted(full):
        if any(special_check(n,stars,tw,h,I,*W)[0] for W in DIRS):
            abstract+=1
        else:
            for groups,sig in configs(stars,tw,h,I):
                actual+=1
                if high_check(groups,sig):highonly+=1
                elif any(actual_check(groups,sig,W) for W in DIRS):conditional+=1
                else:
                    assert (stars,tw,h,I)==((12,),0,2,1),(stars,tw,h,I,groups,sig)
                    ok,x=giant_check(groups,sig,(20,0,0,0,0));assert ok,(groups,sig,x);giant+=1
                actual_options.cache_clear();envelope.cache_clear();corners.cache_clear();req.cache_clear();wt_lower.cache_clear();giant_score.cache_clear()
        special_score.cache_clear();special_options.cache_clear();envelope.cache_clear()
    print('max3',count,len(ex),tested,large,bad,len(full),'abstract',abstract,'actual',actual,highonly,conditional,giant,flush=True)

def main():
    assert rank_condition(16,2)
    # Closure size >=5 direct. Size 4: proper corners; at full corner either
    # an outside dependency, 12 mandatory lower closures, or a common core.
    a=y**3*(1+y)**12
    assert y**4*(1+y)**11<=1 and a/(1+y)<=1
    assert a*F(13,16)<=1 and a<=1+12*y**3
    assert y**3*(1+y)**11*(2*y*F(1,2)+y*y*F(3,2))<=F(1,2)
    c=0
    for h,l in enumerate(L):
        z,bad=large_check(n,l,h);assert not bad,(h,l,bad[:1]);c+=z
    print('large-star corners',c,flush=True)
    dual_check();check_small16();check_high16()
    print('PASS: sharp n=16 certificate')

if __name__=='__main__':main()

