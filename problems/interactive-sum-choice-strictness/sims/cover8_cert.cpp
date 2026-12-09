#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
// Exact certificate search on all profiles and all 8-row subfamilies up to
// weight-preserving permutations of columns. All pruning is sound.
int k,d,w[8],invs[61]; vector<int> allrows;
uint64_t checked=0,fullpass=0,orbits=0,cases=0,certs[17]={};
int rk(const vector<int>&r){int b[8][8]={},n=0;for(int m:r){int a[8];for(int j=0;j<k;j++)a[j]=m>>j&1;for(int j=0;j<k;j++){if(!a[j])continue;if(b[j][j]){int z=a[j];for(int h=j;h<k;h++)a[h]=(a[h]-z*b[j][h]%61+61)%61;}else{int z=invs[a[j]];for(int h=j;h<k;h++)b[j][h]=a[h]*z%61;n++;break;}}if(n==k)return n;}return n;}
struct Cover {int mask,size;};
bool cert(const vector<int>& r,int maxn=4){
 vector<Cover> cv;int maxm=1<<k;
 for(int m=1;m<maxm;m++){
   bool ok=true;int privatebits=0;for(int x:r){int v=m&x;if(!v){ok=false;break;}if(!(v&(v-1)))privatebits|=v;}if(!ok||privatebits!=m)continue;
   int sz=__builtin_popcount((unsigned)m);cv.push_back({m,sz});
 }
 int caps[8],acc[8]={};
 for(int n=1;n<=maxn;n++){
  for(int j=0;j<k;j++)caps[j]=28*n*w[j]/(3*d);
  vector<Cover> v;for(auto c:cv){bool good=true;for(int j=0;j<k;j++)if((c.mask>>j&1)&&c.size>caps[j])good=false;if(good)v.push_back(c);}
  auto go=[&](auto&&self,int at,int left)->bool{if(!left)return true;for(int i=at;i+(n<=4?left:1)<=(int)v.size();i++){auto c=v[i];bool good=true;for(int j=0;j<k;j++)if((c.mask>>j&1)&&acc[j]+c.size>caps[j]){good=false;break;}if(!good)continue;for(int j=0;j<k;j++)if(c.mask>>j&1)acc[j]+=c.size;bool yes=self(self,i+(n<=4),left-1);for(int j=0;j<k;j++)if(c.mask>>j&1)acc[j]-=c.size;if(yes)return true;}return false;};
  if(go(go,0,n)){certs[n]++;return true;}
 }
 return false;
}
vector<int> unpack(uint64_t a,int n){vector<int> r;for(int i=0;i<n;i++)r.push_back((a>>(8*i))&255);return r;}
uint64_t pack(vector<int>r){sort(r.begin(),r.end());uint64_t a=0;for(int i=(int)r.size()-1;i>=0;i--)a=(a<<8)|r[i];return a;}
struct Sig{int b;array<int,8> pair{};bool operator<(const Sig& s)const{return b<s.b||(b==s.b&&pair<s.pair);}bool operator==(const Sig&s)const{return b==s.b&&pair==s.pair;}};
uint64_t canon(const vector<int>&r){
 int n=r.size();unsigned cols[8]={};int base[8];for(int j=0;j<k;j++){for(int i=0;i<n;i++)if(r[i]>>j&1)cols[j]|=1<<i;base[j]=16*w[j]+__builtin_popcount(cols[j]);}
 array<Sig,8> sig;array<int,8> order;for(int i=0;i<k;i++){order[i]=i;sig[i].b=base[i];for(int j=0;j<k;j++)sig[i].pair[j]=16*base[j]+__builtin_popcount(cols[i]&cols[j]);sort(sig[i].pair.begin(),sig[i].pair.begin()+k);}
 sort(order.begin(),order.begin()+k,[&](int a,int b){return sig[a]<sig[b];});
 uint64_t best=~0ull;
 auto eval=[&](){int rr[8]={};for(int j=0;j<k;j++){unsigned c=cols[order[j]];while(c){int i=__builtin_ctz(c);c&=c-1;rr[i]|=1<<j;}}sort(rr,rr+n);uint64_t v=0;for(int i=n-1;i>=0;i--)v=(v<<8)|rr[i];best=min(best,v);};
 auto go=[&](auto&&self,int i)->void{if(i==k){eval();return;}int j=i+1;while(j<k&&sig[order[i]]==sig[order[j]])j++;
   // Identical incidence columns need not be permuted among themselves.
   sort(order.begin()+i,order.begin()+j,[&](int a,int b){return cols[a]<cols[b];});
   do{self(self,j);}while(next_permutation(order.begin()+i,order.begin()+j,[&](int a,int b){return cols[a]<cols[b];}));
 };go(go,0);return best;
}
void fail(const vector<int>&r){cerr<<"FAIL k="<<k<<" d="<<d<<" weights=";for(int j=0;j<k;j++)cerr<<w[j]<<',';cerr<<" rows=";for(int x:r)cerr<<x<<',';cerr<<endl;exit(2);}
void check(const vector<int>&r){++orbits;if(rk(r)<k)return;++cases;if(!cert(r,4)&&!cert(r,12))fail(r);}
uint64_t comb(int n,int m){if(m>n)return 0;uint64_t x=1;for(int j=1;j<=m;j++)x=x*(n-j+1)/j;return x;}
void allfamilies(){
 int n=min(8,(int)allrows.size());if(n==(int)allrows.size()){check(allrows);return;}
 // Small raw family counts: direct rank and cover check, avoids canonicalization overhead.
 if(comb(allrows.size(),n)<=10000){vector<int>r;auto go=[&](auto&&self,int i){if((int)r.size()==n){check(r);return;}for(int j=i;j+n-(int)r.size()<=(int)allrows.size();j++){r.push_back(allrows[j]);self(self,j+1);r.pop_back();}};go(go,0);return;}
 // Canonical augmentation: each level represents every eligible row set modulo
 // permutations of equally weighted columns. Rank can increase by at most one
 // per remaining row, so insufficient-rank prefixes cannot extend to rank k.
 unordered_set<uint64_t> layer{0},next;vector<int>r;
 for(int m=0;m<n;m++){
  next.clear();
  for(auto a:layer){r=unpack(a,m);if(rk(r)+n-m<k)continue;
   unsigned cols[8]={};for(int j=0;j<k;j++)for(int i=0;i<m;i++)if(r[i]>>j&1)cols[j]|=1<<i;
   for(int x:allrows){if(find(r.begin(),r.end(),x)!=r.end())continue;
    bool ok=true;for(int i=0;i<k&&ok;i++)if(!(x>>i&1))for(int j=i+1;j<k;j++)if(w[i]==w[j]&&cols[i]==cols[j]&&(x>>j&1)){ok=false;break;}
    if(!ok)continue;r.push_back(x);auto c=canon(r);next.insert(c);r.pop_back();
   }
  }
  layer.swap(next);
 }
 for(auto a:layer)check(unpack(a,n));
}
int main(int argc,char**argv){for(int i=1;i<61;i++)for(int j=1;j<61;j++)if(i*j%61==1)invs[i]=j;int skip=argc>1?atoi(argv[1]):0,stop=argc>2?atoi(argv[2]):10000000,id=0;while(cin>>k>>d){for(int j=0;j<k;j++)cin>>w[j];++id;if(id<=skip)continue;if(id>stop)break;allrows.clear();for(int m=1;m<(1<<k);m++){int s=0;for(int j=0;j<k;j++)if(m>>j&1)s+=w[j];if(s==d)allrows.push_back(m);}assert(rk(allrows)==k);++checked;if(cert(allrows,4)){++fullpass;continue;}auto oo=orbits,cc=cases;allfamilies();cout<<"profile="<<id<<" k="<<k<<" d="<<d<<" rows="<<allrows.size()<<" orbits="<<orbits-oo<<" cases="<<cases-cc<<endl;}
cerr<<"PASS checked="<<checked<<" fullpass="<<fullpass<<" orbits="<<orbits<<" cases="<<cases<<" certs=";for(int n=1;n<=12;n++)cerr<<certs[n]<<',';cerr<<endl;}
