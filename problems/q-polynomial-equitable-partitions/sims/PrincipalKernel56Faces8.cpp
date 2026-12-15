// Exact rank-face CSP. It uses no numerical-prime bound, float, or trace-pattern search.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <queue>
#include <vector>
using namespace std;
using Mask=uint16_t;
const int G=5,P=15;const Mask ALL=(1<<P)-1;
array<array<int,2>,P> pairs;array<array<int,G>,P> cnt;
int pidx[5][5],p12,p11;
bool possibleeq(int a,int b){
 if(a==b)return true;
 if(pairs[a][0]==pairs[a][1]&&pairs[b][0]==pairs[b][1])return false;
 for(int x:pairs[a])for(int y:pairs[b])if(x==y)return false;
 return true;
}
struct Type{array<int,5> c;int absent;};
struct Case{int sigma,k;array<int,5> v;vector<Type> ts;};
struct Arc{int other;array<Mask,P> allow;};
struct Face{vector<int> masks;vector<int> signs;array<int,G> target;};
int ranktypes(const Case&f,int S){
 vector<array<int64_t,G>> a;
 for(int p=0;p<f.k;++p)if(S>>p&1)
  for(int c=0;c<=*max_element(f.ts[p].c.begin(),f.ts[p].c.end());++c){
   array<int64_t,G> r{};for(int j=0;j<G;++j)r[j]=f.ts[p].c[j]==c;a.push_back(r);
  }
 int r=0;
 for(int j=0;j<G;++j){
  int k=r;while(k<(int)a.size()&&!a[k][j])++k;
  if(k==(int)a.size())continue;
  swap(a[r],a[k]);
  for(int i=r+1;i<(int)a.size();++i)if(a[i][j]){
   auto z=a[i][j],d=a[r][j];for(int l=j;l<G;++l)a[i][l]=a[i][l]*d-a[r][l]*z;
  }
  ++r;
 }
 return r;
}
struct Solver{
 const Case&f;int k,N,absent=0;bool common=false;
 int sig[11][P],step[11],axis[11];bool refine[11][11]{};
 vector<int> cuts;vector<vector<Arc>> adj;vector<vector<int>> incface;vector<Face> faces;
 vector<Mask>d0;uint64_t visits=0,leaves=0;bool sat=false;
 bool knownmixed(int m,int a)const{return a==p11||(a==p12&&((m&absent)||common||(__builtin_popcount((unsigned)m)==1&&step[__builtin_ctz((unsigned)m)]==1)));}
 bool refineedge(int q,int m)const{for(int p=0;p<k;++p)if((m>>p&1)&&refine[q][p])return true;return false;}
 explicit Solver(const Case&ff):f(ff),k(f.k),N(1<<k),adj(N),incface(N),d0(N){
  assert(k<=11);
  for(int p=0;p<k;++p){
   auto&t=f.ts[p];if(t.absent)absent|=1<<p;
   step[p]=!t.absent&&t.c[0]!=t.c[1]?1:2;
   axis[p]=t.absent?pidx[1][2]:p12;
   if(f.sigma==1&&t.absent&&t.c[0]!=t.c[1])common=true;
   for(int a=0;a<P;++a){int x=t.c[pairs[a][0]],y=t.c[pairs[a][1]];sig[p][a]=min(x,y)*5+max(x,y);}
   for(int q=0;q<k;++q){
    refine[p][q]=true;
    for(int i=0;i<5;++i)for(int j=0;j<5;++j)
     if(t.c[i]==t.c[j]&&f.ts[q].c[i]!=f.ts[q].c[j])refine[p][q]=false;
   }
  }
  for(int c=absent;c;c=(c-1)&absent)cuts.push_back(c);
  if(cuts.empty())cuts.push_back(0);
  for(int m=1;m<N;++m){
   d0[m]=ALL;
   if(__builtin_popcount((unsigned)m)==1)d0[m]=Mask(1)<<axis[__builtin_ctz((unsigned)m)];
   if((m&absent)||common)for(int a=0;a<P;++a)
    if(pairs[a][0]==0&&a!=p12)d0[m]&=~(Mask(1)<<a);
  }
  vector<int> basis;
  for(int z=2;z<=4;++z)for(int s=1;s<N;++s)if(__builtin_popcount((unsigned)s)==z){
   bool ok=true;for(int b:basis)if((s&b)==b){ok=false;break;}
   if(ok&&ranktypes(f,s)==G)basis.push_back(s);
  }
  if(basis.empty())for(int s=1;s<N;s*=2)if(ranktypes(f,s)==G)basis.push_back(s);
  assert(!basis.empty());
  for(int b:basis){
   int co=(N-1)^b;
   for(int a=co;;a=(a-1)&co){
    Face face;face.target.fill(0);
    if(a==0){face.target=f.v;--face.target[f.sigma];}
    for(int t=b;;t=(t-1)&b){
     int m=a|t;if(m){face.masks.push_back(m);face.signs.push_back(__builtin_popcount((unsigned)t)%2?-1:1);}
     if(!t)break;
    }
    int fi=faces.size();for(int m:face.masks)incface[m].push_back(fi);faces.push_back(move(face));
    if(!a)break;
   }
  }
  for(int n=1;n<N;++n)for(int m=(n-1)&n;m;m=(m-1)&n){
   int x=m^n;bool edge=__builtin_popcount((unsigned)x)==1;
   int q=edge?__builtin_ctz((unsigned)x):-1;bool eq=edge&&refineedge(q,m);
   Arc aa{n,{}},bb{m,{}};
   for(int a=0;a<P;++a)for(int b=0;b<P;++b){
    if(edge){
     if(sig[q][a]!=sig[q][b]||abs(pairs[a][0]-pairs[b][0])>step[q]||abs(pairs[a][1]-pairs[b][1])>step[q])continue;
     if(eq&&!possibleeq(a,b))continue;
    }
    if(pairs[a][0]+1>2*(pairs[b][0]+1)||pairs[a][1]+1>2*(pairs[b][1]+1))continue;
    if(knownmixed(n,b)&&(pairs[a][0]+1>2||pairs[a][1]+1>pairs[b][1]+2))continue;
    aa.allow[a]|=Mask(1)<<b;bb.allow[b]|=Mask(1)<<a;
   }
   adj[m].push_back(aa);adj[n].push_back(bb);
  }
 }
 bool propagate(vector<Mask>&d,vector<int>seeds){
  queue<int>q,fq;vector<bool>in(N),fin(faces.size());
  auto add=[&](int m){
   if(!in[m]){in[m]=1;q.push(m);}
   for(int f:incface[m])if(!fin[f]){fin[f]=1;fq.push(f);}
  };
  for(int m:seeds)add(m);
  while(!q.empty()||!fq.empty()){
   if(!q.empty()){
    int m=q.front();q.pop();in[m]=0;if(!d[m])return false;
    for(auto&a:adj[m]){
     int n=a.other;Mask allowed=0;
     for(Mask s=d[m];s;s&=s-1)allowed|=a.allow[__builtin_ctz((unsigned)s)];
     Mask nw=d[n]&allowed;if(!nw)return false;
     if(nw!=d[n]){d[n]=nw;add(n);}
    }
    continue;
   }
   int fi=fq.front();fq.pop();fin[fi]=0;const Face&f=faces[fi];
   int len=f.masks.size();array<int,G>totalmin{},totalmax{};
   array<array<int,G>,16>lo{},hi{};assert(len<=16);
   for(int i=0;i<len;++i){
    int m=f.masks[i],sgn=f.signs[i];lo[i].fill(3);hi[i].fill(-3);
    for(Mask s=d[m];s;s&=s-1){
     int p=__builtin_ctz((unsigned)s);
     for(int g=0;g<G;++g){int x=sgn*cnt[p][g];lo[i][g]=min(lo[i][g],x);hi[i][g]=max(hi[i][g],x);}
    }
    for(int g=0;g<G;++g){totalmin[g]+=lo[i][g];totalmax[g]+=hi[i][g];}
   }
   for(int g=0;g<G;++g)if(f.target[g]<totalmin[g]||f.target[g]>totalmax[g])return false;
   for(int i=0;i<len;++i){
    int m=f.masks[i],sgn=f.signs[i];Mask nw=0;
    for(Mask s=d[m];s;s&=s-1){
     int p=__builtin_ctz((unsigned)s);bool ok=true;
     for(int g=0;g<G;++g){
      int x=f.target[g]-sgn*cnt[p][g];
      if(x<totalmin[g]-lo[i][g]||x>totalmax[g]-hi[i][g]){ok=false;break;}
     }
     if(ok)nw|=Mask(1)<<p;
    }
    if(!nw)return false;if(nw!=d[m]){d[m]=nw;add(m);}
   }
  }
  return true;
 }
 bool possible(const vector<Mask>&d){
  for(int p=0;p<k;++p){
   bool varied=false;
   for(int m=1;m<N&&!varied;++m)if(m>>p&1)
    for(Mask s=d[m];s;s&=s-1)if(sig[p][__builtin_ctz((unsigned)s)]!=sig[p][axis[p]]){varied=true;break;}
   if(!varied)return false;
  }
  // We need only one possible absent-cut witness in this relaxation.
  // Actual connectivity and first-fibre pruning give one for every such cut,
  // potentially with different representative choices.
  for(int c:cuts){
   if(!c)return true;
   for(int m=1;m<N;++m)if((m&c)&&(m&~c)&&(d[m]>>p12&1))return true;
  }
  return false;
 }
 void dfs(vector<Mask>&d){
  if(sat)return;++visits;if(!possible(d))return;
  int m=0,sz=P+1;
  for(int n=1;n<N;++n){int s=__builtin_popcount((unsigned)d[n]);if(s>1&&s<sz){sz=s;m=n;}}
  if(!m){++leaves;sat=true;return;}
  for(Mask s=d[m];s;s&=s-1){auto copy=d;copy[m]=s&-s;if(propagate(copy,{m}))dfs(copy);if(sat)return;}
 }
 void run(){vector<int>all;for(int m=1;m<N;++m)all.push_back(m);if(propagate(d0,all))dfs(d0);}
};
int main(){
 int off=0;
 for(int a=0;a<G;++a)for(int b=a;b<G;++b){pairs[off]={a,b};pidx[a][b]=off;++cnt[off][a];++cnt[off][b];++off;}
 p12=pidx[0][1];p11=pidx[0][0];
 int C;cin>>C;uint64_t vs=0,ls=0;int sat=0,unsat=0;
 for(int idx=0;idx<C;++idx){
  Case f;cin>>f.sigma>>f.k;for(int&x:f.v)cin>>x;f.ts.resize(f.k);
  for(auto&t:f.ts){for(int&x:t.c)cin>>x;cin>>t.absent;}
  Solver s(f);s.run();vs+=s.visits;ls+=s.leaves;
  if(s.sat){++sat;cout<<"SURVIVOR "<<idx<<endl;}else ++unsat;
 }
 cout<<"TOTAL "<<C<<" sat="<<sat<<" unsat="<<unsat<<" visits="<<vs<<" leaves="<<ls<<endl;
 return sat?1:0;
}
