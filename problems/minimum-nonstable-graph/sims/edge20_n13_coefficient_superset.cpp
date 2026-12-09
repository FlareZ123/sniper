// New coefficient-superset exclusion for n=13, m=20, alpha<=7.
// Derived from pinned c72f4807c0e805a60d5e5799d5262a9a66278975; no n=12 cuts used.
// g++ -O3 -std=c++17 minimum-order13.cpp -o certify && ./certify
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using I=__int128_t; using L=int64_t;
using Vec=array<uint16_t,13>;
constexpr int n=13;
int C[32][32],U[13],M[13][1024],r;
I pw(I x,int k){I a=1;while(k--)a*=x;return a;}
int kk(int a,int k){int b=0;for(int j=k;j>=1&&a;j--){int t=j-1;while(C[t+1][j]<=a)t++;if(t<j)break;a-=C[t][j];b+=C[t][j+1];}return b;}
void prep(int R){r=R;fill(U,U+13,0);U[0]=1;for(int i=0;i<r;i++){int s=n/r+(i<n%r);for(int k=r;k>=1;k--)U[k]+=s*U[k-1];}
 for(int k=1;k<r;k++)for(int a=C[r][k];a<=U[k];a++){
  int b=min({U[k+1],(n-k)*a/(k+1),kk(a,k)});
  while(b>0&&pw(b,k)*pw(C[r][k],k+1)>pw(a,k+1)*pw(C[r][k+1],k))b--;
  M[k][a]=min(b,C[r][k+1]+(n-k)*(a-C[r][k])/k);
 }
}
// All fast tests are equivalent to strict positivity of the leading Hurwitz minors.
template<int R> bool stable(const Vec&v){
 L a=v[2],b=v[3],c=v[4],d=v[5],e=v[6],f=v[7];
 if constexpr(R==4){return (I)n*a*b>(I)b*b+(I)n*n*c;}
 if constexpr(R==5){L A=b*c-a*d,D=a*A-c*c*n+c*d;if(A<=0||D<=0)return false;return (I)n*D+(I)a*b*d-(I)b*b*c+(I)c*d*n-(I)d*d>0;}
 if constexpr(R==6){L A=d*c-e*b,B=d*a-e*n;if(A<=0)return false;L D=A*b-d*B,E=A*n-d*d;if(D<=0)return false;L F=(D*B-A*E)/d;if(F<=0)return false;return (I)F*E>(I)D*D;}
 if constexpr(R==7){L A=e*d-f*c,B=e*b-f*a,C0=e*n-f;if(A<=0)return false;L D=A*c-e*B,E=A*a-e*C0;if(D<=0)return false;L F=(D*B-A*E)/e,G=(D*C0-A*A)/e;if(F<=0)return false;I H=(I)F*E-(I)D*G;if(H<=0)return false;H/=A;return H*G>(I)F*F;}
 return false;
}
uint64_t total,bad,uncut;Vec v{};int lower[13];
template<int R,int K> void enumerate_coeff(){
 if constexpr(K>R){total++;if(stable<R>(v))return;bad++;uncut++;if(uncut<=5){cout<<"unexcluded r="<<R<<" poly ";for(int i=0;i<=R;i++)cout<<v[i]<<',';cout<<endl;}return;}
 else for(int x=lower[K];x<=M[K-1][v[K-1]];x++){v[K]=x;enumerate_coeff<R,K+1>();}
}
template<int R> void verify_coeff(){prep(R);total=bad=uncut=0;v={};v[0]=1;v[1]=n;assert(C[r][2]<=58&&58<=M[1][n]);for(int a=58;a<=58;a++){
 int s=max(0,a-C[r][2]-C[n-r][2]),d=s/(n-r),rem=s%(n-r);for(int k=3;k<=r;k++)lower[k]=C[r][k]+(n-r-rem)*C[d][k-1]+rem*C[d+1][k-1];
 lower[3]=max(lower[3],(a*(4*a-n*n)+3*n-1)/(3*n));v[2]=a;enumerate_coeff<R,3>();}
 cout<<"coeff r="<<r<<" total="<<total<<" nonstrict="<<bad<<" uncut="<<uncut<<endl;// Nonzero uncut is an unresolved coefficient vector, not a graph witness.
}
int main(int argc,char**argv){
 for(int i=0;i<32;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 int k=argc>1?atoi(argv[1]):0;assert(k==0||(4<=k&&k<=7));
 if(k==0||k==4)verify_coeff<4>();
 if(k==0||k==5)verify_coeff<5>();
 if(k==0||k==6)verify_coeff<6>();
 if(k==0||k==7)verify_coeff<7>();
 return 0;
}
