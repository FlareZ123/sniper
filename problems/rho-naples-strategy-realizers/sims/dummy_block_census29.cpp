#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
// Exact constant-token first-request block census, r=3.
// A reverse insertion has one gap and removes any token in an adjacent run.
struct Arc { int a[3]; int count=0; };
struct Layer { vector<unsigned> masks; vector<int> idx; vector<vector<Arc>> tr; };
int R=3,MAXM=9;vector<Layer> layer;
struct Record { uint64_t val=0; vector<int> times; unsigned mask=0; };
vector<array<Record,4>> best,byClusters;
vector<uint64_t> nodes;
void init(int maxn){
 layer.resize(maxn+1);
 for(int n=R;n<=maxn;++n){
  auto &l=layer[n];l.idx.assign(1u<<n,-1);
  for(unsigned mask=0;mask<(1u<<n);++mask) if(__builtin_popcount(mask)==R){l.idx[mask]=l.masks.size();l.masks.push_back(mask);}
 }
 for(int n=R;n<maxn;++n){
  auto &l=layer[n];l.tr.assign(n+1,vector<Arc>(l.masks.size()));
  for(int g=0;g<=n;++g){
   unsigned lower=(1u<<g)-1;
   for(int i=0;i<(int)l.masks.size();++i){
    unsigned mask=l.masks[i];auto &a=l.tr[g][i];
    auto add=[&](int d){unsigned u=mask^(1u<<d);unsigned x=(u&lower)|((u&~lower)<<1)|(1u<<g);assert(a.count<R);a.a[a.count++]=layer[n+1].idx[x];assert(a.a[a.count-1]>=0);};
    for(int d=g-1;d>=0&&((mask>>d)&1);--d)add(d);
    for(int d=g;d<n&&((mask>>d)&1);++d)add(d);
   }
  }
 }
}
void save(Record&b,uint64_t val,const vector<int>&t,unsigned mask){if(val>b.val){b.val=val;b.times=t;b.mask=mask;}}
void eval(int m,const vector<int>&t,unsigned zeroMask,const vector<uint64_t>&w){
 if(m<R)return;int n=m+R;const auto &l=layer[n];
 for(int i=0;i<(int)w.size();++i){
  uint64_t v=w[i];if(!v)continue;unsigned mask=l.masks[i];if(mask&zeroMask)continue;
  int h=0,f=0;
  for(int x=0;x<n;){if(!((mask>>x)&1)){++x;continue;}
   int a=x,mx=t[x];while(x+1<n&&((mask>>(x+1))&1)){++x;mx=max(mx,t[x]);}
   int b=x++;++h;
   if(!(a>0&&t[a-1]>mx)&&!(b+1<n&&t[b+1]>mx))++f;
  }
  assert(f>=1&&h>=f);
  for(int k=f;k<=R;++k)save(best[m][k],v,t,mask);
  for(int k=h;k<=R;++k)save(byClusters[m][k],v,t,mask);
 }
}
void dfs(int m,const vector<int>&t,unsigned z,const vector<uint64_t>&w){
 ++nodes[m];eval(m,t,z,w);if(m==MAXM)return;
 int n=m+R;const auto &l=layer[n];
 vector<int> nonzero;for(int i=0;i<(int)w.size();++i)if(w[i])nonzero.push_back(i);
 // Reflection pairs all complete blocks; the first gap can be on the left half.
 int ng=(m==0?n/2+1:n+1);
 for(int g=0;g<ng;++g){
  vector<uint64_t> u(layer[n+1].masks.size(),0);bool any=false;
  const auto &tr=l.tr[g];
  for(int i:nonzero){const auto &a=tr[i];for(int j=0;j<a.count;++j){u[a.a[j]]+=w[i];any=true;}}
  if(!any)continue;
  vector<int> nt=t;nt.insert(nt.begin()+g,m+1);unsigned low=(1u<<g)-1;
  dfs(m+1,nt,(z&low)|((z&~low)<<1),u);
 }
}
uint64_t check_literal(const vector<int>&t,unsigned mask){
 int n=t.size(),m=n-R;vector<int> deleted(m+1,-1);for(int i=0;i<n;++i)if(t[i])deleted[t[i]]=i;
 unsigned alive=(1u<<n)-1;
 vector<uint64_t>w(1u<<n),u(1u<<n);w[mask]=1;
 for(int time=m;time>=1;--time){int p=deleted[time];fill(u.begin(),u.end(),0);
  for(unsigned s=0;s<(1u<<n);++s)if(w[s]&&((s>>p)&1)){
   unsigned vacancy=alive&~s;for(int dir:{-1,1})for(int d=p+dir;d>=0&&d<n;d+=dir)if((vacancy>>d)&1){u[(s^(1u<<p))|(1u<<d)]+=w[s];break;}
  }
  alive^=1u<<p;w.swap(u);
 }
 return w[alive];
}
// Convert a certified block witness to a literal parking word. The free runs
// receive lucky sites; every other run repeats at its earlier boundary.
vector<int> word(const vector<int>&t,unsigned mask,int k){
 int n=t.size(),m=n-R;vector<int> pref(n,-1),seed;int pos=0;
 // Reserve each free-demand run as a lucky site, and label all real positions.
 struct Run{int a,b,anchor,site;};vector<Run> runs;
 for(int x=0;x<n;){if(!((mask>>x)&1)){pref[x]=++pos;++x;continue;}
  int a=x,mx=t[x];while(x+1<n&&((mask>>(x+1))&1)){++x;mx=max(mx,t[x]);}int b=x++;
  int anchor=-1;if(a>0&&t[a-1]>mx)anchor=a-1;else if(b+1<n&&t[b+1]>mx)anchor=b+1;
  int site=-1;if(anchor<0){site=++pos;seed.push_back(site);}runs.push_back({a,b,anchor,site});
 }
 for(auto run:runs){int p=(run.anchor<0?run.site:pref[run.anchor]);assert(p>0);for(int i=run.a;i<=run.b;++i)pref[i]=p;}
 while((int)seed.size()<k)seed.push_back(++pos);assert(pos==m+k);
 vector<int> byTime(m+1);for(int i=0;i<n;++i)if(t[i])byTime[t[i]]=pref[i];
 for(int time=m;time>=1;--time)seed.push_back(byTime[time]);return seed;
}
uint64_t check_word(const vector<int>&a,int k){
 int n=a.size();vector<uint64_t>w(1u<<n),u(1u<<n);w[0]=1;
 for(int j=0;j<n;++j){int p=a[j]-1;fill(u.begin(),u.end(),0);for(unsigned s=0;s<(1u<<n);++s)if(w[s]){
  if(!((s>>p)&1)){if(j<k)u[s|(1u<<p)]+=w[s];continue;}
  if(j<k)continue;
  for(int dir:{-1,1})for(int d=p+dir;d>=0&&d<n;d+=dir)if(!((s>>d)&1)){u[s|(1u<<d)]+=w[s];break;}
 }w.swap(u);}
 return w.back();
}
int main(int argc,char**argv){if(argc>1)MAXM=stoi(argv[1]);assert(MAXM+R<=17&&MAXM>=R);init(MAXM+R);best.resize(MAXM+1);byClusters.resize(MAXM+1);nodes.assign(MAXM+1,0);dfs(0,vector<int>(R,0),(1u<<R)-1,{1});
 for(int m=R;m<=MAXM;++m){cout<<"m="<<m<<" nodes="<<nodes[m]<<" exact:";for(int k=1;k<=R;++k){auto&b=best[m][k];auto a=word(b.times,b.mask,k);assert(check_literal(b.times,b.mask)==b.val);assert(check_word(a,k)==b.val);cout<<" "<<b.val;}cout<<"  all-repeat-at-lucky:";for(int k=1;k<=R;++k)cout<<" "<<byClusters[m][k].val;cout<<"  k2 witness:";for(int a:word(best[m][2].times,best[m][2].mask,2))cout<<" "<<a;cout<<"\n";}
}
