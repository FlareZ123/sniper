#include <bits/stdc++.h>
using namespace std;using ll=long long;using I=__int128_t;
ll C[40][40];I pw(ll a,int b){I x=1;while(b--)x*=a;return x;}
struct Test{int n,r=9;vector<int>L,U;vector<vector<int>>M,A;
 Test(int n):n(n),L(10),U(10),M(10),A(10){for(int k=0;k<=9;k++){L[k]=C[9][k];U[k]=C[9][k]*pw(n,k)/pw(9,k);}L[1]=n;U[2]=min(U[2],int(C[n][2]-(n-1)));
  // Zykov/Turan bounds on every clique count.
  int t[10]={1};for(int i=0;i<9;i++){int p=n/9+(i<n%9);for(int k=i+1;k>0;k--)t[k]+=p*t[k-1];}for(int k=0;k<=9;k++)U[k]=min(U[k],t[k]);
  for(int k=1;k<9;k++){M[k].resize(U[k]+1,-1);A[k].resize(U[k+1]+1,U[k]+1);int b=L[k+1]-1;for(int a=L[k];a<=U[k];a++){while(b+1<=U[k+1]&&pw(b+1,k)*pw(C[r][k],k+1)<=pw(a,k+1)*pw(C[r][k+1],k)&&(k+1)*(b+1)<=(n-k)*a)++b;M[k][a]=b;}for(int b=L[k+1];b<=U[k+1];b++)A[k][b]=lower_bound(M[k].begin()+L[k],M[k].end(),b)-M[k].begin();}}
 bool in(int k,int a){return L[k]<=a&&a<=U[k];}bool pair(int k,int a,int b){return in(k,a)&&in(k+1,b)&&b<=M[k][a];}bool skip(int k,int a,int b){return in(k,a)&&in(k+2,b)&&M[k][a]>=A[k+1][b];}
 bool tri(int e,int t){if(3*n*t<e*(4*e-n*n))return false;int m=n-r,s=max(0,e-int(C[r][2]+C[m][2])),a=s/m,b=s%m;return t>=C[r][3]+(m-b)*C[a][2]+b*C[a+1][2];}
 bool ok(initializer_list<int> in){auto p=in.begin();if(!tri(p[2],p[3]))return false;for(int k=1;k<9;k++)if(!pair(k,p[k],p[k+1]))return false;return true;}
};
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):14;for(int i=0;i<40;i++){C[i][0]=C[i][i]=1;for(int k=1;k<i;k++)C[i][k]=C[i-1][k-1]+C[i-1][k];}Test B(n);auto L=B.L,U=B.U;for(int i=0;i<=9;i++)cerr<<L[i]<<":"<<U[i]<<" ";cerr<<endl;
 for(int h=2;h<=max((n-5)*(n-6)/42+1,U[3]/n);h++){
  if(int(sqrt(h))*int(sqrt(h))==h)continue;
  vector<array<int,3>> odd[1000];long long no=0,ne=0,match=0;set<array<int,3>> etq;
  for(int t=L[3];t<=U[3];t++)for(int c9=h;c9<=U[9];c9+=h)for(int c7=(L[7]+h-1-c9/h%h)/h*h+c9/h%h;c7<=U[7];c7+=h){if(!B.skip(7,c7,c9))continue;int c5=h*t-h*h*n+(c7-c9/h)/h;if(!B.skip(3,t,c5)||!B.skip(5,c5,c7))continue;odd[t].push_back({c5,c7,c9});no++;}
  for(int e=L[2];e<=U[2];e++)for(int c8=(L[8]+h-1)/h*h;c8<=U[8];c8+=h)for(int c6=(L[6]+h-1-c8/h%h)/h*h+c8/h%h;c6<=U[6];c6+=h){if(!B.skip(6,c6,c8))continue;int q=h*e-h*h+(c6-c8/h)/h;if(!B.skip(2,e,q)||!B.skip(4,q,c6))continue;++ne;
   int lt=max(L[3],B.A[3][q]),ht=B.M[2][e];for(int t=lt;t<=ht;t++){if(!B.tri(e,t))continue;if(etq.count({e,t,q}))continue;for(auto [c5,c7,c9]:odd[t])if(B.pair(4,q,c5)&&B.pair(5,c5,c6)&&B.pair(6,c6,c7)&&B.pair(7,c7,c8)&&B.pair(8,c8,c9)){++match;etq.insert({e,t,q});cout<<"R 9 "<<h<<" "<<e<<" "<<t<<" "<<q<<" "<<c5<<" "<<c6<<" "<<c7<<" "<<c8<<" "<<c9<<"\n";break;}}
  }
  if(no&&ne)cerr<<"h="<<h<<" odd="<<no<<" even="<<ne<<" etq="<<match<<endl;
 }
 // degree 3 factor; for n=14, c<=U9 < L3,L6, hence a,b>0.
 long long cub=0,quad=0; if(U[9]>=L[3]||U[9]>=L[6])cerr<<"warning cubic positivity not justified for n="<<n<<endl;
 for(int c=1;c<=U[9];c++)for(int p=1;c*p<=U[9];p++)for(int a=1;n*a+p<=U[3];a++)for(int b=1;n*b+a*p<=U[5];b++)for(int e=max(L[2],a+1);e<=U[2];e++){int q=e-a;if(!B.ok({1,n,e,n*a+p,b+a*q,n*b+a*p,c+b*q,n*c+b*p,c*q,c*p}))continue;++cub;cout<<"C 9 "<<a<<" "<<b<<" "<<c<<" "<<e<<" "<<n*a+p<<" "<<b+a*q<<" "<<n*b+a*p<<" "<<c+b*q<<" "<<n*c+b*p<<" "<<c*q<<" "<<c*p<<"\n";}
 cerr<<"cubic="<<cub<<endl;
 // degree 2 f = 1+a*y+b*y^2, a,b positive, discriminant positive. quotient degree 5.
 // coeffs q2,q3,q4,q5; q5>0,q4>0 via c9=b*q5, c8=b*q4; q3=(c7-a*q5)/b; q2=e-a.
 for(int b=1;b<=U[9];b++)for(int p=1;b*p<=U[9];p++)for(int w=1;b*w<=U[8];w++)if(B.pair(8,b*w,b*p)){
  // a^2>4b. c6 = a*w+b*q2; q2=e-a, so c6=b*e+(w-b)*a. c7=a*p+b*q3.
  // c5=p+a*q3+b*n, c3=n*a+q3. q3 may negative, but c7>=L7 => q3 >= ceil((L7-a*p)/b).
  for(int a=1;;a++)if(a*a>4*b){
   // c3=n*a+q3 and c7=a*p+b*q3 -> c7=b*c3+(p-b*n)*a.
   int lo=L[3],hi=U[3];int k=p-b*n;
   // coarse a bound from c5 positivity or c3/c7 (case k=0 possible)
   // c5 = p+a*(c3-n*a)+b*n; enforce range -> a not huge.
   if(p+a*(U[3]-n*a)+b*n<L[5]){if(2*n*a>U[3])break;continue;}
   for(int t=lo;t<=hi;t++){int q3=t-n*a,c5=p+a*q3+b*n,c7=a*p+b*q3;if(!B.skip(3,t,c5)||!B.skip(5,c5,c7)||!B.pair(7,c7,b*w))continue;
    for(int e=L[2];e<=U[2];e++){if(!B.pair(2,e,t)||!B.tri(e,t))continue;int q=e-a,c4=w+a*q+b,c6=a*w+b*q;if(!B.ok({1,n,e,t,c4,c5,c6,c7,b*w,b*p}))continue;++quad;cout<<"Q 9 "<<a<<" "<<b<<" "<<e<<" "<<t<<" "<<c4<<" "<<c5<<" "<<c6<<" "<<c7<<" "<<b*w<<" "<<b*p<<"\n";}
   }
  }
 }
 cerr<<"quadratic="<<quad<<endl;
}
