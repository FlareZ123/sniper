#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <set>
using namespace std;
constexpr int R=14;
using Poly=array<int,R+1>;
int power(int x,int a,int p){int s=1;for(;a;a>>=1,x=x*x%p)if(a&1)s=s*x%p;return s;}
bool prime(int p){if(p<2)return false;for(int d=2;d*d<=p;d++)if(p%d==0)return false;return true;}
Poly mul(const Poly&a,const Poly&b,int p){Poly c{};for(int k=0;k<=R;k++){int s=0;for(int j=0;j<=k;j++)s+=a[j]*b[k-j];c[k]=s%p;}return c;}
Poly linpow(int n,int w,int p){Poly b{};b[0]=1;for(int k=1;k<=R;k++)b[k]=k>n?0:b[k-1]*(n-k+1)%p*w%p*power(k,p-2,p)%p;return b;}
int eval(array<int,5> n,int w,int p){Poly a{};a[0]=1;for(int i=0;i<5;i++)a=mul(a,linpow(n[i],power(w,i,p),p),p);return a[R];}
void c5(int m,int a){int B=(m-5*a)/5;vector<Poly> v[5];for(int i=0;i<5;i++)for(int b=0;b<=B;b++)v[i].push_back(linpow(a+5*b,power(2,i,31),31));vector<vector<Poly>> pair01(B+1,vector<Poly>(B+1)),pair23(B+1,vector<Poly>(B+1));for(int i=0;i<=B;i++)for(int j=0;j<=B-i;j++){pair01[i][j]=mul(v[0][i],v[1][j],31);pair23[i][j]=mul(v[2][i],v[3][j],31);}long long total=0,modpass=0,allpass=0;
 for(int b0=0;b0<=B;b0++)for(int b1=0;b1<=B-b0;b1++)for(int b2=0;b2<=B-b0-b1;b2++)for(int b3=0;b3<=B-b0-b1-b2;b3++){int b4=B-b0-b1-b2-b3;total++;array<int,5>b={b0,b1,b2,b3,b4},n;for(int i=0;i<5;i++)n[i]=a+5*b[i];Poly t=mul(pair01[b0][b1],pair23[b2][b3],31);int s=0;for(int j=0;j<=R;j++)s+=t[j]*v[4][b4][R-j];if(s%31)continue;modpass++;bool ok=true;for(int j=2;j<=4&&ok;j++)ok=eval(n,power(2,j,31),31)==0;if(!ok)continue;for(int j=1;j<=4&&ok;j++)ok=eval(n,power(36,j,101),101)==0;if(!ok)continue;allpass++;for(int x:n)assert(x==m/5);}
 assert(allpass==1);assert(total==(m==350?1150626:3764376));assert(modpass==(m==350?39111:126666));cout<<"C5 balanced "<<m<<" total "<<total<<" mod31 "<<modpass<<" final "<<allpass<<endl;}
int inv(int a,int p){for(int i=1;i<p;i++)if(i*a%p==1)return i;abort();}
vector<int> canon(vector<int> a,int p){vector<int> best=a;sort(best.begin(),best.end());for(int x:a)for(int y:a)if(x!=y){int d=inv((y-x+p)%p,p);vector<int>b;for(int z:a)b.push_back((z-x+p)%p*d%p);sort(b.begin(),b.end());best=min(best,b);}if(all_of(a.begin(),a.end(),[&](int x){return x==a[0];}))return vector<int>(a.size(),0);return best;}
int mat_rank(vector<vector<int>> A,int q){int m=A.size(),n=A[0].size(),r=0;for(int j=0;j<n;j++){int k=r;while(k<m&&!A[k][j])k++;if(k==m)continue;swap(A[r],A[k]);int d=inv(A[r][j],q);for(int t=j;t<n;t++)A[r][t]=A[r][t]*d%q;for(int i=r+1;i<m;i++)if(A[i][j]){int v=A[i][j];for(int t=j;t<n;t++)A[i][t]=(A[i][t]+(q-v)*A[r][t])%q;}r++;}return r;}
void incidence(int p,int j,int q){set<vector<int>> patterns;patterns.insert(vector<int>(j,0));if(j==2)patterns.insert({0,1});if(j==3)for(int x=0;x<p;x++)patterns.insert(canon({0,1,x},p));assert(patterns.size()==(j==3?50:2));for(auto a:patterns){vector<vector<int>> A(p,vector<int>(p));for(int x=0;x<p;x++)for(int s=0;s<(1<<j);s++){int n=0,v=0;for(int i=0;i<j;i++)if(s>>i&1){n++;v+=a[i];}int y=(v+(R-n)*x)%p;int d=(n%2)?q-1:1;A[y][x]=(A[y][x]+d)%q;}
  int e=set<int>(a.begin(),a.end()).size();assert(mat_rank(A,q)==p-e-1);}
 cout<<"incidence rank "<<p<<" "<<patterns.size()<<" affine classes, all maximal"<<endl;}
int main(){assert(prime(31)&&prime(101)&&prime(283)&&prime(349)&&prime(5));assert(power(2,5,31)==1&&power(36,5,101)==1&&36!=1);c5(350,0);c5(495,4);incidence(283,3,5);incidence(349,2,5);}
