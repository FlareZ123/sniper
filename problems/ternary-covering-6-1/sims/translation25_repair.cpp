// Exhaust exact removal/repair neighborhoods around quotient seeds.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
struct M{
 array<uint64_t,4>a{};
 void set(int x){a[x/64]|=1ull<<(x%64);}
 bool none()const{return !(a[0]|a[1]|a[2]|a[3]);}
 int count()const{int n=0;for(auto x:a)n+=__builtin_popcountll(x);return n;}
 M operator|(M b)const{M r;for(int i=0;i<4;i++)r.a[i]=a[i]|b.a[i];return r;}
 M operator&(M b)const{M r;for(int i=0;i<4;i++)r.a[i]=a[i]&b.a[i];return r;}
 M minus(M b)const{M r;for(int i=0;i<4;i++)r.a[i]=a[i]&~b.a[i];return r;}
 int first()const{for(int i=0;i<4;i++)if(a[i])return 64*i+__builtin_ctzll(a[i]);return -1;}
};
M B[243],FULL;
vector<int> nb[243],seed,added;
bool banned[243],rem[243];
int n;
int add(int a,int b){int x=0,p=1;for(int i=0;i<5;i++,p*=3){x+=(a%3+b%3)%3*p;a/=3;b/=3;}return x;}
uint64_t nodes=0,leaves=0;
bool dfs(M U,int r){
 nodes++;
 if(U.none())return true;
 if(!r||U.count()>13*r)return false;
 int best=14,pt=-1;
 for(M S=U;!S.none();){
  int x=S.first();M b;b.set(x);S=S.minus(b);
  int k=0;for(int c:nb[x])if(!banned[c])k++;
  if(!k)return false;if(k<best){best=k;pt=x;}
 }
 vector<pair<int,int>>opts;
 for(int c:nb[pt])if(!banned[c])opts.emplace_back(-(B[c]&U).count(),c);
 sort(opts.begin(),opts.end());
 vector<int>skipped;
 for(auto [w,c]:opts){
  if(-w+(r-1)*13<U.count())break;
  banned[c]=true;added.push_back(c);
  if(dfs(U.minus(B[c]),r-1))return true;
  added.pop_back();skipped.push_back(c);
 }
 for(int c:skipped)banned[c]=false;
 return false;
}
bool choose(int lo,int r,int total){
 if(!r){
  leaves++;M I;
  for(int i=0;i<n;i++)if(!rem[i])I=I|B[seed[i]];
  return dfs(FULL.minus(I),25-n+total);
 }
 for(int i=lo;i<=n-r;i++){rem[i]=true;if(choose(i+1,r-1,total))return true;rem[i]=false;}
 return false;
}
int main(int argc,char**argv){
 assert(argc>=4);
 int R=atoi(argv[1]),w=atoi(argv[2]),d0=0,p=1;
 assert(w>=3&&w<=6);
 for(int j=0;j<w-1;j++,p*=3)d0+=p;
 for(int i=3;i<argc;i++){int a=atoi(argv[i]);assert(a>=0&&a<243&&!banned[a]);seed.push_back(a);banned[a]=true;}
 n=seed.size();assert(R>=0&&R<=n);
 for(int a=0;a<243;a++){
  FULL.set(a);
  for(int d:{0,1,2,3,6,9,18,27,54,81,162,d0,2*d0}){int x=add(a,d);B[a].set(x);nb[a].push_back(x);}
 }
 for(int r=max(0,n-25);r<=R;r++){
  if(choose(0,r,r)){
   M cov;int count=0;
   for(int i=0;i<n;i++)if(!rem[i]){cout<<seed[i]<<" ";cov=cov|B[seed[i]];count++;}
   for(int a:added){cout<<a<<" ";cov=cov|B[a];count++;}
   assert(count<=25&&FULL.minus(cov).none());cout<<"\n";return 0;
  }
  cerr<<"r="<<r<<" leaves="<<leaves<<" nodes="<<nodes<<"\n";
 }
 cout<<"NO REPAIR\n";
}
