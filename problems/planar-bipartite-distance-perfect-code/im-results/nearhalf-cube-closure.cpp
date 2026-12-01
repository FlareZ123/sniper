// g++ -O3 -std=c++17 nearhalf-cube-closure.cpp -o nearhalf-cube-closure
// Exact support-only one-step cube closure, labels represented by physical+2.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <map>
#include <set>
using namespace std;
using R = array<int,3>; using Sig=vector<R>;
int mt(int x){return (6-x)%5;}
vector<R> perms(R x){sort(x.begin(),x.end());vector<R> p;do{p.push_back(x);}while(next_permutation(x.begin(),x.end()));return p;}
Sig canon(Sig x){sort(x.begin(),x.end());x.erase(unique(x.begin(),x.end()),x.end());return x;}
vector<Sig> variants(Sig a){vector<Sig> s;R p{0,1,2};do{Sig b;for(auto x:a)b.push_back({x[p[0]],x[p[1]],x[p[2]]});s.push_back(canon(b));}while(next_permutation(p.begin(),p.end()));sort(s.begin(),s.end());s.erase(unique(s.begin(),s.end()),s.end());return s;}
struct Rel{Sig rows;array<vector<array<int,2>>,5> u;int p[5][5]{};Rel(Sig s):rows(s){for(auto x:s){u[mt(x[0])].push_back({mt(x[1]),mt(x[2])});p[x[0]][x[1]]|=1<<x[2];}}};
// U_i slot0=center, slot1=P_i, slot2=P_(i-1). P_i slot0=U_i, slot1=U_(i+1), slot2=boundary.
Sig calc(const Rel& C,const Rel& U0,const Rel& U1,const Rel& U2,const Rel& P0,const Rel& P1,const Rel& P2){
 int m[5][5]{};
 for(auto c:C.rows)for(auto a:U0.u[c[0]])for(auto b:U1.u[c[1]]){int p0=P0.p[a[0]][b[1]];if(!p0)continue;for(auto d:U2.u[c[2]]){int p1=P1.p[b[0]][d[1]],p2=P2.p[d[0]][a[1]];if(!p1||!p2)continue;for(int u=p0;u;u&=u-1)for(int v=p1;v;v&=v-1)m[__builtin_ctz(u)][__builtin_ctz(v)]|=p2;}}
 Sig s;for(int i=0;i<5;i++)for(int j=0;j<5;j++)for(int b=m[i][j];b;b&=b-1)s.push_back({i,j,__builtin_ctz(b)});return s;
}
void print(Sig s){for(auto a:s)cout<<"("<<a[0]-2<<","<<a[1]-2<<","<<a[2]-2<<")";}
int main(){
 Sig Q{{2,2,2}};for(int r=1;r<=2;r++)for(auto p:perms({r+2,2-r,2-r}))Q.push_back(p);
 vector<Sig> base{canon(Q),{{1,1,2},{4,4,4}},{{0,0,3},{1,2,1}},{{0,0,3},{0,3,0}},{{3,3,3}}};
 vector<Rel> D;set<Sig> old;for(auto s:base)for(auto t:variants(s))if(old.insert(t).second)D.emplace_back(t);
 int n=D.size();cout<<"n="<<n<<"\n";
 map<Sig,array<int,7>> seen;long long num=0;
 for(auto C:base){
  int c=find_if(D.begin(),D.end(),[&](const Rel& r){return r.rows==canon(C);})-D.begin();
  if(c==n){cerr<<"not found";return 1;}
  for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int d=0;d<n;d++)for(int e=0;e<n;e++)for(int f=0;f<n;f++)for(int g=0;g<n;g++){
   auto s=calc(D[c],D[a],D[b],D[d],D[e],D[f],D[g]);if(s.empty())continue;
   num++;if(seen.count(s))continue;
   seen[s]={c,a,b,d,e,f,g};
   if(!old.count(s)){cout<<"new ";print(s);cout<<" via ";for(int j:seen[s])cout<<j<<",";cout<<"\n";}
  }
 }
 cout<<"positive "<<num<<" distinct "<<seen.size()<<"\n";
 for(int i=0;i<n;i++){cout<<i<<" ";print(D[i].rows);cout<<"\n";}
 return n==14&&num==45281&&seen.size()==60?0:1;
}
