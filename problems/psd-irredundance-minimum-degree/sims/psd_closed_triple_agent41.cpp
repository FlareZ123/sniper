#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <algorithm>
#include <cassert>
using namespace std;
using A=array<unsigned,9>;
int pc(unsigned m){return __builtin_popcount(m);}
int bit(unsigned m){return __builtin_ctz(m);}
unsigned component(const A&a,unsigned mask){unsigned seen=mask&-mask,q=seen;while(q){int v=bit(q);q&=q-1;unsigned x=a[v]&mask&~seen;seen|=x;q|=x;}return seen;}
unsigned closure(const A&a,int n,unsigned b){unsigned all=(1u<<n)-1;for(;;){unsigned w=all^b,add=0;while(w){unsigned c=component(a,w);w^=c;for(unsigned q=b;q;q&=q-1){unsigned x=a[bit(q)]&c;if(x&&!(x&(x-1)))add|=x;}}if(!add)return b;b|=add;}}
bool maximal(const A&a,int n){assert(closure(a,n,7)==7);for(int s=0;s<3;s++)assert(!(closure(a,n,7^(1u<<s))&(1u<<s)));for(int x=3;x<n;x++){bool spoiled=false;for(int s=0;s<3;s++)if(closure(a,n,(7^(1u<<s))|(1u<<x))&(1u<<s)){spoiled=true;break;}if(!spoiled)return false;}return true;}
bool width3(A a,unsigned alive){if(pc(alive)<=4)return true;for(unsigned q=alive;q;q&=q-1){int v=bit(q);unsigned m=a[v]&alive;if(pc(m)>3)continue;A b=a;for(unsigned u=m;u;u&=u-1){int j=bit(u);b[j]|=m&~(1u<<j);}if(width3(b,alive^(1u<<v)))return true;}return false;}
void edge(A&a,int u,int v){a[u]|=1u<<v;a[v]|=1u<<u;}
struct Stat{uint64_t patterns=0,eligible=0,maximal=0,wide=0;};
int main(){for(int h=3;h<=6;h++){int n=h+3;vector<A> hs;vector<pair<int,int>> he;for(int u=3;u<n;u++)for(int v=u+1;v<n;v++)he.push_back({u,v});unsigned H=((1u<<n)-1)^7;for(unsigned m=0;m<(1u<<he.size());m++){A a{};for(unsigned q=m;q;q&=q-1){auto [u,v]=he[bit(q)];edge(a,u,v);}if(component(a,H)!=H)continue;bool ok=true;for(int v=3;v<n;v++)if(component(a,H^(1u<<v))!=(H^(1u<<v))){ok=false;break;}if(ok)hs.push_back(a);}
Stat z;array<int,6> types{};auto rec=[&](auto&&self,int i,int lo)->void{if(i<h){for(int t=lo;t<=7;t++){types[i]=t;self(self,i+1,t);}return;}A rows{};for(int v=0;v<h;v++)for(int s=0;s<3;s++)if(types[v]>>s&1)edge(rows,s,v+3);for(int s=0;s<3;s++)if(pc(rows[s])<2)return;for(int M=0;M<8;M++){A r=rows;int j=0;for(int u=0;u<3;u++)for(int v=u+1;v<3;v++,j++)if(M>>j&1)edge(r,u,v);unsigned covered=0;for(int s=0;s<3;s++)if(pc(rows[s])==2&&pc(r[s]&7)<2)covered|=rows[s];if(covered!=H)continue;z.patterns++;for(auto a:hs){for(int v=0;v<n;v++)a[v]|=r[v];z.eligible++;if(!maximal(a,n))continue;z.maximal++;if(!width3(a,(1u<<n)-1)){z.wide++;cerr<<"FAIL h="<<h<<" M="<<M<<"\n";for(int v=0;v<n;v++)cerr<<a[v]<<" ";cerr<<"\n";return;}}}};rec(rec,0,1);cout<<h<<" biconnected="<<hs.size()<<" patterns="<<z.patterns<<" tested="<<z.eligible<<" maximal="<<z.maximal<<" wide="<<z.wide<<"\n";if(z.wide)return 1;} }
