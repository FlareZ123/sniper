// Arbitrary-alphabet prefix strategy. Each terminal supplies a binary cube
// containing its seed discrepancy and counts forbidden virtual predecessors
// by relative parity. Unused colors add dimensions but do not change savings.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=uint64_t;using W=__uint128_t;
constexpr int N=15;
int digit(W w,int i){return (w>>(4*i))&15;}
W lowmask(int n){return (W(1)<<(4*n))-1;}
W ins(W w,int g,int x){W m=lowmask(g);return (w&m)|(W(x)<<(4*g))|((w&~m)<<4);}
W canon(W w,int n){int a[16]={},b[16]={},ka=0,kb=0;W f=0,r=0;for(int i=0;i<n;++i){int x=digit(w,i),y=digit(w,n-1-i);if(!a[x])a[x]=++ka;if(!b[y])b[y]=++kb;f|=W(a[x])<<(4*i);r|=W(b[y])<<(4*i);}return std::min(f,r);}
int used(W w,int n){int k=0;for(int i=0;i<n;++i)k=std::max(k,digit(w,i));return k;}
struct Mask {unsigned c[16]={};};
Mask blocked(W w,int n,int q){W P[N+1]={};for(int i=0;i<n;++i)P[i+1]=P[i]+(W(1)<<(6*(digit(w,i)-1)));Mask b;
 auto add=[&](W x,int a,int e){if(!x||(x&(x-1)))return;int bit=U(x)?__builtin_ctzll(U(x)):64+__builtin_ctzll(U(x>>64));if(bit%6||bit/6>=q)return;b.c[bit/6+1]|=((1u<<(e-a+1))-1)<<a;};
 for(int k=1;2*k-1<=n;++k)for(int s=0;s+2*k-1<=n;++s){int e=s+2*k-1;add(P[e]+P[s]-2*P[s+k-1],s,s+k-1);add(2*P[s+k]-P[e]-P[s],s+k,e);}
 return b;}
struct Score {int saving=-100,g=0,o=0;};
Score score(W w,int n,int k){Score best;int Q=1<<k;for(int g=0;g<=n;++g){std::vector<uint8_t> v0(Q),v1(Q);std::array<unsigned,256> ds{};int ns=0,lc[16]={};for(int l=0;l<=g;++l){if(l)++lc[digit(w,g-l)];int d[16]={};for(int c=1;c<=k;++c)d[c]=-lc[c];for(int r=0;r<=n-g;++r){if(r)++d[digit(w,g+r-1)];int p=0,m=0;bool ok=true;for(int c=1;c<=k;++c){if(d[c]==1)p|=1<<(c-1);else if(d[c]==-1)m|=1<<(c-1);else if(d[c]){ok=false;break;}}if(!ok)continue;unsigned key=p|(unsigned(m)<<15);if(std::find(ds.begin(),ds.begin()+ns,key)!=ds.begin()+ns)continue;ds[ns++]=key;auto &v=(__builtin_parity(unsigned(p|m))?v1:v0);int free=(Q-1)^(p|m);for(int x=free;;x=(x-1)&free){++v[p|x];if(!x)break;}}}for(int o=0;o<Q;++o){int s=std::max(2*int(v0[o])-2-n,2*int(v1[o])-1-n);if(s>best.saving)best={s,g,o};}}return best;}
struct Game {int q,H,c;U calls=0,hits=0;std::unordered_map<U,int> memo;Game(int q_,int H_,int c_):q(q_),H(H_),c(c_){}
 // -1 losing for Bob; 0..15 chosen gap; >=65536 terminal gap/orientation.
 bool win(W w,int n){++calls;w=canon(w,n);U k=U(w);auto it=memo.find(k);if(it!=memo.end()){++hits;return it->second>=0;}int ku=used(w,n);auto a=score(w,n,ku);if(a.saving>=c){memo[k]=65536+(a.g<<15)+a.o;return true;}if(n==H){memo[k]=-1;return false;}auto b=blocked(w,n,q);int ord[N+1],sc[N+1];unsigned z[N+1];for(int g=0;g<=n;++g){ord[g]=g;unsigned m=(1u<<std::min(q,ku+1))-1;for(int x=1;x<=q;++x)if(b.c[x]&(1u<<g))m&=~(1u<<(x-1));z[g]=m;sc[g]=__builtin_popcount(m);}std::sort(ord,ord+n+1,[&](int a,int b){return sc[a]<sc[b];});for(int i=0;i<=n;++i){int g=ord[i];bool ok=true;for(unsigned x=z[g];x&&ok;x&=x-1)ok=win(ins(w,g,__builtin_ctz(x)+1),n+1);if(ok){memo[k]=g;return true;}}memo[k]=-1;return false;}
 void emit(W w,int n,std::unordered_set<U>& seen){w=canon(w,n);U k=U(w);if(!seen.insert(k).second)return;int a=memo.at(k);assert(a>=0);std::cout<<(n?"":"-");for(int i=0;i<n;++i)std::cout<<char('a'+digit(w,i)-1);if(a>=65536){std::cout<<" seed "<<(a-65536)/32768<<" "<<(a-65536)%32768<<"\n";return;}std::cout<<" move "<<a<<"\n";auto b=blocked(w,n,q);for(int x=1;x<=std::min(q,used(w,n)+1);++x)if(!(b.c[x]&(1u<<a)))emit(ins(w,a,x),n+1,seen);}
};
int main(int argc,char**argv){if(argc<4)return 2;int q=atoi(argv[1]),H=atoi(argv[2]),c=atoi(argv[3]);if(q<1||q>15||H<0||H>15)return 2;Game G(q,H,c);bool b=G.win(0,0);std::cerr<<"q="<<q<<" prefix="<<H<<" saving="<<c<<" forced="<<b<<" states="<<G.memo.size()<<" calls="<<G.calls<<" hits="<<G.hits<<std::endl;if(b){std::unordered_set<U> seen;G.emit(0,0,seen);std::cerr<<"certificate nodes="<<seen.size()<<std::endl;}return b?0:1;}
