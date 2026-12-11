#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long; using wide=__int128_t;
int n,R,N; int rho[128]; vector<int> order;
vector<vector<vector<int>>> sums;
long long tested=0; long long checked=0; bool sort_singletons=true;
int pop(int x){return __builtin_popcount((unsigned)x);}
int weight(int S){int w=0;for(auto &u:sums[S]){bool ok=true;for(int T=0;T<N;T++)if(u[T]>rho[T]){ok=false;break;}w+=ok;}return w;}
wide det(vector<vector<wide>> M){int k=M.size();if(!k)return 1;wide prev=1;int sg=1;for(int i=0;i<k-1;i++){int j=i;while(j<k&&M[j][i]==0)j++;if(j==k)return 0;if(j!=i){swap(M[i],M[j]);sg=-sg;}wide p=M[i][i];for(int j2=i+1;j2<k;j2++)for(int l=i+1;l<k;l++){wide num=M[j2][l]*p-M[j2][i]*M[i][l];assert(prev!=0&&num%prev==0);M[j2][l]=num/prev;}for(int j2=i+1;j2<k;j2++)M[j2][i]=0;prev=p;}return sg*M[k-1][k-1];}
void check(){tested++;int a=weight(N-1);assert(a>0);int b[8];for(int i=0;i<n;i++)b[i]=weight((N-1)^(1<<i));ll M[8][8];for(int i=0;i<n;i++)for(int j=0;j<n;j++){int w=i==j?0:weight((N-1)^(1<<i)^(1<<j));M[i][j]=(ll)(n-1)*b[i]*b[j]-(ll)n*a*w;}
for(int S=1;S<N;S++){vector<vector<wide>> V;for(int i=0;i<n;i++)if(S>>i&1){vector<wide> u;for(int j=0;j<n;j++)if(S>>j&1)u.push_back(M[i][j]);V.push_back(u);}if(det(V)<0){cout<<"FAIL n="<<n<<" R="<<R<<" rank=";for(int i=0;i<N;i++)cout<<rho[i]<<",";cout<<" a="<<a<<" b=";for(int i=0;i<n;i++)cout<<b[i]<<",";cout<<" minor="<<S<<" M=";for(int i=0;i<n;i++){for(int j=0;j<n;j++)cout<<M[i][j]<<",";cout<<";";}cout<<endl;exit(1);}}
checked++;if(checked%100000==0)cerr<<"tested "<<checked<<endl;
}
void rec(int pos){if(pos==(int)order.size()){check();return;}int S=order[pos],k=pop(S);int lo=k,hi=R;for(int i=0;i<n;i++)if(S>>i&1){lo=max(lo,rho[S^(1<<i)]);for(int j=i+1;j<n;j++)if(S>>j&1)hi=min(hi,rho[S^(1<<i)]+rho[S^(1<<j)]-rho[S^(1<<i)^(1<<j)]);}
if(S==N-1)lo=max(lo,R);
if(k==1&&sort_singletons){int i=__builtin_ctz((unsigned)S);if(i>0)lo=max(lo,rho[1<<(i-1)]);}
if(k>=2){int sum=0;for(int i=0;i<n;i++)if(!(S>>i&1))sum+=rho[1<<i];lo=max(lo,R-sum);}
for(int v=lo;v<=hi;v++){rho[S]=v;rec(pos+1);}}
void genvec(int S,int i,int left,vector<int>&x){if(i==n){vector<int> u(N);for(int T=1;T<N;T++){int j=__builtin_ctz((unsigned)T);u[T]=u[T^(1<<j)]+x[j];}sums[S].push_back(move(u));return;}if(!(S>>i&1)){x[i]=0;genvec(S,i+1,left,x);return;}int minrest=pop(S>>(i+1));for(int a=1;a<=left-minrest;a++){x[i]=a;genvec(S,i+1,left-a,x);}}
int main(int argc,char**argv){assert(argc>=3);n=atoi(argv[1]);R=atoi(argv[2]);assert(3<=n&&n<=5&&n<R&&R<=6);sort_singletons=argc<4;N=1<<n;sums.resize(N);for(int S=1;S<N;S++){order.push_back(S);if(pop(S)>=n-2){vector<int>x(n);genvec(S,0,R,x);}}sort(order.begin(),order.end(),[](int a,int b){return pop(a)!=pop(b)?pop(a)<pop(b):a<b;});rec(0);cout<<"PASS n="<<n<<" R="<<R<<" tested="<<tested<<" sorted="<<sort_singletons<<endl;}
