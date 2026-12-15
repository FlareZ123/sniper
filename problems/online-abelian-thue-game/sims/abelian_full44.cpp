#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <cstring>
#include <sys/mman.h>
using U=uint64_t;using W=__uint128_t;
constexpr int MAXN=23;
constexpr U units=(1ULL<<0)|(1ULL<<6)|(1ULL<<12)|(1ULL<<18)|(1ULL<<24)|(1ULL<<30)|(1ULL<<36);
int digit(W w,int i){return (w>>(3*i))&7;}
W lowmask(int n){return (W(1)<<(3*n))-1;}
W insert(W w,int g,int x){W m=lowmask(g);return(w&m)|(W(x)<<(3*g))|((w&~m)<<3);}
W canon(W w,int n){int a[8]={},b[8]={},ka=0,kb=0;W f=0,r=0;for(int i=0;i<n;++i){int x=digit(w,i),y=digit(w,n-1-i);if(!a[x])a[x]=++ka;if(!b[y])b[y]=++kb;f|=W(a[x])<<(3*i);r|=W(b[y])<<(3*i);}return std::min(f,r);}
U code(W w,int n){if(n<2)return n+1;return U(w>>6)+3;}
U hash(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
// fixed-capacity exact cache. Eviction on overflow changes only work, not correctness.
struct Cache{
 U *tab=nullptr,mask=0,n=0,queries=0,hits=0; int pow=0;
 void init(int bits){pow=bits;mask=(1ULL<<bits)-1;tab=(U*)mmap(nullptr,(mask+1)*8,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);if(tab==MAP_FAILED)std::abort();}
 int get(U k){++queries;U i=hash(k)&mask;for(int j=0;j<64;++j,i=(i+1)&mask){U x=tab[i];if(!x)return 0;if(x>>6==k){++hits;return int(x&63)-32;}}return 0;}
 void put(U k,int v){assert(k<(1ULL<<58)&&v&&v>=-31&&v<=31);U i=hash(k)&mask;U start=i;for(int j=0;j<64;++j,i=(i+1)&mask){U x=tab[i];if(!x){++n;tab[i]=(k<<6)|U(v+32);return;}if(x>>6==k){tab[i]=(k<<6)|U(v+32);return;}}tab[start]=(k<<6)|U(v+32);}
 ~Cache(){if(tab&&tab!=MAP_FAILED)munmap(tab,(mask+1)*8);}
};
struct Masks{unsigned bad[MAXN+1]={};};
Masks blocked(W w,int n){U P[MAXN+1]={};for(int i=0;i<n;++i)P[i+1]=P[i]+(1ULL<<(6*(digit(w,i)-1)));unsigned gaps[7]={};auto add=[&](U x,int a,int b){if(x&&!(x&(x-1))&&(x&units))gaps[__builtin_ctzll(x)/6]|=((1u<<(b-a+1))-1)<<a;};for(int k=1;2*k-1<=n;++k)for(int s=0;s+2*k-1<=n;++s){int e=s+2*k-1;add(P[e]+P[s]-2*P[s+k-1],s,s+k-1);add(2*P[s+k]-P[e]-P[s],s+k,e);}Masks B;for(int i=0;i<7;++i)for(unsigned g=gaps[i];g;g&=g-1)B.bad[__builtin_ctz(g)]|=1u<<i;return B;}
bool slow_bad(W w,int n){for(int k=1;2*k<=n;++k)for(int s=0;s+2*k<=n;++s){int a[8]={};for(int i=0;i<k;++i){++a[digit(w,s+i)];--a[digit(w,s+k+i)];}bool eq=true;for(int j=1;j<=7;++j)if(a[j])eq=false;if(eq)return true;}return false;}
struct Game{
 Cache C[8];bool sep=true;U calls=0,seps=0,last=0;std::chrono::steady_clock::time_point start;
 Game(int bits=26){for(int q=1;q<=7;++q)C[q].init(std::max(12,bits-3*(7-q)));start=std::chrono::steady_clock::now();}
 void log(){auto d=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();std::cerr<<"calls="<<calls<<" states="<<C[7].n<<" sep="<<seps<<" hits="<<C[7].hits<<" secs="<<d<<std::endl;}
 bool survive(W w,int n,int q,int h){++calls;if(h==0)return true;if(q==0)return false;int counts[8]={},used=0;for(int i=0;i<n;++i)++counts[digit(w,i)];for(int c=1;c<=q;++c)used+=counts[c]>0;if(used+h<=q)return true;unsigned opts=(1u<<std::min(q,used+1))-1;
 // h=1: don't canonicalize or memoize largest states.
 if(h==1){auto b=blocked(w,n);for(int g=0;g<=n;++g)if(!(opts&~b.bad[g]))return false;return true;}
 w=canon(w,n);std::fill(counts,counts+8,0);for(int i=0;i<n;++i)++counts[digit(w,i)];U k=code(w,n);auto &M=C[q];int s=M.get(k);if(s>0&&s>=h)return true;if(s<0&&-s<=h)return false;
 auto b=blocked(w,n);unsigned masks[MAXN+1];int score[MAXN+1];int ord[MAXN+1];for(int g=0;g<=n;++g){masks[g]=opts&~b.bad[g];if(!masks[g]){M.put(k,-1);return false;}score[g]=__builtin_popcount(masks[g]);ord[g]=g;}
 if(sep&&h>=2){int idx=0;for(int i=0;i<n;++i)if(counts[digit(w,i)]==1){int m=i,r=n-i-1;W l=canon(w&lowmask(m),m),v=canon(w>>(3*(i+1)),r);if(m<r){std::swap(m,r);std::swap(l,v);}if(survive(l,m,q-1,h)&&survive(v,r,q-1,h)){++seps;M.put(k,h);return true;}++idx;}}
 // Symmetric words have paired gap orbits. Checking both is harmless; sort by count.
 std::sort(ord,ord+n+1,[&](int a,int b){if(score[a]!=score[b])return score[a]<score[b];return std::abs(2*a-n)<std::abs(2*b-n);});
 for(int j=0;j<=n;++j){int g=ord[j];bool ok=false;for(unsigned x=masks[g];x;x&=x-1){int c=__builtin_ctz(x)+1;W v=insert(w,g,c);if(survive(v,n+1,q,h-1)){ok=true;break;}}if(!ok){M.put(k,-h);return false;}}
 M.put(k,h);return true;
 }
};
void verify(W w,int n,int q,int mx,U &cnt){++cnt;auto B=blocked(w,n);for(int g=0;g<=n;++g)for(int x=1;x<=q;++x)assert(bool(B.bad[g]&(1u<<(x-1)))==slow_bad(insert(w,g,x),n+1));if(n==mx)return;for(int x=1;x<=q;++x){W v=insert(w,n,x);if(!slow_bad(v,n+1))verify(v,n+1,q,mx,cnt);}}
int main(int argc,char **argv){if(argc==2&&std::string(argv[1])=="test"){U c=0;verify(0,0,4,8,c);std::cout<<c<<" safe words PASS\n";return 0;}if(argc<3)return 2;int q=atoi(argv[1]),h=atoi(argv[2]),lo=argc>3?atoi(argv[3]):1,bits=argc>4?atoi(argv[4]):26;if(q<1||q>7||h>MAXN||lo<1||lo>h||bits<12||bits>27)return 2;Game G(bits);if(argc>5)G.sep=false;for(int k=lo;k<=h;++k){bool b=G.survive(0,0,q,k);std::cout<<q<<" "<<k<<" survives="<<b<<" ";G.log();if(!b)break;}}
