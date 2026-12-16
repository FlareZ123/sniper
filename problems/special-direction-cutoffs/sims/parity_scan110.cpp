// Exact small cyclic-norm scan of centered polynomials over an odd prime.
// Agent 110, 2026-12-12. C++17; optional AVX512BW, no floating point pruning.
// Usage: parity_scan110 p min_degree max_degree cyclic_q_cap [lead_filter]
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <vector>
#ifdef __AVX512BW__
#include <immintrin.h>
#endif
using namespace std;
using u64=uint64_t;
using Eval=array<uint8_t,128>; // enough for odd p <= 251
struct Shape{array<uint8_t,8> a{};int q=0;};
int p,mid,pad,Q,cap,inv2; int sq[256],twice[256]; bool orbit_reps[256]; int orbit_count=0;
vector<vector<Eval>> tab; // tab[exponent][coefficient][x-1]
int red(int x){return x>=p?x-p:x;}
int sr(int x){return x>mid?x-p:x;}
int powm(int a,int b){int r=1;for(;b;b>>=1,a=a*a%p)if(b&1)r=r*a%p;return r;}
u64 powu(int a,int b){u64 r=1;while(b--)r*=a;return r;}
bool prime(int x){if(x<2)return false;for(int a=2;a*a<=x;a++)if(x%a==0)return false;return true;}
void setup(int P,int q){assert(P>=3&&P<=251&&prime(P));p=P;mid=p/2;pad=(mid+31)/32*32;Q=q;cap=4*q;inv2=(p+1)/2;
 for(int x=0;x<p;x++){sq[x]=sr(x)*sr(x);twice[x]=red(2*x);}
 tab.assign(9,vector<Eval>(p));for(int j=1;j<=8;j++)for(int a=0;a<p;a++)for(int x=1;x<=mid;x++)tab[j][a][x-1]=a*powm(x,j)%p;
}
// All shifts of the doubled even part. The zero argument occurs once;
// each nonzero pair occurs twice. Store exact cyclic norms, not approximations.
int shift_norms(const Eval &v,int *norms=nullptr,bool doubled=true){int H[256]={0};H[0]=1;int q=0,S=0;
 for(int x=0;x<mid;x++){int r=doubled?twice[v[x]]:v[x];H[r]+=2;q+=2*sq[r];S+=2*sr(r);}
 int best=q;if(norms)norms[0]=q;
 for(int c=0;c<p-1;c++){int ix=mid-c;if(ix<0)ix+=p;int h=H[ix];q+=2*S+p-p*h;S+=p-p*h;best=min(best,q);if(norms)norms[c+1]=q;}
 return best;
}
int odd_norm(const Eval&v){int q=0;for(int x=0;x<mid;x++)q+=sq[twice[v[x]]];return 2*q;}
Eval eval(const vector<int>&js,const Shape&s){Eval v{};for(size_t k=0;k<js.size();k++){auto &t=tab[js[k]][s.a[k]];for(int x=0;x<mid;x++)v[x]=red(v[x]+t[x]);}return v;}
struct Enumeration{vector<Shape> list;u64 visited=0;};
void rec(const vector<int>&js,int degree,int lead,bool odd,bool reflect,int cut,int pos,bool sign_fixed,Shape&s,const Eval&v,Enumeration&out){
 if(pos==(int)js.size()){
   ++out.visited;int q=odd?odd_norm(v):shift_norms(v);if(q<=cut){s.q=q;out.list.push_back(s);}return;
 }
 int lo=0,hi=p-1;
 if(js[pos]==degree)lo=hi=lead;
 else if(reflect&&!sign_fixed)hi=mid;
 Eval w{};
 for(int a=lo;a<=hi;a++){
   if(pos==1&&js[0]==degree&&!orbit_reps[a])continue;
   s.a[pos]=a;const auto&t=tab[js[pos]][a];
   for(int x=0;x<mid;x++)w[x]=red(v[x]+t[x]);
   rec(js,degree,lead,odd,reflect,cut,pos+1,sign_fixed||a!=0,s,w,out);
 }
}
Enumeration enumerate(const vector<int>&js,int d,int lead,bool odd,bool reflect,int cut){Enumeration out;Shape s;Eval zero{};rec(js,d,lead,odd,reflect,cut,0,false,s,zero,out);
 bool fixed=!js.empty()&&js[0]==d;u64 expected=powu(p,(int)js.size()-fixed);if(fixed&&js.size()>=2)expected=expected/p*orbit_count;if(reflect){assert(!fixed);expected=(expected+1)/2;}
 assert(out.visited==expected);return out;
}
int exact_scalar(const uint8_t*o,const uint8_t*ec,int c){int q=sq[c];for(int x=0;x<mid;x++){int a=o[x],b=ec[x];q+=sq[red(a+b)]+sq[red(b+p-a)];}return q;}
int exact_norm(const uint8_t*o,const uint8_t*ec,int c){
#ifdef __AVX512BW__
 const __m512i P=_mm512_set1_epi16(p),M=_mm512_set1_epi16(mid);__m512i acc=_mm512_setzero_si512();
 for(int x=0;x<pad;x+=32){
  __m512i a=_mm512_cvtepu8_epi16(_mm256_loadu_si256((const __m256i*)(o+x))),b=_mm512_cvtepu8_epi16(_mm256_loadu_si256((const __m256i*)(ec+x)));
  __m512i u=_mm512_add_epi16(a,b),v=_mm512_sub_epi16(_mm512_add_epi16(b,P),a);
  u=_mm512_mask_sub_epi16(u,_mm512_cmpge_epi16_mask(u,P),u,P);v=_mm512_mask_sub_epi16(v,_mm512_cmpge_epi16_mask(v,P),v,P);
  u=_mm512_mask_sub_epi16(u,_mm512_cmpgt_epi16_mask(u,M),u,P);v=_mm512_mask_sub_epi16(v,_mm512_cmpgt_epi16_mask(v,M),v,P);
  acc=_mm512_add_epi32(acc,_mm512_add_epi32(_mm512_madd_epi16(u,u),_mm512_madd_epi16(v,v)));
 }
 return sq[c]+_mm512_reduce_add_epi32(acc);
#else
 return exact_scalar(o,ec,c);
#endif
}
vector<int> leads(int d){vector<int>out;bool seen[256]={0};for(int a=1;a<p;a++)if(!seen[a]){out.push_back(a);for(int x=1;x<p;x++){int b=a*powm(x,d)%p;seen[b]=seen[p-b]=true;}}return out;}
void scan(int d,int lead){auto start=chrono::steady_clock::now();vector<int>oj,ej;for(int j=d;j>=1;j--)if(j!=d-1)(j%2?oj:ej).push_back(j);
 // Normalize the first lower coefficient on the leading parity side
 // under input scalings fixing the leading term. All other coefficients
 // stay free. The first lower degree is d-2.
 memset(orbit_reps,0,sizeof(orbit_reps));bool seen[256]={0};orbit_count=0;
 for(int a=0;a<p;a++)if(!seen[a]){orbit_reps[a]=true;++orbit_count;for(int z=1;z<p;z++)if(powm(z,d)==1)seen[a*powm(z,d-2)%p]=true;}
 auto E=enumerate(ej,d,lead,false,false,cap);int mine=cap+1;for(auto&s:E.list)mine=min(mine,s.q);
 auto O=enumerate(oj,d,lead,true,d%2==0,cap-mine);
 sort(O.list.begin(),O.list.end(),[](auto&a,auto&b){return a.q<b.q;});
 int mino=O.list.empty()?cap+1:O.list.front().q;
 // Discard only even bases whose best shift cannot pair with any odd base.
 E.list.erase(remove_if(E.list.begin(),E.list.end(),[&](const Shape&s){return s.q+mino>cap;}),E.list.end());
 vector<uint8_t>ovals(O.list.size()*(size_t)pad);for(size_t i=0;i<O.list.size();i++){auto v=eval(oj,O.list[i]);memcpy(ovals.data()+i*pad,v.data(),pad);}
 u64 pairs=0,checks=0,pass=0,scalar_cross=0;int best=Q+1;int norms[256],actual[256];
 auto emit=[&](const Shape&e,const Shape&o,int c,int q){++pass;best=min(best,q);int a[9]={0};a[0]=c;for(size_t j=0;j<oj.size();j++)a[oj[j]]=o.a[j];for(size_t j=0;j<ej.size();j++)a[ej[j]]=e.a[j];printf("PASS %d %d %d %d",p,d,lead,q);for(int j=d;j>=0;j--)printf(" %d",a[j]);puts("");};
 size_t first_nonzero=!O.list.empty()&&O.list[0].q==0?1:0;
 int nonzero_min=first_nonzero<O.list.size()?O.list[first_nonzero].q:cap+1;
 for(auto&e:E.list){auto ev=eval(ej,e);
   if(first_nonzero){shift_norms(ev,actual,false);checks+=p;for(int c=0;c<p;c++)if(actual[c]<=Q){Eval ec{};for(int x=0;x<mid;x++)ec[x]=red(ev[x]+c);assert(actual[c]==exact_scalar(ovals.data(),ec.data(),c));++scalar_cross;emit(e,O.list[0],c,actual[c]);}}
   if(e.q+nonzero_min>cap){pairs+=first_nonzero;continue;}
   assert(shift_norms(ev,norms)==e.q);
   auto nbest=upper_bound(O.list.begin(),O.list.end(),cap-e.q,[](int q,const Shape&s){return q<s.q;})-O.list.begin();pairs+=nbest;
   for(int cd=0;cd<p;cd++)if(norms[cd]+nonzero_min<=cap){int c=cd*inv2%p;Eval ec{};for(int x=0;x<mid;x++)ec[x]=red(ev[x]+c);
     size_t n=upper_bound(O.list.begin(),O.list.end(),cap-norms[cd],[](int q,const Shape&s){return q<s.q;})-O.list.begin();assert(n>=first_nonzero);checks+=n-first_nonzero;
     for(size_t i=first_nonzero;i<n;i++){
       int q=exact_norm(ovals.data()+i*pad,ec.data(),c);
       // Cross-check every survivor, and a deterministic sample of rejected tests.
       if(q<=Q||((checks-n+i)&65535)==0){assert(q==exact_scalar(ovals.data()+i*pad,ec.data(),c));++scalar_cross;}
       if(q>Q)continue;
       assert(q*4>=O.list[i].q+norms[cd]);emit(e,O.list[i],c,q);
     }
   }
 }
 printf("TOTAL %d %d %d Q=%d odd=%llu even=%llu retained_odd=%zu retained_even=%zu pairs=%llu checks=%llu pass=%llu min=%d cross=%llu time=%.3f\n",p,d,lead,Q,(unsigned long long)O.visited,(unsigned long long)E.visited,O.list.size(),E.list.size(),(unsigned long long)pairs,(unsigned long long)checks,(unsigned long long)pass,best==Q+1?-1:best,(unsigned long long)scalar_cross,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);
}
int main(int argc,char**argv){assert(argc==5||argc==6);setup(atoi(argv[1]),atoi(argv[4]));int lo=atoi(argv[2]),hi=atoi(argv[3]),filter=argc==6?atoi(argv[5]):-1;assert(1<=lo&&lo<=hi&&hi<=8&&hi<p);
 for(int d=lo;d<=hi;d++){
  if(d==1){int q=p*(p*p-1)/12;printf("LINEAR %d q=%d cap=%d\n",p,q,Q);assert(q>Q);continue;}
  for(int a:leads(d))if(filter<0||filter==a)scan(d,a);
 }
}
