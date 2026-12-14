#!/usr/bin/env python3
"""Dynamic MRV + exact pair compatibility bitsets for the F=0 projector.
Input: strengthened C++ source (mass and edge tests). Output: C++.
"""
import sys
s=sys.stdin.read()
a=s.index(" void dfs(int depth,")
b=s.index(" void subset(int sel)",a)
s=s[:a]+""" // Lazy pair-compatibility bitsets and dynamic minimum-domain branching.
 struct Cached {array<vector<uint64_t>,N> b;};
 vector<Cached> caches[N];int offword[N],words[N],wordcount=0;
 vector<uint64_t> forbidden[N][Z][6];
 const vector<uint64_t>& pairbits(int l,int i,int k){
  auto& v=caches[l][i].b[k];if(!v.empty())return v;
  v.assign(words[k],0);auto&a=opts[l][i];auto&x=rows[a.i];
  for(int j=0;j<(int)opts[k].size();j++){auto&b=opts[k][j];auto&y=rows[b.i];
   if(!(x.mask&y.mask)&&!(a.flag&&b.flag)&&!(x.res&&y.res)&&pairPossible(a,b))v[j/64]|=1ULL<<(j%64);
  }return v;
 }
 void dfsFC(int depth,int rest,int res,int restored,int selected,const int (*oldmatch)[N],int left,const vector<uint64_t>&dom){
  nodes++;if(!left){if(!rest&&res==(rescue>=0)&&restored==0)finalcheck(selected);return;}
  int l=-1,best=1000000;
  for(int m=left;m;m&=m-1){int k=__builtin_ctz((unsigned)m),cnt=0;for(int j=0;j<words[k];j++)cnt+=__builtin_popcountll(dom[offword[k]+j]);if(!cnt)return;if(cnt<best){best=cnt;l=k;}}
  assert(l>=0);order[depth]=l;auto lab=allLabels[l];ownz[depth]=lab.z;ownrank[depth]=lab.r;int next=left^(1<<l);
  for(int w=0;w<words[l];w++)for(uint64_t m=dom[offword[l]+w];m;m&=m-1){
   int i=64*w+__builtin_ctzll(m);auto&a=opts[l][i];const Row&x=rows[a.i];
   if((x.mask&rest)!=x.mask||res+x.res>(rescue>=0)||restored+a.flag>0||!addrow(x,-1))continue;
   int match[Z][N];for(int z=0;z<Z;z++)copy(oldmatch[z],oldmatch[z]+N,match[z]);
   if(!matchadd(depth,a,match)){addrow(x,1);continue;}
   ownrow[depth]=a.i;chosen[depth]=i;
   vector<uint64_t> nd=dom;bool ok=true;
   for(int m2=next;m2;m2&=m2-1){int k=__builtin_ctz((unsigned)m2);auto&v=pairbits(l,i,k);uint64_t any=0;
    for(int j=0;j<words[k];j++){
     auto& b=nd[offword[k]+j];b&=v[j];
     for(int z=0;z<Z;z++)if(!need[z][x.u[z]])b&=~forbidden[k][z][x.u[z]][j];
     any|=b;
    }if(!any){ok=false;break;}
   }
   if(ok)dfsFC(depth+1,rest^x.mask,res+x.res,restored+a.flag,selected,match,next,nd);else pairfails++;
   addrow(x,1);
  }
 }
 void startFC(int selected){
  wordcount=0;for(int l=0;l<N;l++){offword[l]=wordcount;words[l]=(opts[l].size()+63)/64;wordcount+=words[l];caches[l].clear();caches[l].resize(opts[l].size());for(int z=0;z<Z;z++)for(int v=0;v<6;v++)forbidden[l][z][v].assign(words[l],0);}
  vector<uint64_t> dom(wordcount,0);
  for(int l=0;l<N;l++)for(int i=0;i<(int)opts[l].size();i++){dom[offword[l]+i/64]|=1ULL<<(i%64);auto&u=rows[opts[l][i].i].u;for(int z=0;z<Z;z++)forbidden[l][z][u[z]][i/64]|=1ULL<<(i%64);}
  int match[Z][N];for(int z=0;z<Z;z++)fill(match[z],match[z]+N,-1);dfsFC(0,FULL,0,0,selected,match,(1<<N)-1,dom);
 }
""" +s[b:]
old="int match[Z][N];for(int z=0;z<Z;z++)fill(match[z],match[z]+N,-1);dfs(0,FULL,0,0,sel,match);"
assert s.count(old)==1
s=s.replace(old,"startFC(sel);")
sys.stdout.write(s)
