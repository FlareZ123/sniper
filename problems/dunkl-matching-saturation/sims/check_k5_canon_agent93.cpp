#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std; using U=uint16_t;using V=uint64_t;
int n;using Adj=array<U,11>;using Part=vector<U>;
inline int pc(U x){return __builtin_popcount((unsigned)x);}inline int low(U x){return __builtin_ctz((unsigned)x);}
Adj decode(V x,int n){Adj a{};int k=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,k++)if(x>>k&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
V encode(const Adj&a,const Part&p){V x=0;int k=0;for(int i=0;i<(int)p.size();i++)for(int j=i+1;j<(int)p.size();j++,k++)if(a[low(p[i])]&p[j])x|=1ull<<k;return x;}
Part refine(const Adj&a,Part p){for(;;){Part q;for(U c:p){if(pc(c)==1){q.push_back(c);continue;}array<pair<V,U>,11> s{};int z=0;for(U t=c;t;t&=t-1){U b=t&-t;V sig=0;for(U d:p)sig=(sig<<4)|pc(a[low(b)]&d);s[z++]={sig,b};}sort(s.begin(),s.begin()+z);U curr=s[0].second;for(int i=1;i<z;i++){if(s[i].first!=s[i-1].first){q.push_back(curr);curr=0;}curr|=s[i].second;}q.push_back(curr);}if(q.size()==p.size())return q;p=move(q);}}
V canon_rec(const Adj&a,Part p){p=refine(a,move(p));if((int)p.size()==n)return encode(a,p);int best=11,at=-1;for(int i=0;i<(int)p.size();i++){int c=pc(p[i]);if(c>1&&c<best){best=c;at=i;}}U c=p[at],tried=0;V ans=~0ull;for(U t=c;t;t&=t-1){U b=t&-t;int v=low(b);bool twin=false;for(U s=tried;s;s&=s-1){U b2=s&-s;if(((a[v]^a[low(b2)])&~(b|b2))==0){twin=true;break;}}if(twin)continue;tried|=b;Part q=p;q[at]=b;q.insert(q.begin()+at+1,c^b);ans=min(ans,canon_rec(a,move(q)));}return ans;}
V canon(const Adj&a,int m){n=m;array<U,11> by{};for(int i=0;i<n;i++)by[pc(a[i])]|=1u<<i;Part p;for(U c:by)if(c)p.push_back(c);return canon_rec(a,move(p));}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):10;int maxdeg=argc>2?atoi(argv[2]):4;assert(maxn>=1&&maxn<=11&&maxdeg>=0&&maxdeg<=5);vector<V> old{0};for(int m=1;m<=maxn;m++){unordered_set<V> next;long long calls=0;for(V x:old){Adj a=decode(x,m-1);U cap=0;for(int i=0;i<m-1;i++)if(pc(a[i])<maxdeg)cap|=1u<<i;for(U s=cap;;s=(s-1)&cap){if(pc(s)<=maxdeg){Adj b=a;b[m-1]=s;for(U t=s;t;t&=t-1)b[low(t)]|=1u<<(m-1);next.insert(canon(b,m));calls++;}if(!s)break;}}
 old.assign(next.begin(),next.end());sort(old.begin(),old.end());cout<<"n="<<m<<" count="<<old.size()<<" calls="<<calls<<endl;ofstream f("maxdeg"+to_string(maxdeg)+"_n"+to_string(m)+".bin",ios::binary);f.write(reinterpret_cast<const char*>(old.data()),old.size()*sizeof(V));}return 0;}
