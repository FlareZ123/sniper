// g++ -O3 -march=native -std=c++17 exact_r33_agent26.cpp -o check && ./check
// Without AVX512BW the same exact elimination uses a portable scalar loop.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
#ifdef __AVX512BW__
#include <immintrin.h>
#endif
using namespace std;
using boost::multiprecision::cpp_int;
constexpr int P=1327, R=33, M=1331, STRIDE=((P+63)/64)*64;
using Pat=array<int,4>;
int mod(int a,int p){a%=p;return a<0?a+p:a;}
int inv(int a,int p){for(int b=1;b<p;b++)if(a*b%p==1)return b;abort();}
int power(int a,int n,int p){int z=1;while(n){if(n&1)z=z*a%p;a=a*a%p;n/=2;}return z;}
bool prime(int n){if(n<2)return false;for(int d=2;d*d<=n;d++)if(n%d==0)return false;return true;}
cpp_int binom(int n,int k){cpp_int z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
void require(bool v){if(!v){cerr<<"CHECK FAILED\n";exit(1);}}
Pat canon(Pat a){
 sort(a.begin(),a.end()); if(a[0]==a[3])return {0,0,0,0};
 Pat best={P,P,P,P};
 for(int x:a)for(int y:a)if(x!=y){int b=inv(mod(y-x,P),P);Pat z;for(int i=0;i<4;i++)z[i]=mod((a[i]-x)*b,P);sort(z.begin(),z.end());best=min(best,z);}return best;
}
struct Matrix {
 alignas(64) uint8_t a[P][STRIDE]{};
 alignas(64) uint8_t mult[7][STRIDE]{};
 int defect(Pat pat,int q){
  int cols[P],nc=0;bool drop=false;
  for(int x=0;x<P;x++){
   if(find(pat.begin(),pat.end(),x)!=pat.end()){cols[x]=-1;continue;}
   if(!drop){cols[x]=-1;drop=true;continue;}cols[x]=nc++;
  }
  for(int y=0;y<P;y++)fill(a[y],a[y]+STRIDE,0);
  for(int mask=0;mask<16;mask++){
   int k=0,sum=0;for(int i=0;i<4;i++)if(mask>>i&1){k++;sum+=pat[i];}
   for(int x=0;x<P;x++)if(cols[x]>=0){int y=((R-k)*x+sum)%P;int col=cols[x];a[y][col]=mod(int(a[y][col])+(k%2?-1:1),q);}
  }
  uint8_t* rows[P];for(int i=0;i<P;i++)rows[i]=a[i];int rr=0;
#ifdef __AVX512BW__
  const __m512i Q=_mm512_set1_epi8(q);
#endif
  for(int c=0;c<nc;c++){
   int i=rr;while(i<P&&!rows[i][c])i++;if(i==P)continue;swap(rows[i],rows[rr]);
   int recip=inv(rows[rr][c],q),start=c/64*64;
   for(int f=1;f<q;f++){
    int k=(q-f)*recip%q;for(int j=start;j<nc;j++)mult[f][j]=k*rows[rr][j]%q;
   }
   for(int k=rr+1;k<P;k++){
    int f=rows[k][c];if(!f)continue;auto dst=rows[k];auto src=mult[f];
#ifdef __AVX512BW__
    for(int j=start;j<nc;j+=64){
     __m512i x=_mm512_load_si512((const void*)(dst+j)),y=_mm512_load_si512((const void*)(src+j));
     __m512i z=_mm512_add_epi8(x,y);__mmask64 ge=_mm512_cmp_epu8_mask(z,Q,_MM_CMPINT_GE);z=_mm512_mask_sub_epi8(z,ge,z,Q);_mm512_store_si512((void*)(dst+j),z);
    }
#else
    for(int j=c;j<nc;j++){int z=dst[j]+src[j];dst[j]=z>=q?z-q:z;}
#endif
   }
   rr++;
  }
  return nc-rr;
 }
};
int main(int argc,char**argv){
 require(prime(P)&&prime(5)&&prime(7));auto N=binom(M,R);
 require(N%P==0&&N/(P)%P!=0&&N%5==0&&N%7==0);
 const int j=M-P;const int C[5]={1,4,6,4,1};
 auto lambda=[&](int k){int z=0;for(int b=0;b<=j;b++)z+=(b%2?-1:1)*C[b]*power(R-b,k-1,P);return mod(z,P);};
 vector<int> zeros;for(int k=j+1;k<P-1;k++)if(!lambda(k))zeros.push_back(k);
 require(zeros==vector<int>{1125});require(lambda(P-1)==1230&&(N/P)%P==1230);
 const int D=j+P-1-zeros[0], L=P-j;require(L>D&&L*(L-D)>2*D*M);
 require(16<=R&&2*R!=P+j&&P>32*31/2+j*32&&5*binom(P-4,R)>N);
 set<Pat> pats={{0,0,0,0},{0,0,0,1},{0,0,1,1}};
 for(int a=2;a<P;a++)pats.insert(canon({0,0,1,a}));
 for(int a=2;a<P-1;a++)pats.insert(canon({0,1,a,a+1}));
 require(pats.size()==997);vector<Pat> vec(pats.begin(),pats.end());
 int begin=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):(int)vec.size();
 require(0<=begin&&begin<=end&&end<=int(vec.size()));map<int,int> hist;Matrix *mat=new Matrix;
 for(int i=begin;i<end;i++){
  const auto p=vec[i];int q=mat->defect(p,5)==0?5:7;
  if(q==7)require(mat->defect(p,7)==0);hist[q]++;
  if(q==7)cout<<"F7 witness: "<<p[0]<<" "<<p[1]<<" "<<p[2]<<" "<<p[3]<<"\n";
 }
 if(begin==0&&end==997)require(hist[5]==989&&hist[7]==8);
 cout<<"PASS patterns "<<end-begin<<" of "<<pats.size()<<"; F5 "<<hist[5]<<"; F7 "<<hist[7]<<"\n";delete mat;
}
