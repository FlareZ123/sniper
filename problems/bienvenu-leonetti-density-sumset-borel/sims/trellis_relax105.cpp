#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
struct Node {array<uint32_t,2> id;array<unsigned char,2> drift;};
int main(int argc,char**argv){
 if(argc<4){cerr<<"usage: cap horizon f0 f1 ...\n";return 1;}
 uint64_t cap=strtoull(argv[1],0,10);int L=atoi(argv[2]);unsigned f=0;int d=0;
 for(int i=3;i<argc;i++){int j=atoi(argv[i]);assert(j>=0&&j<=15);f|=1u<<j;d=max(d,j);}assert(f&1);assert(d>=1);assert(cap>=1&&cap<UINT32_MAX);assert(L>=1&&L<=10000);
 int n=1<<d;auto start=chrono::steady_clock::now();vector<array<int,2>> pred(n);vector<array<unsigned char,2>> yy(n);
 for(int i=0;i<n;i++){pred[i]={i>>1,(i>>1)|(n>>1)};for(int a=0;a<2;a++)yy[i][a]=bool((i&1)||(pred[i][a]&(f>>1)));}
 auto step=[&](const string&v,int x){string w(n,0);unsigned char m=255;for(int i=0;i<n;i++){unsigned char t=min((unsigned char)v[pred[i][0]]+(yy[i][0]!=x),(unsigned char)v[pred[i][1]]+(yy[i][1]!=x));w[i]=t;m=min(m,t);}for(char&c:w)c-=m;return pair(w,m);};
 // Start with the all-zero cost vector. A rejected normalized successor is
 // replaced by all zeros, componentwise smaller, keeping the increment.
 vector<string> st{string(n,0)};unordered_map<string,uint32_t> idx;idx.emplace(st[0],0);vector<Node> nodes;uint64_t resets=0;
 for(size_t i=0;i<st.size();i++){
   Node node;for(int x=0;x<2;x++){auto [v,m]=step(st[i],x);auto it=idx.find(v);if(it!=idx.end())node.id[x]=it->second;else if(st.size()<cap){node.id[x]=st.size();idx.emplace(v,node.id[x]);st.push_back(v);}else{node.id[x]=0;resets++;}node.drift[x]=m;}
   nodes.push_back(node);
 }
 // Drop large strings/hash table before Bellman recurrence.
 st.clear();st.shrink_to_fit();idx.clear();idx.rehash(0);
 const uint64_t scale=1ull<<40;vector<uint64_t> v(nodes.size()),w(nodes.size());
 for(int j=0;j<L;j++){for(size_t i=0;i<nodes.size();i++)w[i]=(v[nodes[i].id[0]]+v[nodes[i].id[1]]+scale*(nodes[i].drift[0]+nodes[i].drift[1]))/2;v.swap(w);}
 uint64_t mn=*min_element(v.begin(),v.end());
 cout<<"F=";for(int i=0;i<=d;i++)if(f>>i&1)cout<<i<<",";
 cout<<" states="<<nodes.size()<<" resets="<<resets<<" L="<<L<<" minDrift="<<double(mn)/scale/L<<" lowerNumer="<<mn<<" denom="<<scale*L<<" pass="<<(mn*10>=scale*L)<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
