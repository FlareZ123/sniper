// Direct two-budget strip DP, independent of the periodic proof.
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
int deficit(int k,int q){
 int D=2*k*k*k+q*(q+1);
 if(q%2==0)return D;
 int y=(q+1)/2,J=0;
 while((J+1)*(J+2)<=k-y)J++;
 int a=k-y-J*(J+1),A=2*(k-q)*y-a*(2*k-a),t=max(0,min(y-1,A));
 if(A>=y){
  int j=0;
  while(j<=J){a=k-y-j*(j+1);if(a*(2*k-a)<=2*(k-q)*y-y)break;j++;}
  if(j<=q*(J-j))t=y;
 }
 return D+t;
}
int main(){
 int count=0;
 for(int k=2;k<=11;k++)for(int q=0;q<k;q++){
  int m=2*k*k+q,n=m+1,D=deficit(k,q),s=m*n-D;
  int p0=pack(m,n,s),p1=pack(m,n,s+1);
  if(p0>D||p1<D){cerr<<"FAIL "<<k<<" "<<q<<" "<<D<<" "<<p0<<" "<<p1<<endl;return 1;}
  count++;
 }
 cout<<count<<" cases, both thresholds passed\n";
}
