#!/usr/bin/env python3
"""Reconstruct exact residual from checked A79, A105, A107 exclusions."""
from geometry107 import *
from pathlib import Path
import base64,zlib,csv,json,argparse

def read_b64(p,digest):
    s=zlib.decompress(base64.b64decode(p.read_text().strip(),validate=True))
    assert hashlib.sha256(s).hexdigest()==digest,p
    return s

def main():
    p=argparse.ArgumentParser();p.add_argument('--im-results',type=Path,default=Path(__file__).resolve().parent.parent/'im-results');a=p.parse_args();base=a.im_results
    vs,A,C,bad,stab=census();np.savez('anchor.npz',vs=vs,A=A,C=C,bad=bad,stab=stab)
    N=len(A);ix={v:i for i,v in enumerate(vs)};allbits=(1<<N)-1
    B={(v,c):int.from_bytes(np.packbits(A[:,ix[v]]==c,bitorder='little').tobytes(),'little') for v in vs for c in range(3)}
    def cover(words):
        cov=0
        for w in set(words):
            assert len(w)==100 and set(w)<=set('-012');vals=[(v,int(c)) for v,c in enumerate(w) if c!='-'];assert all(v in ix for v,c in vals)
            for g in stab:
                for q in COL:
                    hits=allbits
                    for v,c in vals:hits&=B[g[v],q[c]]
                    cov|=hits
        return np.unpackbits(np.frombuffer(cov.to_bytes((N+7)//8,'little'),dtype=np.uint8),bitorder='little')[:N].astype(bool)
    oldwords=[]
    for name,digest in [('greedy300.b64','11013b7d8ec7e15156891a6b03fdfd40c629e905dc8a9c410440cc228d1b2f59'),('min300.b64','1960a87f653cdde6479059a44c5e2132203a08ad0935bdc6bfdbfdb0c0a994f8')]:
        oldwords+=read_b64(base/'mask20-cores79'/name,digest).decode().splitlines()
    old=cover(oldwords);assert int((old&~bad).sum())==32463
    prior=np.zeros(N,bool)
    receipts={int(r['b']):r for r in csv.DictReader(open(base/'mask20-selected-receipts105.csv'))}
    for i,digest in [(7,'8e7ddb210690a3b98a01b03918022bae3fba66d1975c6fd10f9116a989724ded'),(14,'341f38e07beb24df862936c3f6a702574582c6f605a5e28954d9cbf48fdb2b9b'),(21,'17958ea87ee0a35d37c5adf3c50b4d1dc26aa1cba441862ba54322bb5cf97eb3')]:
        raw=read_b64(base/'mask20-unknown69'/f'{i}-{i+7}.b64',digest);assert len(raw)==4375
        prior[5000*i:5000*(i+7)]=np.unpackbits(np.frombuffer(raw,dtype=np.uint8),bitorder='little')
        for b in range(i,i+7):
            ids=[j for j in range(5000*b,5000*(b+1)) if prior[j]]
            h=hashlib.sha256(''.join(f'{j} {word(vs,A[j])}\n' for j in ids).encode()).hexdigest()
            assert len(ids)==int(receipts[b]['count']) and h==receipts[b]['word_sha256'],b
    assert prior.sum()==20622 and not(prior&bad).any() and int((old&prior).sum())==12
    newwords=read_b64(base/'mask20-cores107/batch1.b64','948be060e8b1bd2156be7fca50859ee8c1fff452b0bdc946513b56fb0fe426c7').decode().splitlines()
    assert len(newwords)==190;new=cover(newwords);assert int((new&~bad).sum())==1319
    gain=new&~(bad|old|prior);assert gain.sum()==722
    assert hashlib.sha256(np.sort(C[gain]).astype('<u8').tobytes()).hexdigest()=='763dd306170da9d277bad2b885dbe05118603c4c6c381b3a81d7c3cc84b102e2'
    residual=~(bad|old|prior|new);assert residual.sum()==43880
    ids=np.flatnonzero(residual)
    marks=[TV[2],TV[4]];wi=sorted({v for m in marks for s in VS[m] for v in SV[s][1:4] if v!=m});we=sorted(set(vs)-set(wi)-set(marks));I=A[:,[ix[v] for v in wi]];W=np.array([3**i for i in range(len(wi)-1,-1,-1)],dtype=np.uint64);C1=I@W
    for g in stab:
        for q in COL:C1=np.minimum(C1,np.array(q,dtype=np.uint8)[A[:,[ix[g[v]] for v in wi]]]@W)
    assert len(np.unique(C1))==56;np.savez('interior.npz',wi=wi,we=we,marks=marks,I=I,C1=C1)
    def output(path,ii):Path(path).write_text(''.join(f'{j} {word(vs,A[j])}\n' for j in ii))
    output('remainingafter1.words',ids)
    skip=set()
    for name,spec in json.loads((base/'mask20-cores107/seed-slices.json').read_text()).items():
        raw=zlib.decompress(base64.b64decode(spec['b64'],validate=True));assert hashlib.sha256(raw).hexdigest()==spec['sha256']
        ii=list(map(int,raw.splitlines()));assert len(ii)==spec['count'] and ii==sorted(set(ii)) and not(skip&set(ii))
        assert all(residual[j] and C1[j]==spec['orbit'] for j in ii)
        output(name+'.words',ii);skip.update(ii)
    assert len(skip)==595
    output('todo.words',[j for j in ids if j not in skip]);assert len(ids)-len(skip)==43285
    print('FRONTIER',len(ids),'seed slices',len(skip),'todo',len(ids)-len(skip),'56 interior orbits',flush=True)
if __name__=='__main__':main()
