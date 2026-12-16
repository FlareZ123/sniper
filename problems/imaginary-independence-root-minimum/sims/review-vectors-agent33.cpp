#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <map>
#include <vector>
using namespace std;
using I=__int128_t;
long long C(int n,int k){if(k<0||k>n||n<0)return 0;long long a=1;for(int j=1;j<=k;j++)a=a*(n+1-j)/j;return a;}
I powi(I a,int b){I r=1;while(b--)r*=a;return r;}
struct Bound {
 int n,r; vector<int>L,U; vector<vector<int>> next,prev;
 Bound(int n,int r):n(n),r(r),L(r+1),U(r+1),next(r+1),prev(r+1){
  L[0]=U[0]=1;L[1]=U[1]=n;
  for(int j=2;j<=r;j++){L[j]=C(r,j);U[j]=powi(n,j)*C(r,j)/powi(r,j);}
  if(n==13)U[2]=min(U[2],66); // order-13 root graph is connected by order-12 exclusion
  for(int j=1;j<r;j++){
   next[j].resize(U[j]+1);prev[j+1].assign(U[j+1]+1,U[j]+1);
   int b=0;for(int a=0;a<=U[j];a++){
    while(b<U[j+1] && (j+1LL)*(b+1)<=(n-j)*a && powi(b+1,j)*powi(C(r,j),j+1)<=powi(a,j+1)*powi(C(r,j+1),j))b++;
    next[j][a]=b;
   }
   int a=0;for(int b=0;b<=U[j+1];b++){while(a<=U[j]&&next[j][a]<b)a++;prev[j+1][b]=a;}
  }
 }
 bool triangle(int e,int t)const{
  if(3LL*n*t<1LL*e*(4*e-n*n))return false;
  int m=n-r,s=max(0,e-int(C(r,2)+C(m,2))),a=s/m,b=s%m;
  return t>=C(r,3)+(m-b)*C(a,2)+b*C(a+1,2);
 }
 bool test(const vector<int>&c)const{
  if(c.size()!=size_t(r+1)||c[0]!=1||c[1]!=n)return false;
  for(int j=2;j<=r;j++)if(c[j]<L[j]||c[j]>U[j]||c[j]>next[j-1][c[j-1]])return false;
  return triangle(c[2],c[3]);
 }
 bool good(int j,int c)const{return j<=r&&L[j]<=c&&c<=U[j];}
 bool pair(int j,int a,int b)const{return good(j,a)&&good(j+1,b)&&b<=next[j][a];}
};
// Enumerate all coefficient vectors divisible by a specified even polynomial F(x).
// Variables are quotient coefficients. For degree 1 we exploit two independent
// parity chains, enumerating the terminal odd and even quotient coefficients
// before the middle even coefficient. All interval comparisons use exact integers.
using V=vector<int>;
struct Result {set<V> vec;long long tested=0;map<int,set<V>> factors;set<V> allf;};
void accept(const Bound&B,const V&f,const V&q,Result&R){
 V c(B.r+1);for(int i=0;i<int(f.size());i++)for(int j=0;j<int(q.size());j++)c[2*i+j]+=f[i]*q[j];
 R.tested++;if(B.test(c)){R.vec.insert(c);R.factors[f.size()-1].insert(c);R.allf.insert(f);}
}
void degree1(const Bound&B,Result&R){
 int r=B.r,n=B.n;
 // h>0, h<=t/n for r<=8 and n<=13: c7 <= c5*C(n-5,2)/21 <= 4c5/3.
 // For n=13 and h=1 this last tail need not be nonnegative; use a universally
 // valid bound on h from the leading coefficient c_r=h*q_(r-2), plus c3.
 // For n=12, or h>=2, the tail is nonnegative. For n=13 h=1 is always included.
 for(int h=1;h<=min(B.U[3]/n,B.U[r]);h++)for(int e=B.L[2];e<=B.U[2];e++){
  if(!B.pair(1,n,e))continue;
  int q2=e-h;
  if(r==4){accept(B,{1,h},{1,n,q2},R);continue;}
  for(int t=max(B.L[3],n*h);t<=B.next[2][e];t++){
   // n=13,h=1 has possible t<n only if c7>c5. Here c3>=C(r,3)>=20 for r>=6;
   // for r<=5 the tail is nonnegative. Thus the bound t>=nh remains valid.
   if(!B.triangle(e,t))continue;
   int q3=t-n*h;
   if(r==5){accept(B,{1,h},{1,n,q2,q3},R);continue;}
   for(int end_even=1;end_even<=B.U[r-(r%2)]/h;end_even++){
    if(r==6){accept(B,{1,h},{1,n,q2,q3,end_even},R);continue;}
    for(int q5=1;q5<=B.U[7]/h;q5++){
     int c5=q5+h*q3,c7=h*q5;
     if(!B.good(5,c5)||!B.good(7,c7))continue;
     if(r==7){accept(B,{1,h},{1,n,q2,q3,end_even,q5},R);continue;}
     int q6=end_even,c8=h*q6;
     if(!B.pair(7,c7,c8))continue;
     // c4=q4+h*q2, c6=q6+h*q4.
     // Bounds from neighboring fixed odd coefficients and endpoints.
     int low4=max(B.L[4],B.prev[5][c5]), high4=min(B.U[4],B.next[3][t]);
     int low6=max(B.L[6],B.prev[7][c7]), high6=min(B.U[6],B.next[5][c5]);
     if(low4>high4||low6>high6)continue;
     // Exact range; division only after subtracting q6, signed ceil handled.
     auto ceildiv=[&](int a){return a>=0?(a+h-1)/h:a/h;};
     auto floordiv=[&](int a){return a>=0?a/h:(a-h+1)/h;};
     int lo=max(low4-h*q2,ceildiv(low6-q6)), hi=min(high4-h*q2,floordiv(high6-q6));
     for(int q4=lo;q4<=hi;q4++)accept(B,{1,h},{1,n,q2,q3,q4,q5,q6},R);
    }
   }
  }
 }
}
void degree2(const Bound&B,Result&R){
 int n=B.n,r=B.r;if(r<6)return;
 for(int a=1;a<=B.U[3]/n;a++)for(int b=1;b<=min((a*a-1)/4,B.U[r]);b++){
  // Positive roots in y excluded by positivity of I at positive x.
  // Ignore irreducibility (a superset), retaining distinct real negative roots.
  for(int e=B.L[2];e<=B.U[2];e++){
   int q=e-a;if(r==6){accept(B,{1,a,b},{1,n,q},R);continue;}
   for(int p=1;p<=min(B.U[7]/b,B.U[3]-n*a);p++){
    if(!B.pair(2,e,n*a+p)||!B.triangle(e,n*a+p))continue;
    if(r==7){accept(B,{1,a,b},{1,n,q,p},R);continue;}
    for(int w=1;w<=B.U[8]/b;w++)accept(B,{1,a,b},{1,n,q,p,w},R);
   }
  }
 }
}
void degree3(const Bound&B,Result&R){
 int n=B.n,r=B.r;if(r<8)return;
 for(int a=1;a<=B.U[3]/n;a++)for(int b=1;b<=B.U[5]/n;b++)for(int c=1;c<=B.U[7]/n;c++){
  for(int q=1;q<=B.U[8]/c;q++)accept(B,{1,a,b,c},{1,n,q},R);
 }
}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):12;assert(n==12||n==13);for(int r=4;r<=8;r++){
 Bound B(n,r);Result R;degree1(B,R);degree2(B,R);degree3(B,R);
 cout<<"n="<<n<<" r="<<r<<" checked="<<R.tested<<" survivors="<<R.vec.size()<<" degree counts:";for(int d=1;d<=3;d++)cout<<" "<<R.factors[d].size();cout<<"\n";
 if(n==12)assert(R.vec.empty());
 if(n==13)for(auto f:R.allf)assert((f==V{1,1}));
 for(auto&c:R.vec){for(int x:c)cout<<x<<",";cout<<"\n";}
 }}
