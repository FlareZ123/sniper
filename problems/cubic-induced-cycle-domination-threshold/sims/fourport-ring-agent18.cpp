// Exact C++17 certificate for four-port trilobite ring exclusion.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <utility>
using namespace std;
using Mat = array<int,256>;
struct Pair { Mat c,d; bool operator==(const Pair&o) const {return c==o.c&&d==o.d;} };
constexpr int X=10000;
int pc(unsigned x){return __builtin_popcount(x);}
int ix(int a,int b){return 16*a+b;}
Pair mult(const Pair&a,const Pair&b){Pair z;z.c.fill(-X);z.d.fill(X);for(int i=0;i<16;++i)for(int j=0;j<16;++j)for(int k=0;k<16;++k){if(a.c[ix(i,k)]!=-X&&b.c[ix(k,j)]!=-X)z.c[ix(i,j)]=max(z.c[ix(i,j)],a.c[ix(i,k)]+b.c[ix(k,j)]);if(a.d[ix(i,k)]!=X&&b.d[ix(k,j)]!=X)z.d[ix(i,j)]=min(z.d[ix(i,j)],a.d[ix(i,k)]+b.d[ix(k,j)]);}return z;}
Pair table(int j){vector<pair<int,int>> E;for(int i=0;i<6;++i)E.emplace_back(i,i+3);for(int i=0;i<3;++i){E.emplace_back(i,9);E.emplace_back(i,13);E.emplace_back(i+3,10);E.emplace_back(i+6,11);E.emplace_back(i+6,12);}E.erase(find(E.begin(),E.end(),make_pair(0,9)));E.erase(find(E.begin(),E.end(),make_pair(j,11)));array<int,4>P{0,9,j,11};array<unsigned,14>N{};for(auto [a,b]:E){N[a]|=1u<<b;N[b]|=1u<<a;}unsigned pm=0;for(int v:P)pm|=1u<<v;for(int v=0;v<14;++v)assert(pc(N[v])==3-((pm>>v)&1));
 // The four-pole has no bridge, and no subset of at least four vertices
 // has total boundary (including exposed ports) below four.
 for(unsigned s=1;s<(1u<<14);++s){int delta=0,all=0;for(int v=0;v<14;++v)if(s>>v&1){delta+=pc(N[v]&~s);all+=3-pc(N[v]&s);}if(s!=(1u<<14)-1)assert(delta>=2);if(pc(s)>=4)assert(all>=4);}
 Pair t;t.c.fill(-X);t.d.fill(X);for(unsigned s=0;s<(1u<<14);++s){int p=0;for(int i=0;i<4;++i)p|=((s>>P[i])&1)<<i;array<int,14> deg{};for(int v=0;v<14;++v)deg[v]=pc(N[v]&s);bool c=true,d=true;for(int v=0;v<14;++v)if(!(pm>>v&1)){if((s>>v&1)&&deg[v]!=2)c=false;if(deg[v]<1+int(s>>v&1))d=false;}for(int e=0;e<16;++e){bool cc=c,dd=d;for(int i=0;i<4;++i){int k=deg[P[i]]+(e>>i&1);if((p>>i&1)&&k!=2)cc=false;if(k<1+(p>>i&1))dd=false;}if(cc)t.c[ix(p,e)]=max(t.c[ix(p,e)],pc(s));if(dd)t.d[ix(p,e)]=min(t.d[ix(p,e)],pc(s));}}
 assert(t.c[ix(5,10)]==8&&t.c[ix(10,5)]==8);return t;}
Pair ordered(const Pair&t,const array<int,4>&q){Pair a;a.c.fill(-X);a.d.fill(X);for(int p=0;p<16;++p)for(int e=0;e<16;++e){int l=0,r=0;for(int i=0;i<2;++i){l|=((e>>q[i])&1)<<i;l|=((p>>q[i])&1)<<(i+2);r|=((p>>q[i+2])&1)<<i;r|=((e>>q[i+2])&1)<<(i+2);}a.c[ix(l,r)]=t.c[ix(p,e)];a.d[ix(l,r)]=t.d[ix(p,e)];}return a;}
void check(const vector<Pair>&v, bool mono,const Pair&a,int k,long long &count){if(k>=2){++count;int c=-X,d=X;for(int s=0;s<16;++s){c=max(c,a.c[ix(s,s)]);d=min(d,a.d[ix(s,s)]);}assert(c>=8*k+2);if(k==2)assert(d<=16);if(mono){if(k==2||k==3)assert(a.c[ix(15,15)]>=8*k+2);if(k>=3)assert(a.d[ix(5,5)]<=8*k);}else{assert(a.d[ix(15,15)]<=8*k+(k!=4));if(k>=3)assert(a.c[ix(7,7)]>=8*k+2);}}
 if(k==5)return;for(const auto&b:v)check(v,mono,mult(a,b),k+1,count);}
int main(){for(bool mono:{false,true}){vector<Pair>v;for(int j:{6,7}){Pair t=table(j);array<int,4>q{0,1,2,3};do{if(((q[0]%2==q[1]%2)==mono)&&(q[0]%2!=q[2]%2)&&(q[1]%2!=q[3]%2)){Pair a=ordered(t,q);if(find(v.begin(),v.end(),a)==v.end())v.push_back(a);}}while(next_permutation(q.begin(),q.end()));}assert(v.size()==8);long long count=0;for(const auto&a:v)check(v,mono,a,1,count);assert(count==64+512+4096+32768);cout<<(mono?"mono":"mixed")<<" "<<v.size()<<" distinct matrices; "<<count<<" exact words PASS\n";} }
