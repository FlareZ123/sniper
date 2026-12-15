#include <array>
#include <vector>
#include <set>
#include <map>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std; using U=__uint128_t;
int add2(int a,int b){return (a%3+b%3)%3+3*((a/3+b/3)%3);}int neg2(int a){return add2(a,a);}
int mu(int core,int v){return ((core==4?v%3:0)+v/3)%3;}
int negG(int a){return a/9*9+neg2(a%9);}
int trans[9][512];void init(){for(int y=0;y<9;y++)for(int s=0;s<512;s++)for(int j=0;j<9;j++)if(s>>j&1)trans[y][s]|=1<<add2(j,y);}
U shift(U S,int x){int y=x%9,d=x/9;U T=0;for(int g=0;g<8;g++)T|=U(trans[y][(S>>(9*g))&511])<<(9*(g^d));return T;}
bool append(U &S,int x){if(S>>negG(x)&1)return false;S|=shift(S,x);return true;}
const vector<vector<int>> profiles{{0},{1},{1,1,1},{1,2},{1,2,1},{2,0},{2,2},{2,2,1},{2,2,2,2}};
const vector<int> mult{2,24,4,2,1,1,12,1,1};
int totmu(int i){int s=0;for(int x:profiles[i])s+=x;return s%3;}
struct Option{vector<int>x;int total;};vector<Option> options[9][9]; // profile and sum
void genpart(int n,int depth,unsigned mask,vector<int>&d,set<vector<int>>&out){if(depth==n){int q=0;for(int x:d)q^=x;if(n<4)d.push_back(q);else assert(!q);out.insert(d);if(n<4)d.pop_back();return;}for(int i=0;i<8;i++)if(mask>>i&1)for(int j=i+1;j<8;j++)if(mask>>j&1){d.push_back(i^j);genpart(n,depth+1,mask^(1u<<i)^(1u<<j),d,out);d.pop_back();}}
void genlabels(int core,int p,vector<int>&d,int k,vector<int>&x,set<vector<int>>&out){if(k==(int)d.size()){auto y=x;sort(y.begin(),y.end());out.insert(y);return;}for(int t=0;t<9;t++)if(mu(core,t)==profiles[p][k]){int z=d[k]*9+t;if(!z)continue;x.push_back(z);genlabels(core,p,d,k+1,x,out);x.pop_back();}}
void prepare(int core){for(int p=0;p<9;p++){for(auto&v:options[p])v.clear();int n=profiles[p].size()==4?4:profiles[p].size()-1;set<vector<int>>D;vector<int>d;genpart(n,0,255,d,D);set<vector<int>>X;for(auto d:D){vector<int>x;genlabels(core,p,d,0,x,X);}for(auto&x:X){U S=1;bool ok=true;int t=0;for(int y:x){if(!append(S,y)){ok=false;break;}t=add2(t,y%9);}if(ok)options[p][t].push_back({x,t});}int nopt=0;for(auto&v:options[p])nopt+=v.size();cerr<<"core="<<core<<" profile="<<p<<" patterns="<<D.size()<<" options="<<nopt<<"\n";}}
vector<Option> opts(int p){vector<Option>r;for(auto&v:options[p])r.insert(r.end(),v.begin(),v.end());return r;}
long long tested=0;
bool compat(int core,array<int,3> P,vector<int>&w){sort(P.begin(),P.end(),[&](int a,int b){return profiles[a].size()!=profiles[b].size()?profiles[a].size()<profiles[b].size():a<b;});U S=1;int Y=0;for(auto [d,y]:vector<pair<int,int>>{{1,1},{2,3},{3,core}}){assert(append(S,d*9+y));Y=add2(Y,y);}auto A=opts(P[0]),B=opts(P[1]);for(auto&a:A){U T=S;bool ok=true;for(int x:a.x)if(!append(T,x)){ok=false;break;}if(!ok)continue;for(auto&b:B){U V=T;ok=true;for(int x:b.x)if(!append(V,x)){ok=false;break;}if(!ok)continue;int z=neg2(add2(Y,add2(a.total,b.total)));for(auto&c:options[P[2]][z]){tested++;U W=V;ok=true;for(int i=0;i+1<(int)c.x.size();i++)if(!append(W,c.x[i])){ok=false;break;}if(ok){w=a.x;w.insert(w.end(),b.x.begin(),b.x.end());w.insert(w.end(),c.x.begin(),c.x.end());return true;}}}}return false;}
int main(){init();for(int core:{1,4}){prepare(core);int N=0,passed=0;set<array<int,3>> excluded;for(int a=0;a<9;a++)for(int b=a;b<9;b++)for(int c=b;c<9;c++){if((totmu(a)+totmu(b)+totmu(c))%3!=2)continue;N++;vector<int>w;bool ok=compat(core,{a,b,c},w);passed+=ok;if(!ok)excluded.insert({a,b,c});cout<<"core="<<core<<" p="<<a<<","<<b<<","<<c<<" len="<<profiles[a].size()+profiles[b].size()+profiles[c].size()+3<<" pass="<<ok;if(ok){cout<<" witness=";for(int x:w)cout<<x/9<<","<<x%9<<":";}cout<<"\n";cout.flush();}set<array<int,3>> want{{1,8,8},{2,2,8},{2,4,4},{4,7,8},{4,8,8},{6,8,8}};assert(N==54&&passed==48&&excluded==want);cerr<<"core="<<core<<" pass="<<passed<<"/"<<N<<" tested="<<tested<<"\n";}}
