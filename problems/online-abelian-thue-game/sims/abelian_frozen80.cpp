// Exact finite-horizon minimax for online abelian-square avoidance.
// Packing and blocked intervals adapted from Agent44's abelian_full44.cpp.
// New: frozen palette (including repeated colors), gap-wise frozen cover,
//      exact known small-q upper bounds, seed starts, and terminal cache.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <string>
#include <vector>
#include <sys/mman.h>
using U=uint64_t; using W=__uint128_t;
constexpr int MAXN=22;
constexpr U units=(1ULL<<0)|(1ULL<<6)|(1ULL<<12)|(1ULL<<18)|(1ULL<<24)|(1ULL<<30)|(1ULL<<36);
constexpr int T[8]={1,2,3,5,7,11,15,0};
int digit(W w,int i){return (w>>(3*i))&7;}
W lowmask(int n){return (W(1)<<(3*n))-1;}
W insert(W w,int g,int x){W m=lowmask(g);return (w&m)|(W(x)<<(3*g))|((w&~m)<<3);}
W canon(W w,int n){int a[8]={},b[8]={},ka=0,kb=0;W f=0,r=0;for(int i=0;i<n;++i){int x=digit(w,i),y=digit(w,n-1-i);if(!a[x])a[x]=++ka;if(!b[y])b[y]=++kb;f|=W(a[x])<<(3*i);r|=W(b[y])<<(3*i);}return std::min(f,r);}
U code(W w,int n){if(n<2)return n+1;return U(w>>6)+3;}
U hash(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
unsigned range_mask(int l,int r){return ((1u<<(r-l+1))-1u)<<l;}
// Exact keys, both monotone bounds. Four-way cache: eviction only costs time.
struct Cache {
 U *tab=nullptr,mask=0,n=0,hits=0,queries=0;
 void init(int bits){mask=(1ULL<<bits)-1;tab=(U*)mmap(nullptr,(mask+1)*8,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);if(tab==MAP_FAILED)std::abort();}
 int get(U k,int h){++queries;U i=hash(k)&(mask&~3ULL);for(int j=0;j<4;++j){U x=tab[i+j];if(x&&(x>>10)==k){int lo=x&31,hi=(x>>5)&31;if(lo>=h){++hits;return 1;}if(hi&&hi<=h){++hits;return -1;}break;}}return 0;}
 void put(U k,int h,bool ok){assert(k<(1ULL<<54)&&h>0&&h<32);U i=hash(k)&(mask&~3ULL);int replace=-1;for(int j=0;j<4;++j){U x=tab[i+j];if(x&&(x>>10)==k){int lo=x&31,hi=(x>>5)&31;if(ok)lo=std::max(lo,h);else hi=hi?std::min(hi,h):h;assert(!hi||lo<hi);tab[i+j]=(k<<10)|(U(hi)<<5)|lo;return;}if(!x&&replace<0)replace=j;}
 if(replace>=0)++n;else replace=(hash(k)>>32)&3;tab[i+replace]=(k<<10)|(ok?U(h):U(h)<<5);}
 ~Cache(){if(tab&&tab!=MAP_FAILED)munmap(tab,(mask+1)*8);}
};
// Terminal cache key is literal safe word. Called only when all q colors used.
struct LastCache {
 U* tab=nullptr,mask=0,hits=0,queries=0;
 void init(int bits){if(bits==0)return;mask=(1ULL<<bits)-1;tab=(U*)mmap(nullptr,(mask+1)*8,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);if(tab==MAP_FAILED)std::abort();}
 int get(W w,int n){if(!tab||n>21)return 0;++queries;U k=U(w),i=hash(k)&(mask&~1ULL);for(int j=0;j<2;++j){U x=tab[i+j];if(x&&(x>>1)==k){++hits;return (x&1)?1:-1;}}return 0;}
 void put(W w,int n,bool ok){if(!tab||n>21)return;U k=U(w),i=hash(k)&(mask&~1ULL);for(int j=0;j<2;++j)if(!tab[i+j]||(tab[i+j]>>1)==k){tab[i+j]=(k<<1)|U(ok);return;}tab[i+((hash(k)>>32)&1)]=(k<<1)|U(ok);}
 ~LastCache(){if(tab&&tab!=MAP_FAILED)munmap(tab,(mask+1)*8);}
};
struct Masks { unsigned c[8]={}; };
Masks blocked(W w,int n){U P[MAXN+1]={};for(int i=0;i<n;++i)P[i+1]=P[i]+(1ULL<<(6*(digit(w,i)-1)));Masks B;
 auto add=[&](U x,int a,int b){if(x&&!(x&(x-1))&&(x&units))B.c[1+__builtin_ctzll(x)/6]|=range_mask(a,b);};
 for(int k=1;2*k-1<=n;++k)for(int s=0;s+2*k-1<=n;++s){int e=s+2*k-1;add(P[e]+P[s]-2*P[s+k-1],s,s+k-1);add(2*P[s+k]-P[e]-P[s],s+k,e);}
 return B;}
bool slow_bad(W w,int n){for(int k=1;2*k<=n;++k)for(int s=0;s+2*k<=n;++s){int a[8]={};for(int i=0;i<k;++i){++a[digit(w,s+i)];--a[digit(w,s+k+i)];}bool eq=true;for(int j=1;j<=7;++j)if(a[j])eq=false;if(eq)return true;}return false;}
// Exact packed prefix equality; 6-bit digits and length <=22 prevent carry.
bool safe(W w,int n){U P[MAXN+1]={};for(int i=0;i<n;++i)P[i+1]=P[i]+(1ULL<<(6*(digit(w,i)-1)));for(int k=1;2*k<=n;++k)for(int s=0;s+2*k<=n;++s)if(P[s]+P[s+2*k]==2*P[s+k])return false;return true;}
int distinct_seed(W w,int n){if(n<3)return n;for(int i=0;i+2<n;++i)if(digit(w,i)!=digit(w,i+2))return 3;return 2;}
struct Run {W w; int n,l;};
struct Game {
 Cache C[8]; LastCache LC; bool known=true,freeze=true,cover=true,factors=true,quotient=false; int frozenMax=3;
 U calls=0,seps=0,covers=0,covered=0,term=0,upper=0,subf=0,quot=0; std::chrono::steady_clock::time_point start;
 Game(int bits=27,int lastbits=25){for(int q=1;q<=7;++q)C[q].init(std::max(12,bits-3*(7-q)));LC.init(lastbits);start=std::chrono::steady_clock::now();}
 void log(){auto d=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();std::cerr<<"calls="<<calls<<" states="<<C[7].n<<" hits="<<C[7].hits<<" terminal="<<term<<" terminalhits="<<LC.hits<<" freeze="<<seps<<" covers="<<covers<<" coveredgaps="<<covered<<" upper="<<upper<<" subfactor="<<subf<<" quotient="<<quot<<" secs="<<d<<std::endl;}
 // Canonicalize every extracted run before shrinking its palette. Return
 // mask of gaps certified winning by a possibly gap-specific frozen set.
 unsigned frozen_cover(W w,int n,int q,int h,const int* counts,unsigned need){
  if(q<=1||!need)return 0;
  unsigned got=0;const unsigned all=range_mask(0,n);
  unsigned used=0;for(int c=1;c<=q;++c)if(counts[c])used|=1u<<c;
  // Singletons first, then larger sets; evaluating only selected subsets is sound.
  for(int f=1;f<=std::min(q-1,frozenMax);++f){
   int aq=q-f;if(known&&T[aq]&&h-1>=T[aq])continue;
   for(unsigned F=used;F;F=(F-1)&used){if(__builtin_popcount(F)!=f)continue;
    int plen=0;for(int c=1;c<=q;++c)if(F&(1u<<c))plen+=counts[c];
    if((f==1&&plen>1)||(f==2&&plen>3)||(f==3&&plen>7))continue;
    // Build projection and active runs with exact start positions.
    W p=0;int pn=0,last=0,nn=0;Run rs[MAXN+1];int nr=0;
    for(int i=0;i<n;++i){int c=digit(w,i);if(F&(1u<<c)){p|=W(c)<<(3*pn++);rs[nr++]={canon((w>>(3*last))&lowmask(nn),nn),nn,last};last=i+1;nn=0;}else ++nn;}
    rs[nr++]={canon((w>>(3*last))&lowmask(nn),nn),nn,last};
    if(!safe(p,pn))continue;
    // Larger runs tend to be harder. First establish h-1 on ALL runs,
    // then h on those that cover an uncovered gap. This certificate follows
    // from the exact restricted-game decomposition.
    std::sort(rs,rs+nr,[](const Run&a,const Run&b){return a.n>b.n;});
    if(!cover){bool ok=true;for(int i=0;i<nr&&ok;++i)ok=survive(rs[i].w,rs[i].n,aq,h);if(ok){++seps;return all;}continue;}
    bool ok=true;for(int i=0;i<nr&&ok;++i)ok=survive(rs[i].w,rs[i].n,aq,h-1);if(!ok)continue;
    unsigned fg=0;for(int i=0;i<nr;++i){unsigned rg=range_mask(rs[i].l,rs[i].l+rs[i].n);if(rg&(need&~got)){if(survive(rs[i].w,rs[i].n,aq,h))fg|=rg;}}
    got|=fg;if((got&need)==need){++seps;return got;}
   }
  }
  if(got){++covers;covered+=__builtin_popcount(got&need);}return got;
 }
 bool survive(W w,int n,int q,int h){
  ++calls;if(h==0)return true;if(q==0)return false;int counts[8]={},used=0;for(int i=0;i<n;++i)++counts[digit(w,i)];for(int c=1;c<=q;++c)used+=counts[c]>0;
  if(used+h<=q)return true;
  if(known&&T[q]&&h>=T[q]-distinct_seed(w,n)){++upper;return false;}
  if(h==1){++term;int old=LC.get(w,n);if(old)return old>0;auto b=blocked(w,n);unsigned dead=range_mask(0,n);for(int c=1;c<=q;++c)dead&=b.c[c];bool ok=!dead;LC.put(w,n,ok);return ok;}
  w=canon(w,n);std::fill(counts,counts+8,0);for(int i=0;i<n;++i)++counts[digit(w,i)];U k=code(w,n);auto &M=C[q];int s=M.get(k,h);if(s)return s>0;
  unsigned all=range_mask(0,n),opts=(1u<<std::min(q,used+1))-1;auto b=blocked(w,n);unsigned masks[MAXN+1],dead=all;int ord[MAXN+1],score[MAXN+1];
  for(int c=1;c<=used+1&&c<=q;++c)dead&=b.c[c];
  if(dead){M.put(k,1,false);return false;}
  // Losing contiguous factor from exact same-alphabet cache is sound.
  if(factors&&n>=4){for(int a=0;a<2;++a){W z=canon(a?w>>3:w&lowmask(n-1),n-1);if(M.get(code(z,n-1),h)<0){++subf;M.put(k,h,false);return false;}}}
  // Optional palette quotient: merge one used pair. A square upstairs maps
  // to a square downstairs, so survival of the safe quotient suffices.
  if(quotient&&q>1&&used==q&&(!known||!T[q-1]||h<T[q-1])){for(int a=1;a<=q;++a)for(int c=a+1;c<=q;++c){W z=0;for(int i=0;i<n;++i){int d=digit(w,i);z|=W(d==c?a:d)<<(3*i);}if(safe(z,n)&&survive(canon(z,n),n,q-1,h)){++quot;M.put(k,h,true);return true;}}}
  unsigned done=0;if(freeze&&h>=2)done=frozen_cover(w,n,q,h,counts,all);if((done&all)==all){M.put(k,h,true);return true;}
  // Build choices only for uncertified gaps. Fresh and rare colors first.
  int no=0;for(int g=0;g<=n;++g)if(!(done&(1u<<g))){unsigned m=opts;for(int c=1;c<=used+1&&c<=q;++c)if(b.c[c]&(1u<<g))m&=~(1u<<(c-1));masks[g]=m;score[g]=__builtin_popcount(m);ord[no++]=g;}
  std::sort(ord,ord+no,[&](int a,int b){if(score[a]!=score[b])return score[a]<score[b];return std::abs(2*a-n)<std::abs(2*b-n);});
  int order[7],nc=std::min(q,used+1);for(int i=0;i<nc;++i){order[i]=i+1;for(int j=i;j>0&&counts[order[j]]<counts[order[j-1]];--j)std::swap(order[j],order[j-1]);}
  for(int j=0;j<no;++j){int g=ord[j];bool ok=false;for(int i=0;i<nc;++i){int c=order[i];if((masks[g]&(1u<<(c-1)))&&survive(insert(w,g,c),n+1,q,h-1)){ok=true;break;}}if(!ok){M.put(k,h,false);return false;}}
  M.put(k,h,true);return true;
 }
};
void verify(W w,int n,int q,int mx,U &cnt){++cnt;assert(safe(w,n)==!slow_bad(w,n));auto B=blocked(w,n);for(int g=0;g<=n;++g)for(int x=1;x<=q;++x)assert(bool(B.c[x]&(1u<<g))==slow_bad(insert(w,g,x),n+1));if(n==mx)return;
 for(int x=1;x<=q;++x){W v=insert(w,n,x);if(!slow_bad(v,n+1))verify(v,n+1,q,mx,cnt);}}
// Independent literal recursive oracle on a restricted subset of the alphabet.
bool literal(W w,int n,unsigned A,int h){if(slow_bad(w,n))return false;if(!h)return true;for(int g=0;g<=n;++g){bool ok=false;for(int x=1;x<=7&&!ok;++x)if(A&(1u<<x))ok=literal(insert(w,g,x),n+1,A,h-1);if(!ok)return false;}return true;}
void check_decomp(W w,int n,int q,int mx,U &cnt){for(unsigned F=0;F<(1u<<q);++F){unsigned ff=F<<1;W p=0;int pn=0;for(int i=0;i<n;++i)if(ff&(1u<<digit(w,i)))p|=W(digit(w,i))<<(3*pn++);if(!safe(p,pn))continue;unsigned A=((1u<<(q+1))-2)&~ff;for(int h=0;h<=2;++h){bool ok=true;int l=0;for(int i=0;i<=n;++i)if(i==n||(ff&(1u<<digit(w,i)))){ok=ok&&literal((w>>(3*l))&lowmask(i-l),i-l,A,h);l=i+1;}assert(ok==literal(w,n,A,h));++cnt;}}
 if(n==mx)return;
 for(int x=1;x<=q;++x){W v=insert(w,n,x);if(!slow_bad(v,n+1))check_decomp(v,n+1,q,mx,cnt);}}
void check_game(Game& G,W w,int n,int q,int mx,U& cnt){for(int h=0;h<=3;++h){bool ok=literal(w,n,(1u<<(q+1))-2,h);assert(ok==G.survive(canon(w,n),n,q,h));++cnt;}if(n==mx)return;
 for(int x=1;x<=q;++x){W v=insert(w,n,x);if(!slow_bad(v,n+1))check_game(G,v,n+1,q,mx,cnt);}}
int main(int argc,char **argv){
 if(argc==2&&std::string(argv[1])=="test"){U c=0,d=0,e=0;verify(0,0,4,8,c);check_decomp(0,0,3,6,d);Game G(16,16);G.known=false;G.quotient=true;for(int q=1;q<=4;++q)check_game(G,0,0,q,6,e);std::cout<<c<<" safe words; "<<d<<" restricted decomposition checks; "<<e<<" optimized vs literal minimax checks PASS\n";return 0;}
 if(argc<4){std::cerr<<"usage: q total_horizon distinct_seed [bits=27] [lastbits=25] [--no-known] [--no-freeze] [--no-cover] [--frozen=N] [--quotient] [--no-factors]\n";return 2;}
 int q=atoi(argv[1]),H=atoi(argv[2]),seed=atoi(argv[3]),bits=argc>4?atoi(argv[4]):27,lb=argc>5?atoi(argv[5]):25;
 if(q<1||q>7||H>MAXN||seed<0||seed>q||seed>H||bits<12||bits>28||(lb!=0&&(lb<12||lb>27)))return 2;
 Game G(bits,lb);for(int j=6;j<argc;++j){std::string s=argv[j];if(s=="--no-known")G.known=false;else if(s=="--no-freeze")G.freeze=false;else if(s=="--no-cover")G.cover=false;else if(s=="--no-factors")G.factors=false;else if(s=="--quotient")G.quotient=true;else if(s.rfind("--frozen=",0)==0)G.frozenMax=std::stoi(s.substr(9));else return 2;}
 W w=0;for(int i=0;i<seed;++i)w|=W(i+1)<<(3*i);bool ok=G.survive(w,seed,q,H-seed);std::cout<<"q="<<q<<" total="<<H<<" seed="<<seed<<" survives="<<ok<<std::endl;G.log();return 0;
}
