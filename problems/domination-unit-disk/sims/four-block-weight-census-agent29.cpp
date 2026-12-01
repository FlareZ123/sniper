// Exact necessary Newton-sum filter for the primitive four-block census.
#include <algorithm>
#include <iostream>
#include <vector>
#include <numeric>
#include <cstdlib>
using namespace std;
using ll=long long;
vector<pair<int,int>> sparse(int b,int p,int q,int r,int s){
 int x[4]={p,q,r,s}; int m=p+q+r+s,n=2*b+m; vector<int>a(n+1);a[0]=a[n]=1;
 for(int j=1;j<15;j++){int t=b;for(int i=0;i<4;i++)if(j>>i&1)t+=x[i];a[t]+=__builtin_popcount(j)%2?-1:1;}
 vector<pair<int,int>> z;for(int i=1;i<=n;i++)if(a[i])z.emplace_back(i,a[i]);return z;
}
bool bound(int n,vector<pair<int,int>>&z,int K){
 vector<ll>s(K+1); for(int k=1;k<=K;k++){
 ll x=0;for(auto [i,c]:z){if(i>k)break; x-=c*(i==k?k:s[k-i]);}
 if(x>n||x< -n)return false; s[k]=x;
 }return true;
}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):100;int B=argc>2?atoi(argv[2]):N/2; long long checked=0,passed=0;
 for(int p=1;p<=N/4;p++)for(int q=p;q<=(N-p)/3;q++)for(int r=q;r<=(N-p-q)/2;r++)for(int s=r;s<=N-p-q-r-2;s++){
 int m=p+q+r+s;int g=gcd(gcd(p,q),gcd(r,s));
 for(int b=1;b<=min(B,(N-m)/2);b++){if(gcd(b,g)>1)continue;int n=m+2*b;checked++;auto z=sparse(b,p,q,r,s);if(!bound(n,z,n*3))continue;passed++;cout<<b<<' '<<p<<' '<<q<<' '<<r<<' '<<s<<'\n';}
 }
 cerr<<"checked "<<checked<<" passed "<<passed<<'\n';
}
