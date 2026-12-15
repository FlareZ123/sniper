#include <array>
#include <immintrin.h>
#include <string>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using Mask=array<uint16_t,16>;
struct Meta { int p,q,m,n,c,d,g,k,a,b,f; };
int PI,MODE;
int key(Meta x) { if(x.f)x.a=0; if(PI==0)x.k&=1; return x.p|(x.q<<1)|(x.m<<2)|(x.n<<3)|(x.c<<4)|(x.d<<5)|(x.g<<6)|(x.k<<7)|(x.a<<9)|(x.b<<10)|(x.f<<11); }
Meta met(int z){ return {z&1,(z>>1)&1,(z>>2)&1,(z>>3)&1,(z>>4)&1,(z>>5)&1,(z>>6)&1,(z>>7)&3,(z>>9)&1,(z>>10)&1,(z>>11)&1}; }
struct State {int key; Mask r; bool alive; int op,i,j,l; bool done=false;};
vector<State> st;
struct RootMeta {int p,m,k,a,b,f;};
struct RootState {int key; uint16_t r; bool alive; int op,i,j,l; bool done=false;};
vector<RootState> rt; array<vector<int>,128> byroot;
vector<pair<int,int>> todo;
long long roots_tested=0, roots_alive=0, roots_removed=0;
int rootkey(RootMeta x){ if(x.f)x.a=0; if(PI==0)x.k&=1;return x.p|(x.m<<1)|(x.k<<2)|(x.a<<4)|(x.b<<5)|(x.f<<6); }
RootMeta rootmet(int z){return {z&1,(z>>1)&1,(z>>2)&3,(z>>4)&1,(z>>5)&1,(z>>6)&1};}
void printr(int id,int depth=0);
array<vector<int>,4096> bykey;
uint16_t shiftmask[16][65536];
uint8_t allowed[3][2][4][16],transcol[65536][4],shift4[4][16];
long long tested=0,inserted=0,removed=0,alive=0; int limit=0;
void init(){
 for(int s=0;s<16;s++){ int a=s/4,b=s%4;for(int z=0;z<65536;z++){int r=0;for(int i=0;i<16;i++)if(z>>i&1)r|=1<<(4*((i/4+a)&3)+((i%4+b)&3));shiftmask[s][z]=r;}}
 for(int z=0;z<65536;z++)for(int j=0;j<4;j++){int r=0;for(int i=0;i<4;i++)r|=((z>>(4*i+j))&1)<<i;transcol[z][j]=r;}
 for(int l=0;l<3;l++)for(int c=0;c<2;c++)for(int t=0;t<4;t++)for(int b=0;b<16;b++){
 int r=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(b>>j&1){int h=(t-c-i-j)&3;if((l==0&&h==0)||(l==1&&h==2)||(l==2&&(h&1)))r|=1<<i;}allowed[l][c][t][b]=r;}
 for(int a=0;a<4;a++)for(int z=0;z<16;z++){int x=0;for(int i=0;i<4;i++)if(z>>i&1)x|=1<<((i+a)&3);shift4[a][z]=x;}
}
bool subset(const Mask&a,const Mask&b){return _mm256_testc_si256(_mm256_loadu_si256((const __m256i*)b.data()),_mm256_loadu_si256((const __m256i*)a.data()));}
struct Node {Mask all,any;int l=-1,r=-1,lo=0,hi=0,bit=-1;};
struct Index {vector<int> order,recent;vector<Node> nodes;int top=-1;};
array<Index,4096> ix;
bool indexed=false;
bool has(const Mask&r,int j){return (r[j/16]>>(j%16))&1;}
int buildidx(Index& x,int lo,int hi){Node n;n.lo=lo;n.hi=hi;n.all=st[x.order[lo]].r;n.any=n.all;int freq[256]={};
 for(int j=lo;j<hi;j++){auto&r=st[x.order[j]].r;for(int w=0;w<16;w++){n.all[w]&=r[w];n.any[w]|=r[w];for(unsigned a=r[w];a;a&=a-1)freq[16*w+__builtin_ctz(a)]++;}}
 int at=x.nodes.size();x.nodes.push_back(n);if(hi-lo<=8)return at;int best=0,balance=0;for(int j=0;j<256;j++){int b=min(freq[j],hi-lo-freq[j]);if(b>balance){best=j;balance=b;}}
 if(!balance)return at;auto mid=partition(x.order.begin()+lo,x.order.begin()+hi,[&](int i){return !has(st[i].r,best);})-x.order.begin();assert(mid>lo&&mid<hi);
 int l=buildidx(x,lo,mid),r=buildidx(x,mid,hi);x.nodes[at].l=l;x.nodes[at].r=r;x.nodes[at].bit=best;return at;}
void rebuild(int k){auto&x=ix[k];x.order=bykey[k];x.nodes.clear();x.recent.clear();x.top=x.order.empty()?-1:buildidx(x,0,x.order.size());}
bool covered(const Index& x,int at,const Mask&r){if(at<0)return false;const auto&n=x.nodes[at];if(!subset(n.all,r))return false;if(subset(n.any,r)||subset(st[x.order[n.lo]].r,r))return true;if(n.l<0){for(int j=n.lo+1;j<n.hi;j++)if(subset(st[x.order[j]].r,r))return true;return false;}if(covered(x,n.l,r))return true;return has(r,n.bit)&&covered(x,n.r,r);}
// Even a removed indexed or recent mask remains a valid witness: a later
// surviving antichain mask is contained in it. The final checker is separate.
bool covered(int k,const Mask&r){auto&x=ix[k];if(covered(x,x.top,r))return true;for(int j:x.recent)if(subset(st[j].r,r))return true;return false;}
uint16_t alut[2][2][16][65536];
void attach_init(){for(int side=0;side<2;side++)for(int c=0;c<2;c++)for(int s=0;s<16;s++){uint16_t basis[16]={};for(int i=0;i<16;i++)for(int j=0;j<4;j++)if(s>>j&1){int x=i/4,y=i%4;if(side)y=(y+j+c)%4;else x=(x+j+c)%4;basis[i]|=1u<<(4*x+y);}for(int i=1;i<65536;i++)alut[side][c][s][i]=alut[side][c][s][i&(i-1)]|basis[__builtin_ctz(i)];}}
struct Cache {int key=-1; Mask r;};
vector<Cache> cache(1<<21);
uint64_t mix(uint64_t a){a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);}
Cache& slot(int k,const Mask& r){uint64_t h=k+0x9e3779b97f4a7c15ULL;for(int i=0;i<4;i++){uint64_t x=0;for(int j=0;j<4;j++)x|=uint64_t(r[i*4+j])<<(16*j);h=mix(h^x);}return cache[h&(cache.size()-1)];}
Mask pmul(const Mask&a,const Mask&b, int carry){Mask r{};for(int t=0;t<16;t++){uint16_t x=a[t], y=b[t];if(__builtin_popcount(x)>__builtin_popcount(y))swap(x,y);while(x){int i=__builtin_ctz(x);x&=x-1;r[t]|=shiftmask[(4*((i/4+carry/4)&3)+((i%4+carry%4)&3))][y];if(r[t]==65535)break;}}return r;}
Mask smul(const Mask&a,const Mask&b,int carry,int loop){Mask r{};
 for(int u=0;u<4;u++)for(int v=0;v<4;v++){uint16_t h=0;for(int t=0;t<4;t++){int aa=a[4*u+t],bb=b[4*t+v];if(!aa||!bb)continue;const uint8_t*ac=allowed[loop][carry][t];int cols[4];for(int j=0;j<4;j++)cols[j]=ac[transcol[bb][j]];for(int i=0;i<4;i++){int av=(aa>>(4*i))&15;if(!av)continue;for(int j=0;j<4;j++)if(av&cols[j])h|=1<<(4*i+j);}if(h==65535)break;}r[4*u+v]=h;}
 return r;}
Mask rev(const Mask&a){Mask r{};for(int u=0;u<4;u++)for(int v=0;v<4;v++){int z=a[4*u+v],h=0;for(int j=0;j<4;j++)h|=int(transcol[z][j])<<(4*j);r[4*v+u]=h;}return r;}
void printw(int id,int depth=0){if(depth>60){cerr<<"...";return;}auto&s=st[id];if(s.op==0){cerr<<(s.l==3?"E":s.l==2?"G":s.l==1?"N":"P")<<met(s.key).c;return;}if(s.op==4||s.op==5){cerr<<(s.op==4?"L(":"T(");printw(s.i,depth+1);cerr<<",";printr(s.j,depth+1);cerr<<")";return;}if(s.op==3){cerr<<"R(";printw(s.i,depth+1);cerr<<")";return;}cerr<<(s.op==1?"P(":"S"+to_string(s.l)+"(");printw(s.i,depth+1);cerr<<",";printw(s.j,depth+1);cerr<<")";}
bool loopok(int l,int h){return l==0?h==0:l==1?h==2:(h&1);}
bool final_bad(const Meta&x,const Mask&r,int&la,int&lb){if(!x.g||x.p!=PI||x.q!=PI||(x.k&1))return false;
 for(int l=0;l<3;l++)for(int t=0;t<3;t++){int n=(x.k+2)&3;int a=x.a^x.c^(l==1)^(t==1),b=x.b^x.c^(l==2)^(t==2);bool f=x.f||l==2||t==2;if((b^(PI*(n/2)))!=1||(!f&&a))continue;bool ok=false;for(int u=0;u<4;u++)for(int v=0;v<4;v++){int m=r[4*u+v];for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(m>>(4*i+j)&1&&loopok(l,(u-i)&3)&&loopok(t,(v-j)&3))ok=true;}if(!ok){la=l;lb=t;return true;}}
 return false;}
int insert(Meta m,Mask r,int op,int i,int j,int l){int k=key(m);auto&v=bykey[k];auto&hit=slot(k,r);if(hit.key==k&&hit.r==r)return -1;hit={k,r};if(indexed){if(covered(k,r))return -1;}else for(size_t pos=0;pos<v.size();pos++){int id=v[pos];if(st[id].alive&&subset(st[id].r,r)){if(pos)swap(v[pos],v[0]);return -1;}}int id=st.size();for(int x:v)if(st[x].alive&&subset(r,st[x].r)){st[x].alive=false;removed++;alive--;}
 v.erase(remove_if(v.begin(),v.end(),[](int j){return !st[j].alive;}),v.end());st.push_back({k,r,true,op,i,j,l});v.push_back(id);todo.push_back({0,id});inserted++;alive++;if(indexed){ix[k].recent.push_back(id);if(ix[k].recent.size()>=128)rebuild(k);}int a,b;if(final_bad(met(k),r,a,b)){cerr<<"COUNTEREXAMPLE pi="<<PI<<" id="<<id<<" meta="<<k<<" loops="<<a<<","<<b<<"\n";printw(id);cerr<<"\n";exit(2);}return id;}
void addleaf(int g,int sign,int color){Meta x{1,1,!g,!g,color,g,g,0,sign,1^sign,0};Mask r{};for(int u=0;u<4;u++)for(int v=0;v<4;v++)if(!g||u!=v){for(int b=0;b<2;b++)r[4*u+v]|=1<<(4*b+(b^sign));}insert(x,r,0,-1,-1,g?2:sign);}
void parallel(int i,int j){auto A=st[i],B=st[j];auto a=met(A.key),b=met(B.key);if(a.c!=b.c||a.m+b.m>1||a.n+b.n>1||a.d+b.d>1)return;Meta x{a.p^b.p,a.q^b.q,a.m+b.m,a.n+b.n,a.c,a.d|b.d,a.g|b.g,(a.k+b.k)&3,a.a^b.a,a.b^b.b,a.f|b.f};tested++;insert(x,pmul(A.r,B.r,4*(a.p&b.p)+(a.q&b.q)),1,i,j,0);}
void series(int i,int j){auto A=st[i],B=st[j];auto a=met(A.key),b=met(B.key);if((a.q^b.p)!=PI||a.n+b.m>1||(!a.g&&!b.g))return;int flip=a.c*(b.k&1);for(int l=0;l<3;l++){Meta x{a.p,b.q,a.m,b.n,a.c^b.c,0,a.g&b.g,(a.k+b.k+1)&3,a.a^b.a^flip^a.c^(l==1),a.b^b.b^flip^a.c^(l==2),a.f|b.f|(l==2)};tested++;insert(x,smul(A.r,B.r,a.q&b.p,l),2,i,j,l);}}
void reverse_state(int i){auto A=st[i];auto a=met(A.key);int flip=a.c*(a.k&1);Meta x{a.q,a.p,a.n,a.m,a.c,a.d,a.g,a.k,a.a^flip,a.b^flip,a.f};insert(x,rev(A.r),3,i,-1,0);}
void printr(int id,int depth){if(depth>60){cerr<<"...";return;}auto x=rt[id];if(x.op==2){cerr<<"V";return;}if(x.op==0){cerr<<"C"<<x.l<<"(";printw(x.i,depth+1);cerr<<")";}else {cerr<<"J(";printr(x.i,depth+1);cerr<<",";printr(x.j,depth+1);cerr<<")";}}
bool rootbad(RootMeta x,uint16_t r,int&lbad){if(x.p!=PI||!(x.k&1))return false;for(int l=0;l<3;l++){int n=(x.k+1)&3,a=x.a^(l==1),b=x.b^(l==2);bool f=x.f||l==2;if((b^(PI*(n/2)))!=1||(!f&&a))continue;bool ok=false;for(int u=0;u<4;u++)for(int i=0;i<4;i++)if((r>>(4*u+i)&1)&&loopok(l,(u-i)&3))ok=true;if(!ok){lbad=l;return true;}}return false;}
int rootinsert(RootMeta m,uint16_t r,int op,int i,int j,int l){int k=rootkey(m);auto&v=byroot[k];for(int id:v)if(rt[id].alive&&(rt[id].r&~r)==0)return -1;int id=rt.size();for(int x:v)if(rt[x].alive&&(r&~rt[x].r)==0){rt[x].alive=false;roots_removed++;roots_alive--;}
 v.erase(remove_if(v.begin(),v.end(),[](int j){return !rt[j].alive;}),v.end());rt.push_back({k,r,true,op,i,j,l});v.push_back(id);todo.push_back({1,id});roots_alive++;int a;if(rootbad(rootmet(k),r,a)){cerr<<"ROOT COUNTEREXAMPLE pi="<<PI<<" id="<<id<<" meta="<<k<<" loop="<<a<<" mask="<<r<<"\n";printr(id);cerr<<"\n";exit(2);}return id;}
void close_right(int i){auto A=st[i];auto a=met(A.key);if(!a.g||a.q!=PI)return;for(int l=0;l<3;l++){uint16_t r=0;for(int u=0;u<4;u++)for(int v=0;v<4;v++){int m=A.r[4*u+v];for(int j=0;j<4;j++)if(loopok(l,(v-j)&3)){int col=transcol[m][j];r|=col<<(4*u);}}
 RootMeta x{a.p,a.m,(a.k+1)&3,a.a^a.c^(l==1),a.b^a.c^(l==2),a.f|(l==2)};roots_tested++;rootinsert(x,r,0,i,-1,l);}}
void rootjoin(int i,int j){auto A=rt[i],B=rt[j];auto a=rootmet(A.key),b=rootmet(B.key);if(a.m+b.m>1)return;uint16_t r=0;for(int u=0;u<4;u++){int h=0,aa=A.r>>(4*u)&15,bb=B.r>>(4*u)&15;for(int z=0;z<4;z++)if(aa>>z&1)h|=shift4[(z+(a.p&b.p))&3][bb];r|=h<<(4*u);}
 RootMeta x{a.p^b.p,a.m+b.m,(a.k+b.k)&3,a.a^b.a,a.b^b.b,a.f|b.f};roots_tested++;rootinsert(x,r,1,i,j,0);}
void attach(int i,int j,int side){auto A=st[i];auto B=rt[j];auto a=met(A.key);auto b=rootmet(B.key);int p=side?a.q:a.p,m=side?a.n:a.m;if(m+b.m>1)return;int flip=side*a.c*(b.k&1),carry=p&b.p;Mask r{};for(int u=0;u<4;u++)for(int v=0;v<4;v++){int bm=B.r>>(4*(side?v:u))&15;r[4*u+v]=alut[side][carry][bm][A.r[4*u+v]];}
 Meta x{a.p^(side?0:b.p),a.q^(side?b.p:0),a.m+(side?0:b.m),a.n+(side?b.m:0),a.c,a.d,a.g,(a.k+b.k)&3,a.a^b.a^flip,a.b^b.b^flip,a.f|b.f};roots_tested++;insert(x,r,side?5:4,i,j,0);}
int main(int argc,char**argv){PI=atoi(argv[1]);MODE=argc>2?atoi(argv[2]):1;limit=argc>3?atoi(argv[3]):0;init();attach_init();
 for(int c=0;c<2;c++){Meta m{0,0,0,0,c,0,0,0,0,0,0};Mask a;a.fill(1);insert(m,a,0,-1,-1,3);}
 addleaf(1,0,1);for(int c=0;c<2;c++)for(int s=0;s<2;s++)addleaf(0,s,c);
 int ne=st.size();for(int i=0;i<ne;i++)for(int j=0;j<=i;j++)parallel(i,j);
 ne=st.size();
 for(int i=0;i<ne;i++)for(int j=0;j<ne;j++)series(i,j);
 if(argc>5){ifstream in(argv[5]);assert(in);char type;int k;while(in>>type>>k){assert(type=='T');Mask r;for(auto& x:r){unsigned y;in>>y;assert(y<65536);x=y;}insert(met(k),r,0,-1,-1,3);}assert(in.eof());}
 int np=st.size();
 RootMeta m{0,0,0,0,0,0};rootinsert(m,0x1111,2,-1,-1,0);
 if(argc>4){ifstream in(argv[4]);assert(in);char type;int k;while(in>>type>>k){if(type=='T'){Mask r;for(auto& x:r){unsigned y;in>>y;assert(y<65536);x=y;}insert(met(k),r,0,-1,-1,3);}else{assert(type=='R');unsigned r;in>>r;assert(r<65536);rootinsert(rootmet(k),r,2,-1,-1,0);}}assert(in.eof());cerr<<"SEEDED "<<st.size()<<" T, "<<rt.size()<<" R\n";}
 cerr<<"PRIMITIVES edges="<<ne<<" all="<<np<<"\n";indexed=true;for(int k=0;k<4096;k++)rebuild(k);
 // The optional seed's root set is already certified under pairwise rootjoin,
 // and its root/primitive introductions are already covered by seed T masks.
 // Premark initial roots so each seeded T is processed against them once.
 // The independent checker still checks ALL final transitions.
 if(argc>4)for(auto& x:rt)if(x.alive)x.done=true;
 for(size_t h=0;h<todo.size();h++){if(h%10000==0){cerr<<"h="<<h<<" todo="<<todo.size()<<" two="<<st.size()<<" alive="<<alive<<" root="<<rt.size()<<" ral="<<roots_alive<<" tests="<<tested<<" rtests="<<roots_tested<<"\n";if(limit && h>=size_t(limit))return 3;}
 auto [kind,i]=todo[h];if(kind==0){if(!st[i].alive)continue;st[i].done=true;reverse_state(i);if(st[i].alive)close_right(i);
 for(int j=0;j<np;j++){if(!st[i].alive)break;parallel(i,j);}
 for(int j=0;j<ne;j++){if(!st[i].alive)break;series(i,j);if(st[i].alive)series(j,i);}
 if(MODE>=2){int nr=rt.size();for(int j=0;j<nr&&st[i].alive;j++)if(rt[j].alive&&rt[j].done){attach(i,j,0);if(st[i].alive)attach(i,j,1);}}
 if(MODE==3){int nt=st.size();for(int j=0;j<nt&&st[i].alive;j++)if(st[j].alive&&st[j].done){parallel(i,j);if(st[i].alive&&st[j].alive)series(i,j);if(st[i].alive&&st[j].alive)series(j,i);}}}
 else {if(!rt[i].alive||rt[i].done)continue;rt[i].done=true;int nt=MODE>=2?st.size():ne;for(int j=0;j<nt&&rt[i].alive;j++)if(j<ne||(st[j].alive&&st[j].done)){attach(j,i,0);if(rt[i].alive)attach(j,i,1);}
 if(MODE>=1){int nr=rt.size();for(int j=0;j<nr&&rt[i].alive;j++)if(rt[j].alive&&rt[j].done)rootjoin(i,j);}}}
 cerr<<"DONE pi="<<PI<<" mode="<<MODE<<" states="<<st.size()<<" alive="<<alive<<" removed="<<removed<<" tests="<<tested<<" root="<<rt.size()<<" ral="<<roots_alive<<" rremoved="<<roots_removed<<" rtests="<<roots_tested<<"\n";
 ofstream out("pw20-"+to_string(PI)+"-"+to_string(MODE)+".txt");for(int k=0;k<4096;k++)for(int id:bykey[k]){out<<"T "<<k;for(auto x:st[id].r)out<<" "<<x;out<<"\n";}for(int k=0;k<128;k++)for(int id:byroot[k])out<<"R "<<k<<" "<<rt[id].r<<"\n";
}
