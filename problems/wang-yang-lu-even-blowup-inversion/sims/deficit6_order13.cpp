// Exact hereditary D(T)<=6 census by extension-mask intersection.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <immintrin.h>
#include <omp.h>
using namespace std;
using U=uint64_t; using W=__uint128_t;
constexpr int MAX=13;
using Rows=array<unsigned,MAX>;
struct Canon { U code; array<uint8_t,MAX> p; };
int bit(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
Rows decode(U c,int n){Rows r{};for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(c>>bit(i,j)&1)r[i]|=1u<<j;else r[j]|=1u<<i;return r;}
U encode(const Rows&r,const uint8_t*p,int n){U c=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)c|=U((r[p[i]]>>p[j])&1)<<bit(i,j);return c;}
struct Part{array<uint8_t,MAX> p{},end{};int n=0,c=0;};
void refine(const Rows&r,Part& P){
 while(P.c<P.n){unsigned masks[MAX]{};int start=0;for(int a=0;a<P.c;a++){for(int k=start;k<P.end[a];k++)masks[a]|=1u<<P.p[k];start=P.end[a];}
  Part Q;Q.n=P.n;start=0;for(int a=0;a<P.c;a++){int stop=P.end[a];U keys[MAX];uint8_t vs[MAX];int len=0;
   for(int k=start;k<stop;k++){int i=P.p[k];U key=0;for(int b=0;b<P.c;b++)key=(key<<4)|__builtin_popcount(r[i]&masks[b]);int q=len++;while(q>0&&keys[q-1]>key){keys[q]=keys[q-1];vs[q]=vs[q-1];q--;}keys[q]=key;vs[q]=i;}
   for(int k=0;k<len;k++){Q.p[start+k]=vs[k];if(k+1==len||keys[k]!=keys[k+1])Q.end[Q.c++]=start+k+1;}start=stop;}
  if(Q.c==P.c){P=Q;return;}P=Q;
 }
}
void canonrec(const Rows&r,Part P,Canon& best){refine(r,P);if(P.c==P.n){U c=encode(r,P.p.data(),P.n);if(c<best.code){best.code=c;best.p=P.p;}return;}
 int s=0;for(int a=0;a<P.c;a++){int e=P.end[a];if(e-s>1){for(int k=s;k<e;k++){Part Q=P;swap(Q.p[s],Q.p[k]);for(int b=Q.c;b>a;b--)Q.end[b]=Q.end[b-1];Q.end[a]=s+1;Q.c++;canonrec(r,Q,best);}return;}s=e;}}
Canon canon(const Rows&r,unsigned v){Part P;while(v){assert(P.n<MAX);P.p[P.n++]=__builtin_ctz(v);v&=v-1;}P.c=1;P.end[0]=P.n;Canon best{~U(0),{}};canonrec(r,P,best);return best;}
bool trans(const Rows&r,unsigned v){while(v){unsigned x=v;bool found=false;while(x){int i=__builtin_ctz(x);x&=x-1;if((r[i]&v)==(v^(1u<<i))){v^=1u<<i;found=true;break;}}if(!found)return false;}return true;}
vector<U> rank1bits;
void initrank1(){constexpr int n=8;rank1bits.assign(1ull<<(28-6),0);vector<U> flips(1u<<n);for(unsigned s=0;s<(1u<<n);s++)for(int j=1;j<n;j++)if(s>>j&1)for(int i=0;i<j;i++)if(s>>i&1)flips[s]|=1ull<<bit(i,j);int p[n];iota(p,p+n,0);do{U c=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(p[i]<p[j])c|=1ull<<bit(p[i],p[j]);for(U f:flips){U x=c^f;rank1bits[x>>6]|=1ull<<(x&63);}}while(next_permutation(p,p+n));}
bool rank1(U x){return rank1bits[x>>6]>>(x&63)&1;}
struct WHash{size_t operator()(W x)const{return size_t(x)^((size_t)(x>>64)*0x9e3779b97f4a7c15ull);}};
// Exact Gram-domain recursion. All domain slots have B=2^k bits.
struct RankSearch{
 int n,k,h,B;W fullD=0,lo=0;unsigned slot;array<W,MAX> slotMask{};W pm[MAX][16]{};unsigned reps;unordered_set<W,WHash> failed;
 RankSearch(const Rows&r,int nn,int kk,int hh):n(nn),k(kk),h(hh),B(1<<kk),slot((1u<<B)-1){assert(n*B<=128);unsigned am[16][2]{};for(int a=0;a<B;a++)for(int b=0;b<B;b++){int v=0;if(!h)v=__builtin_parity(a&b);else for(int i=0;i<k;i+=2)v^=(((a>>i)&1)*((b>>(i+1))&1))^(((a>>(i+1))&1)*((b>>i)&1));am[a][v]|=1u<<b;}
  for(int i=0;i<n;i++){slotMask[i]=W(slot)<<(B*i);fullD|=slotMask[i];lo|=W(1)<<(B*i);for(int a=0;a<B;a++)for(int j=0;j<n;j++)if(i!=j)pm[i][a]|=W(am[a][(r[j]>>i)&1])<<(B*j);}
  reps=0;if(h&&k==2)reps=3;else if(!h){for(int w=0;w<=k;w++)reps|=1u<<((1u<<w)-1);}else reps=slot;
 }
 W nz(W d)const{for(int sh=1;sh<B;sh*=2)d|=d>>sh;return d&lo;}
 bool solve(W D,unsigned V,W low,bool first){if(!V)return true;if(failed.count(D))return false;W ds[MAX*16],ls[MAX*16];unsigned vs[MAX*16];int ct=0;unsigned v=V;
  while(v){int i=__builtin_ctz(v);v&=v-1;unsigned R=V^(1u<<i);W l=low^(W(1)<<(B*i));W rest=D&~slotMask[i];unsigned a0=(D>>(B*i))&slot;if(first)a0&=reps;
   while(a0){int a=__builtin_ctz(a0);a0&=a0-1;W nd=D&pm[i][a];if(nd==rest){bool res=solve(nd,R,l,false);if(!res)failed.insert(D);return res;}if(nz(nd)!=l)continue;ds[ct]=nd;vs[ct]=R;ls[ct++]=l;}}
  for(int i=0;i<ct;i++)if(solve(ds[i],vs[i],ls[i],false))return true;
  failed.insert(D);return false;
 }
 bool test(){return solve(fullD,(1u<<n)-1,lo,true);}
};
bool lowrank(const Rows&r,U code,int n){if(n<=6)return false;if(n==7)return trans(r,(1u<<n)-1);if(n==8)return rank1(code);assert(n<=9);int k=n-7;RankSearch a(r,n,k,0);if(a.test())return true;if(k%2==0){RankSearch b(r,n,k,1);if(b.test())return true;}return false;}
struct Mask {array<U,16> w{}; void set(unsigned x){w[x>>6]|=1ull<<(x&63);}bool get(unsigned x)const{return w[x>>6]>>(x&63)&1;}bool empty(int len)const{for(int i=0;i<len;i++)if(w[i])return false;return true;}unsigned count(int len)const{unsigned s=0;for(int i=0;i<len;i++)s+=__builtin_popcountll(w[i]);return s;}};
struct Level {vector<U> codes;unordered_map<U,size_t> index;vector<Mask> ext;};
// Compute candidate incidence vectors over a fixed parent by intersecting the
// exact allowed extension tables of all its one-vertex deletions. A canonical
// map p gives the translation from a lower-level incidence mask to the parent.
Mask candidates(const Rows&r,int m,const Level& lower){unsigned N=1u<<m,full=N-1;int len=max(1,int(N/64));Mask ret;for(unsigned b=0;b<N;b++)ret.set(b);if(m<2)return ret;
 for(int i=0;i<m;i++){auto can=canon(r,full^(1u<<i));auto it=lower.index.find(can.code);assert(it!=lower.index.end());const Mask& allowed=lower.ext[it->second];Mask tmp; // expand allowed bits into parent coordinates, free bit i
  unsigned exp[1024]{};unsigned M=1u<<(m-1);for(unsigned b=1;b<M;b++){int j=__builtin_ctz(b);exp[b]=exp[b&(b-1)]|(1u<<can.p[j]);}
  int llen=max(1,int(M/64));for(int q=0;q<llen;q++){U a=allowed.w[q];while(a){unsigned b=64*q+__builtin_ctzll(a);a&=a-1;assert(b<M);unsigned x=exp[b];tmp.set(x);tmp.set(x|(1u<<i));}}
  for(int q=0;q<len;q++){ret.w[q]&=tmp.w[q];}if(ret.empty(len))break;
 }return ret;}

Level lev[10];vector<Mask> cands;vector<U> all;vector<vector<pair<unsigned,U>>> refs;
// Columns are lexicographically nonincreasing. An equality flag for consecutive
// columns is cleared when their first unequal bit is 1,0.
int nextflags(int flags,int a){for(int k=0;k<2;k++)if(flags>>k&1){int x=a>>k&1,y=a>>(k+1)&1;if(x<y)return -1;if(x>y)flags^=1<<k;}return flags;}
struct Task{Rows r;array<int,10> labels;int n,flags;};
vector<Task> tasks;
void split(Rows r,array<int,10> lab,int n,int flags,int target){if(n==target){tasks.push_back({r,lab,n,flags});return;}for(int a=0;a<8;a++){int nf=nextflags(flags,a);if(nf<0)continue;Rows s=r;s[n]=0;for(int i=0;i<n;i++)if(__builtin_parity(a&lab[i]))s[n]|=1u<<i;else s[i]|=1u<<n;lab[n]=a;split(s,lab,n+1,nf,target);}}
struct Local{array<U,11> prefixes{};vector<U> out;};
void visit(Rows r,array<int,10>& lab,int n,int flags,Local& l){l.prefixes[n]++;Canon can;size_t idx=0;if(n==7&&!lev[7].index.count(canon(r,127).code))return;if(n==8&&!lev[8].index.count(canon(r,255).code))return;if(n==9){can=canon(r,511);auto it=lev[9].index.find(can.code);if(it==lev[9].index.end())return;idx=it->second;}
 for(int a=0;a<8;a++){int nf=nextflags(flags,a);if(nf<0)continue;Rows s=r;s[n]=0;unsigned incoming=0;for(int i=0;i<n;i++)if(__builtin_parity(a&lab[i]))s[n]|=1u<<i;else{s[i]|=1u<<n;incoming|=1u<<i;}lab[n]=a;
 if(n==9){unsigned b=0;for(int i=0;i<9;i++)b|=((incoming>>can.p[i])&1)<<i;if(cands[idx].get(b)){l.prefixes[10]++;l.out.push_back(canon(s,1023).code);}}else visit(s,lab,n+1,nf,l);
 }}

int main(){
 auto start=chrono::steady_clock::now();initrank1();Level lower,current;current.codes={0};current.index[0]=0;
 // Exact D<=6 classes through order 9.
 for(int n=2;n<=9;n++){
  int m=n-1;unsigned full=(1u<<n)-1;int len=max(1,(1<<m)/64);current.ext.resize(current.codes.size());vector<vector<pair<unsigned,U>>> links(current.codes.size());long long hereditary=0;
  #pragma omp parallel for schedule(dynamic,32) reduction(+:hereditary)
  for(size_t t=0;t<current.codes.size();t++){U c=current.codes[t];Rows r=decode(c,m);auto mask=candidates(r,m,lower);hereditary+=mask.count(len);for(int q=0;q<len;q++){U a=mask.w[q];while(a){unsigned b=64*q+__builtin_ctzll(a);a&=a-1;links[t].emplace_back(b,canon(decode(c|(U(b)<<(m*(m-1)/2)),n),full).code);}}}
  vector<U> codes;for(auto&v:links)for(auto [b,z]:v)codes.push_back(z);sort(codes.begin(),codes.end());codes.erase(unique(codes.begin(),codes.end()),codes.end());vector<uint8_t> good(codes.size());
  #pragma omp parallel for schedule(dynamic,64)
  for(size_t t=0;t<codes.size();t++)good[t]=!lowrank(decode(codes[t],n),codes[t],n);
  Level next;for(size_t t=0;t<codes.size();t++)if(good[t]){next.index[codes[t]]=next.codes.size();next.codes.push_back(codes[t]);}
  #pragma omp parallel for schedule(dynamic,64)
  for(size_t t=0;t<links.size();t++)for(auto [b,z]:links[t])if(next.index.count(z))current.ext[t].set(b);
  cout<<"D6 "<<n<<" parent "<<current.codes.size()<<" hereditary "<<hereditary<<" unique "<<codes.size()<<" bad "<<next.codes.size()<<endl;
  if(n>=7)lev[n]=next;lower=move(current);current=move(next);
 }
 // Enumerate all ten-vertex hereditary candidates, then remove exactly the
 // rank<=3 classes by independently enumerating target-ordered dot3 words.
 size_t ct=current.codes.size();cands.resize(ct);refs.resize(ct);long long hereditary=0;
 #pragma omp parallel for schedule(dynamic,32) reduction(+:hereditary)
 for(size_t t=0;t<ct;t++){U c=current.codes[t];auto r=decode(c,9);auto&mask=cands[t];mask=candidates(r,9,lower);hereditary+=mask.count(8);auto&v=refs[t];v.reserve(mask.count(8));for(int q=0;q<8;q++){U a=mask.w[q];while(a){unsigned b=64*q+__builtin_ctzll(a);a&=a-1;v.emplace_back(b,canon(decode(c|(U(b)<<36),10),1023).code);}}}
 all.reserve(hereditary);for(auto&v:refs)for(auto [b,z]:v)all.push_back(z);sort(all.begin(),all.end());all.erase(unique(all.begin(),all.end()),all.end());
 split(Rows{},array<int,10>{},0,3,4);vector<Local> res(omp_get_max_threads());
 #pragma omp parallel for schedule(dynamic,1)
 for(size_t t=0;t<tasks.size();t++){auto a=tasks[t];visit(a.r,a.labels,a.n,a.flags,res[omp_get_thread_num()]);}
 vector<U> low;array<U,11> counts{};for(auto&l:res){low.insert(low.end(),l.out.begin(),l.out.end());for(int k=0;k<=10;k++)counts[k]+=l.prefixes[k];}sort(low.begin(),low.end());low.erase(unique(low.begin(),low.end()),low.end());for(U x:low)assert(binary_search(all.begin(),all.end(),x));
 Level next;set_difference(all.begin(),all.end(),low.begin(),low.end(),back_inserter(next.codes));for(size_t t=0;t<next.codes.size();t++)next.index[next.codes[t]]=t;current.ext.resize(ct);
 #pragma omp parallel for schedule(dynamic,64)
 for(size_t t=0;t<ct;t++)for(auto [b,z]:refs[t])if(next.index.count(z))current.ext[t].set(b);
 cout<<"D6 10 parent "<<ct<<" hereditary "<<hereditary<<" unique "<<all.size()<<" rank3 "<<low.size()<<" bad "<<next.codes.size()<<endl;
 for(int n=4;n<=10;n++)cout<<"word-prefix "<<n<<" "<<counts[n]<<endl;
 // H_m means every ten-vertex subset is in the D6_10 class set.
 // It is intentionally a superset of D6_m, avoiding rank>=4 search.
 lower=move(current);current=move(next);ct=current.codes.size();current.ext.resize(ct);hereditary=0;
 #pragma omp parallel for schedule(dynamic,32) reduction(+:hereditary)
 for(size_t t=0;t<ct;t++){auto mask=candidates(decode(current.codes[t],10),10,lower);hereditary+=mask.count(16);current.ext[t]=mask;}
 vector<U> H11;for(size_t t=0;t<ct;t++){U c=current.codes[t];for(int q=0;q<16;q++){U a=current.ext[t].w[q];while(a){unsigned b=64*q+__builtin_ctzll(a);a&=a-1;H11.push_back(canon(decode(c|(U(b)<<45),11),2047).code);}}}sort(H11.begin(),H11.end());H11.erase(unique(H11.begin(),H11.end()),H11.end());
 cout<<"H11 extensions "<<hereditary<<" classes "<<H11.size()<<endl;
 vector<pair<U,unsigned>> H12;
 for(U z:H11){Rows r=decode(z,11);array<U,32> ret;ret.fill(~U(0));for(int i=0;i<11;i++){auto can=canon(r,2047^(1u<<i));auto it=current.index.find(can.code);assert(it!=current.index.end());auto&allowed=current.ext[it->second];array<U,32> tmp{};unsigned exp[1024]{};for(unsigned b=1;b<1024;b++){int j=__builtin_ctz(b);exp[b]=exp[b&(b-1)]|(1u<<can.p[j]);}for(int q=0;q<16;q++){U a=allowed.w[q];while(a){unsigned b=64*q+__builtin_ctzll(a);a&=a-1;unsigned x=exp[b],y=x|(1u<<i);tmp[x>>6]|=1ull<<(x&63);tmp[y>>6]|=1ull<<(y&63);}}bool any=false;for(int q=0;q<32;q++){ret[q]&=tmp[q];any|=ret[q]!=0;}if(!any)break;}
 for(int q=0;q<32;q++){U a=ret[q];while(a){unsigned b=64*q+__builtin_ctzll(a);a&=a-1;H12.emplace_back(z,b);}}}
 cout<<"H12 extensions "<<H12.size()<<endl;for(auto [z,b]:H12)cout<<"H12 "<<z<<" "<<b<<endl;
 long long checked=0,passed=0,tests=0;for(auto [code,inc]:H12){Rows r=decode(code,11);for(int i=0;i<11;i++)if(inc>>i&1)r[i]|=1u<<11;else r[11]|=1u<<i;for(unsigned c=0;c<4096;c++){Rows t=r;for(int i=0;i<12;i++)if(c>>i&1)t[i]|=1u<<12;else t[12]|=1u<<i;checked++;bool ok=true;for(int i=0;i<12&&ok;i++)for(int j=i+1;j<12&&ok;j++)for(int k=j+1;k<12&&ok;k++){unsigned m=8191^(1u<<i)^(1u<<j)^(1u<<k);tests++;ok=current.index.count(canon(t,m).code);}if(ok){passed++;cout<<"H13 "<<code<<" "<<inc<<" "<<c<<endl;}}}
 cout<<"H13 checked "<<checked<<" subsets "<<tests<<" passed "<<passed<<endl;
 assert(passed==0);cout<<"PASS seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
