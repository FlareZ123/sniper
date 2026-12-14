#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
int parity(int x){return __builtin_parity((unsigned)x);}
bool istrans(const int* adj,int n){int mask=0;for(int i=0;i<n;++i)mask|=1<<__builtin_popcount((unsigned)adj[i]);return mask==(1<<n)-1;}
bool inv1(const int* adj,int n){if(istrans(adj,n))return true;for(int m=0;m<(1<<n);++m){int b[12];for(int i=0;i<n;++i)b[i]=adj[i]^((m>>i&1)?(m^(1<<i)):0);if(istrans(b,n))return true;}return false;}
bool safe(int n, U off, int diag,int allowance=0){
  int a[12]={}, inv[12]={};
  for(int i=0;i<n;++i){ a[i]=(diag>>i&1)<<i; inv[i]=1<<i; }
  int z=0; for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++z) if(off>>z&1){a[i]|=1<<j;a[j]|=1<<i;}
  for(int i=0;i<n;++i){int j=i;while(j<n&&!(a[j]>>i&1))++j;if(j==n)return false;swap(a[i],a[j]);swap(inv[i],inv[j]);for(j=0;j<n;++j)if(j!=i&&(a[j]>>i&1)){a[j]^=a[i];inv[j]^=inv[i];}}
  int v[12]={}, d[12]={};
  for(int i=n-1;i>=0;--i)v[i]=v[i+1]^inv[i];
  for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){int sj=((1<<n)-1)^((1<<j)-1);int b=parity(v[i]&sj);if(b)d[j]|=1<<i;else d[i]|=1<<j;}
  if(allowance==0)return istrans(d,n);
  assert(allowance==1);return inv1(d,n);
}
struct Pivot{
  vector<int> idx;
  vector<vector<U>> cover;
};
vector<Pivot> setup(int n,int p){
  vector<Pivot> out;int sz=1<<n,nw=(sz+63)/64, nOff=1<<(p*(p-1)/2);vector<unsigned> valid(nOff);
  for(int o=0;o<nOff;++o)for(int d=0;d<(1<<p);++d) if(safe(p,o,d))valid[o]|=1u<<d;
  for(int mask=0;mask<sz;++mask)if(__builtin_popcount((unsigned)mask)==p){
    Pivot a;for(int i=0;i<n;++i)if(mask>>i&1)a.idx.push_back(i);
    a.cover.assign(nOff,vector<U>(nw));
    vector<int> compression(sz);
    for(int d=0;d<sz;++d){int x=0;for(int i=0;i<p;++i)x|=((d>>a.idx[i])&1)<<i;compression[d]=x;}
    for(int o=0;o<nOff;++o)for(int d=0;d<sz;++d)if(valid[o]>>compression[d]&1)a.cover[o][d/64]|=1ull<<(d%64);
    out.push_back(move(a));
  }
  return out;
}
U offcode(const vector<int>& order,const vector<int>& adj,const vector<int>& idx){U a=0;int z=0;for(int i=0;i<(int)idx.size();++i)for(int j=i+1;j<(int)idx.size();++j,++z)a|=U((adj[order[idx[j]]]>>order[idx[i]])&1)<<z;return a;}
int diagcode(int diag,const vector<int>& idx){int a=0;for(int i=0;i<(int)idx.size();++i)a|=((diag>>idx[i])&1)<<i;return a;}
int rank_of(U off,int diag,int n){int a[12]={};for(int i=0;i<n;++i)a[i]=(diag>>i&1)<<i;int z=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++z)if(off>>z&1){a[i]|=1<<j;a[j]|=1<<i;}int r=0;for(int c=0;c<n;++c){int i=r;while(i<n&&!(a[i]>>c&1))++i;if(i==n)continue;swap(a[i],a[r]);for(int j=r+1;j<n;++j)if(a[j]>>c&1)a[j]^=a[r];++r;}return r;}
// all principal pivots of size >=p, evaluate higher sizes only for uncovered diagonals
bool test(vector<int> adj,int p,bool verbose=true,int limit=0){
  int n=adj.size();assert(n<=10);int sz=1<<n,nw=(sz+63)/64;
  auto piv=setup(n,p);vector<int> order(n);iota(order.begin(),order.end(),0);
  vector<vector<int>> large;for(int mask=0;mask<sz;++mask)if(__builtin_popcount((unsigned)mask)==5&&p==4){vector<int> ids;for(int i=0;i<n;++i)if(mask>>i&1)ids.push_back(i);large.push_back(ids);}sort(large.begin(),large.end(),[](auto&a,auto&b){return a.size()<b.size();});
  vector<int> all(n);iota(all.begin(),all.end(),0);
  uint64_t count=0,uncovered=0,highrank=0,rankfive=0;array<U,16> goal{};for(int i=0;i<nw;++i)goal[i]=~U(0);if(sz%64)goal[nw-1]=(1ull<<(sz%64))-1;
  do{++count;array<U,16> cov{};bool complete=false;
    for(auto&a:piv){int o=offcode(order,adj,a.idx);complete=true;auto &bits=a.cover[o];for(int i=0;i<nw;++i){cov[i]|=bits[i];if(cov[i]!=goal[i])complete=false;}if(complete)break;}
    if(!complete){U full=offcode(order,adj,all);for(int i=0;i<nw;++i){U v=goal[i]&~cov[i];while(v){int d=i*64+__builtin_ctzll(v);v&=v-1;++uncovered;int rank=rank_of(full,d,n);if((p==3&&rank>=4)||(p==4&&rank>=6)){++highrank;continue;}bool good=false;if(p==4&&rank==5){++rankfive;for(auto&ids:large)if(ids.size()==5&&safe(5,offcode(order,adj,ids),diagcode(d,ids),1)){good=true;break;}}if(!good){if(verbose){cerr<<"FAIL n="<<n<<" p="<<p<<" order=";for(int x:order)cerr<<x<<",";cerr<<" diag="<<d<<" perm="<<count<<" rank="<<rank<<" high="<<highrank<<" five="<<rankfive<<"\n";}return false;}}}}
    if(limit&&count>=unsigned(limit))break;
  }while(next_permutation(order.begin(),order.end()));
  if(verbose)cerr<<"PASS n="<<n<<" p="<<p<<" perms="<<count<<" uncovered="<<uncovered<<" high="<<highrank<<" five="<<rankfive<<"\n";
  return true;
}
vector<int> build(const vector<int>& z,const vector<int>& b){int n=z.size();vector<int>a(n);for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(i!=j&&((i<j)^parity(z[i]&b[j])^parity(z[j]&b[i])))a[i]|=1<<j;return a;}
vector<int> restrict_to(vector<int> a,int del){int n=a.size();vector<int>b(n-1);for(int i=0,k=0;i<n;++i)if(i!=del){for(int j=0,l=0;j<n;++j)if(j!=del){b[k]|=(a[i]>>j&1)<<l;++l;}++k;}return b;}
// Exhaustive coverage of every labelled tournament by <=k ordinary inversions.
// A backward bit in the fixed numeric order is one when the later vertex wins.
void certify_small_bounds(int n,int k){
  int pairs=n*(n-1)/2;vector<int> clique(1<<n);vector<unsigned char> covered(1<<pairs);
  for(int m=0;m<(1<<n);++m){int t=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++t)if((m>>i&1)&&(m>>j&1))clique[m]|=1<<t;}
  vector<int> p(n),pos(n);iota(p.begin(),p.end(),0);
  do{for(int i=0;i<n;++i)pos[p[i]]=i;int t=0,base=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++t)if(pos[i]>pos[j])base|=1<<t;
    for(int x:clique){if(k==1)covered[base^x]=1;else for(int y:clique)covered[base^x^y]=1;}
  }while(next_permutation(p.begin(),p.end()));
  int got=accumulate(covered.begin(),covered.end(),0);assert(got==(1<<pairs));cerr<<"PASS elementary inv("<<n<<")<="<<k<<" all="<<got<<"\n";
}
int main(int argc,char**argv){
  certify_small_bounds(4,1);certify_small_bounds(6,2);
  vector<int>a={300,373,144,358,361,388,37,347,68};
  if(argc>1&&string(argv[1])=="ten")a=build({3,1,1,1,1,2,2,2,2,2},{3,0,2,1,0,2,1,2,3,2});
  if(argc>1&&string(argv[1])=="input"){a.clear();for(int i=2;i<argc;++i)a.push_back(atoi(argv[i]));}
  int n=a.size();assert(n>=4&&n<=10);
  for(int i=0;i<n;++i){assert((a[i]>>n)==0&&!(a[i]>>i&1));for(int j=i+1;j<n;++j)assert(((a[i]>>j&1)^(a[j]>>i&1))==1);}
  bool res=test(a,4);for(int d=0;d<n;++d){cerr<<"deletion "<<d<<" ";res=test(restrict_to(a,d),3)&&res;}
  cerr<<"all="<<res<<"\n";return !res;
}
