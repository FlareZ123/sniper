// Independent direct strip DP for odd-centered anchor family.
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
void check(int m,int n,int D){int s=m*n-D,p0=pack(m,n,s),p1=pack(m,n,s+1);
 if(p0>D||p1<D){cerr<<"FAIL "<<m<<" "<<n<<" "<<D<<" "<<p0<<" "<<p1<<endl;exit(1);}}
int main(){
 int count=0;
 for(int k=3;k<=11;k++){
  int b=k*k,J=0;while((J+1)*(J+2)<=k)J++;
  int A=b+J*J*(J+1)*(J+1),D0=2*k*b;
  for(int h=0;h<=2*k;h++){
   int D=h<k?D0-max(0,h-J):h==k?D0-k:D0-2*k+(h*(h+1)-2*k+1<=A);
   check(2*b-h,2*b+h+1,D);count++;
  }
 }
 int small[]={16,16,14,12,13};
 for(int h=0;h<=4;h++)check(8-h,9+h,small[h]);
 cout<<count<<" cases, both thresholds passed; five small cases passed\n";
}
