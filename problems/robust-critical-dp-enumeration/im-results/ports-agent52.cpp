// Exact terminal-total certificate for the two seeds. g++ -O3 -std=c++17 ports.cpp -o ports
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;using Mask=bitset<768>;using Edge=pair<int,int>;
struct DSU{int p[9];DSU(){iota(p,p+9,0);}int f(int x){return p[x]==x?x:p[x]=f(p[x]);}bool add(Edge e){int i=f(e.first),j=f(e.second);if(i==j)return false;p[i]=j;return true;}};
struct Search{
 int n;Edge marked;vector<Edge>T,C;vector<array<int,3>>P;vector<array<int,9>>assignments;array<Mask,6>ports;vector<array<Mask,6>>filters;uint64_t total=0;int minimum=1000;
 Search(int n,string s,Edge marked):n(n),marked(marked){DSU d;array<int,3>p={0,1,2};do{P.push_back(p);}while(next_permutation(p.begin(),p.end()));
  for(int i=0;i<(int)s.size();i+=2){Edge e={s[i]-'0',s[i+1]-'0'};if(e==marked)continue;(d.add(e)?T:C).push_back(e);}assert(T.size()==n-1);
  int power=1;for(int i=0;i<n;i++)power*=3;for(int a=0;a<power;a++){int v=a;array<int,9>x{};for(int i=0;i<n;i++){x[i]=v%3;v/=3;}bool ok=true;for(auto[i,j]:T)if(x[i]==x[j])ok=false;if(ok)assignments.push_back(x);}assert(assignments.size()==3*(1<<(n-1)));
  filters.resize(C.size());for(int i=0;i<(int)assignments.size();i++){auto x=assignments[i];ports[x[marked.first]].set(i);ports[3+x[marked.second]].set(i);for(int e=0;e<(int)C.size();e++){auto[u,v]=C[e];for(int p=0;p<6;p++)if(P[p][x[u]]!=x[v])filters[e][p].set(i);}}
 }
 void rec(int i,Mask m){if(i==(int)C.size()){total++;for(auto p:ports){int k=(m&p).count();assert(k>0);minimum=min(minimum,k);}return;}for(auto f:filters[i])rec(i+1,m&f);}
 void run(){Mask all;for(int i=0;i<(int)assignments.size();i++)all.set(i);rec(0,all);uint64_t expected=1;for(auto e:C)expected*=6;assert(total==expected);cout<<"n="<<n<<" edge="<<marked.first<<marked.second<<" normalized covers="<<total<<" port checks="<<6*total<<" minimum extensions="<<minimum<<" PASS\n";}
};
int main(){Search(8,"0103061214232735374546475767",{3,5}).run();Search(9,"04080103141216262736373845585667",{4,5}).run();}
