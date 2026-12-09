#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using ll=long long;using I=boost::multiprecision::cpp_int;
ll C[40][40];I pw(ll a,int b){I x=1;while(b--)x*=a;return x;}
struct Test{int n,r=11;vector<int>L,U;vector<vector<int>>M,A;
 Test(int n):n(n),L(r+1),U(r+1),M(r+1),A(r+1){for(int k=0;k<=r;k++){L[k]=C[r][k];U[k]=(C[r][k]*pw(n,k)/pw(r,k)).convert_to<int>();}L[1]=n;U[2]=min(U[2],int(C[n][2]-(n-1)));
 vector<int> t(r+1);t[0]=1;for(int i=0;i<r;i++){int p=n/r+(i<n%r);for(int k=i+1;k>0;k--)t[k]+=p*t[k-1];}for(int k=0;k<=r;k++)U[k]=min(U[k],t[k]);
 for(int k=1;k<r;k++){M[k].resize(U[k]+1,-1);A[k].resize(U[k+1]+1,U[k]+1);int b=L[k+1]-1;for(int a=L[k];a<=U[k];a++){while(b+1<=U[k+1]&&pw(b+1,k)*pw(C[r][k],k+1)<=pw(a,k+1)*pw(C[r][k+1],k)&&(k+1)*(b+1)<=(n-k)*a)++b;M[k][a]=b;}for(int b=L[k+1];b<=U[k+1];b++)A[k][b]=lower_bound(M[k].begin()+L[k],M[k].end(),b)-M[k].begin();}}
 bool in(int k,int a){return L[k]<=a&&a<=U[k];}bool pair(int k,int a,int b){return in(k,a)&&in(k+1,b)&&b<=M[k][a];}bool skip(int k,int a,int b){return in(k,a)&&in(k+2,b)&&M[k][a]>=A[k+1][b];}
 bool tri(int e,int t){if(3*n*t<e*(4*e-n*n))return false;int m=n-r,s=max(0,e-int(C[r][2]+C[m][2])),a=s/m,b=s%m;return t>=C[r][3]+(m-b)*C[a][2]+b*C[a+1][2];}
 bool ok(initializer_list<int> in){auto p=in.begin();if(!tri(p[2],p[3]))return false;for(int k=1;k<r;k++)if(!pair(k,p[k],p[k+1]))return false;return true;}
};
// Correct floor/ceil even for negative numerators, with positive denominator.
ll fl(ll x,ll y){assert(y>0);return x>=0?x/y:-((-x+y-1)/y);}ll ce(ll x,ll y){return -fl(-x,y);}
bool bound(int &l,int &h,ll c,ll d,int L,int U){if(c<0){c=-c;d=-d;int s=L;L=-U;U=-s;}if(c==0)return L<=d&&d<=U&&l<=h;l=max<ll>(l,ce(L-d,c));h=min<ll>(h,fl(U-d,c));return l<=h;}
int main(int argc,char**argv){int n=atoi(argv[1]);for(int i=0;i<40;i++){C[i][0]=C[i][i]=1;for(int k=1;k<i;k++)C[i][k]=C[i-1][k-1]+C[i-1][k];}Test B(n);auto L=B.L,U=B.U;for(int i=0;i<=11;i++)cerr<<L[i]<<":"<<U[i]<<" ";cerr<<endl;
 long long cnt4=0,cnt3=0,cnt2=0;
 // Degree four: quotient 1+q*y and n+p*y.
 for(int d=1;d<=U[11];d++)for(int p=1;d*p<=U[11];p++)for(int q=1;d*q<=U[10];q++)if(B.pair(10,d*q,d*p)){
  for(int e=L[2];e<=U[2];e++){int a=e-q,t=n*a+p;if(!B.pair(2,e,t)||!B.tri(e,t))continue;
   int lo=L[4]-a*q,hi=B.M[3][t]-a*q;if(!bound(lo,hi,n,a*p,L[5],U[5]))continue;
   for(int b=lo;b<=hi;b++){int e2=b+a*q,o2=n*b+a*p;if(!B.pair(4,e2,o2))continue;int lc=L[6]-b*q,hc=B.M[5][o2]-b*q;if(!bound(lc,hc,n,b*p,L[7],U[7])||!bound(lc,hc,q,d,L[8],U[8])||!bound(lc,hc,p,n*d,L[9],U[9]))continue;
    for(int c=lc;c<=hc;c++){if(!B.ok({1,n,e,t,e2,o2,c+b*q,n*c+b*p,d+c*q,n*d+c*p,d*q,d*p}))continue;++cnt4;cout<<"D4 "<<a<<" "<<b<<" "<<c<<" "<<d<<" "<<e<<" "<<t<<" "<<e2<<"\n";}}}
 }
 cerr<<"degree4="<<cnt4<<endl;
 // Degree three: quotient 1+q*y+w*y^2 and n+p*y+u*y^2.
 for(int c=1;c<=U[11];c++)for(int u=1;c*u<=U[11];u++)for(int w=1;c*w<=U[10];w++)if(B.pair(10,c*w,c*u)){
  for(int e=L[2];e<=U[2];e++)for(int t=L[3];t<=B.M[2][e];t++){if(!B.tri(e,t))continue;
   // O2-n*E2=a*(t-n*e)+u-n*w.
   int la=-100000,ha=100000;if(!bound(la,ha,t-n*e,u-n*w,L[5]-n*B.M[3][t],U[5]-n*L[4]))continue;
   for(int a=la;a<=ha;a++){int q=e-a,p=t-n*a;
    int lo=L[4]-a*q-w,hi=B.M[3][t]-a*q-w;
    if(!bound(lo,hi,n,a*p+u,L[5],U[5])||!bound(lo,hi,q,c+a*w,L[6],U[6])||!bound(lo,hi,p,n*c+a*u,L[7],U[7])||!bound(lo,hi,w,c*q,L[8],U[8])||!bound(lo,hi,u,c*p,L[9],U[9]))continue;
    for(int b=lo;b<=hi;b++){int e2=b+a*q+w,o2=n*b+a*p+u;if(!B.ok({1,n,e,t,e2,o2,c+b*q+a*w,n*c+b*p+a*u,c*q+b*w,c*p+b*u,c*w,c*u}))continue;++cnt3;cout<<"D3 "<<a<<" "<<b<<" "<<c<<" "<<e<<" "<<t<<" "<<e2<<"\n";}}
  }
 }
 cerr<<"degree3="<<cnt3<<endl;
 // Degree two: quotient 1+q*y+w*y^2+v*y^3 and n+p*y+u*y^2+s*y^3.
 for(int b=1;b<=U[11];b++)for(int s=1;b*s<=U[11];s++)for(int v=1;b*v<=U[10];v++)if(B.pair(10,b*v,b*s)){
  for(int a=1;;a++){
   if(a>U[3]/(2*n)&&n*b+a*(U[3]-n*a)+fl(U[9]-a*s,b)<L[5])break;
   if(a*a<=4*b)continue;int disc=a*a-4*b;if(int(sqrt(disc))*int(sqrt(disc))==disc)continue;
   for(int e=L[2];e<=U[2];e++){int q=e-a;
    int lo=L[4]-b-a*q,hi=U[4]-b-a*q;if(!bound(lo,hi,a,b*q+v,L[6],U[6])||!bound(lo,hi,b,a*v,L[8],U[8]))continue;
    for(int w=lo;w<=hi;w++){int e2=b+a*q+w,e3=b*q+a*w+v,e4=b*w+a*v,e5=b*v;if(!B.skip(2,e,e2)||!B.skip(4,e2,e3)||!B.skip(6,e3,e4)||!B.skip(8,e4,e5))continue;
     for(int t=max(L[3],B.A[3][e2]);t<=B.M[2][e];t++){if(!B.tri(e,t))continue;int p=t-n*a;
      int lu=B.A[5][e3]-n*b-a*p,hu=B.M[4][e2]-n*b-a*p;
      if(!bound(lu,hu,a,b*p+s,B.A[7][e4],B.M[6][e3])||!bound(lu,hu,b,a*s,B.A[9][e5],B.M[8][e4]))continue;
      for(int u=lu;u<=hu;u++){int o2=n*b+a*p+u,o3=b*p+a*u+s,o4=b*u+a*s;if(!B.ok({1,n,e,t,e2,o2,e3,o3,e4,o4,e5,b*s}))continue;++cnt2;cout<<"D2 "<<a<<" "<<b<<" "<<e<<" "<<t<<" "<<e2<<"\n";}}
    }
   }
  }
 }
 cerr<<"degree2="<<cnt2<<endl;
}
