#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <vector>
#include <unordered_map>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using P=array<int,18>;
using Edge=pair<int,int>;
struct Hash{size_t operator()(const P&a)const{size_t h=0;for(int x:a)h=h*1000003u+x;return h;}};
int C[18][18];
vector<Edge>E;
array<unsigned,17> original;
void flip(array<unsigned,17>&g,Edge e){auto [u,v]=e;g[u]^=1u<<v;g[v]^=1u<<u;}
bool connected(const array<unsigned,17>&g,int n){
 unsigned seen=1,todo=1;
 while(todo){
  int i=__builtin_ctz(todo);todo&=todo-1;
  unsigned a=g[i]&~seen;todo|=a;seen|=a;
 }
 return seen==(1u<<n)-1;
}
P poly(const array<unsigned,17>&g,int n,unsigned cover){
 int k=__builtin_popcount(cover),M=1<<k;
 assert(k<=7);
 int f[128]={},bad[128]={};
 unsigned c[7]={};int v[7]={},p=0;
 for(unsigned b=cover;b;b&=b-1)v[p++]=__builtin_ctz(b);
 for(int i=0;i<k;i++)for(int j=0;j<k;j++)
  if(g[v[i]]>>v[j]&1)c[i]|=1u<<j;
 for(int u=0;u<n;u++)if(!(cover>>u&1)){
  assert((g[u]&~cover)==0);
  unsigned b=0;
  for(int j=0;j<k;j++)if(g[u]>>v[j]&1)b|=1u<<j;
  f[b]++;
 }
 for(int j=0;j<k;j++)for(int s=0;s<M;s++)if(s>>j&1)f[s]+=f[s^(1<<j)];
 P a{};
 for(int s=0;s<M;s++){
  if(s){int j=__builtin_ctz((unsigned)s),t=s&(s-1);bad[s]=bad[t]||((c[j]&t)!=0);}
  if(!bad[s]){
   int l=__builtin_popcount((unsigned)s),b=f[(M-1)^s];
   for(int j=0;j<=b;j++)a[l+j]+=C[b][j];
  }
 }
 return a;
}
int degree(const P&a){for(int i=17;i>=0;i--)if(a[i])return i;return -1;}
cpp_int gcd(cpp_int a,cpp_int b){
 if(a<0)a=-a;if(b<0)b=-b;
 while(b!=0){cpp_int r=a%b;a=b;b=r;}
 return a;
}
bool stable(const P&a){
 int d=degree(a),m=d/2+2;
 vector<cpp_int>A(m),B(m);
 for(int i=0;i<=d;i++)(i%2?B:A)[i/2]=a[d-i];
 if(A[0]<=0||B[0]<=0)return false;
 for(int i=2;i<=d;i++){
  vector<cpp_int>D(m);
  for(int j=0;j<m-1;j++)D[j]=B[0]*A[j+1]-A[0]*B[j+1];
  if(D[0]<=0)return false;
  cpp_int z=0;for(auto x:D)z=gcd(z,x);
  for(auto&x:D)x/=z;
  A=move(B);B=move(D);
 }
 return true;
}
void run(int n,bool extra){
 int m=E.size();
 vector<Edge> non;
 for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(!(original[u]>>v&1))non.push_back({u,v});
 unordered_map<P,bool,Hash>cache;
 for(int d=m-20;d<=m-18;d++){
  const int aCount=d-(m-20);
  long long proposals=0,conn=0,cv[18]={},activeCounts[18]={},newPol=0;
  auto evaluate=[&](array<unsigned,17>g,unsigned cover){
   proposals++;
   if(!extra){
    if(!connected(g,n))return;
    activeCounts[n]++;
   }else{
    unsigned used=0;for(int u=0;u<n;u++)if(g[u])used|=1u<<u;
    if((used&32767u)==32767u)return; // all original vertices active: ordinary census
    if(!used)return;
    unsigned seen=used&-used,todo=seen;
    while(todo){int u=__builtin_ctz(todo);todo&=todo-1;unsigned a=g[u]&~seen;todo|=a;seen|=a;}
    if(seen!=used)return;
    activeCounts[__builtin_popcount(used)]++;
   }
   conn++;
   auto a=poly(g,n,cover);
   assert(a[0]==1&&a[1]==n&&a[2]==n*(n-1)/2-20);
   cv[n-degree(a)]++;
   auto [it,newEntry]=cache.emplace(a,false);
   if(newEntry){newPol++;it->second=stable(a);}
   if(!it->second){
    cerr<<"NONSTRICT n="<<n<<" d="<<d<<" poly=";for(int x:a)cerr<<x<<",";
    cerr<<" edges=";for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(g[u]>>v&1)cerr<<u<<"-"<<v<<",";
    cerr<<endl;exit(1);
   }
  };
  auto add=[&](array<unsigned,17>g){
   if(aCount==0){evaluate(g,31);return;}
   for(int i=0;i<(int)non.size();i++){
    auto h=g;flip(h,non[i]);unsigned cover=31;
    if(non[i].first>=5)cover|=1u<<non[i].first;
    if(aCount==1){evaluate(h,cover);continue;}
    for(int j=i+1;j<(int)non.size();j++){
     auto q=h;flip(q,non[j]);unsigned c=cover;
     if(non[j].first>=5)c|=1u<<non[j].first;
     evaluate(q,c);
    }
   }
  };
  auto del=[&](auto&&self,array<unsigned,17>g,int i,int left)->void{
   if(!left){add(g);return;}
   for(int j=i;j<=m-left;j++){auto h=g;flip(h,E[j]);self(self,h,j+1,left-1);}
  };
  del(del,original,0,d);
  cout<<"m0="<<m<<" n="<<n<<" d="<<d<<" proposals="<<proposals<<" connected="<<conn<<" new_polynomials="<<newPol<<" covers=";
  for(int j=1;j<=7;j++)cout<<cv[j]<<",";
  cout<<" active_orders=";for(int j=1;j<=17;j++)if(activeCounts[j])cout<<j<<":"<<activeCounts[j]<<",";
  cout<<" cumulative="<<cache.size()<<endl;
 }
}
int main(int argc,char**argv){
 for(int i=0;i<18;i++){C[i][0]=1;for(int j=1;j<=i;j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}
 vector<vector<int>>nb={{3,4},{2},{0,1,2,3,4},{0},{0,4},{2,4},{1,4},{0,1,2,3},{1},{3}};
 for(int j=0;j<10;j++)for(int u:nb[j])E.push_back({u,j+5});
 int n=argc>1?atoi(argv[1]):15;
 int m0=argc>2?atoi(argv[2]):21;
 assert(n>=15&&n<=17&&(m0==21||m0==22));
 if(m0==22)E={{0,6},{0,7},{0,8},{0,9},{0,12},{1,6},{1,8},{1,9},{1,10},{1,14},{2,5},{2,6},{2,8},{2,12},{3,6},{3,7},{3,10},{3,13},{4,7},{4,8},{4,11},{4,14}};
 assert((int)E.size()==m0);
 for(auto e:E)flip(original,e);
 P a=poly(original,15,31);
 P expected=m0==21?P{1,15,84,236,373,360,241,124,45,10,1}:P{1,15,83,226,344,330,231,123,45,10,1};
 assert(connected(original,15)&&a==expected&&!stable(a));
 bool extra=argc>3&&atoi(argv[3])==1;
 assert(!extra||n==17);
 run(n,extra);
}
