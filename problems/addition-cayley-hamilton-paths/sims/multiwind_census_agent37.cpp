#include <cstdlib>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
int mod(long long a,int m){int v=a%m;return v<0?v+m:v;}
int pos(int x,int m){return x==0?0:x<=m/2?2*x-1:2*(m-x);}
bool old(int m,int h){for(int H0:{h,mod(3-h,m)}){if(H0<=3||mod(2*H0-3,m)==0||H0==(m+1)/2||H0==mod((m+5)/2,m))return true;for(int C=0;C<=1;C++){int H=mod(H0-2*C,m);if(H<3)continue;int low=max(2,(m+H-1)/H),high=m/(H-1);if(C==0&&low<=high)return true;if(C==1&&low<=2&&2<=high)return true;}}return false;}
bool coset(int m,int h){for(int hh:{h,mod(3-h,m)})for(int C=0;C<=1;C++){int H=mod(hh-2*C,m),g=gcd(m,H),q=m/g,k=H/g,s=1-2*C;for(int l=1;l<=(g-1)/2;l++)if(gcd(abs(2*l*k-1-2*s),2*l*q)==1)return true;}return false;}
struct DSU{vector<int>p;int comp;DSU(int n):p(n,-1),comp(n){}int root(int x){return p[x]<0?x:p[x]=root(p[x]);}void join(int x,int y){x=root(x);y=root(y);if(x==y)return;if(p[x]>p[y])swap(x,y);p[x]+=p[y];p[y]=x;comp--;}};
bool wind(int m,int H,int q,int s,int K,int L){
 assert(1LL*q*H==1LL*K*m+L&&0<=L&&L<=q&&gcd(K,q)==1);
 int g=gcd(L,q),p=L/g,v=q/g,B=mod(p%2?v-(p+1)/2:(v-p-1)/2,v);
 auto c=[&](int t){return ((t+1)*p+B)/v-(t*p+B)/v;};
 int p0=mod(1LL*(c(0)-1)*((m+1)/2),m);
 vector<int>X;X.reserve(2*q);for(int t=0;t<q;t++){int a=mod(p0+1LL*t*H-(1LL*t*p+B)/v,m);X.push_back(a);X.push_back((a+1)%m);}
 sort(X.begin(),X.end());assert(adjacent_find(X.begin(),X.end())==X.end());
 int n=2*q;vector<int>ids(n);iota(ids.begin(),ids.end(),0);sort(ids.begin(),ids.end(),[&](int a,int b){return pos(X[a],m)<pos(X[b],m);});
 for(int j=0;j<n;j+=2)assert(pos(X[ids[j]],m)+1==pos(X[ids[j+1]],m));
 DSU ds(n);for(int j=1;j<n-1;j+=2)ds.join(ids[j],ids[j+1]);
 int target=mod(H-X[0],m),shift=lower_bound(X.begin(),X.end(),target)-X.begin();assert(shift<n&&X[shift]==target);
 int r=mod(shift-2*s,n);for(int i=0;i<n;i++){int j=mod(r-i,n);assert(i!=j);if(i<j)ds.join(i,j);}
 return ds.comp==1;
}
bool find(int m,int h,int &bestq){for(int q=2;q<=m/2;q++)for(int hh:{h,mod(3-h,m)})for(int C=0;C<=1;C++){int H=mod(hh-2*C,m),K=1LL*q*H/m,L=1LL*q*H%m;if(L>q||gcd(K,q)!=1)continue;if(wind(m,H,q,1-2*C,K,L)){bestq=q;return true;}}return false;}
int main(int argc,char**argv){int maxm=argc>1?atoi(argv[1]):1001;long long cases=0,prior=0,newc=0,bad=0;int maxq=0;auto start=chrono::steady_clock::now();for(int m=argc>2?atoi(argv[2]):3;m<=maxm;m+=2){int bc=0;for(int h=0;h<m;h++){if(h>mod(3-h,m))continue;cases++;if(old(m,h)||coset(m,h)){prior++;continue;}int q=0;if(find(m,h,q)){newc++;maxq=max(maxq,q);}else{bad++;bc++;cout<<"MISS "<<m<<" "<<h<<endl;}}if(m%100==1)cerr<<m<<" cases="<<cases<<" prior="<<prior<<" new="<<newc<<" bad="<<bad<<" maxq="<<maxq<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}cout<<"SUMMARY "<<cases<<" "<<prior<<" "<<newc<<" "<<bad<<" maxq="<<maxq<<endl;}
