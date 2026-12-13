#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
struct Matching{int s,t;};
void rec(int z,int i,int p,vector<int>&a,vector<vector<int>>&out){
 if(i==z){out.push_back(a);return;}
 for(int v=p;v<=i;v++){a[i]=v;rec(z,i+1,v,a,out);}
}
struct Band{vector<int>a,b;vector<U>one,zero;};
int main(int argc,char**argv){
 int z=argc>1?atoi(argv[1]):5;assert(z>=1&&z<=7);
 vector<vector<int>> A;vector<int>a(z);rec(z,0,0,a,A);
 int C=A.size(),n=1<<z,full=n-1;
 vector<vector<Matching>> P(z+1);
 for(int s=0;s<n;s++)for(int t=0;t<n;t++)
  if(__builtin_popcount(s)==__builtin_popcount(t))
   P[__builtin_popcount(s)].push_back({s,t});
 vector<int>off(z+2);
 for(int d=0;d<=z;d++)off[d+1]=off[d]+(P[d].size()+63)/64;
 int L=off[z+1];vector<Band>B;B.reserve(C*C);
 // Precompute matching masks, indexing complements in the same layout.
 for(auto &a:A)for(auto &b0:A){
  Band b;b.a=a;
  for(int i=0;i<z;i++)b.b.push_back(z-1-b0[z-1-i]);
  b.one.resize(L);b.zero.resize(L);
  auto ok=[&](int s,int t){
   while(s){int u=__builtin_ctz(s),v=__builtin_ctz(t);
    if(v<b.a[u]||v>b.b[u])return false;s&=s-1;t&=t-1;}
   return true;};
  for(int d=0;d<=z;d++)for(int k=0;k<int(P[d].size());k++){
   auto [s,t]=P[d][k];
   if(ok(s,t))b.one[off[d]+k/64]|=U(1)<<(k%64);
   if(ok(full^s,full^t))b.zero[off[d]+k/64]|=U(1)<<(k%64);
  }
  B.push_back(move(b));
 }
 uint64_t trials=0;vector<int>f(z+1);
 for(int x=0;x<int(B.size());x++){
  for(int y=x;y<int(B.size());y++){
   f[0]=f[z]=1;
   for(int d=1;d<z;d++){
    int t=0;for(int w=off[d];w<off[d+1];w++)
     t+=__builtin_popcountll(B[x].one[w]&B[y].zero[w]);
    f[d]=t;
   }
   for(int d=1;d<z;d++){
    long long slack=1LL*f[d]*f[d]*d*(z-d)-1LL*f[d-1]*f[d+1]*(d+1)*(z-d+1);
    if(slack<0){
     cout<<"FAIL z="<<z<<" x="<<x<<" y="<<y<<" d="<<d<<" slack="<<slack<<"\n";
     for(int i:f)cout<<i<<",";cout<<"\n";
     for(int i:{x,y}){
      for(int j:B[i].a)cout<<j<<",";cout<<"\n";
      for(int j:B[i].b)cout<<j<<",";cout<<"\n";
     }
     return 1;
    }
   }
   trials++;
  }
  if(x%1000==0)cerr<<"z="<<z<<" x="<<x<<"/"<<B.size()<<"\n";
 }
 cout<<"PASS z="<<z<<" Catalan="<<C<<" bands="<<B.size()
     <<" unordered pairs="<<trials<<" ordered pairs="<<uint64_t(B.size())*B.size()<<"\n";
}
