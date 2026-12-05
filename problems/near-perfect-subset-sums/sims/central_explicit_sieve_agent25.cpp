// Exact base-3 block sieve for all central binary-shape radii below 2^3071.
// Output all (L,j) which survive the p=3 augmentation and central C3 tests.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int W=12, B=531441; // 3^12
struct Entry { int8_t hi; uint8_t c[2], out[2]; };
int main(int argc,char**argv){
 int N=argc>1?stoi(argv[1]):3070;
 assert(N>=1 && N<=100000);
 vector<Entry> tbl(B);
 for(int x=0;x<B;++x){
   int z=x; Entry e{}; e.hi=-1; int c[2]={0,1};
   for(int i=0;i<W;++i){int d=z%3;z/=3;if(d==2)e.hi=i;
     for(int s=0;s<2;++s){c[s]=(2*d+c[s]>=3);e.c[s]+=c[s];}}
   e.out[0]=c[0];e.out[1]=c[1];tbl[x]=e;
 }
 // Store 2^n and 2^n-1 in base B, little endian, zero-padded.
 const int K=(N+2)/W+2; // B > 2^W; enough blocks even for 2^(N+1)
 vector<vector<uint32_t>> p(N+2,vector<uint32_t>(K)), q=p;
 vector<int> len(N+2); p[0][0]=1;len[0]=1;
 for(int n=0;n<=N+1;++n){
   if(n){int c=0;for(int k=0;k<K;++k){int z=2*p[n-1][k]+c;p[n][k]=z%B;c=z/B;}
     assert(c==0);len[n]=len[n-1];if(p[n][len[n]])++len[n];}
   q[n]=p[n];int k=0;while(q[n][k]==0){q[n][k++]=B-1;}--q[n][k];
 }
 long long tested=0,passed=0,excluded_c3=0,excluded_aug=0;
 for(int L=1;L<=N;++L)for(int j=0;j<=L;++j){
   ++tested;
   int cadd=0,cdbl=0,v=0,h=-1;bool bad3=false;
   const bool require_no2=((p[L][0]+q[j][0])%3!=2);
   for(int k=0;k<len[L+1];++k){
     int z=p[L][k]+q[j][k]+cadd;cadd=(z>=B);if(cadd)z-=B;
     const Entry e=tbl[z];
     if(e.hi>=0){h=W*k+e.hi;if(require_no2){bad3=true;break;}}
     v+=e.c[cdbl];cdbl=e.out[cdbl];
   }
   if(bad3){++excluded_c3;continue;}
   assert(cadd==0);
   if(v<=h){++excluded_aug;continue;}
   // h=-1,v=0 is allowed: no carry.
   ++passed;cout<<L<<' '<<j<<'\n';
 }
 cerr<<"tested="<<tested<<" C3="<<excluded_c3<<" aug3="<<excluded_aug<<" passed="<<passed<<'\n';
 assert(tested==excluded_c3+excluded_aug+passed);
}
