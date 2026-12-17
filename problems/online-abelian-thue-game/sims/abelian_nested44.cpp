#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <sys/mman.h>
using U=uint64_t;using W=__uint128_t;
constexpr int MAXN=32;
constexpr int KNOWN[8]={1,2,3,5,7,11,15,0};
constexpr U units=(1ULL<<0)|(1ULL<<6)|(1ULL<<12)|(1ULL<<18)|(1ULL<<24)|(1ULL<<30)|(1ULL<<36);
int digit(W w,int i){return (w>>(3*i))&7;}
W lowmask(int n){return (W(1)<<(3*n))-1;}
W insert(W w,int g,int x){W m=lowmask(g);return(w&m)|(W(x)<<(3*g))|((w&~m)<<3);}
W rename(W w,int n,bool rev){int a[8]={},k=0;W r=0;for(int i=0;i<n;++i){int x=digit(w,rev?n-1-i:i);if(!a[x])a[x]=++k;r|=W(a[x])<<(3*i);}return r;}
W canon(W w,int n,int &g){if(2*g<n)return rename(w,n,false);if(2*g>n){g=n-g;return rename(w,n,true);}return std::min(rename(w,n,false),rename(w,n,true));}
U hash(W x){U a=U(x),b=U(x>>64);a^=b+0x9e3779b97f4a7c15ULL+(a<<6)+(a>>2);a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);}
struct Cache{
 W *tab=nullptr;U mask=0,n=0,queries=0,hits=0;
 void init(int bits){mask=(1ULL<<bits)-1;tab=(W*)mmap(nullptr,(mask+1)*16,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);if(tab==MAP_FAILED)std::abort();}
 int get(W k){++queries;U i=hash(k)&mask;for(int j=0;j<32;++j,i=(i+1)&mask){W x=tab[i];if(!x)return 0;if(x>>7==k){++hits;return int(x&127)-64;}}return 0;}
 void put(W k,int v){assert(k<(W(1)<<121)&&v&&v>=-63&&v<=63);U i=hash(k)&mask,start=i;for(int j=0;j<32;++j,i=(i+1)&mask){W x=tab[i];if(!x){++n;tab[i]=(k<<7)|W(v+64);return;}if(x>>7==k){tab[i]=(k<<7)|W(v+64);return;}}tab[start]=(k<<7)|W(v+64);}
 ~Cache(){if(tab&&tab!=MAP_FAILED)munmap(tab,(mask+1)*16);}
};
unsigned badmask(W w,int n,int g){U P[MAXN+1]={};for(int i=0;i<n;++i)P[i+1]=P[i]+(1ULL<<(6*(digit(w,i)-1)));unsigned bad=0;auto add=[&](U x){if(x&&!(x&(x-1))&&(x&units))bad|=1u<<(__builtin_ctzll(x)/6);};for(int k=1;2*k-1<=n;++k){int a=std::max(0,g-k+1),b=std::min(g,n-2*k+1);for(int s=a;s<=b;++s)add(P[s+2*k-1]+P[s]-2*P[s+k-1]);a=std::max(0,g-2*k+1);b=std::min(g-k,n-2*k+1);for(int s=a;s<=b;++s)add(2*P[s+k]-P[s+2*k-1]-P[s]);}return bad;}
bool slow_bad(W w,int n){for(int k=1;2*k<=n;++k)for(int s=0;s+2*k<=n;++s){int a[8]={};for(int i=0;i<k;++i){++a[digit(w,s+i)];--a[digit(w,s+k+i)];}bool eq=true;for(int j=1;j<=7;++j)if(a[j])eq=false;if(eq)return true;}return false;}
struct Game{
 Cache C[8];bool sep=true,known=true;U calls=0,seps=0,last=0;std::chrono::steady_clock::time_point start;
 Game(int bits=25){for(int q=1;q<=7;++q)C[q].init(std::max(12,bits-3*(7-q)));start=std::chrono::steady_clock::now();}
 void log(){auto d=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();std::cerr<<"calls="<<calls<<" states="<<C[7].n<<" sep="<<seps<<" hits="<<C[7].hits<<" secs="<<d<<std::endl;}
 bool win(W w,int n,int g,int q,int h){++calls;if(h<=0)return false;if(q==0)return true;if(known&&q<7&&h>=KNOWN[q])return true;int used=0;unsigned seen=0;for(int i=0;i<n;++i)seen|=1u<<(digit(w,i)-1);used=__builtin_popcount(seen);if(used+h<=q)return false;w=canon(w,n,g);W key=w|(W(g)<<96)|(W(n)<<102);auto &M=C[q];int s=M.get(key);if(s>0&&s<=h)return true;if(s<0&&-s>=h)return false;unsigned opts=(1u<<std::min(q,used+1))-1;unsigned mask=opts&~badmask(w,n,g);if(!mask){M.put(key,1);return true;}if(h==1){M.put(key,-1);return false;}
 if(sep&&h>=3&&n>1&&(!known||q==7||h<KNOWN[q-1])){int cnt[8]={};for(int i=0;i<n;++i)++cnt[digit(w,i)];for(int i=0;i<n;++i)if(cnt[digit(w,i)]==1){W v;int m,p;if(g<=i){v=w&lowmask(i);m=i;p=g;}else{v=w>>(3*(i+1));m=n-i-1;p=g-i-1;}if(!win(v,m,p,q-1,h)){++seps;M.put(key,-h);return false;}}}
 for(unsigned a=mask;a;a&=a-1){int x=__builtin_ctz(a)+1;W v=insert(w,g,x);int p=g,r=g+1;int bp=__builtin_popcount(badmask(v,n+1,p)),br=__builtin_popcount(badmask(v,n+1,r));if(br>bp)std::swap(p,r);if(!win(v,n+1,p,q,h-1)&&!win(v,n+1,r,q,h-1)){M.put(key,-h);return false;}}
 M.put(key,h);return true;
 }
};
void verify(W w,int n,int q,int mx,U &cnt){++cnt;for(int g=0;g<=n;++g){auto m=badmask(w,n,g);for(int x=1;x<=q;++x)assert(bool(m&(1u<<(x-1)))==slow_bad(insert(w,g,x),n+1));}if(n==mx)return;for(int x=1;x<=q;++x){W v=insert(w,n,x);if(!slow_bad(v,n+1))verify(v,n+1,q,mx,cnt);}}
int main(int argc,char **argv){if(argc==2&&std::string(argv[1])=="test"){U c=0;verify(0,0,4,8,c);std::cout<<c<<" safe words PASS\n";return 0;}if(argc<3)return 2;int q=atoi(argv[1]),h=atoi(argv[2]),lo=argc>3?atoi(argv[3]):1,bits=argc>4?atoi(argv[4]):25;if(q<1||q>7||h>MAXN||lo<1||lo>h||bits<12||bits>27)return 2;Game G(bits);if(argc>5)G.known=false;if(argc>6)G.sep=false;for(int k=lo;k<=h;++k){bool b=G.win(0,0,0,q,k);std::cout<<q<<" "<<k<<" Bob wins="<<b<<" "<<std::flush;G.log();if(b)break;}}
