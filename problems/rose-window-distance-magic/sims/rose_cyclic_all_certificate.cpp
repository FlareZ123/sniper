// Exhaustive cyclic coverage census, including raw signed linkage recovery.
// Build: g++ -O3 -std=c++17 rose_cyclic_all_certificate.cpp -o rose_cyclic_all
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <set>
#include <map>
#include <numeric>
using namespace std;using U=uint64_t;using Off=array<int,4>;using Pat=array<Off,3>;const U FULL=(1ull<<48)-1;
Pat frame(Off v){auto[a,b,c,d]=v;return {v,Off{(-a-b+c-d)/2,(a-b+c+d)/2,(-a-b-c+d)/2,(a-b-c-d)/2},Off{(-a+b-c+d)/2,(-a-b-c-d)/2,(a+b-c-d)/2,(-a+b+c-d)/2}};}
int mod(int x,int m){x%=m;return x<0?x+m:x;}
using TShape=array<array<int,2>,2>;using Shape=array<TShape,3>;
TShape canon(TShape x){for(auto&a:x)sort(a.begin(),a.end());sort(x.begin(),x.end());TShape y=x;for(auto&a:y)for(int&v:a)v=48-v;for(auto&a:y)sort(a.begin(),a.end());sort(y.begin(),y.end());return min(x,y);}
Shape canonical(Pat F){Shape s{};for(int t=0;t<3;t++){for(int i=0;i<4;i++){int a=mod(F[t][i],96);s[t][i/2][i%2]=min(a,96-a);}s[t]=canon(s[t]);}sort(s.begin()+1,s.end());return s;}
Shape multiply(Shape s,int k){for(auto& x:s){for(auto&a:x)for(int&v:a){int m=mod(v*k,96);v=min(m,96-m);}x=canon(x);}sort(s.begin()+1,s.end());return s;}
Shape orbit(Shape s){Shape ans=s;for(int k=1;k<48;k+=2)if(gcd(k,96)==1)ans=min(ans,multiply(s,k));return ans;}
bool valid(Shape s){for(auto q:s)for(auto p:q)if(!p[0]||p[1]==48||p[0]==p[1])return false;return true;}
vector<pair<U,int>> opts(TShape x,int t,bool restrictC){vector<pair<U,int>> r;for(int C=(t==0);C<96;C+=2){if(restrictC&&C>23)break;U m=0;for(int j=0;j<2;j++)for(int a:x[j])for(int s:{-1,1}){int L=(j==0?C:-C)+s*a;assert(L%2);m|=1ull<<mod((L-1)/2,48);}if(__builtin_popcountll(m)==8)r.push_back({m,C});}return r;}
vector<Shape> shapes[2];
uint32_t pack(int a,int b,int c){return (a/2)|((b/2)<<6)|((c/2)<<12);}
struct Entry{U m;uint32_t id,centers;};
void gen(int side){set<Shape> seen;long long passed=0,all=0;for(int a=0;a<96;a+=2)for(int b=0;b<96;b+=2)for(int c=0;c<96;c+=2)for(int d=0;d<96;d+=2){auto hom=[&](int a,int b){return a%4==2*side&&b%4==2*side;};if(!((hom(a,b)&&c%4!=d%4)||(hom(c,d)&&a%4!=b%4)))continue;all++;Pat F=frame({a,b,c,d});auto sh=canonical(F);if(!valid(sh))continue;passed++;seen.insert(sh);}for(auto s:seen)if(side||orbit(s)==s)shapes[side].push_back(s);cerr<<"side="<<side<<" all="<<all<<" passed="<<passed<<" distinct="<<seen.size()<<" selected="<<shapes[side].size()<<"\n";assert(all==1327104&&passed==(side?929280:760320)&&seen.size()==(side?7260:5940));}
template<class F> void enumerate(const Shape&s,bool restrictC,F&& fun){auto A=opts(s[0],0,restrictC),B=opts(s[1],1,false),C=opts(s[2],2,false);for(auto [a,x]:A)for(auto [b,y]:B)if(!(a&b))for(auto [c,z]:C)if(!((a|b)&c))fun(a|b|c,pack(x,y,z));}
void printshape(ostream& o,Shape s){for(auto t:s)for(auto a:t)for(int v:a)o<<v<<" ";}
int main(){gen(0);gen(1);vector<Entry> masks;for(uint32_t i=0;i<shapes[0].size();i++)enumerate(shapes[0][i],true,[&](U m,uint32_t c){masks.push_back({m,i,c});});cerr<<"side0 records="<<masks.size()<<"\n";sort(masks.begin(),masks.end(),[](auto a,auto b){return a.m<b.m;});unordered_map<U,pair<uint32_t,uint32_t>> index;for(uint32_t i=0;i<masks.size();){uint32_t j=i+1;while(j<masks.size()&&masks[j].m==masks[i].m)j++;index[masks[i].m]={i,j};i=j;}cerr<<"side0 masks="<<index.size()<<"\n";uint64_t trials=0,matches=0;set<pair<uint32_t,uint32_t>>pairs;for(uint32_t j=0;j<shapes[1].size();j++){enumerate(shapes[1][j],false,[&](U m,uint32_t c){trials++;auto it=index.find(FULL^m);if(it==index.end())return;for(uint32_t k=it->second.first;k<it->second.second;k++){auto e=masks[k];matches++;if(pairs.insert({e.id,j}).second){cout<<"PAIR "<<e.id<<" "<<j<<" ";printshape(cout,shapes[0][e.id]);printshape(cout,shapes[1][j]);cout<<e.centers<<" "<<c<<"\n";}}});}cerr<<"done trials="<<trials<<" matches="<<matches<<" pairs="<<pairs.size()<<"\n";
assert(shapes[0].size()==765&&shapes[1].size()==7260&&masks.size()==76521&&index.size()==75931&&trials==2948832&&matches==4&&pairs.size()==4);
map<Shape,set<uint32_t>> wanted[2];for(auto [i,j]:pairs){wanted[0][shapes[0][i]].insert(i);wanted[1][shapes[1][j]].insert(j);}map<pair<int,uint32_t>,int> counts;
for(int s=0;s<2;s++)for(int a=0;a<96;a+=2)for(int b=0;b<96;b+=2)for(int c=0;c<96;c+=2)for(int d=0;d<96;d+=2){auto hom=[&](int a,int b){return a%4==2*s&&b%4==2*s;};if(!((hom(a,b)&&c%4!=d%4)||(hom(c,d)&&a%4!=b%4)))continue;auto sh=canonical(frame({a,b,c,d}));auto it=wanted[s].find(sh);if(it==wanted[s].end())continue;for(auto id:it->second){counts[{s,id}]++;cout<<"RAW "<<s<<" "<<id<<" "<<a<<" "<<b<<" "<<c<<" "<<d<<"\n";}}assert(counts.size()==8);for(auto [k,n]:counts)assert(n==128);}
