#include <bits/stdc++.h>
using namespace std; using ll=long long; using I=__int128_t;
ll C[40][40]; I pw(ll a,int b){I x=1;while(b--)x*=a;return x;}
struct Test {
 int n,r;vector<int>L,U;vector<vector<int>> M,A;long long tests=0;
 Test(int n,int r):n(n),r(r),L(r+1),U(r+1),M(r+1),A(r+1){
  for(int k=0;k<=r;k++){L[k]=C[r][k];U[k]=C[r][k]*pw(n,k)/pw(r,k);}L[1]=n;U[2]=min(U[2],int(C[n][2]-(n-1))); // n=13 minimal graphs connected
  for(int k=1;k<r;k++){
   M[k].resize(U[k]+1,-1);A[k].resize(U[k+1]+1,U[k]+1);
   int b=L[k+1]-1;
   for(int a=L[k];a<=U[k];a++){
    while(b+1<=U[k+1]&&pw(b+1,k)*pw(C[r][k],k+1)<=pw(a,k+1)*pw(C[r][k+1],k)&&(k+1)*(b+1)<=(n-k)*a)++b;
    M[k][a]=b;
   }
   for(int b=L[k+1];b<=U[k+1];b++)A[k][b]=lower_bound(M[k].begin()+L[k],M[k].end(),b)-M[k].begin();
  }
 }
 bool pair(int k,int a,int b)const{return a>=L[k]&&a<=U[k]&&b>=L[k+1]&&b<=M[k][a];}
 bool tri(int e,int t)const{if(3*n*t<e*(4*e-n*n))return false;int m=n-r,s=max(0,e-int(C[r][2]+C[m][2])),a=s/m,b=s%m;return t>=C[r][3]+(m-b)*C[a][2]+b*C[a+1][2];}
 bool ok(initializer_list<int> in){++tests;auto p=in.begin();if(!tri(p[2],p[3]))return false;for(int k=1;k<r;k++)if(!pair(k,p[k],p[k+1]))return false;return true;}
};
int main(int argc,char **argv){int n=argc>1?atoi(argv[1]):13;for(int n=0;n<40;n++){C[n][0]=C[n][n]=1;for(int k=1;k<n;k++)C[n][k]=C[n-1][k-1]+C[n-1][k];}for(int r=4;r<=8;r++){
 Test t(n,r);auto L=t.L,U=t.U;long long rat=0,quad=0,cubic=0;set<vector<int>> results;
 auto print=[&](int degree,int h,int b,initializer_list<int> p){cout<<r<<" "<<degree<<" "<<h<<" "<<b;for(int x:p)cout<<" "<<x;cout<<"\n";results.insert(vector<int>(p));};
 for(int e=L[2];e<=U[2];e++)for(int c3=L[3];c3<=t.M[2][e];c3++)if(t.tri(e,c3))for(int h=1;h<=max(1,c3/n);h++){
  if(r==4){if(c3==n*h&&t.ok({1,n,e,c3,h*(e-h)})){++rat;print(1,h,0,{1,n,e,c3,h*(e-h)});}continue;}
  if(r==5){if(t.ok({1,n,e,c3,h*(e-h),h*(c3-n*h)})){++rat;print(1,h,0,{1,n,e,c3,h*(e-h),h*(c3-n*h)});}continue;}
  if(r==6){int c5=h*(c3-n*h);if(c5<L[5]||c5>U[5])continue;for(int c6=(L[6]+h-1)/h*h;c6<=U[6];c6+=h){int c4=h*e-h*h+c6/h;if(t.ok({1,n,e,c3,c4,c5,c6})){++rat;print(1,h,0,{1,n,e,c3,c4,c5,c6});}}continue;}
  for(int c7=(L[7]+h-1)/h*h;c7<=U[7];c7+=h){int c5=h*c3-h*h*n+c7/h;if(c5<L[5]||c5>U[5]||!t.pair(5,c5,L[6]))continue;
   if(r==7){for(int c6=(L[6]+h-1)/h*h;c6<=U[6];c6+=h){int c4=h*e-h*h+c6/h;if(t.ok({1,n,e,c3,c4,c5,c6,c7})){++rat;print(1,h,0,{1,n,e,c3,c4,c5,c6,c7});}}}
   else {int lo6=t.A[6][c7],hi6=t.M[5][c5],lo4=t.A[4][c5],hi4=t.M[3][c3];if(lo6>hi6||lo4>hi4)continue;for(int c4=lo4;c4<=hi4;c4++)for(int c8=(L[8]+h-1)/h*h;c8<=t.M[7][c7];c8+=h){int c6=h*c4-h*h*e+h*h*h+c8/h;if(c6<lo6||c6>hi6)continue;if(t.ok({1,n,e,c3,c4,c5,c6,c7,c8})){++rat;print(1,h,0,{1,n,e,c3,c4,c5,c6,c7,c8});}}}
  }
 }
 if(r>=6)for(int a=1;a<=U[3]/n;a++)for(int b=1;b<=(r==6?U[5]/n:U[7]);b++)if(a*a>4*b){
  if(r==6){for(int q=1;b*q<=U[6];q++)if(t.ok({1,n,a+q,n*a,b+a*q,n*b,b*q})){++quad;print(2,a,b,{1,n,a+q,n*a,b+a*q,n*b,b*q});}continue;}
  for(int p=1;p*b<=U[7]&&n*a+p<=U[3];p++)for(int e=L[2];e<=U[2];e++){int q=e-a,c3=n*a+p,c5=n*b+a*p,c7=b*p;if(!t.pair(2,e,c3)||!t.tri(e,c3))continue;
   if(r==7){int c4=b+a*q,c6=b*q;if(t.ok({1,n,e,c3,c4,c5,c6,c7})){++quad;print(2,a,b,{1,n,e,c3,c4,c5,c6,c7});}}
   else for(int w=1;b*w<=U[8];w++){int c4=b+a*q+w,c6=b*q+a*w,c8=b*w;if(t.ok({1,n,e,c3,c4,c5,c6,c7,c8})){++quad;print(2,a,b,{1,n,e,c3,c4,c5,c6,c7,c8});}}
  }
 }
 if(r==8)for(int a=1;n*a<=U[3];a++)for(int b=1;n*b<=U[5];b++)for(int c=1;n*c<=U[7];c++)for(int q=1;c*q<=U[8];q++){if(t.ok({1,n,a+q,n*a,b+a*q,n*b,c+b*q,n*c,c*q})){++cubic;print(3,a,b,{1,n,a+q,n*a,b+a*q,n*b,c+b*q,n*c,c*q});}}
 cerr<<"TOTAL "<<n<<" "<<r<<" "<<rat<<" "<<quad<<" "<<cubic<<" vectors="<<results.size()<<" tests="<<t.tests<<endl;
 }}
