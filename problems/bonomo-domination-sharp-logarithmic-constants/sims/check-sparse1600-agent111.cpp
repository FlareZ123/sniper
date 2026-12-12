// Exact upper certificate, signed 128-bit intermediate arithmetic.
// g++ -O3 -std=c++17 -fopenmp check-sparse1600-agent111.cpp -o check-sparse1600
// gzip -dc sparse1600-agent111.tsv.gz > /tmp/strategy111.tsv
// ./check-sparse1600 /tmp/strategy111.tsv
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t;
using L=int64_t;
constexpr L N=1600,B=160,A=10000,D=10000000000LL,S=1000000000000000LL,E=40,J=80;
constexpr L cn=15519,cd=10000;
struct Row{L l,d,w,total;vector<pair<L,L>> jumps;};
I ceildiv(I x,I y){assert(x>=0&&y>0);return x/y+(x%y!=0);}
L fail(const Row&r,L i){
 I rem=I(N)*r.d-I(r.l)*i;
 if(rem<=0)return 0;
 if(i==0||r.total==0)return S;
 L k=(I(B)*rem-1)/(I(N)*r.d);assert(k>=0&&k<B);
 I term=S,ex=S;
 for(L j=1;j<=E;j++){term=term*i*r.total/(I(N)*A*j);ex+=term;}
 vector<L> p(k+1);p[0]=min<I>(S,ceildiv(I(S)*S,ex));I sum=p[0];
 for(L h=1;h<=k;h++){
  I t=0;for(auto [j,a]:r.jumps)if(j<=h)t+=I(j)*a*p[h-j];
  p[h]=min<I>(S,ceildiv(i*t,I(N)*A*h));sum+=p[h];
 }
 return min<I>(S,sum+1); // also allowance for factorial tail truncation
}
int main(int argc,char**argv){
 assert(argc==2);ifstream f(argv[1]);assert(f);string line;vector<Row> rows;I cost=0,ws=0;
 while(getline(f,line)){
  if(line.empty())continue;istringstream ss(line);Row r{};assert(ss>>r.l>>r.d>>r.w);
  assert(r.d>0&&r.l>=r.d&&r.w>0&&r.w<=D&&r.l<=1000000&&r.d<=1000000);
  L j,a;I mass=0;vector<int> seen(B+1);
  while(ss>>j){assert(ss>>a);assert(j>=1&&j<=B&&a>0&&a<=10*A&&!seen[j]);seen[j]=1;r.jumps.push_back({j,a});r.total+=a;mass+=I(j)*a;}
  assert(ss.eof()&&r.total<=10*A);ws+=r.w;
  assert(ws<=D);
  cost+=r.w*ceildiv(I(S)*(I(B)*A*r.l+mass*r.d),I(B)*A*r.d);rows.push_back(r);
 }
 assert(ws==D&&cost*cd<=I(cn)*D*S);
 // 10^81 S <= 81!: 21..81 >=20^61>=10^79, and 20!>=10^18.
 static_assert((uint64_t(1)<<60)>=1000000000000000000ULL);
 uint64_t f20=1;for(int j=1;j<=20;j++)f20*=j;assert(f20>=1000000000000000000ULL);
 vector<I> totals(N);
 #pragma omp parallel for schedule(static)
 for(L i=0;i<N;i++){I x=0;for(auto&r:rows)x+=I(r.w)*fail(r,i);totals[i]=x;}
 long double mx=0;int arg=-1;
 for(L i=0;i<N;i++){
  if(cd*N*totals[i]>I(cn)*(N-i-1)*D*S){cerr<<"failed at "<<i<<"\n";return 1;}
  if(i+1<N){long double v=(long double)totals[i]/(D*(long double)S)*(N/(long double)(N-i-1));if(v>mx){mx=v;arg=i;}}
 }
 cout<<"PASS "<<rows.size()<<" strategies; factor "<<(long double)cn/cd<<", cost "<<(long double)cost/(D*(long double)S)<<", max grid ratio "<<mx<<" at "<<arg<<"\n";
}
