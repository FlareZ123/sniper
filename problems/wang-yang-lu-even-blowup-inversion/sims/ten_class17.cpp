// Exact q=1 classification at n=10 from projected affine residual systems.
// Partition refinement, rank-one bitset and Gram-domain recursion adapted
// from A81's deficit6_order13.cpp. Build on a BMI2 CPU with OpenMP.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
#include <immintrin.h>
#include <omp.h>
using namespace std;using U=uint64_t;using W=__uint128_t;constexpr int N=10,M=45;using Rows=array<unsigned,N>;
int bit(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}int pc(U x){return __builtin_popcountll(x);}int py(U x){return __builtin_parityll(x);}int low(U x){return __builtin_ctzll(x);}int high(U x){return 63-__builtin_clzll(x);}U lm[N]{},um[N]{};vector<U> sub8;
Rows decode(U c){Rows r{};for(int i=0;i<N;i++)r[i]=((_pext_u64(~c,lm[i]))|(_pext_u64(c,um[i])<<(i+1)));return r;}
void prep(){for(int i=0;i<N;i++){for(int j=0;j<i;j++)lm[i]|=1ull<<bit(i,j);for(int j=i+1;j<N;j++)um[i]|=1ull<<bit(i,j);}for(unsigned s=0;s<(1u<<N);s++)if(pc(s)==8){U z=0;for(int j=1;j<N;j++)if(s>>j&1)for(int i=0;i<j;i++)if(s>>i&1)z|=1ull<<bit(i,j);sub8.push_back(z);}}
struct Part{array<uint8_t,N> p{},end{};int n=0,c=0;};
void refine(const Rows&r,Part& P){while(P.c<P.n){unsigned masks[N]{};int start=0;for(int a=0;a<P.c;a++){for(int k=start;k<P.end[a];k++)masks[a]|=1u<<P.p[k];start=P.end[a];}Part Q;Q.n=P.n;start=0;for(int a=0;a<P.c;a++){int stop=P.end[a];U keys[N];uint8_t vs[N];int len=0;for(int k=start;k<stop;k++){int i=P.p[k];U key=0;for(int b=0;b<P.c;b++)key=(key<<4)|pc(r[i]&masks[b]);int q=len++;while(q>0&&keys[q-1]>key){keys[q]=keys[q-1];vs[q]=vs[q-1];q--;}keys[q]=key;vs[q]=i;}for(int k=0;k<len;k++){Q.p[start+k]=vs[k];if(k+1==len||keys[k]!=keys[k+1])Q.end[Q.c++]=start+k+1;}start=stop;}if(Q.c==P.c){P=Q;return;}P=Q;}}
U encode(const Rows&r,const uint8_t*p,int n){U c=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)c|=U((r[p[i]]>>p[j])&1)<<bit(i,j);return c;}
void canonrec(const Rows&r,Part P,U& best){refine(r,P);if(P.c==P.n){best=min(best,encode(r,P.p.data(),P.n));return;}int s=0;for(int a=0;a<P.c;a++){int e=P.end[a];if(e-s>1){for(int k=s;k<e;k++){Part Q=P;swap(Q.p[s],Q.p[k]);for(int b=Q.c;b>a;b--)Q.end[b]=Q.end[b-1];Q.end[a]=s+1;Q.c++;canonrec(r,Q,best);}return;}s=e;}}
U canon(const Rows&r,unsigned v){assert(v&&!(v&~1023u));Part P;while(v){assert(P.n<N);P.p[P.n++]=low(v);v&=v-1;}P.c=1;P.end[0]=P.n;U best=~U(0);canonrec(r,P,best);return best;}
bool trans(const Rows&r,unsigned v,int k){if(k<=2)return pc(v)>=k;if(pc(v)<k)return false;for(unsigned x=v;x;x&=x-1){int i=low(x);unsigned a=r[i]&v;if(pc(a)>=k-1&&trans(r,a,k-1))return true;}return false;}
vector<U> rank1bits;void initrank1(){constexpr int n=8;rank1bits.assign(1ull<<(28-6),0);vector<U> flips(1u<<n);for(unsigned s=0;s<(1u<<n);s++)for(int j=1;j<n;j++)if(s>>j&1)for(int i=0;i<j;i++)if(s>>i&1)flips[s]|=1ull<<bit(i,j);int p[n];iota(p,p+n,0);do{U c=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(p[i]<p[j])c|=1ull<<bit(p[i],p[j]);for(U f:flips){U x=c^f;rank1bits[x>>6]|=1ull<<(x&63);}}while(next_permutation(p,p+n));}
bool rank1(U x){return rank1bits[x>>6]>>(x&63)&1;}
struct WHash{size_t operator()(W x)const{return size_t(x)^((size_t)(x>>64)*0x9e3779b97f4a7c15ull);}};
struct RankSearch{int n,k,h,B;W fullD=0,lo=0;unsigned slot,full;array<W,N> slotMask{};W pm[N][16]{};unsigned reps;unordered_set<W,WHash> failed;
 RankSearch(const Rows&r,int kk,int hh,unsigned v):n(N),k(kk),h(hh),B(1<<kk),slot((1u<<B)-1),full(v){assert(n*B<=128);unsigned am[16][2]{};for(int a=0;a<B;a++)for(int b=0;b<B;b++){int v=0;if(!h)v=py(a&b);else for(int i=0;i<k;i+=2)v^=(((a>>i)&1)*((b>>(i+1))&1))^(((a>>(i+1))&1)*((b>>i)&1));am[a][v]|=1u<<b;}for(int i=0;i<n;i++)if(full>>i&1){slotMask[i]=W(slot)<<(B*i);fullD|=slotMask[i];lo|=W(1)<<(B*i);for(int a=0;a<B;a++)for(int j=0;j<n;j++)if(i!=j&&(full>>j&1))pm[i][a]|=W(am[a][(r[j]>>i)&1])<<(B*j);}reps=0;if(h&&k==2)reps=3;else if(!h){for(int w=0;w<=k;w++)reps|=1u<<((1u<<w)-1);}else reps=slot;}
 W nz(W d)const{for(int sh=1;sh<B;sh*=2)d|=d>>sh;return d&lo;}
 bool solve(W D,unsigned V,W low,bool first){if(!V)return true;if(failed.count(D))return false;W ds[N*16],ls[N*16];unsigned vs[N*16];int ct=0;unsigned v=V;while(v){int i=__builtin_ctz(v);v&=v-1;unsigned R=V^(1u<<i);W l=low^(W(1)<<(B*i));W rest=D&~slotMask[i];unsigned a0=(D>>(B*i))&slot;if(first)a0&=reps;while(a0){int a=__builtin_ctz(a0);a0&=a0-1;W nd=D&pm[i][a];if(nd==rest){bool res=solve(nd,R,l,false);if(!res)failed.insert(D);return res;}if(nz(nd)!=l)continue;ds[ct]=nd;vs[ct]=R;ls[ct++]=l;}}for(int i=0;i<ct;i++)if(solve(ds[i],vs[i],ls[i],false))return true;failed.insert(D);return false;}
 bool test(){return solve(fullD,full,lo,true);}};
bool low23(const Rows&r){for(int i=0;i<N;i++)for(int h=0;h<=1;h++){RankSearch a(r,2,h,1023^(1u<<i));if(a.test())return true;}RankSearch a(r,3,0,1023);return a.test();}
struct System {int id,m;string word,flags;vector<U> eq;U particular=0;vector<U> basis;bool accept(U x){for(U a:eq)if(py(x&(a&((1ull<<M)-1)))!=(a>>M))return false;return true;}void build(){U b[M]{};int rhs[M]{};for(U a:eq){int z=a>>M;a&=(1ull<<M)-1;int h=high(a);assert(!b[h]);b[h]=a;rhs[h]=z;}for(int h=0;h<M;h++)if(b[h]&&(py(b[h]&particular)^rhs[h]))particular^=1ull<<h;assert(accept(particular));for(int j=0;j<M;j++)if(!b[j]){U x=1ull<<j;for(int h=0;h<M;h++)if(b[h]&&py(b[h]&x))x^=1ull<<h;assert(accept(x^particular));basis.push_back(x);}}};
int main(int argc,char**argv){auto t=chrono::steady_clock::now();prep();initrank1();assert(canon(decode(51560056100ull),511)==51560056100ull);ifstream f(argc>1?argv[1]:"ten17_constraints.txt");assert(f);string output=argc>2?argv[2]:"ten17_classes.txt";vector<System> S;System a;int k;while(f>>a.id>>a.m>>a.word>>a.flags>>k){a.eq.resize(k);for(U&v:a.eq)f>>v;a.particular=0;a.basis.clear();a.build();S.push_back(a);}assert(S.size()==221);vector<U> codes;codes.reserve(64749568);for(auto&s:S){U x=s.particular;for(U j=0;j<(1ull<<s.basis.size());j++){if(j)x^=s.basis[low(j)];codes.push_back(x);}}assert(codes.size()==64749568);cerr<<"enumerated "<<codes.size()<<"\n";sort(codes.begin(),codes.end());codes.erase(unique(codes.begin(),codes.end()),codes.end());assert(codes.size()==61391925);cerr<<"labelled unique "<<codes.size()<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";
 vector<vector<pair<U,U>>> local(omp_get_max_threads());long long pass01=0,pass0=0;
 #pragma omp parallel for schedule(dynamic,4096) reduction(+:pass01,pass0)
 for(size_t j=0;j<codes.size();j++){U x=codes[j];bool ok=true;for(U s:sub8)if(rank1(_pext_u64(x,s))){ok=false;break;}if(!ok)continue;pass0++;Rows r=decode(x);if(trans(r,1023,7))continue;pass01++;local[omp_get_thread_num()].push_back({canon(r,1023),x});}
 assert(pass0==9007088&&pass01==8297264);cerr<<"pass1 "<<pass0<<" pass01 "<<pass01<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";vector<pair<U,U>> all;for(auto&v:local){all.insert(all.end(),v.begin(),v.end());vector<pair<U,U>>().swap(v);}vector<U>().swap(codes);sort(all.begin(),all.end());all.erase(unique(all.begin(),all.end(),[](auto a,auto b){return a.first==b.first;}),all.end());assert(all.size()==552658);cerr<<"canonical pass01 "<<all.size()<<"\n";vector<uint8_t> good(all.size());long long strict=0;
 #pragma omp parallel for schedule(dynamic,16) reduction(+:strict)
 for(size_t j=0;j<all.size();j++){good[j]=!low23(decode(all[j].first));strict+=good[j];}
 assert(strict==19437);cerr<<"strict "<<strict<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";ofstream out(output);long long minimal=0;for(size_t j=0;j<all.size();j++)if(good[j]){auto [x,y]=all[j];Rows r=decode(x);bool minimal0=true;for(int i=0;i<N;i++)if(canon(r,1023^(1u<<i))==51560056100ull)minimal0=false;minimal+=minimal0;int sid=-1;for(auto&s:S)if(s.accept(y)){sid=s.id;break;}assert(sid>=0);out<<x<<" "<<y<<" "<<sid<<" "<<minimal0<<"\n";}assert(minimal==19328);cerr<<"minimal "<<minimal<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";}
