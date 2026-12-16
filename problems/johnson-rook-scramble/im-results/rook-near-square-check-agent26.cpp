// Exact independent rectangular strip DP.
#include <bits/stdc++.h>
using namespace std;
struct T{int a,b,e;};
vector<T> types(int m,int n,int r){
 vector<T>v;for(int a=1;a<m;a++)for(int b=a;b<m;b++){
  int lo=(a-1)*b+1,hi=min(a*b,m-2);if(a==1)lo=b,hi=b;
  if(lo>hi||hi>m-2)continue;int emax=0;
  for(int e=lo;e<=hi;e++){
   int q=e/b,p=e%b,F=q*b*b+p*p+b*q*q+2*q*p+p;
   if((m+n)*e-F<r)emax=e;else break;
  }
  if(emax){v.push_back({a,b,emax});if(a!=b)v.push_back({b,a,emax});}
 }return v;
}
int pack(int m,int n,int r){
 auto v=types(m,n,r);int w=n+1;vector<int>d((m+1)*w);
 for(int i=1;i<=m;i++)for(int j=1;j<=n;j++){
  int z=i*w+j;d[z]=max(d[z-1],d[z-w]);
  for(auto t:v)if(t.a<=i&&t.b<=j)d[z]=max(d[z],d[z-t.a*w-t.b]+t.e);
 }return d.back();
}
int deficit(int m,int n){
 int l=m+n-2,h=(m-1)*n;
 while(l<h){int r=(l+h+1)/2;if(r+pack(m,n,r)<=m*n)l=r;else h=r-1;}
 return m*n-l;
}
int squareD(int m){
 int k=1;while(2*(k+1)*(k+1)<=m)++k;
 int r=m-2*k*k,L=2*k+1,b=k*(k+1);
 if(r<=k)return 2*k*k*k+r*r;
 if(r<=2*k){int q=r-k,t=(k+q)/2;return L*k*k+2*q*t;}
 if(r<=3*k+1){int q=r-2*k,t=q/2;return L*b+max(q*(q-1),(2*q-1)*t);}
 int q=r-3*k-1,t=(k+1+q)/2;
 return max((L+1)*b+2*q*t,L*(b+t)+q*q);
}
int main(int argc,char**argv){
 int maxm=argc>1?atoi(argv[1]):110,maxk=argc>2?atoi(argv[2]):9;
 int small[]={4,5,6,9,11};
 for(int m=2;m<=6;m++)assert(deficit(m,m+2)==small[m-2]);
 for(int m=7;m<=maxm;m++){
  int M=m+1,k=1;while(2*(k+1)*(k+1)<=M)++k;
  int q=M-2*k*k,D=squareD(M)-(q<=k&&(q==0||q%2));
  assert(deficit(m,m+2)==D);
 }
 int cnt=0;for(int k=3;k<=maxk;k++)for(int d=1;d<=2*k;d++){
  int M=2*k*k;assert(deficit(M-d,M+d)==2*k*k*k-min(d*d,2*k));cnt++;
 }
 cout<<"Small centers: 5; gap-two comparisons: "<<maxm-6<<"; anchor comparisons: "<<cnt<<"\n";
}
