// Independent direct two-budget strip DP for adjacent Bands II-IV.
#include <bits/stdc++.h>
using namespace std;
struct T{int a,b,e;};
int pack(int m,int n,int s){
 vector<T>v;
 for(int a=1;a<m;a++)for(int b=a;b<m;b++){
  int lo=(a-1)*b+1,hi=min(a*b,m-2);
  if(a==1)lo=hi=b;
  if(lo>hi||hi>m-2)continue;
  int best=0;
  for(int e=lo;e<=hi;e++){
   int q=e/b,p=e%b,F=q*b*b+p*p+b*q*q+2*q*p+p;
   if((m+n)*e-F<s)best=e;else break;
  }
  if(best){v.push_back({a,b,best});if(a!=b)v.push_back({b,a,best});}
 }
 int w=n+1;vector<int>d((m+1)*w);
 for(int i=1;i<=m;i++)for(int j=1;j<=n;j++){
  int z=i*w+j;d[z]=max(d[z-1],d[z-w]);
  for(auto t:v)if(t.a<=i&&t.b<=j)d[z]=max(d[z],d[z-t.a*w-t.b]+t.e);
 }
 return d.back();
}
void check(int m,int D){int n=m+1,s=m*n-D;int p0=pack(m,n,s),p1=pack(m,n,s+1);
 if(p0>D||p1<D){cerr<<"FAIL "<<m<<" "<<D<<" "<<p0<<" "<<p1<<endl;exit(1);}}
int main(){
 int count=0;
 for(int k=2;k<=11;k++){
  for(int q=0;q<k;q++){
   int a=k,b=a*a,P=2*a+1,w=a+q,t=w/2,m=2*b+w,D=P*b+(2*q+1)*t;
   if(w%2){int c=a-t-1,j=0;while((j+1)*(j+2)<=c)j++;int u=c-j*(j+1);D+=max(0,t+1-q*q-u*(2*a-u));}
   check(m,D);count++;
  }
  for(int q=0;q<=k;q++){
   int b=k*(k+1),P=2*k+1,m=2*b+q,D=P*b+q*q;
   if(q%2){int y=(q+1)/2,c=k+1-y,j=sqrt(c),u=c-j*j;D+=max(0,min(q,(P-2*q)*y+q-u*(P-u)));}
   check(m,D);count++;
  }
  for(int q=0;q<=k;q++){
   int a=k+1,b=a*(a-1),P=2*a,w=a+q,t=w/2,m=2*b+w,D=P*b+(2*q+1)*t;
   if(w%2){int c=a-t-1,j=sqrt(c),u=c-j*j,A=a-q*q-u*(2*a-1-u),g=max(0,A);if(q==0&&A==a&&j>=3)g--;D+=g;}
   check(m,D);count++;
  }
 }
 for(int m=4;m<=7;m++)check(m,2*m-2);
 cout<<count<<" cases, both thresholds passed; small m=4..7 passed\n";
}
