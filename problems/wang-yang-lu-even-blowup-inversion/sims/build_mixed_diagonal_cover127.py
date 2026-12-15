#!/usr/bin/env python3
"""Patch pinned A142 solver with mixed diagonal unary support covers (A127)."""
import argparse
import hashlib
from pathlib import Path

PIN = '65680de80f6d4e45f6b7608cbfd55a8e4439d08c'

NEW = r'''
 // A127: for W=span(L supported on S,w), test every allowed diagonal
 // modification of the inverse form by reducing modulo the coordinate
 // rank-one outer-product span. Only support sizes 2d or 2d+1 matter here.
 void prepDiag(){
   U lvec[16]={};for(int c=1;c<16;c++)lvec[c]=lvec[c&(c-1)]^z[__builtin_ctz(c)];
   vector<vector<unsigned char>> a(16,vector<unsigned char>(sz));
   for(int l=1;l<16;l++){
     for(int q:du[l])a[l][q]=3;
     for(int q:dz[l])a[l][q]|=1;
   }
   int old[3]={};for(int l=1;l<16;l++)for(int q=0;q<sz;q++)if(a[l][q])old[a[l][q]==3?2:a[l][q]-1]++;
   vector<int> last(sz,-1);
   for(U S=0;S<(1u<<n);S++){
     int h=__builtin_popcount(S);if(h>9||h==0)continue;
     Basis cb;int coeff[4]={};
     for(int c=1;c<16;c++)if(!(lvec[c]&~S)&&cb.solve(c)<0){coeff[cb.r]=c;cb.add(c,0);}
     int d=cb.r,m=d+1;
     if(h>2*d+1)continue;assert(h>=2*d);
     // Symmetric matrix upper triangles, indexed row-major.
     int ix[5][5]={},nb=0;for(int i=0;i<m;i++)for(int j=i;j<m;j++)ix[i][j]=nb++;
     U outer[32]={};
     for(int x=0;x<(1<<m);x++)for(int i=0;i<m;i++)for(int j=i;j<m;j++)
       if((x>>i&1)&&(x>>j&1))outer[x]|=1u<<ix[i][j];
     int row[17]={};for(int i=0;i<n;i++)for(int j=0;j<d;j++)if(lvec[coeff[j]]>>i&1)row[i]|=1<<j;
     U cross[16]={};for(int l=1;l<16;l++)for(int j=0;j<d;j++)if(__builtin_parity(l&coeff[j]))cross[l]|=1u<<ix[j][d];
     U normbit=1u<<ix[d][d];
     for(U w=S;;w=(w-1)&S){
       int q=qmap[w];
       if(q&&last[q]!=(int)S){
         last[q]=S;Basis feat;
         for(U t=S;t;t&=t-1){int i=__builtin_ctz(t);feat.add(outer[row[i]|((w>>i&1)<<d)],0);}
         // h=2d: rank <= 1 suffices, symmetric rank-one matrices are vv^T.
         // h=2d+1: require rank zero. Include zero in both cases.
         U red[32]={};int nr=(h==2*d)?(1<<m):1;
         for(int i=0;i<nr;i++)red[i]=feat.reduce(outer[i]);
         for(int l=1;l<16;l++)if(a[l][q]!=3){
           for(int b=0;b<2;b++)if(!(a[l][q]>>b&1)){
             U g=feat.reduce(cross[l]^(b?normbit:0));
             for(int i=0;i<nr;i++)if(red[i]==g){a[l][q]|=1<<b;break;}
           }
         }
       }
       if(!w)break;
     }
   }
   int now[3]={};for(int l=1;l<16;l++){
     du[l].clear();dz[l].clear();
     for(int q=0;q<sz;q++){
       if(a[l][q]==3){du[l].push_back(q);now[2]++;}
       else if(a[l][q]==1){dz[l].push_back(q);now[0]++;}
       else if(a[l][q]==2){do1[l].push_back(q);now[1]++;}
     }
   }
   cerr<<"mixed-diagonal base="<<old[2]<<","<<old[0]<<","<<old[1]
       <<" enhanced="<<now[2]<<","<<now[0]<<","<<now[1]<<"\n";
 }
'''

def gitsha(data):
    return hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()

def replace1(s, old, new):
    if s.count(old)!=1: raise ValueError(f'expected unique anchor: {old[:80]}')
    return s.replace(old,new,1)

def patch(data):
    assert gitsha(data)==PIN, f'base blob mismatch: {gitsha(data)}'
    s=data.decode()
    s=replace1(s,'vector<int> du[16],dz[16];','vector<int> du[16],dz[16],do1[16];')
    s=replace1(s,'must=f;prepDel();}','must=f;prepDel();prepDiag();}')
    s=replace1(s,' bool add(int l,int x)',NEW+' bool add(int l,int x)')
    # dz means norm 0 forbidden, do1 norm 1 forbidden. The base must bits
    # 1 and 2 prohibit dg=1 and dg=0, respectively. Account for order shift.
    old='for(int w:dz[l])if(require(l,x[l]^w,1<<(norm[l]^1)))return true;}'
    s=replace1(s,old,old[:-1]+'for(int w:do1[l])if(require(l,x[l]^w,1<<norm[l]))return true;}')
    return s

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('base',type=Path);p.add_argument('output',type=Path)
    a=p.parse_args();a.output.write_text(patch(a.base.read_bytes()))
