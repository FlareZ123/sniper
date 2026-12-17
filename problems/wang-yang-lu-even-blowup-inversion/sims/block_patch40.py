#!/usr/bin/env python3
"""Add low-slack block-order cuts to A142 + A24's mixed-coordinate cover.
Only necessary constraints are added. STRIDE=0 disables the patch at runtime;
otherwise process first 8 states, then multiples of STRIDE. EXTRA enables one
zero run/split of a nonzero run, tested only at the first state of each shape.
"""
import sys
from pathlib import Path

BLOCK = r'''
 long long blockAdded=0,blockForms=0,blockStates=0;
 int blockStride=257,blockExtra=1;
 bool blockCuts(P p,const int* shift,const int* norm){
   ++blockStates;
   U lv[16]={};for(int c=1;c<16;c++)lv[c]=lv[c&(c-1)]^z[__builtin_ctz(c)];
   // Enumerate the 66 nonzero subspaces of the 4-dimensional coefficient space.
   static const vector<vector<int>> subs=[](){
      map<U,vector<int>> ss;ss[1]={};
      for(int c=1;c<16;c++){auto old=ss;for(auto& [mask,b]:old)if(!(mask>>c&1)){
         U m=mask;for(int x=0;x<16;x++)if(mask>>x&1)m|=1u<<(x^c);
         auto v=b;v.push_back(c);ss.emplace(m,v);
      }}
      vector<vector<int>> out;for(auto& [mask,b]:ss)if(!b.empty())out.push_back(b);return out;
   }();
   int pos[17];for(int i=0;i<n;i++)pos[p[i]]=i;
   set<vector<U>> seenBlocks;
   auto partition=[&](const vector<U>& blocks)->bool{
      if(blocks.empty()||blocks.size()>9||!seenBlocks.insert(blocks).second)return false;
      int m=blocks.size();U cover=0;for(U b:blocks)cover|=b;
      vector<int> coeff,aa;Basis cb;
      for(int l=1;l<16;l++){
         if(lv[l]&~cover)continue;int a=0;bool ok=true;
         for(int j=0;j<m;j++)if(lv[l]&blocks[j]){if((lv[l]&blocks[j])!=blocks[j]){ok=false;break;}a|=1<<j;}
         if(ok&&cb.solve(l)<0){cb.add(l,0);coeff.push_back(l);aa.push_back(a);}
      }
      int d=coeff.size();if(!d||m>2*d+1)return false;
      bool adj[9]={};
      for(int i=1;i<m;i++){
         int lo=n,hi=-1;for(U b=blocks[i];b;b&=b-1)lo=min(lo,pos[__builtin_ctz(b)]);
         for(U b=blocks[i-1];b;b&=b-1)hi=max(hi,pos[__builtin_ctz(b)]);
         adj[i]=(lo==hi+1);
      }
      // A quotient representative for each nonzero coset in T/(L intersect T).
      vector<pair<int,int>> reps;set<int> used;U v[512]={};
      for(int i=1;i<(1<<m);i++){v[i]=v[i&(i-1)]^blocks[__builtin_ctz(i)];int q=qmap[v[i]];if(q&&used.insert(q).second)reps.push_back({i,q});}
      if(reps.empty())return false;
      U C[9]={};
      auto emit=[&]()->bool{
         ++blockForms;
         auto apply=[&](int w){int y=0;for(int i=0;i<m;i++)y|=__builtin_parity(C[i]&w)<<i;return y;};
         int H[4]={};Basis hb;
         for(int i=0;i<d;i++){int c=apply(aa[i]);for(int j=0;j<d;j++)H[i]|=__builtin_parity(c&aa[j])<<j;hb.add(H[i],1<<i);}
         int slack=m-2*d+hb.r;
         if(slack<0){complete=true;full=0;++blockAdded;return true;}
         if(slack>1)return false;
         for(auto [wi,q]:reps){
            int cw=apply(wi),cross=0,cn=__builtin_parity(cw&wi);
            for(int j=0;j<d;j++)cross|=__builtin_parity(cw&aa[j])<<j;
            for(int l=1;l<16;l++){
               int target=shift[l]^q;if(f[l][target])continue;
               int x=cross;for(int j=0;j<d;j++)x^=__builtin_parity((unsigned)(coeff[j]&l))<<j;
               int sol=hb.solve(x);if(sol<0)continue;
               if(slack==0){++blockAdded;if(add(l,target))return true;}
               else {int bit=1<<(1^norm[l]^cn^__builtin_parity((unsigned)(x&sol)));
                     if(!(must[l][target]&bit)){++blockAdded;if(require(l,target,bit))return true;}}
            }
         }
         return false;
      };
      auto walk=[&](auto&& self,int i,bool swapped)->bool{
         if(i==m)return swapped&&emit(); // skip pure coordinate/reversal packs in this first cut family
         C[i]=1u<<i;if(self(self,i+1,swapped))return true;
         if(__builtin_popcount(blocks[i])==1){C[i]=0;if(self(self,i+1,swapped))return true;}
         if(i+1<m&&adj[i+1])for(int flag=0;flag<3;flag++){
            C[i]=(1u<<(i+1))|((flag&1)?1u<<i:0);C[i+1]=(1u<<i)|((flag&2)?1u<<(i+1):0);
            if(self(self,i+2,true))return true;
         }
         return false;
      };
      return walk(walk,0,false);
   };
   for(auto& sub:subs){
      vector<U> runs;vector<int> types;int last=-1;
      for(int i=0;i<n;i++){
         int v=p[i],t=0;for(int j=0;j<(int)sub.size();j++)t|=((lv[sub[j]]>>v)&1)<<j;
         if(t==last)runs.back()|=1u<<v;else{runs.push_back(1u<<v);types.push_back(t);last=t;}
      }
      vector<U> blocks;for(int i=0;i<(int)runs.size();i++)if(types[i])blocks.push_back(runs[i]);
      if(partition(blocks))return true;
      if(blockExtra&&blockStates==1){
         // Add one zero run, or split one nonzero run, to increase T by one.
         for(int k=0;k<(int)runs.size();k++)if(!types[k]){
            vector<U> b;for(int i=0;i<(int)runs.size();i++)if(types[i]||i==k)b.push_back(runs[i]);
            if(partition(b))return true;
         }
         for(int k=0;k<(int)blocks.size();k++)if(__builtin_popcount(blocks[k])>1){
            U pre=0;for(int j=0;j<n;j++)if(blocks[k]>>p[j]&1){pre|=1u<<p[j];if(pre==blocks[k])break;
               auto b=blocks;b[k]=pre;b.insert(b.begin()+k+1,blocks[k]^pre);if(partition(b))return true;
            }
         }
      }
   }
   return false;
 }
'''

def patch(source):
    assert source.count('struct Cover {')==1
    source='#include <set>\n#include <map>\n#include <cstdlib>\n'+source
    old=' bool step(P p,vector<I>& ints,U diag=0)'
    assert source.count(old)==1
    source=source.replace(old,BLOCK+old)
    old='\n return false;\n }\n};\nstruct AllOrders'
    assert source.count(old)==1
    source=source.replace(old,'\n if(blockStride>0&&(states<=8||states%blockStride==0)&&blockCuts(p,x,norm))return true;'+old)
    old='Cover c(n,z);AllOrders ao(c,cap);'
    assert source.count(old)==1
    source=source.replace(old,'Cover c(n,z);if(const char* x=getenv("BLOCK40_STRIDE"))c.blockStride=atoi(x);if(const char* x=getenv("BLOCK40_EXTRA"))c.blockExtra=atoi(x);AllOrders ao(c,cap);')
    old='cout<<"\\n";cout.flush();'
    assert source.count(old)==1
    source=source.replace(old,'cout<<" block_added="<<c.blockAdded<<" block_forms="<<c.blockForms<<" block_states="<<c.blockStates<<"\\n";cout.flush();')
    return source

if __name__=='__main__':
    if len(sys.argv)!=3:raise SystemExit(__doc__)
    Path(sys.argv[2]).write_text(patch(Path(sys.argv[1]).read_text()))
