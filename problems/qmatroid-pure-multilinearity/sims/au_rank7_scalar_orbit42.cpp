#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
#include <algorithm>
using namespace std; using M=unsigned __int128;
int m[128][128],iv[128]; int divi(int a,int b){assert(b);return m[a][iv[b]];}
int mul(int a,int b){int c=0;for(;b;b>>=1){if(b&1)c^=a;a<<=1;if(a&128)a^=131;}return c;}
M bit(int x){return M(1)<<x;} bool has(M s,int x){return (s>>x)&1;}
vector<int> elems(M s){vector<int>v;for(int z=0;z<128;z++)if(has(s,z))v.push_back(z);return v;}
M scale(M s,int a){M t=0;for(int z:elems(s))t|=bit(m[a][z]);return t;}
M extend(M s,int z){assert(!has(s,z));M t=s;for(int x:elems(s))t|=bit(x^z);return t;}
vector<M> spaces(int d){set<M> s{1};for(int k=0;k<d;k++){set<M>t;for(M u:s)for(int z=1;z<128;z++)if(!has(u,z))t.insert(extend(u,z));s.swap(t);}assert(s.size()==11811);vector<M>reps;while(!s.empty()){M u=*s.begin();M p=~M(0);for(int x:elems(u))if(x)p=min(p,scale(u,iv[x]));assert(has(p,1));reps.push_back(p);for(int a=1;a<128;a++)assert(s.erase(scale(p,a))==1);}assert(reps.size()==93);return reps;}
struct Search{
 int d,k;M P;vector<unsigned char>tag;vector<int>allowed;array<vector<int>,7> cand;array<int,128> h{},tau{};uint64_t nodes[8]{},attempts[8]{},leaves=0,nonscalar=0;int fixed=0;
 Search(int d,M p):d(d),k(d-1),P(p),tag(1<<(7*(d-1)),0){}
 int scaleTuple(int a,int t)const{int u=0;for(int j=0;j<k;j++){u|=m[a][(t>>(7*j))&127]<<(7*j);}return u;}
 int lookup(int w,int value)const{int t=tag[scaleTuple(iv[w],value)];return t?divi(w,t):0;}
 void genTuples(M s,M target,int t,int j,int code){if(j==k){assert(s==target);assert(!tag[code]);tag[code]=t;allowed.push_back(code);return;}for(int p:elems(target))if(!has(s,p))genTuples(extend(s,p),target,t,j+1,code|(p<<(7*j)));}
 void setup(){for(int t:elems(P))if(t)genTuples(3,scale(P,iv[t]),t,0,0);assert(allowed.size()==(d==3?168:20160));M s=3;for(int j=0;j<k;j++){int b=0;for(int x:elems(P))if(!has(s,x)){b=x;break;}assert(b);fixed|=b<<(7*j);s=extend(s,b);}assert(s==P&&tag[fixed]==1);h[1]=fixed;tau[1]=1;for(int i=1;i<7;i++){int v=1<<i;for(int r:allowed){int c=scaleTuple(v,r);int a=lookup(v,c),b=lookup(v^1,c^fixed);if(a&&b&&a!=b&&a!=1&&b!=1)cand[i].push_back(c);} } }
 void dfs(int i,M used){if(i==7){leaves++;bool scalar=true;for(int j=0;j<7;j++)if(h[1<<j]!=scaleTuple(1<<j,fixed))scalar=false;if(!scalar){nonscalar++;if(nonscalar<=3){cerr<<"nonscalar d="<<d<<" P=";for(int x:elems(P))cerr<<x<<",";cerr<<" h=";for(int j=0;j<7;j++)cerr<<h[1<<j]<<",";cerr<<"\n";}}return;}int v=1<<i;for(int c:cand[i]){attempts[i]++;M next=used;bool ok=true;for(int s=0;s<v;s++){int w=v^s, value=c^h[s],t=lookup(w,value);if(!t||has(next,t)){ok=false;break;}next|=bit(t);h[w]=value;tau[w]=t;}if(ok){nodes[i]++;dfs(i+1,next);}}}
};
int main(int argc,char**argv){for(int a=0;a<128;a++)for(int b=0;b<128;b++){m[a][b]=mul(a,b);if(m[a][b]==1)iv[a]=b;}for(int a=1;a<128;a++)assert(iv[a]);int d=argc>1?atoi(argv[1]):3,start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):93;auto ps=spaces(d);uint64_t leaves=0,non=0,nn[8]{},aa[8]{};for(int i=start;i<end;i++){Search s(d,ps[i]);s.setup();s.dfs(1,bit(1));assert(s.leaves>=1);leaves+=s.leaves;non+=s.nonscalar;for(int j=1;j<7;j++){nn[j]+=s.nodes[j];aa[j]+=s.attempts[j];}cout<<"d="<<d<<" orbit="<<i<<" leaves="<<s.leaves<<" nonscalar="<<s.nonscalar<<" nodes=";for(int j=1;j<7;j++)cout<<s.nodes[j]<<",";cout<<" attempts=";for(int j=1;j<7;j++)cout<<s.attempts[j]<<",";cout<<"\n"<<flush;}cout<<"TOTAL d="<<d<<" orbits="<<end-start<<" leaves="<<leaves<<" nonscalar="<<non<<" nodes=";for(int j=1;j<7;j++)cout<<nn[j]<<",";cout<<" attempts=";for(int j=1;j<7;j++)cout<<aa[j]<<",";cout<<"\n";}
