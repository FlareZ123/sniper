// Four-dimensional loss-ray census; adapted from A131's weighted-tails45.cpp.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using A=array<int,4>; using B=array<int,6>;
template<size_t N> array<int,N> canon(array<int,N> a){int g=0; for(int x:a)g=gcd(g,x);if(!g)return a;for(int x:a)if(x){if(x<0)g=-g;break;}for(int&x:a)x/=g;return a;}
template<size_t N> bool zero(const array<int,N>&a){return all_of(a.begin(),a.end(),[](int x){return x==0;});}
struct Hash {template<size_t N> size_t operator()(const array<int,N>&a) const {size_t h=0;for(int x:a)h=h*1000003u+static_cast<uint32_t>(x);return h;}};
int dot(A a,A b){int s=0;for(int i=0;i<4;i++)s+=a[i]*b[i];return s;}
A sub(A a,A b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
B wedge2(A a,A b){B w{};int k=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)w[k++]=a[i]*b[j]-a[j]*b[i];return w;}
int minor3(A a,A b,A c,int i,int j,int k){return a[i]*(b[j]*c[k]-b[k]*c[j])-a[j]*(b[i]*c[k]-b[k]*c[i])+a[k]*(b[i]*c[j]-b[j]*c[i]);}
A cross3(A a,A b,A c){return {minor3(a,b,c,1,2,3),-minor3(a,b,c,0,2,3),minor3(a,b,c,0,1,3),-minor3(a,b,c,0,1,2)};}
vector<pair<int,A>> run(A H,int target){
 vector<A> V,U;array<int,5>w={0,1,2,3,4};do{A v{};int s=0;for(int i=0;i<4;i++){s+=w[i];v[i]=s-i*(i+1)/2;}V.push_back(v);bool ok=true;for(int i=0;i<4;i++)if(v[i]>H[i])ok=false;if(ok)U.push_back(v);}while(next_permutation(w.begin(),w.end()));
 set<A> ns;for(A a:U)for(A b:U){A d=sub(a,b);if(*min_element(d.begin(),d.end())<0&&*max_element(d.begin(),d.end())>0)ns.insert(canon(d));}
 vector<A>N(ns.begin(),ns.end());int min1=1000;for(A a:N){set<B>s;for(A v:U)s.insert(wedge2(a,v));min1=min(min1,(int)s.size());}assert(min1>target);
 cerr<<"U="<<U.size()<<" N="<<N.size()<<" rank1_min="<<min1<<endl;
 unordered_set<B,Hash> spans;int low2=0;
 for(size_t i=0;i<N.size();i++)for(size_t j=i+1;j<N.size();j++){
  A a=N[i],b=N[j];B k=canon(wedge2(a,b));if(zero(k)||!spans.insert(k).second)continue;
  set<A>s;for(A v:U)s.insert(cross3(a,b,v));if((int)s.size()<=target){low2++;bool impossible=false;for(int h=-8;h<=8;h++)for(int t=-8;t<=8;t++)if(h||t){A d;for(int r=0;r<4;r++)d[r]=h*a[r]+t*b[r];if(!zero(d)&&*min_element(d.begin(),d.end())>=0)impossible=true;}if(!impossible){cerr<<"Unexcluded rank-2 plane count="<<s.size()<<" h=";for(int z:a)cerr<<z<<",";cerr<<" k=";for(int z:b)cerr<<z<<",";cerr<<endl;abort();}}
 }
 cerr<<"rank2_spans="<<spans.size()<<" excluded_low2="<<low2<<endl;
 unordered_set<A,Hash> rays;for(size_t i=0;i<N.size();i++)for(size_t j=i+1;j<N.size();j++)for(size_t k=j+1;k<N.size();k++){A g=canon(cross3(N[i],N[j],N[k]));if(*min_element(g.begin(),g.end())>0)rays.insert(g);}
 vector<pair<int,A>> small;int minimum=1000;for(A g:rays){int D=dot(g,H);int q[120],n=0;for(A v:V){int x=dot(g,v);if(x<=D)q[n++]=x;}sort(q,q+n);int count=unique(q,q+n)-q;minimum=min(minimum,count);if(count<=target)small.emplace_back(count,g);}sort(small.begin(),small.end());cout<<"target="<<target<<" V="<<V.size()<<" U="<<U.size()<<" N="<<N.size()<<" rank1_min="<<min1<<" rank2_spans="<<spans.size()<<" excluded_low2="<<low2<<" rank3_rays="<<rays.size()<<" minimum="<<minimum<<" small="<<small.size()<<endl;for(auto [c,g]:small){cout<<c<<": ";for(int z:g)cout<<z<<",";cout<<endl;}return small;
}

// Literal 8-input loss vectors for the bounded integer-prefix exceptional cases.
void check7(){
 vector<array<int,7>> V;array<int,8>w={0,1,2,3,4,5,6,7};do{array<int,7>v{};int s=0;for(int i=0;i<7;i++){s+=w[i];v[i]=s-i*(i+1)/2;}V.push_back(v);}while(next_permutation(w.begin(),w.end()));assert(V.size()==40320);
 // The proof needs only the uniform trailing case here; doubled cases handled analytically.
 int tested=0,best=10000,eq=0;
 for(int x=1;x<=7;x++)for(int y=1;x+2*y<=7;y++)for(int z=1;z<=20;z++){
  array<int,7>g={x,y,z,1,1,1,1};int D=0;for(int i=0;i<7;i++)D+=(i+1)*g[i];vector<bool>seen(D);int cnt=0;
  for(auto v:V){int d=0;for(int i=0;i<7;i++)d+=v[i]*g[i];if(d<D&&!seen[d]){seen[d]=true;cnt++;if(cnt>28)break;}}
  assert(cnt>=28);if(cnt==28){eq++;assert(x==1&&y==1&&z==1);}else assert(x!=1||y!=1||z!=1);best=min(best,cnt);tested++;
 }
 assert(best==28&&eq==1);cout<<"n7 bounded prefix: "<<tested<<" cases, minimum "<<best<<", equality "<<eq<<endl;
}
void spectrum(){
 vector<A>V;array<int,5>w={0,1,2,3,4};do{A v{};int s=0;for(int i=0;i<4;i++){s+=w[i];v[i]=s-i*(i+1)/2;}V.push_back(v);}while(next_permutation(w.begin(),w.end()));
 for(A g:vector<A>{{1,1,1,1},{1,1,1,2},{2,1,1,1},{1,1,2,1},{1,2,1,1}}){set<int>vals;for(A v:V)vals.insert(dot(g,v));int R=*vals.rbegin();assert(*vals.begin()==0&&int(vals.size())==R+1);cout<<"spectrum ";for(int x:g)cout<<x<<",";cout<<": [0,"<<R<<"]"<<endl;}
}
int main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;if(mode==0||mode==1){auto a=run({3,4,5,6},21);assert((a==vector<pair<int,A>>{{19,{1,1,1,1}}}));}if(mode==0||mode==2){auto a=run({4,5,6,7},28);assert((a==vector<pair<int,A>>{{21,{1,1,1,1}},{25,{1,1,1,2}},{25,{2,1,1,1}},{27,{1,1,2,1}},{27,{1,2,1,1}}}));spectrum();check7();}}
