#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
struct Hash { size_t operator()(const string& s) const { return hash<string>{}(s); } };
struct Node { array<uint32_t,2> id; array<unsigned char,2> drift; };
int main(int argc,char**argv){
 int D=argc>1?atoi(argv[1]):6; uint64_t cap=argc>2?strtoull(argv[2],0,10):1000000; int L=argc>3?atoi(argv[3]):256;
 for(int d=1;d<=D;d++){
 int n=1<<d;
 for(int pat=0;pat<(1<<(d-1));pat++){
   int f=(pat<<1)|1|(1<<d), refl=0,g=0;
   for(int i=0;i<=d;i++)if(f>>i&1){refl|=1<<(d-i);g=gcd(g,i);}
   if(g!=1 || f>refl)continue;
   auto start=chrono::steady_clock::now(); vector<array<int,2>> pred(n);vector<array<unsigned char,2>> yy(n);
   for(int i=0;i<n;i++){pred[i]={i>>1,(i>>1)|(n>>1)};for(int a=0;a<2;a++)yy[i][a]=bool((i&1)||(pred[i][a]&(f>>1)));}
   auto step=[&](const string&v,int x){string w(n,0); unsigned char m=255; for(int i=0;i<n;i++){unsigned char t=min((unsigned char)v[pred[i][0]]+(yy[i][0]!=x),(unsigned char)v[pred[i][1]]+(yy[i][1]!=x));w[i]=t;m=min(m,t);}for(char&c:w)c-=m; return pair(w,m);};
   string zero(n,0),reset=zero;for(int i=0;i<2*d;i++)reset=step(reset,0).first;
   vector<string> st{reset};unordered_map<string,uint32_t,Hash> idx;idx.emplace(reset,0);vector<Node> nodes;bool fail=false;
   for(size_t i=0;i<st.size();i++){
     Node node;for(int x=0;x<2;x++){auto [v,m]=step(st[i],x);auto [it,neww]=idx.emplace(v,st.size());if(neww)st.push_back(v);node.id[x]=it->second;node.drift[x]=m;}
     nodes.push_back(node);if(st.size()>cap){fail=true;break;}
   }
   cout<<"d="<<d<<" F=";for(int i=0;i<=d;i++)if(f>>i&1)cout<<i<<",";cout<<" states="<<st.size();
   if(fail){cout<<" CAP\n";continue;}
   // Exact lower bound through L steps from reset, minus d for arbitrary start.
   // Fixed-point floor probabilities: Bellman cost in units 2^-40, floor each half.
   // All operations integer. V_L(s) <= 2^40 * E[total drift over L steps|s].
   vector<uint64_t> v(st.size()),w(st.size()); const uint64_t scale=1ull<<40;
   for(int j=0;j<L;j++){for(size_t i=0;i<nodes.size();i++)w[i]=(v[nodes[i].id[0]]+v[nodes[i].id[1]]+scale*(nodes[i].drift[0]+nodes[i].drift[1]))/2;v.swap(w);}
   auto mn=*min_element(v.begin(),v.end());
   cout<<" minDrift="<<double(mn)/scale/L<<" lowerNumer="<<mn<<" denom="<<scale*L<<" pass="<<(mn*10>=scale*L)<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 }
}
