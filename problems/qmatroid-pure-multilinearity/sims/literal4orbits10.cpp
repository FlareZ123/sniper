// Independent literal support reconstruction for the 17 A42 star survivors.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Mask=__uint128_t;
Mask bit(int x){return Mask(1)<<x;}
int mul(int a,int b,int p,int d){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&(1<<d))a^=p;}return c;}
int act(const array<int,7>&A,int x){int y=0;for(int j=0;j<7;j++)if(x>>j&1)y^=A[j];return y;}
array<int,7> makeA(int p){array<int,7>A{};if(p){for(int j=0;j<7;j++)A[j]=mul(2,1<<j,p,7);return A;}array<int,7> basis{17,34,1,2,4,8,64};array<int,128> back{};set<int>s;for(int x=0;x<128;x++){int y=act(basis,x);assert(s.insert(y).second);back[y]=x;}for(int j=0;j<7;j++){int z=basis[j];A[j]=back[mul(2,z&3,7,2)|(mul(2,z>>2&3,7,2)<<2)|(mul(2,z>>4,11,3)<<4)];}return A;}
Mask span(vector<int> a){vector<int>s{0};for(int x:a){int n=s.size();for(int i=0;i<n;i++)s.push_back(x^s[i]);}Mask m=0;for(int x:s)m|=bit(x);return m;}
int pop(Mask m){return __builtin_popcountll((uint64_t)m)+__builtin_popcountll((uint64_t)(m>>64));}
vector<int> elems(Mask m){vector<int>a;for(int i=0;i<128;i++)if(m&bit(i))a.push_back(i);return a;}
Mask orth(Mask m){Mask r=0;auto s=elems(m);for(int x=0;x<128;x++){bool ok=true;for(int y:s)if(__builtin_parity(x&y)){ok=false;break;}if(ok)r|=bit(x);}return r;}
uint32_t pack(int a,int b,int c){return a|(b<<7)|(c<<14);}
struct Rec {
 vector<Mask> tar;vector<int> cap,used;array<vector<pair<uint32_t,int>>,128> choices;array<uint32_t,128> h{};array<uint64_t,8> nodes{},tries{};uint64_t leaves=0,nonscalar=0;bool testScalar=false;
 Rec(const map<Mask,int>&T){for(auto [m,n]:T){tar.push_back(m);cap.push_back(n);}used.resize(cap.size());for(int w=1;w<128;w++){int total=0;for(int id=0;id<(int)tar.size();id++)if(tar[id]&bit(w)){total+=cap[id];auto s=elems(tar[id]);for(int a:s)if(a&&a!=w){Mask s2=span({w,a});for(int b:s)if(!(s2&bit(b))){Mask s3=span({w,a,b});for(int c:s)if(!(s3&bit(c)))choices[w].push_back({pack(a,b,c),id});}}}assert(total==15);sort(choices[w].begin(),choices[w].end());for(size_t i=1;i<choices[w].size();i++)assert(choices[w][i-1].first!=choices[w][i].first);}
 // Select a *different* anchored target than A42: maximum packed support containing 1.
 int id=-1;for(int j=0;j<(int)tar.size();j++)if(tar[j]&bit(1))id=j;assert(id>=0);vector<int>b{1};for(int x:elems(tar[id]))if(!(span(b)&bit(x)))b.push_back(x);assert(b.size()==4);h[1]=pack(b[1],b[2],b[3]);used[id]=1;assert(lookup(1,h[1])==id);}
 int lookup(int w,uint32_t x){auto &v=choices[w];auto it=lower_bound(v.begin(),v.end(),make_pair(x,-1));return it!=v.end()&&it->first==x?it->second:-1;}
 void dfs(int d){nodes[d]++;if(d==7){leaves++;if(testScalar){bool ok=true;for(int z=0;z<128;z++)for(int j=0;j<3;j++)if(((h[z]>>(7*j))&127)!=mul(z,(h[1]>>(7*j))&127,131,7))ok=false;if(!ok)nonscalar++;}return;}int w=1<<d;for(auto [c,id]:choices[w]){tries[d]++;vector<int> add;bool ok=true;for(int x=0;x<w;x++){uint32_t y=c^h[x];int v=w^x,j=lookup(v,y);if(j<0||used[j]>=cap[j]){ok=false;break;}used[j]++;add.push_back(j);h[v]=y;}if(ok)dfs(d+1);for(int j:add)used[j]--;}}
};
int main(){set<Mask> all{bit(0)};for(int d=0;d<4;d++){set<Mask> next;for(Mask s:all){auto xs=elems(s);for(int x=1;x<128;x++)if(!(s&bit(x))){Mask t=s;for(int y:xs)t|=bit(x^y);next.insert(t);}}all.swap(next);}assert(all.size()==11811);int cases=0;uint64_t leaves=0,non=0;while(!all.empty()){Mask P=*all.begin();auto vs=elems(P);map<Mask,int>T;for(int a=1;a<128;a++){Mask s=0;for(int x:vs)s|=bit(mul(a,x,131,7));assert(all.erase(s)==1);T[s]++;}assert(T.size()==127);Rec R(T);R.testScalar=true;R.dfs(1);cout<<"case "<<++cases<<" leaves "<<R.leaves<<" nonscalar "<<R.nonscalar<<" nodes";for(int i=1;i<=7;i++)cout<<" "<<R.nodes[i];cout<<"\n"<<flush;assert(R.leaves==1&&R.nonscalar==0);leaves+=R.leaves;non+=R.nonscalar;}assert(cases==93);cout<<"TOTAL "<<cases<<" leaves "<<leaves<<" nonscalar "<<non<<"\n";}
