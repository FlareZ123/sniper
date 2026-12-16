#include <bits/stdc++.h>
#include <immintrin.h>
#include <omp.h>
using namespace std;using U=uint64_t;using I=__uint128_t;
U mul(U a,U b,U m){return I(a)*b%m;}U pw(U a,U e,U m){U r=1;for(;e;e>>=1,a=mul(a,a,m))if(e&1)r=mul(r,a,m);return r;}
bool prime(U n){if(n<2)return false;for(U p:{2,3,5,7,11,13,17,19,23,29,31,37})if(n%p==0)return n==p;U d=n-1;int s=0;while(!(d&1))d>>=1,s++;for(U a:{2ULL,325ULL,9375ULL,28178ULL,450775ULL,9780504ULL,1795265022ULL}){if(a%n==0)continue;U x=pw(a%n,d,n);if(x==1||x==n-1)continue;bool ok=false;for(int j=1;j<s;j++){x=mul(x,x,n);if(x==n-1){ok=true;break;}}if(!ok)return false;}return true;}
struct Hit{U p,q,d;int side;bool pp,pq;};
int main(int argc,char**argv){U L=stoull(argv[1]),R=stoull(argv[2]);assert(1000000<=L&&L<=R&&R<=1000000000000ULL);constexpr U W=510510;constexpr U D=49600;vector<double> offs;for(U r=1;r<W;r++)if(gcd(r,W)==1)offs.push_back(r);assert(offs.size()==92160&&offs.size()%8==0);vector<Hit> hits;U tested=0,squares=0,filtered=0;double eps=L>=100000000?1e-7:1e-4;
 bool integerHi=L>=40000000000ULL; // then p*sqrt(p) >= 8e15 > 2^52
 const __m512d half=_mm512_set1_pd(.5),tol=_mm512_set1_pd(eps);const __m512i absbits=_mm512_set1_epi64(0x7fffffffffffffffULL);
 #pragma omp parallel for reduction(+:tested,squares,filtered) schedule(dynamic,8)
 for(U b=L/W;b<=R/W;b++){
  const __m512d base=_mm512_set1_pd(double(b*W));vector<Hit> local;
  for(size_t j=0;j<offs.size();j+=8){
   __m512d p=_mm512_add_pd(base,_mm512_loadu_pd(offs.data()+j));
   __m512d s=_mm512_sqrt_pd(p),y=_mm512_mul_pd(p,s);
   __m512d e=_mm512_fnmadd_pd(s,s,p),z=_mm512_fmsub_pd(p,s,y);
   __m512d lo=_mm512_fmadd_pd(e,_mm512_mul_pd(half,s),z);
   __m512d hi=y;
   if(!integerHi){hi=_mm512_roundscale_pd(y,_MM_FROUND_TO_NEAREST_INT|_MM_FROUND_NO_EXC);lo=_mm512_add_pd(lo,_mm512_sub_pd(y,hi));}
   __m512d r=_mm512_roundscale_pd(lo,_MM_FROUND_TO_NEAREST_INT|_MM_FROUND_NO_EXC);
   __m512d dist=_mm512_castsi512_pd(_mm512_and_si512(_mm512_castpd_si512(_mm512_sub_pd(lo,r)),absbits));
   unsigned mask=_mm512_cmp_pd_mask(dist,tol,_CMP_LE_OQ);
   if(!mask)continue;
   alignas(64) double P[8],H[8],Q[8];_mm512_store_pd(P,p);_mm512_store_pd(H,hi);_mm512_store_pd(Q,r);
   for(;mask;mask&=mask-1){unsigned k=__builtin_ctz(mask);U x=U(P[k]);if(x<L||x>R)continue;filtered++;U q=U(H[k])+int64_t(Q[k]);I x3=I(x)*x*x,q2=I(q)*q;I gap=x3>=q2?x3-q2:q2-x3;if(gap>D)continue;if(gap==0){squares++;continue;}bool pp=prime(x),pq=prime(q);local.push_back({x,q,U(gap),x3>q2?-1:1,pp,pq});}
  }
  tested+=offs.size();
  if(!local.empty()){
   #pragma omp critical
   hits.insert(hits.end(),local.begin(),local.end());
  }
 }
 auto count=[&](U n){U res=n/W*offs.size();U r=n%W;res+=upper_bound(offs.begin(),offs.end(),double(r))-offs.begin();return res;};
 sort(hits.begin(),hits.end(),[](auto a,auto b){return a.p<b.p;});for(auto h:hits)cout<<"HIT "<<h.p<<" "<<h.q<<" "<<h.side<<" "<<h.d<<" "<<h.pp<<" "<<h.pq<<"\n";
 cout<<"SUMMARY "<<L<<" "<<R<<" "<<count(R)-count(L-1)<<" "<<tested<<" "<<filtered<<" "<<squares<<" "<<hits.size()<<"\n";
}
