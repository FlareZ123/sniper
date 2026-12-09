// Exact sparse digit-seed census. g++ -O3 -std=c++17
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <unordered_map>
#include <set>
#include <vector>
using namespace std;using U=uint64_t;using Off=array<int,4>;using Pat=array<Off,3>;const U FULL=(1ull<<48)-1;
Pat frame(Off v){auto[a,b,c,d]=v;return {v,Off{(-a-b+c-d)/2,(a-b+c+d)/2,(-a-b-c+d)/2,(a-b-c-d)/2},Off{(-a+b-c+d)/2,(-a-b-c-d)/2,(a+b-c-d)/2,(-a+b+c-d)/2}};}
vector<int> L;map<int,int> idx;int M;
using TShape=array<array<int,2>,2>;using Shape=array<TShape,3>;
Shape canon(Pat f){Shape s{};for(int t=0;t<3;t++){for(int i=0;i<4;i++)s[t][i/2][i%2]=abs(f[t][i]);for(auto&a:s[t])sort(a.begin(),a.end());sort(s[t].begin(),s[t].end());}sort(s.begin()+1,s.end());return s;}
bool valid(Pat f){for(auto a:f){for(int&x:a)x=abs(x);sort(a.begin(),a.end());if(!a[0]||a[3]>M||adjacent_find(a.begin(),a.end())!=a.end())return false;}return true;}
U tile(Off v,int C){U m=0;for(int i=0;i<4;i++)for(int sg:{-1,1}){int l=(i<2?C:-C)+sg*v[i];auto it=idx.find(l);if(it==idx.end())return 0;U z=1ull<<it->second;if(m&z)return 0;m|=z;}return m;}
vector<pair<U,int>> opts(Off v){vector<pair<U,int>>out;int D=0;for(int x:v)D=max(D,abs(x));for(int C=-M+D;C<=M-D;C+=2)if(auto m=tile(v,C))out.push_back({m,C});return out;}
struct Record{Off v;array<int,3>C;};unordered_map<U,Record> masks;set<Shape> seen[2];long long tested[2]{},triples[2]{},even[2]{};bool solved=false;
void add(Off v){Pat f=frame(v);if(!valid(f))return;int Q=0;for(int x:v)Q+=x*x;assert(Q%16==4||Q%16==12);int s=Q%16==12;auto sh=canon(f);if(!seen[s].insert(sh).second)return;tested[s]++;auto A=opts(f[0]);if(A.empty())return;auto B=opts(f[1]),C=opts(f[2]);if(B.empty()||C.empty())return;for(auto [a,x]:A)for(auto[b,y]:B)if(!(a&b))for(auto[c,z]:C)if(!((a|b)&c)){triples[s]++;U m=a|b|c;if(!s)masks.emplace(m,Record{v,{x,y,z}});else{auto it=masks.find(FULL^m);if(it!=masks.end()){cout<<"SOLVED\n";for(int q:it->second.v)cout<<q<<" ";for(int q:v)cout<<q<<" ";cout<<"\n";for(int q:it->second.C)cout<<q<<" ";cout<<x<<" "<<y<<" "<<z<<"\n";solved=true;return;}}}}
int main(int argc,char**argv){int h=argc>1?atoi(argv[1]):3;int block=argc>2?atoi(argv[2]):16;assert(h%2&&48%block==0);int k=48/block;for(int j=0;j<k;j++)for(int x=1-block;x<block;x+=2)L.push_back((2*j-k+1)*h*block+x);sort(L.begin(),L.end());assert(L.size()==48&&adjacent_find(L.begin(),L.end())==L.end());for(int i=0;i<48;i++)idx[L[i]]=i;M=L.back();for(int s=0;s<2;s++){for(int C=1;C<=M;C+=2){vector<int>A;for(int a=2;a<=M-C;a+=2)if(idx.count(C-a)&&idx.count(C+a))A.push_back(a);for(int a:A)for(int b:A)if(a<b&&a%4==2*s&&b%4==2*s)for(int c:A)for(int d:A)if(c<d&&c%4!=d%4&&c!=a&&c!=b&&d!=a&&d!=b){Off v{a,b,c,d};if(!tile(v,C))continue;even[s]++;for(int swap1:{0,1})for(int swap2:{0,1})for(int swapq:{0,1})for(int q:{-1,1})for(int r:{-1,1})for(int z:{-1,1}){Off v{a,b,c,d};if(swap1)swap(v[0],v[1]);if(swap2)swap(v[2],v[3]);if(swapq){swap(v[0],v[2]);swap(v[1],v[3]);}v[1]*=q;v[2]*=r;v[3]*=z;add(v);if(solved)return 1;}}}cerr<<"side="<<s<<" even="<<even[s]<<" tested="<<tested[s]<<" triples="<<triples[s]<<" masks="<<masks.size()<<"\n";}cerr<<"NONE\n";}
