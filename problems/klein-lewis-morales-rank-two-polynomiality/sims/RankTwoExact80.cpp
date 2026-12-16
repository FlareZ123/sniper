#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=long long;
I pw(I x,int n){I r=1;while(n--)r*=x;return r;}
I falling(int x,int k){I r=1;for(int i=0;i<k;i++)r*=x-i;return r;}
I st(int n,int k){if(n==0)return k==0;if(k==0||k>n)return 0;return st(n-1,k-1)+k*st(n-1,k);}
int mul(int a,int b,int q){if(q!=4)return a*b%q;int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&4)a^=7;}return z;}
int sub(int a,int b,int q){return q==4?a^b:(a-b+q)%q;}
int add(int a,int b,int q){return q==4?a^b:(a+b)%q;}
int mat_rank(vector<int> a,int m,int n,int q){int r=0;for(int j=0;j<n&&r<m;j++){int k=r;while(k<m&&!a[k*n+j])++k;if(k==m)continue;for(int l=0;l<n;l++)swap(a[k*n+l],a[r*n+l]);int inv=1;while(mul(a[r*n+j],inv,q)!=1)++inv;for(int k=r+1;k<m;k++){int c=mul(a[k*n+j],inv,q);for(int l=j;l<n;l++)a[k*n+l]=sub(a[k*n+l],mul(c,a[r*n+l],q),q);}++r;}return r;}
I formula(unsigned mask,int m,int n,int q){vector<int> R,C;for(int i=0;i<m;i++)for(int j=0;j<n;j++)if(mask>>(i*n+j)&1){R.push_back(i);break;}for(int j=0;j<n;j++)for(int i=0;i<m;i++)if(mask>>(i*n+j)&1){C.push_back(j);break;}int r=R.size(),c=C.size();if(r<2||c<2)return 0;vector<int> p(r+c);iota(p.begin(),p.end(),0);auto root=[&](int i){while(i!=p[i])i=p[i];return i;};vector<int> deg(r+c);for(int i=0;i<r;i++)for(int j=0;j<c;j++)if(!(mask>>(R[i]*n+C[j])&1)){p[root(i)]=root(r+j);deg[i]++;deg[r+j]++;}for(int i=0;i<r;i++)for(int j=0;j<c;j++)if((root(i)==root(r+j))==(bool)(mask>>(R[i]*n+C[j])&1))return 0;int h=0,a=0,b=0;for(int i=0;i<r+c;i++){if(!deg[i]){if(i<r)++a;else ++b;}else if(root(i)==i)++h;}I count=0;for(int i=0;i<=a;i++)for(int j=0;j<=b;j++)if(h+i>=2&&h+j>=2)count+=st(a,i)*st(b,j)*falling(q-1,h+i+j-2);return pw(q-1,r+c-2)*count;}
void run(int m,int n,int q){int d=m*n;vector<I> actual(1u<<d);vector<int> a(d);I total=pw(q,d);for(I x=0;x<total;x++){I y=x;unsigned mask=0;for(int i=0;i<d;i++){a[i]=y%q;y/=q;if(a[i])mask|=1u<<i;}if(mat_rank(a,m,n,q)==2)++actual[mask];}for(unsigned mask=0;mask<actual.size();mask++){I f=formula(mask,m,n,q);if(f!=actual[mask]){cerr<<m<<" "<<n<<" "<<q<<" mask "<<mask<<" expected "<<f<<" actual "<<actual[mask]<<endl;exit(1);}}cout<<m<<"x"<<n<<" q="<<q<<" patterns="<<actual.size()<<" matrices="<<total<<" PASS\n";}
int main(){for(int q:{2,3,4,5})run(3,3,q);run(4,4,2);run(3,4,3);}
