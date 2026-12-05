#include "fastrows.hpp"
#include <iostream>
#include <fstream>
#include <functional>
#include <map>
using namespace std;
using R=array<int,6>;using E=pair<int,int>;
const int M=6;
vector<int> canon(vector<int> g){vector<int> r=g;for(int z=0;z<2;z++){for(int i=0;i<6;i++){rotate(g.begin(),g.begin()+1,g.end());r=min(r,g);}reverse(g.begin(),g.end());}return r;}
vector<vector<int>> patterns(int n){vector<vector<int>> out;int G=n-6,cap=G-16;vector<int>g(6);function<void(int,int)> rec=[&](int i,int rem){if(i==6){if(rem==0&&canon(g)==g)out.push_back(g);return;}for(int x=2;x<=cap&&x+2*(5-i)<=rem;x++){g[i]=x;rec(i+1,rem-x);}};rec(0,G);return out;}
int main(int argc,char**argv){int n=atoi(argv[1]);int sh=argc>2?atoi(argv[2]):0,ns=argc>3?atoi(argv[3]):1;int p=0,bc=0,lc=0;uint64_t states=0;map<int,int> freq;
for(auto g:patterns(n)){
 vector<int>s;int v=0;for(int a:g){s.push_back(v);v+=a+1;}assert(v==n);vector<R>base;bool ok=a17::rows<6>(n,s,{},base,nullptr,&states);if(!ok)continue;int j=bc++;if(j%ns!=sh)continue;
 vector<E> allowed;vector<R>rs;
 for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)if(y!=x+1&&!(x==0&&y==n-1)&&!(find(s.begin(),s.end(),x)!=s.end()&&find(s.begin(),s.end(),y)!=s.end())){
  if(a17::rows<6>(n,s,{{x,y}},rs,&base,&states))allowed.emplace_back(x,y);
 }
 freq[allowed.size()]++;cout<<j;for(int a:g)cout<<' '<<a;cout<<" allowed="<<allowed.size()<<" states="<<states;for(auto [x,y]:allowed)cout<<' '<<x<<','<<y;cout<<endl;lc++;
}
cerr<<"order="<<n<<" bare="<<bc<<" processed="<<lc<<" states="<<states<<"\n";for(auto [k,v]:freq)cerr<<k<<":"<<v<<" ";cerr<<endl;
}
