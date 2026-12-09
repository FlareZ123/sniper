#include <array>
#include <vector>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <chrono>
using namespace std;using M=__uint128_t;
M bit(int x){return M(1)<<x;}int ctz(M x){uint64_t lo=x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(x>>64));}int pop(M x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
M shift(M x,int k){M y=0;for(;x;x&=x-1)y|=bit(ctz(x)^k);return y;}
int mul(int a,int b,int mod,int d=7){int r=0;for(;b;b>>=1){if(b&1)r^=a;a<<=1;if(a&(1<<d))a^=mod;}return r;}
array<int,128> makeA(int mod){array<int,128>a{};if(mod){for(int x=0;x<128;x++)a[x]=mul(2,x,mod);return a;}
 auto hmul=[](int h,int c){return mul(h&3,c,7,2)|(mul(h>>2,c,7,2)<<2);};auto ab=[&](int z){return hmul(z&15,2)|(mul(z>>4,2,11,3)<<4);};
 vector<int> basis{17,ab(17)};M span=bit(0)|bit(basis[0])|bit(basis[1])|bit(basis[0]^basis[1]);for(int j=0;j<7;j++)if(!(span&bit(1<<j))){basis.push_back(1<<j);span|=shift(span,1<<j);}assert(basis.size()==7);
 int to[128]{},from[128]{};for(int x=0;x<128;x++){for(int j=0;j<7;j++)if(x>>j&1)to[x]^=basis[j];from[to[x]]=x;}for(int x=0;x<128;x++)a[x]=from[ab(to[x])];return a;}
vector<int> elems(M s){vector<int>v;for(;s;s&=s-1)v.push_back(ctz(s));return v;}
M span3(int x,int y,int z){M p=bit(0)|bit(x);p|=shift(p,y);p|=shift(p,z);return p;}
M perp(M p){M q=0;for(int x=0;x<128;x++){bool yes=true;for(M u=p;u;u&=u-1)if(__builtin_parity(x&ctz(u))){yes=false;break;}if(yes)q|=bit(x);}return q;}
struct Search{
 vector<M>supports;vector<int>mult,used;array<vector<int>,128> ids;int mask[128][128]{};array<vector<int>,7> cand;int h[128]{};uint64_t nodes[8]{},attempts[8]{},leaves=0;int fixed=0,anchor=-1;
 Search(const map<M,int>&tar){for(auto[p,m]:tar){supports.push_back(p);mult.push_back(m);}used.resize(mult.size());for(int w=1;w<128;w++){int total=0;for(int j=0;j<(int)supports.size();j++)if(supports[j]&bit(w)){int k=ids[w].size();ids[w].push_back(j);total+=mult[j];for(int v:elems(supports[j]))mask[w][v]|=1<<k;}assert(total==15);}anchor=ids[1][0];M p=supports[anchor],s=bit(0)|bit(1);for(int j=0;j<3;j++){int b=ctz(p&~s);fixed|=b<<(7*j);s|=shift(s,b);}assert(s==p);h[1]=fixed;used[anchor]=1;}
 int lookup(int w,int code)const{int p=code&127,q=(code>>7)&127,r=(code>>14)&127;int m=mask[w][p]&mask[w][q]&mask[w][r];if(!m||!p||p==w||!q||q==w||q==p||q==(w^p)||!r||r==w||r==p||r==(w^p)||r==q||r==(w^q)||r==(p^q)||r==(w^p^q))return -1;assert(!(m&(m-1)));return ids[w][__builtin_ctz(m)];}
 void setup(){assert(lookup(1,fixed)==anchor);for(int i=1;i<7;i++){int w=1<<i;for(int j:ids[w]){M p=supports[j];for(int a:elems(p))if(a&&a!=w){M s=bit(0)|bit(w)|bit(a)|bit(w^a);for(int b:elems(p&~s)){M t=s|shift(s,b);for(int c:elems(p&~t)){int value=a|(b<<7)|(c<<14);int k=lookup(w^1,value^fixed);if(k<0)continue;int j1=(j==anchor)+(k==anchor)+1;if((j==anchor||k==anchor)&&j1>mult[anchor])continue;if(j==k&&used[j]+2>mult[j])continue;cand[i].push_back(value);}}}}}}
 void dfs(int i){if(i==7){leaves++;cout<<"WITNESS W ";for(int j=0;j<7;j++)cout<<h[1<<j]<<",";cout<<"\n"<<flush;return;}int v=1<<i;for(int c:cand[i]){attempts[i]++;vector<int>added;bool ok=true;for(int s=0;s<v;s++){int w=v^s, value=c^h[s],t=lookup(w,value);if(t<0||used[t]>=mult[t]){ok=false;break;}used[t]++;added.push_back(t);h[w]=value;}if(ok){nodes[i]++;dfs(i+1);}for(int t:added)used[t]--;}}
};
int main(int argc,char**argv){assert(argc==9);int mod=atoi(argv[1]);auto a=makeA(mod);array<int,128>b{};for(int j=0;j<7;j++)b[1<<j]=atoi(argv[j+2]);for(int x=1;x<128;x++)if(x&(x-1))b[x]=b[x&(x-1)]^b[x&-x];map<M,int>tar;for(int z=1;z<128;z++){M p=span3(z,a[z],b[z]);assert(pop(p)==8);tar[perp(p)]++;}Search s(tar);s.setup();s.dfs(1);cout<<"TOTAL mod="<<mod<<" b=";for(int j=0;j<7;j++)cout<<b[1<<j]<<",";cout<<" supports="<<tar.size()<<" leaves="<<s.leaves<<" nodes=";for(int j=1;j<7;j++)cout<<s.nodes[j]<<",";cout<<" attempts=";for(int j=1;j<7;j++)cout<<s.attempts[j]<<",";cout<<"\n";}
