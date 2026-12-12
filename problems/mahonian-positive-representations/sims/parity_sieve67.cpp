// Exact GF(2) parity-histogram sieve for the entire 32D mean-zero MAK lattice.
// g++ -O3 -march=native -fopenmp -std=c++17 parity_sieve67.cpp -o parity_sieve67
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <numeric>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;
using u32=uint32_t;using u64=uint64_t;
constexpr int D=34,K=32;
const int piv[D]={0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30};
int typ(int a,int b,int c){int r=(a>b)+(a>c),s=(b>a)+(b>c);return 2*r+s-(s>r);}
int mak(const vector<int>&w){int n=w.size(),m=0;for(int i=0;i<n-1;i++)if(w[i]>w[i+1]){m++;for(int j=0;j<i;j++)m+=(w[j]<w[i+1]);for(int j=i+2;j<n;j++)m+=(w[j]<w[i]);}return m;}
array<int,D> features(const vector<int>&w){int n=w.size();array<int,50> f{};auto add=[&](int o,int i,int j,int k){f[o+typ(w[i],w[j],w[k])]++;};add(0,0,1,2);add(6,n-3,n-2,n-1);for(int i=1;i<n-3;i++)add(12,i,i+1,i+2);for(int i=1;i<n-1;i++)add(18,0,i,n-1);for(int i=2;i<n;i++){add(24,0,1,i);add(30,0,i-1,i);}for(int i=0;i<n-2;i++){add(36,i,n-2,n-1);add(42,i,i+1,n-1);}f[48+(w[0]>w[n-1])]=1;array<int,D> a{};for(int i=0;i<D;i++)a[i]=f[piv[i]];return a;}
array<u32,D> rowmap{};
array<long long,D> sums(int n){vector<int>w(n);iota(w.begin(),w.end(),0);array<long long,D>S{};do{auto a=features(w);for(int i=0;i<D;i++)S[i]+=a[i];}while(next_permutation(w.begin(),w.end()));return S;}
void setup(){auto A=sums(4),B=sums(5);long long det=A[0]*B[8]-A[8]*B[0];assert(det);int j=0;for(int i=0;i<D;i++)if(i!=0&&i!=8){long long u=-A[i]*B[8]+A[8]*B[i],v=-A[0]*B[i]+A[i]*B[0];assert(u%det==0&&v%det==0);u/=det;v/=det;rowmap[0]|=u32(u&1)<<j;rowmap[8]|=u32(v&1)<<j;rowmap[i]=u32(1)<<j++;}assert(j==32);}
u32 evalrow(const vector<int>&w){auto f=features(w);u32 a=0;for(int i=0;i<D;i++)if(f[i]&1)a^=rowmap[i];return a;}
struct Span{
 array<u32,K> r{},code{};vector<u32>b;
 void add(u32 x){u32 y=x;for(int i=31;i>=0;i--)if(y>>i&1){if(r[i])y^=r[i];else{u32 c=0,z=x;for(int j=31;j>=0;j--)if(z>>j&1){if(r[j]){z^=r[j];c^=code[j];}else break;}assert(z==y);r[i]=y;code[i]=c^(u32(1)<<b.size());b.push_back(x);return;}}}
 u32 encode(u32 x)const{u32 z=0;for(int i=31;i>=0;i--)if(x>>i&1){assert(r[i]);x^=r[i];z^=code[i];}assert(x==0);return z;}
};
struct LUT{
 array<u32,65536>lo{},hi{};
 LUT()=default;
 explicit LUT(const vector<u32>& images){assert(images.size()<=32);for(int i=1;i<65536;i++){int j=__builtin_ctz(i);lo[i]=lo[i&(i-1)]^(j<(int)images.size()?images[j]:0);hi[i]=hi[i&(i-1)]^(j+16<(int)images.size()?images[j+16]:0);}}
 u32 operator()(u32 x)const{return lo[x&65535]^hi[x>>16];}
};
LUT eval_lut(const Span&s){vector<u32>v(32);for(int i=0;i<32;i++)for(size_t j=0;j<s.b.size();j++)if(s.b[j]>>i&1)v[i]|=u32(1)<<j;return LUT(v);}
vector<u32> dual(const vector<u32>&b){assert(b.size()==32);array<u32,32>a{},v{};for(int i=0;i<32;i++){a[i]=b[i];v[i]=u32(1)<<i;}for(int i=0;i<32;i++){int j=i;while(j<32&&!(a[j]>>i&1))j++;assert(j<32);swap(a[i],a[j]);swap(v[i],v[j]);for(j=0;j<32;j++)if(j!=i&&(a[j]>>i&1)){a[j]^=a[i];v[j]^=v[i];}}vector<u32>d(32);for(int i=0;i<32;i++)for(int j=0;j<32;j++)if(v[i]>>j&1)d[j]|=u32(1)<<i;for(int i=0;i<32;i++)for(int j=0;j<32;j++)assert(__builtin_parity(b[i]&d[j])==(i==j));return d;}
struct Test{Span s;vector<u64>zero;LUT L;u64 nz=0;bool test(u32 x)const{u32 y=L(x);return (zero[y>>6]>>(y&63))&1;}};
template<class T> void wht(vector<T>&v){size_t m=v.size();for(size_t h=1;h<m;h*=2){size_t blocks=m/(2*h);
 size_t k=min(h,size_t(32768));size_t per=h/k;size_t tasks=blocks*per;
 #pragma omp parallel for schedule(static)
 for(size_t t=0;t<tasks;t++){size_t i=(t/per)*2*h+(t%per)*k;for(size_t j=i;j<i+k;j++){T a=v[j],b=v[j+h];v[j]=a+b;v[j+h]=a-b;}}
 }}
template<class T> Test make_test(int n){double st=omp_get_wtime();vector<int>w(n);iota(w.begin(),w.end(),0);Span s;do{s.add(evalrow(w));}while(next_permutation(w.begin(),w.end()));int r=s.b.size();assert(r<=30);size_t m=size_t(1)<<r;cerr<<"S"<<n<<" rank "<<r<<" start WHT "<<m<<"\n";vector<T>v(m);iota(w.begin(),w.end(),0);long long words=0;do{u32 a=s.encode(evalrow(w));v[a]+=(mak(w)&1)?-1:1;++words;}while(next_permutation(w.begin(),w.end()));assert(words<=numeric_limits<T>::max());wht(v);Test out;out.s=s;out.L=eval_lut(s);out.zero.resize((m+63)/64);u64 nz=0;for(size_t j=0;j<m;j++)if(v[j]==0){out.zero[j>>6]|=u64(1)<<(j&63);nz++;}out.nz=nz;cerr<<"S"<<n<<" zero "<<nz<<" / "<<m<<" seconds "<<omp_get_wtime()-st<<"\n";return out;}
int main(int argc,char**argv){setup();int last=argc>1?stoi(argv[1]):9;assert(last>=6&&last<=11);double st=omp_get_wtime();Test t4=make_test<int16_t>(4),t5=make_test<int16_t>(5),t6=make_test<int16_t>(6);assert(t5.s.b.size()==26);Span full=t5.s;for(int i=0;i<32;i++)full.add(u32(1)<<i);assert(full.b.size()==32);auto d=dual(full.b);LUT base(d);array<u32,64>ker{};for(int j=0;j<64;j++)ker[j]=base(u32(j)<<26);u64 c45=0,c456=0;vector<u32>cand;size_t m=size_t(1)<<26;for(size_t y=0;y<m;y++){if(!((t5.zero[y>>6]>>(y&63))&1))continue;u32 x0=base(y);for(u32 k:ker){u32 x=x0^k;if(!t4.test(x))continue;c45++;if(!t6.test(x))continue;c456++;cand.push_back(x);}}cerr<<"S4/S5 pass "<<c45<<"; S4..S6 pass "<<c456<<" seconds "<<omp_get_wtime()-st<<"\n";t4.zero.clear();t5.zero.clear();t6.zero.clear();t4.zero.shrink_to_fit();t5.zero.shrink_to_fit();t6.zero.shrink_to_fit();for(int n=7;n<=last;n++){Test t=n==7?make_test<int16_t>(n):make_test<int32_t>(n);size_t j=0;for(u32 x:cand)if(t.test(x))cand[j++]=x;cand.resize(j);cerr<<"S4..S"<<n<<" pass "<<j<<" seconds "<<omp_get_wtime()-st<<"\n";if(cand.empty())break;}
 sort(cand.begin(),cand.end());assert(adjacent_find(cand.begin(),cand.end())==cand.end());ofstream f("parity_survivors67.bin",ios::binary);assert(f);f.write(reinterpret_cast<const char*>(cand.data()),cand.size()*sizeof(u32));assert(f);cerr<<"PASS "<<cand.size()<<" residues\n";
}
