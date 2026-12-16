#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <gmp.h>
#include <numeric>
#include <cstring>
#include <iostream>
#include <vector>
using U=uint32_t; using W=uint64_t;
struct Run { U l,r; };
using Runs=std::vector<Run>;
W binom(W n,W k){if(n<k)return 0;W b=1;for(W i=1;i<=k;i++)b=b*(n-i+1)/i;return b;}
W f(W n,W a,W k){return binom(n,k)-binom(a,k)-binom(n-a,k)-binom(n-1,k-1);}
W g(W n,W k){return (n-1)*binom(n-1,k-1);}
struct Bits{
 U cap;std::vector<W> v;std::vector<U> par;
 Bits(U c):cap(c),v(c/64+1),par(v.size()+1){for(U i=0;i<par.size();i++)par[i]=i;if((c&63)!=63)v.back()=~W(0)<<((c&63)+1);}
 U root(U i){U j=i;while(par[j]!=j)j=par[j];while(par[i]!=i){U k=par[i];par[i]=j;i=k;}return j;}
 void full(U i){if(v[i]==~W(0))par[i]=root(i+1);}
 U zero(U i){if(i>cap)return cap+1;U p=i>>6;W z=~v[p]&(~W(0)<<(i&63));if(z){U x=64*p+__builtin_ctzll(z);return std::min(x,cap+1);}p=root(p+1);if(p>=v.size())return cap+1;return std::min<U>(64*p+__builtin_ctzll(~v[p]),cap+1);}
 void set(U l,U r){if(l>cap)return;r=std::min(r,cap);assert(l<=r);U a=l>>6,b=r>>6;W lm=~W(0)<<(l&63),rm=(r&63)==63?~W(0):((W(1)<<((r&63)+1))-1);if(a==b){v[a]|=lm&rm;full(a);return;}v[a]|=lm;full(a);v[b]|=rm;full(b);for(U j=root(a+1);j<b;j=root(j)){v[j]=~W(0);full(j);}}
 void rebuild(){par.back()=v.size();for(U i=v.size();i-->0;)par[i]=v[i]==~W(0)?par[i+1]:i;}
 Runs runs(){Runs R;bool active=false;U start=0;for(U i=0;i<v.size();i++){W z=v[i];if(i+1==v.size()&&(cap&63)!=63)z&=(W(1)<<((cap&63)+1))-1;if(z==~W(0)){if(!active){start=i*64;active=true;}continue;}if(!z){if(active){R.push_back({start,i*64-1});active=false;}continue;}U b=0;while(b<64){if(z&(W(1)<<b)){if(!active){start=i*64+b;active=true;}W q=(~z)>>b;U t=q?__builtin_ctzll(q):64-b;b+=t;}else{if(active){R.push_back({start,i*64+b-1});active=false;}W q=z>>b;U t=q?__builtin_ctzll(q):64-b;b+=t;}}}if(active)R.push_back({start,cap});return R;}
};
W card(const Runs&r){W a=0;for(auto x:r)a+=W(x.r)-x.l+1;return a;}
struct Stats{W writes=0,skips=0,outer=0;};
void sum_into(Bits&dst,const Runs&A0,const Runs&B0,U shift,Stats &st){
 if(A0.empty()||B0.empty()||shift>dst.cap)return;
 const Runs *ap=&A0,*bp=&B0;if(ap->size()>bp->size())std::swap(ap,bp);auto &A=*ap;auto &B=*bp;
 for(auto a:A){W l0=W(a.l)+shift,r0=W(a.r)+shift;if(l0+B.front().l>dst.cap)break;st.outer++;
  size_t j=0;
  while(j<B.size()){
   W l=l0+B[j].l,r=r0+B[j].r;if(l>dst.cap)break;U z=dst.zero(U(l));if(z>dst.cap)break;
   if(z<=r){dst.set(z,U(std::min<W>(r,dst.cap)));st.writes++;++j;}
   else{st.skips++;W key=W(z)-r0; // positive because z>r>=r0
    if(j+1==B.size())break;
    if(B[j+1].r>=key){++j;continue;}
    auto it=std::lower_bound(B.begin()+j+2,B.end(),key,[](const Run&x,W v){return x.r<v;});j=it-B.begin();
   }
  }
 }
}

W upper_card(const Runs &R,U cap){W c=0;for(auto a:R){if(a.l>cap)break;c+=std::min(a.r,cap)-a.l+1;}return c;}
void encode(mpz_t out,const Runs&R,U maxval,U bytes){
 size_t len=(size_t(maxval)+1)*bytes;std::vector<uint8_t>D(len,0);
 for(auto a:R){if(a.l>maxval)break;U end=std::min(a.r,maxval);
  if(bytes==1)std::memset(D.data()+a.l,1,end-a.l+1);
  else for(U j=a.l;j<=end;j++)D[size_t(j)*bytes]=1;
 }
 mpz_import(out,len/bytes,-1,bytes,-1,0,D.data());
}
void gmp_sum_into(Bits&dst,const Runs&A,const Runs&B,U shift,Stats &st){
 if(A.empty()||B.empty()||shift>dst.cap)return;
 U limit=dst.cap-shift;
 U alo=A.front().l,blo=B.front().l;
 if(W(alo)+blo>limit)return;
 // All forests contain 0, so no offset needed here. Keep general bound check.
 assert(alo==0&&blo==0);
 U amax=std::min(A.back().r,limit),bmax=std::min(B.back().r,limit);
 W count=std::min(upper_card(A,amax),upper_card(B,bmax));
 U bytes=1;while((W(1)<<(8*bytes))<=count)bytes++;assert(bytes<=4);
 mpz_t X,Y,Z;mpz_inits(X,Y,Z,nullptr);
 encode(X,A,amax,bytes);encode(Y,B,bmax,bytes);mpz_mul(Z,X,Y);mpz_clears(X,Y,nullptr);
 U maxout=std::min<W>(limit,W(amax)+bmax);
 mpz_fdiv_r_2exp(Z,Z,mp_bitcnt_t(maxout+1)*bytes*8);
 std::vector<uint8_t>D((size_t(maxout)+1)*bytes,0);size_t cnt=0;
 mpz_export(D.data(),&cnt,-1,bytes,-1,0,Z);mpz_clear(Z);assert(cnt<=size_t(maxout)+1);
 // No carry: each convolution coefficient is at most count < 2^(8*bytes).
 // Decode exactly, ORing nonzero digits into the target bitset.
 for(size_t i=0;i<cnt;i++){
  const uint8_t* p=D.data()+i*bytes;bool nonzero=false;
  for(U j=0;j<bytes;j++)nonzero|=p[j]!=0;
  if(nonzero)dst.v[(i+shift)>>6]|=W(1)<<((i+shift)&63);
 }
 dst.rebuild();st.outer++;
}
void bit_sum_into(Bits&dst,const Runs&A0,const Runs&B0,U shift,Stats&st){
 if(A0.empty()||B0.empty()||shift>dst.cap)return;
 const Runs *ap=&A0,*bp=&B0;W ca=card(A0),cb=card(B0);if(ca>cb){std::swap(ap,bp);std::swap(ca,cb);}auto&A=*ap;auto&B=*bp;
 U limit=dst.cap-shift;
 Bits src(std::min(B.back().r,limit));for(auto r:B){if(r.l>src.cap)break;src.set(r.l,r.r);}
 if((src.cap&63)!=63)src.v.back()&=(W(1)<<((src.cap&63)+1))-1;
 for(auto a:A){if(a.l>limit)break;U ar=std::min(a.r,limit);
  for(U x=a.l;x<=ar;x++){
   U off=x+shift,q=off>>6,t=off&63;
   U len=std::min<size_t>(src.v.size(),dst.v.size()-q);
   W* p=dst.v.data()+q;const W*b=src.v.data();
   if(t==0){for(U j=0;j<len;j++)p[j]|=b[j];}
   else if(len){p[0]|=b[0]<<t;for(U j=1;j<len;j++)p[j]|=(b[j]<<t)|(b[j-1]>>(64-t));if(len<src.v.size()+1&&q+len<dst.v.size())p[len]|=b[len-1]>>(64-t);}
  }
 }
 if((dst.cap&63)!=63)dst.v.back()|=~W(0)<<((dst.cap&63)+1);
 dst.rebuild();st.outer++;
}
void hybrid_sum_into(Bits&dst,const Runs&A,const Runs&B,U shift,Stats&st){
 if(A.empty()||B.empty()||shift>dst.cap)return;
 W ca=card(A),cb=card(B);U limit=dst.cap-shift;
 if(dst.zero(shift)>std::min<W>(dst.cap,W(shift)+A.back().r+B.back().r))return;
 W runpairs=W(A.size())*B.size();
 W bitops=std::min(ca,cb)*((std::min<W>(limit,ca<cb?B.back().r:A.back().r))/64+1);
 // Sparse runs for cheap pair sets, vectorized shift/OR for medium densities,
 // exact carry-free GMP products for large pair sets.
 if(runpairs<=2000000ULL || (runpairs<bitops*2 && runpairs<=50000000ULL)){sum_into(dst,A,B,shift,st);}
 else if(bitops<=35000000ULL){bit_sum_into(dst,A,B,shift,st);}
 else{gmp_sum_into(dst,A,B,shift,st);}
}
Runs spectrum(U n,U k,U bound,bool balanced=false,bool verbose=false){
 W star=g(n,k);if(star>=bound)return {};U cap=bound-1-star,h=n/2; U divisor=0;for(U a=2;a<=h;a++)divisor=std::gcd(divisor,U(f(n,a,k)));if(!divisor)divisor=1;cap/=divisor;
 std::vector<Runs> F(n);F[0]={{0,0}};Stats st;
 std::vector<W> maxs(n,0); // tight upper bound from recurrence, capped.
 for(U s=1;s<=(balanced?h:n-1);s++){
  W top=maxs[s-1];for(U a=2;a<=std::min(s,h);a++)top=std::max(top,f(n,a,k)/divisor+maxs[a-1]+maxs[s-a]);maxs[s]=std::min<W>(cap,top);
  Bits D(maxs[s]);for(auto r:F[s-1])D.set(r.l,r.r);
  // Large branches first: long dense intervals then allow more skipping.
  for(U a=std::min(s,h);a>=2;a--){W w=f(n,a,k)/divisor;if(w<=D.cap)hybrid_sum_into(D,F[a-1],F[s-a],w,st);}
  F[s]=D.runs();if(verbose)std::cerr<<" n="<<n<<" s="<<s<<" max="<<D.cap<<" runs="<<F[s].size()<<" card="<<card(F[s])<<" writes="<<st.writes<<" skips="<<st.skips<<"\n";
 }
 Runs out; if(balanced){Bits D(std::min<W>(cap,maxs[h]+maxs[n-1-h]));hybrid_sum_into(D,F[h],F[n-1-h],0,st);out=D.runs();}else out=std::move(F[n-1]);if(divisor==1){for(auto &r:out){r.l+=star;r.r+=star;}return out;}Runs expanded;for(auto r:out)for(U x=r.l;x<=r.r;x++)expanded.push_back({U(star+W(x)*divisor),U(star+W(x)*divisor)});return expanded;
}

// Path cut profile (two copies except the middle cut for even n). Every
// subprofile is attained by flattening unselected vertices of the path.
void path_into(Bits&cover,U n,U k){
 W star=g(n,k);if(star>cover.cap)return;
 U cap=cover.cap-star;std::vector<U>coins;W total=0;
 for(U a=2;a<=n/2;a++){W w=f(n,a,k);if(w>cap)continue;coins.push_back(w);total+=w;if(2*a<n){coins.push_back(w);total+=w;}}
 cap=std::min<W>(cap,total);Bits D(cap);std::fill(D.v.begin(),D.v.end(),0);D.v[0]=1;U hi=0;
 std::sort(coins.begin(),coins.end());
 for(U w:coins){U q=w/64,t=w&63,newhi=std::min<W>(W(hi)+w,cap);
  for(U j=newhi/64+1;j-->q;){W z=D.v[j-q]<<t;if(t&&j>q)z|=D.v[j-q-1]>>(64-t);D.v[j]|=z;}hi=newhi;
 }
 for(auto r:D.runs())cover.set(r.l+star,r.r+star);
}
void add(Bits &D,const Runs&R){for(auto x:R)D.set(x.l,x.r);}
int main(int argc,char**argv){
 const U k=6,B=76040310,T=14989002;
 if(argc==2&&std::string(argv[1])=="regression4"){
  Bits D(273872-1);D.set(0,0);
  for(U n=4;g(n,4)<273872;n++)add(D,spectrum(n,4,273872));
  U count=0,last=0;for(U x=1;x<273872;x++)if(!(D.v[x/64]&(W(1)<<(x&63)))){count++;last=x;}
  assert(count==14099&&last==80163);std::cout<<"k=4 regression "<<count<<" "<<last<<"\n";return 0;
 }
 bool skiphi=argc==2&&std::string(argv[1])=="low";
 if(!skiphi){
  Bits hi(B-1);
  for(U n=30;n<=48;n++)path_into(hi,n,k);
  for(U n=32;n<=42;n++){
   auto R=spectrum(n,k,B,true);add(hi,R);std::cout<<"balanced "<<n<<" "<<card(R)<<std::endl;
  }
  assert(hi.zero(T)==B);std::cout<<"certified every integer in ["<<T<<","<<B-1<<"]\n";
  if(argc==2&&std::string(argv[1])=="high")return 0;
 }
 Bits low(T-1);low.set(0,0);U n=k;
 for(;g(n,k)<T;n++){
  auto start=std::chrono::steady_clock::now();auto R=spectrum(n,k,T);add(low,R);
  std::cout<<"exact "<<n<<" "<<card(R)<<" union "<<card(low.runs())-1<<" seconds "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;
 }
 assert(n==38&&g(n,k)==16128189);std::ofstream out("steiner6_missing.txt",std::ios::binary);assert(out);
 U count=0,last=0;for(U x=1;x<T;x++)if(!(low.v[x/64]&(W(1)<<(x&63)))){out<<x<<'\n';count++;last=x;}
 out.close();assert(count==1824835&&last==13913402);std::cout<<"e(6)="<<count<<" N0(6)="<<last<<"\n";
 return 0;
}
