#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
#include <omp.h>
using namespace std;
using U=uint64_t;using W=__uint128_t;using S=__int128_t;using I=boost::multiprecision::cpp_int;
struct Mod192{U lo=0,mid=0,hi=0;
 void add(const Mod192& z){W a=W(lo)+z.lo;lo=U(a);W b=W(mid)+z.mid+U(a>>64);mid=U(b);hi+=z.hi+U(b>>64);}
 void product(S a,S b){bool minus=(a<0)!=(b<0);W p=a<0?W(-a):W(a),q=b<0?W(-b):W(b);U p0=U(p),p1=U(p>>64),q0=U(q),q1=U(q>>64);W x=W(p0)*q0,y=W(p1)*q0,z=W(p0)*q1;U m=U(x>>64);W k=W(m)+U(y)+U(z);Mod192 v{U(x),U(k),U(y>>64)+U(z>>64)+U(k>>64)+p1*q1};if(minus){v.lo=~v.lo;v.mid=~v.mid;v.hi=~v.hi;v.add(Mod192{1,0,0});}add(v);}
 I signed_value()const{I a=I(hi);a<<=64;a+=mid;a<<=64;a+=lo;if(hi>>63)a-=I(1)<<192;return a;}
};
// For each pair, sign configurations (++), (+-/-+), (--) have sums +2,0,-2 and weights 1,-2,1.
// Fix last singleton positive. For even n divide every column sum by 2 before taking products.
template<int N> Mod192 evaluate(const vector<string>&A,int P){int K=N-2*P;assert(K>=1&&K<=16);U states=1;for(int i=0;i<P;i++)states*=3;U masks=U(1)<<(K-1);int fac=N%2?2:1;vector<array<int,N>> R(P),C(masks);vector<int> sign(masks);for(int i=0;i<P;i++){assert(A[2*i]==A[2*i+1]);for(int j=0;j<N;j++)R[i][j]=A[2*i][j]=='+'?fac:-fac;}
 for(U m=0;m<masks;m++){sign[m]=__builtin_popcountll(m)%2?-1:1;for(int j=0;j<N;j++){int x=A[N-1][j]=='+'?1:-1;for(int k=0;k<K-1;k++)x+=(A[2*P+k][j]=='+'?1:-1)*(m>>k&1?-1:1);C[m][j]=N%2?x:x/2;}}
 Mod192 total;
#pragma omp parallel
 {Mod192 local;U l=states*omp_get_thread_num()/omp_get_num_threads(),h=states*(omp_get_thread_num()+1)/omp_get_num_threads(),u=l;vector<int> t(P);array<int,N> B{};int mixed=0;for(int i=0;i<P;i++){t[i]=u%3;u/=3;mixed+=t[i]==1;for(int j=0;j<N;j++)B[j]+=(1-t[i])*R[i][j];}
 for(U q=l;q<h;q++){
  for(U m=0;m<masks;m++){
   auto &c=C[m];int64_t a=1,b=1,d=1,e=1;constexpr int q1=N/4,q2=N/2,q3=3*N/4;
   for(int j=0;j<q1;j++)a*=B[j]+c[j];for(int j=q1;j<q2;j++)b*=B[j]+c[j];if(!a||!b)continue;
   for(int j=q2;j<q3;j++)d*=B[j]+c[j];for(int j=q3;j<N;j++)e*=B[j]+c[j];if(!d||!e)continue;
   S p=S(a)*b*(S(1)<<mixed),v=S(d)*e;if((mixed%2?-1:1)*sign[m]<0)p=-p;local.product(p,v);
  }
  for(int i=0;i<P;i++){int old=t[i];bool carry=++t[i]==3;if(carry)t[i]=0;mixed+=(t[i]==1)-(old==1);int delta=old-t[i];for(int j=0;j<N;j++)B[j]+=delta*R[i][j];if(!carry)break;}
 }
#pragma omp critical
 {total.add(local);}
 }
 return total;}
int main(int argc,char**argv){if(argc!=3)return 1;ifstream f(argv[1]);vector<string>A;string s;while(f>>s)A.push_back(s);int n=A.size(),p=stoi(argv[2]);assert(p>0&&2*p<n);for(auto&r:A){assert(r.size()==size_t(n));for(char c:r)assert(c=='+'||c=='-');}auto start=chrono::steady_clock::now();Mod192 result;switch(n){case 33:result=evaluate<33>(A,p);break;case 34:result=evaluate<34>(A,p);break;case 35:result=evaluate<35>(A,p);break;case 36:result=evaluate<36>(A,p);break;case 37:result=evaluate<37>(A,p);break;case 38:result=evaluate<38>(A,p);break;default:return 2;}I x=result.signed_value(),bound=1;for(int i=2;i<=n;i++)bound*=i;if(n%2){bound<<=n-1;assert(bound<(I(1)<<191));assert(x%(I(1)<<(n-1))==0);x>>=n-1;}else{x*=2;assert(bound<(I(1)<<191));}assert(x<=bound&&x>=-bound);cout<<"order="<<n<<" permanent="<<x<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}
