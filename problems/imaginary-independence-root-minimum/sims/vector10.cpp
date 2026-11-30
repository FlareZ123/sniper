#include <bits/stdc++.h>
using namespace std;using ll=long long;using I=__int128_t;
ll C[40][40];I pw(ll a,int b){I x=1;while(b--)x*=a;return x;}
struct Test{int n,r=10;vector<int>L,U;vector<vector<int>>M,A;
 Test(int n):n(n),L(11),U(11),M(11),A(11){for(int k=0;k<=10;k++){L[k]=C[10][k];U[k]=C[10][k]*pw(n,k)/pw(10,k);}L[1]=n;U[2]=min(U[2],int(C[n][2]-(n-1)));
  // Zykov/Turan bounds on every clique count.
  int t[11]={1};for(int i=0;i<10;i++){int p=n/10+(i<n%10);for(int k=i+1;k>0;k--)t[k]+=p*t[k-1];}for(int k=0;k<=10;k++)U[k]=min(U[k],t[k]);
  for(int k=1;k<10;k++){M[k].resize(U[k]+1,-1);A[k].resize(U[k+1]+1,U[k]+1);int b=L[k+1]-1;for(int a=L[k];a<=U[k];a++){while(b+1<=U[k+1]&&pw(b+1,k)*pw(C[r][k],k+1)<=pw(a,k+1)*pw(C[r][k+1],k)&&(k+1)*(b+1)<=(n-k)*a)++b;M[k][a]=b;}for(int b=L[k+1];b<=U[k+1];b++)A[k][b]=lower_bound(M[k].begin()+L[k],M[k].end(),b)-M[k].begin();}}
 bool in(int k,int a){return L[k]<=a&&a<=U[k];}bool pair(int k,int a,int b){return in(k,a)&&in(k+1,b)&&b<=M[k][a];}bool skip(int k,int a,int b){return in(k,a)&&in(k+2,b)&&M[k][a]>=A[k+1][b];}
 bool tri(int e,int t){if(3*n*t<e*(4*e-n*n))return false;int m=n-r,s=max(0,e-int(C[r][2]+C[m][2])),a=s/m,b=s%m;return t>=C[r][3]+(m-b)*C[a][2]+b*C[a+1][2];}
 bool ok(initializer_list<int> in){auto p=in.begin();if(!tri(p[2],p[3]))return false;for(int k=1;k<10;k++)if(!pair(k,p[k],p[k+1]))return false;return true;}
};
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):14;for(int i=0;i<40;i++){C[i][0]=C[i][i]=1;for(int k=1;k<i;k++)C[i][k]=C[i-1][k-1]+C[i-1][k];}Test B(n);auto L=B.L,U=B.U;for(int i=0;i<=10;i++)cerr<<L[i]<<":"<<U[i]<<" ";cerr<<endl;

 // Degree four, quotient 1+nx+qx^2: all factor coefficients positive.
 long long c4cnt=0,c3cnt=0,c2cnt=0;
 for(int d=1;d<=U[10];d++)for(int q=1;d*q<=U[10];q++){
  if(!B.pair(9,n*d,d*q))continue;
  for(int c=1;n*c<=U[7];c++){int c8=d+c*q,c7=n*c;if(!B.pair(7,c7,c8)||!B.pair(8,c8,n*d))continue;
   for(int b=1;n*b<=U[5];b++){int c6=c+b*q,c5=n*b;if(!B.pair(5,c5,c6)||!B.pair(6,c6,c7))continue;
    for(int a=1;n*a<=U[3];a++){int e=a+q,t=n*a,c4=b+a*q;if(!B.ok({1,n,e,t,c4,c5,c6,c7,c8,n*d,d*q}))continue;++c4cnt;cout<<"D4 "<<a<<" "<<b<<" "<<c<<" "<<d<<" "<<q<<"\n";}}}}
 cerr<<"degree4="<<c4cnt<<endl;
 // Degree three, quotient 1+nx+qx^2+px^3+wx^4; c>0,w,p>0.
 // a from c3=n*a+p, b from c7=n*c+b*p. Both may be negative.
 for(int c=1;c<=U[10];c++)for(int w=1;c*w<=U[10];w++)for(int p=1;c*p<=U[9];p++)if(B.pair(9,c*p,c*w)){
  for(int t=L[3]+((p-L[3])%n+n)%n;t<=U[3];t+=n){int a=(t-p)/n;
   for(int e=L[2];e<=U[2];e++){if(!B.pair(2,e,t)||!B.tri(e,t))continue;int q=e-a;
    // b from possible c7 and divisibility. bound using c5=n*b+a*p and c8=c*q+b*w.
    for(int c7=L[7]+((n*c-L[7])%p+p)%p;c7<=U[7];c7+=p){int b=(c7-n*c)/p,c8=c*q+b*w;if(!B.pair(7,c7,c8)||!B.pair(8,c8,c*p))continue;
     int c4=b+a*q+w,c5=n*b+a*p,c6=c+b*q+a*w;
     if(!B.ok({1,n,e,t,c4,c5,c6,c7,c8,c*p,c*w}))continue;++c3cnt;cout<<"D3 "<<a<<" "<<b<<" "<<c<<" "<<q<<" "<<p<<" "<<w<<"\n";}
   }
  }
 }
 cerr<<"degree3="<<c3cnt<<endl;
 // Degree two, quotient 1+nx+qx^2+px^3+wx^4+ux^5+vx^6. a,b>0,u,v>0.
 for(int b=1;b<=U[10];b++)for(int v=1;b*v<=U[10];v++)for(int u=1;b*u<=U[9];u++)if(B.pair(9,b*u,b*v)){
  for(int a=1;;a++)if(a*a>4*b){if(u+a*(U[3]-n*a)+b*n<L[5]){if(2*n*a>U[3])break;continue;}
   for(int t=L[3];t<=U[3];t++){int p=t-n*a,c5=u+a*p+b*n,c7=a*u+b*p;if(!B.skip(3,t,c5)||!B.skip(5,c5,c7)||!B.skip(7,c7,b*u))continue;
    for(int e=L[2];e<=U[2];e++){if(!B.pair(2,e,t)||!B.tri(e,t))continue;int q=e-a;
     // w from c8=a*v+b*w, arbitrary integer including negative.
     int lo=max(L[8],B.A[8][b*u]),hi=B.M[7][c7];
     for(int c8=lo+((a*v-lo)%b+b)%b;c8<=hi;c8+=b){int w=(c8-a*v)/b,c4=w+a*q+b,c6=v+a*w+b*q;
      if(!B.ok({1,n,e,t,c4,c5,c6,c7,c8,b*u,b*v}))continue;++c2cnt;cout<<"D2 "<<a<<" "<<b<<" "<<q<<" "<<p<<" "<<w<<" "<<u<<" "<<v<<"\n";}
    }
   }
  }
 }
 cerr<<"degree2="<<c2cnt<<endl;
}
