#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using U=uint64_t;
int D,N;struct Ord{array<int,8> p;int s;};vector<Ord> O;vector<uint8_t>K3,K4;int B[5],best;U bcases=0,bprune=0,apass=0,atriples=0;int pc(int x){return __builtin_popcount(x);}
int k(vector<int> ids){int used=0,cost=0;while(used!=(1<<D)-1){int pos=0,neg=0;for(int j:ids){int k=0;while(used>>O[j].p[k]&1)++k;int b=1<<O[j].p[k];if(O[j].s&b)pos|=b;else neg|=b;}if(pos&neg)used|=pos&neg;else{used|=pos|neg;++cost;}}return cost;}
int idx3(int a,int b,int c){return (a*N+b)*N+c;}int idx4(int a,int b,int c,int d){return ((a*N+b)*N+c)*N+d;}int k3(int a,int b,int c){return K3[idx3(a,b,c)];}int k4(int a,int b,int c,int d){return K4[idx4(a,b,c,d)];}
void init(){array<int,8>p{};iota(p.begin(),p.begin()+D,0);do{for(int s=0;s<(1<<D);++s)O.push_back({p,s});}while(next_permutation(p.begin(),p.begin()+D));N=O.size();assert(N<=48);K3.resize(N*N*N);K4.resize(N*N*N*N);for(int a=0;a<N;++a)for(int b=a;b<N;++b)for(int c=b;c<N;++c){int v=k({a,b,c});array<int,3>x={a,b,c};do{K3[idx3(x[0],x[1],x[2])]=v;}while(next_permutation(x.begin(),x.end()));for(int d=c;d<N;++d){int v=k({a,b,c,d});array<int,4>x={a,b,c,d};do{K4[idx4(x[0],x[1],x[2],x[3])]=v;}while(next_permutation(x.begin(),x.end()));}}}
void test(int cb){++bcases;if(cb>=best){++bprune;return;}vector<pair<int,int>>as;for(int a=0;a<N;++a){int v=0;for(int i=0;i<5;++i)for(int j=i+1;j<5;++j)v+=3*k3(a,B[i],B[j]);as.push_back({v,a});}sort(as.begin(),as.end());if(cb+3*as[0].first>=best){++bprune;return;}++apass;for(int i=0;i<N;++i){int u=as[i].first;if(cb+3*u>=best)break;for(int j=i;j<N;++j){int v=as[j].first;if(cb+u+2*v>=best)break;for(int l=j;l<N;++l){int c=cb+u+v+as[l].first;if(c>=best)break;++atriples;for(int b:B)c+=3*k4(as[i].second,as[j].second,as[l].second,b);if(c<best){best=c;cout<<"DEFICIT d="<<D<<" cost="<<best<<" A="<<as[i].second<<","<<as[j].second<<","<<as[l].second<<" B=";for(int b:B)cout<<b<<",";cout<<endl;}}}}}
void rec(int i,int cb){if(i==5){test(cb);return;}for(int b=B[i-1];b<N;++b){int add=0;for(int j=0;j<i;++j)for(int l=j+1;l<i;++l)add+=4*k3(B[j],B[l],b);B[i]=b;rec(i+1,cb+add);}}
int main(int argc,char**argv){D=argc>1?atoi(argv[1]):3;assert(D==2||D==3);init();best=19*D;B[0]=0;rec(1,0);cout<<"d="<<D<<" types="<<N<<" Bcases="<<bcases<<" Bprune="<<bprune<<" Apass="<<apass<<" Atriples="<<atriples<<" min="<<best<<endl;}
