// Exact graph-isomorphism quotient DP for disjoint-edge lifetime, nontriangle
// lifetime and first flag Betti persistence. n<=11 (64-bit edge masks).
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <unordered_map>
#include <vector>
#include <thread>
using namespace std;
using Mask=uint64_t;
int n,N; int id[12][12]; int U[66],V[66]; Mask disjoint[66];
using Adj=array<uint16_t,12>;
struct Part{uint16_t cell[12];int m;};
inline int first(uint16_t x){return __builtin_ctz(x);}
inline int pop(uint16_t x){return __builtin_popcount(x);}
Adj toadj(Mask s){Adj a{};for(;s;s&=s-1){int i=__builtin_ctzll(s);a[U[i]]|=1u<<V[i];a[V[i]]|=1u<<U[i];}return a;}
Part refine(const Adj&a,Part p){
 while(true){Part q{};for(int c=0;c<p.m;c++){
   if(pop(p.cell[c])<=1){q.cell[q.m++]=p.cell[c];continue;}
   pair<Mask,uint16_t> keys[12];int k=0;
   for(uint16_t rem=p.cell[c];rem;rem&=rem-1){int v=first(rem);Mask z=0;for(int j=0;j<p.m;j++)z=(z<<4)|pop(a[v]&p.cell[j]);keys[k++]={z,uint16_t(1u<<v)};}
   sort(keys,keys+k);for(int i=0;i<k;i++){if(i&&keys[i].first==keys[i-1].first)q.cell[q.m-1]|=keys[i].second;else q.cell[q.m++]=keys[i].second;}
  }if(q.m==p.m)return q;p=q;
 }
}
Mask canon_rec(const Adj&a,Part p){
 p=refine(a,p);if(p.m==n){Mask z=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(a[first(p.cell[i])]&p.cell[j])z|=1ull<<id[i][j];return z;}
 int c=0;while(pop(p.cell[c])==1)c++;Mask best=~0ull;uint16_t done=0;
 for(uint16_t rem=p.cell[c];rem;rem&=rem-1){int v=first(rem);bool twin=false;for(uint16_t t=done;t;t&=t-1){int w=first(t);if(((a[v]^a[w])&~((1u<<v)|(1u<<w)))==0){twin=true;break;}}if(twin)continue;done|=1u<<v;
  Part q{};for(int j=0;j<p.m;j++){if(j==c){q.cell[q.m++]=1u<<v;q.cell[q.m++]=p.cell[c]^(1u<<v);}else q.cell[q.m++]=p.cell[j];}best=min(best,canon_rec(a,q));}
 return best;
}
Mask canon(const Adj&a){Part p{};uint16_t deg[12]={};for(int i=0;i<n;i++)deg[pop(a[i])]|=1u<<i;for(int d=0;d<n;d++)if(deg[d])p.cell[p.m++]=deg[d];return canon_rec(a,p);}
Mask alive(const Adj&a,Mask s){Mask r=0;for(;s;s&=s-1){int i=__builtin_ctzll(s);if(!(a[U[i]]&a[V[i]]))r|=1ull<<i;}return r;}
int betti(const Adj&a,int m){
 Mask basis[66]={};int rank=0;
 for(int i=0;i<n;i++)for(uint16_t rem=a[i]&~((1u<<(i+1))-1);rem;rem&=rem-1){int j=first(rem);for(uint16_t r=a[i]&a[j]&~((1u<<(j+1))-1);r;r&=r-1){int k=first(r);Mask z=(1ull<<id[i][j])|(1ull<<id[i][k])|(1ull<<id[j][k]);while(z){int p=63-__builtin_clzll(z);if(basis[p])z^=basis[p];else{basis[p]=z;rank++;break;}}}}
 int cc=0;uint16_t todo=(1u<<n)-1;while(todo){cc++;uint16_t front=1u<<first(todo);todo^=front;while(front){int i=first(front);front&=front-1;uint16_t add=a[i]&todo;todo^=add;front|=add;}}
 return m-n+cc-rank;
}
bool complete_bip(const Adj&a){uint16_t A=a[0],B=((1u<<n)-1)^A;if(!A||!B)return false;for(int i=0;i<n;i++)if(a[i]!=((A&(1u<<i))?B:A))return false;return true;}
int J(int m){int q=N-m,best=0;for(int p=1;p<=n;p++)for(int r=p;p+r<=n-2;r++)if(r*(r+1)/2+p*(n-r-1)-p*(p+1)/2<=q)best=max(best,p*r);return best;}
constexpr int NEG=-10000;
// Two entries for each objective: no spanning complete bipartite stage, or at least one.
struct Value{int16_t d[2],t[2],b[2];Value(){for(int i=0;i<2;i++)d[i]=t[i]=b[i]=NEG;}};
int main(int argc,char**argv){n=atoi(argv[1]);assert(n>=4&&n<=11);N=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){id[i][j]=id[j][i]=N;U[N]=i;V[N]=j;N++;}for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(U[i]!=U[j]&&U[i]!=V[j]&&V[i]!=U[j]&&V[i]!=V[j])disjoint[i]|=1ull<<j;Mask full=(1ull<<N)-1;
 unordered_map<Mask,Value> cur,nxt;cur[0].d[0]=cur[0].t[0]=cur[0].b[0]=0;long long total=1;int l0=0;auto start=chrono::steady_clock::now();
 const char* checkpoint=argc>=3?argv[2]:nullptr;int stop=argc>=4?atoi(argv[3]):N;
 if(checkpoint){FILE*f=fopen(checkpoint,"rb");if(f){int rn;size_t sz;assert(fread(&rn,sizeof rn,1,f)==1&&rn==n);assert(fread(&l0,sizeof l0,1,f)==1);assert(fread(&total,sizeof total,1,f)==1);assert(fread(&sz,sizeof sz,1,f)==1);cur.clear();cur.reserve(sz);for(size_t i=0;i<sz;i++){Mask m;Value v;assert(fread(&m,sizeof m,1,f)==1);assert(fread(&v,sizeof v,1,f)==1);cur.emplace(m,v);}fclose(f);fprintf(stderr,"resumed layer %d\n",l0);}}
 for(int l=l0+1;l<=stop;l++){
  nxt.clear();nxt.reserve(cur.size()*2);
  const int threads = n>=10 && cur.size()>10000 ? 4 : 1;
  vector<pair<Mask,Value>> rows(cur.begin(),cur.end());
  vector<unordered_map<Mask,Value>> maps(threads);
  vector<thread> workers;
  auto task=[&](int tid){auto&local=maps[tid];local.reserve(cur.size()/threads*2);size_t begin=rows.size()*tid/threads,end=rows.size()*(tid+1)/threads;
  for(size_t idx=begin;idx<end;idx++){auto [s,val]=rows[idx]; Adj a=toadj(s);for(Mask rem=full^s;rem;rem&=rem-1){int e=__builtin_ctzll(rem);Mask h=s|(1ull<<e);int u=U[e],v=V[e];a[u]|=1u<<v;a[v]|=1u<<u;Mask al=alive(a,h);Mask c=canon(a);int d=__builtin_popcountll(al&disjoint[e]);auto &w=local[c];for(int j=0;j<2;j++){if(val.d[j]!=NEG)w.d[j]=max<int>(w.d[j],val.d[j]+d);w.t[j]=max(w.t[j],val.t[j]);w.b[j]=max(w.b[j],val.b[j]);}a[u]^=1u<<v;a[v]^=1u<<u;}}
  };for(int tid=1;tid<threads;tid++)workers.emplace_back(task,tid);task(0);for(auto&t:workers)t.join();
  nxt.swap(maps[0]);for(int tid=1;tid<threads;tid++)for(auto [s,v]:maps[tid]){auto&w=nxt[s];for(int j=0;j<2;j++){w.d[j]=max(w.d[j],v.d[j]);w.t[j]=max(w.t[j],v.t[j]);w.b[j]=max(w.b[j],v.b[j]);}}
  int maxB=0;for(auto &[s,v]:nxt){Adj a=toadj(s);int b=betti(a,l),t=__builtin_popcountll(alive(a,s));maxB=max(maxB,b);if(complete_bip(a)){v.d[1]=max(v.d[0],v.d[1]);v.t[1]=max(v.t[0],v.t[1]);v.b[1]=max(v.b[0],v.b[1]);v.d[0]=v.t[0]=v.b[0]=NEG;}for(int j=0;j<2;j++){if(v.t[j]!=NEG)v.t[j]+=t;if(v.b[j]!=NEG)v.b[j]+=b;}}
  cur.swap(nxt);total+=cur.size();printf("n=%d layer=%d states=%zu total=%lld maxB=%d J=%d time=%.2fs\n",n,l,cur.size(),total,maxB,l>=n*n/4?J(l):-1,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);
  if(l>=n*n/4&&maxB!=J(l))printf("STATIC DIFFERENCE at n=%d m=%d B=%d J=%d\n",n,l,maxB,J(l));
 }
 if(stop==N){assert(cur.size()==1);auto z=cur.begin()->second;printf("n=%d classes=%lld D=%d/%d T=%d/%d B=%d/%d (nojoin/hasjoin)\n",n,total,z.d[0],z.d[1],z.t[0],z.t[1],z.b[0],z.b[1]);}
 if(checkpoint&&stop<N){FILE*f=fopen(checkpoint,"wb");assert(f);size_t sz=cur.size();fwrite(&n,sizeof n,1,f);fwrite(&stop,sizeof stop,1,f);fwrite(&total,sizeof total,1,f);fwrite(&sz,sizeof sz,1,f);for(auto [m,v]:cur){fwrite(&m,sizeof m,1,f);fwrite(&v,sizeof v,1,f);}fclose(f);}
}
