#!/usr/bin/env python3
"""Exact order-closure flow wrapper for parity certificate discovery/replay."""
import subprocess,struct
import numpy as np

class Oracle:
    def __init__(self,c,A,wd,exe):
        self.V=len(c);self.c=c.astype(np.int64)
        n=np.diff(A.indptr);two=np.flatnonzero(n==2);st=A.indptr[two]
        ok=(np.abs(A.data[st])==1)&(A.data[st]==-A.data[st+1]);rows=two[ok];st=st[ok]
        u=np.where(A.data[st]>0,A.indices[st],A.indices[st+1]);v=np.where(A.data[st]<0,A.indices[st],A.indices[st+1]);arcs=np.stack((u,v),axis=1).astype('<i4')
        mask=np.ones(A.shape[0],bool);mask[rows]=False;self.non=np.flatnonzero(mask)
        self.path=wd/'order-arcs32.bin';self.path.write_bytes(struct.pack('<iq',self.V,len(arcs))+arcs.tobytes())
        self.p=subprocess.Popen([exe,str(self.path)],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
        print('ORDER ORACLE',self.V,'arcs',len(arcs),'base nonorder rows',len(self.non),flush=True)
    def solve(self,b):
        b=np.asarray(b,dtype='<i8');assert b.shape==(self.V,)
        assert sum(abs(int(i)) for i in b)<2**60
        self.p.stdin.write(b.tobytes());self.p.stdin.flush()
        raw=self.p.stdout.read(24+self.V);assert len(raw)==24+self.V
        loss,f,B=struct.unpack_from('<qqq',raw);cut=np.frombuffer(raw,dtype=np.uint8,offset=24).copy()
        assert loss==B-f and loss>=0 and np.all(cut<=1)
        assert sum(int(z) for z in b[cut!=0])==-loss
        return loss,cut
    def close(self):
        self.p.stdin.close();assert self.p.wait()==0
