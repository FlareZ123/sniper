#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;using I=int64_t;
int edge(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
int ed(U g,int i,int j){return (g>>edge(i,j))&1;}
U canon(U g,int n){
 int deg[10]={};for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(ed(g,i,j))deg[i]++,deg[j]++;
 vector<int> p(n);iota(p.begin(),p.end(),0);sort(p.begin(),p.end(),[&](int a,int b){return deg[a]<deg[b]||(deg[a]==deg[b]&&a<b);});
 vector<pair<int,int>> cells;for(int a=0,b;a<n;a=b){for(b=a+1;b<n&&deg[p[b]]==deg[p[a]];b++);cells.push_back({a,b});}
 U best=~U(0);auto rec=[&](auto&&self,int c)->void{if(c==(int)cells.size()){U h=0;for(int j=0;j<n;j++)for(int i=0;i<j;i++)if(ed(g,p[i],p[j]))h|=U(1)<<edge(i,j);best=min(best,h);return;}auto[a,b]=cells[c];do self(self,c+1);while(next_permutation(p.begin()+a,p.begin()+b));};rec(rec,0);return best;
}
vector<U> graphs(int n){vector<U> v={0};for(int k=1;k<=n;k++){unordered_set<U> s;for(U g:v)for(U a=0;a<(U(1)<<(k-1));a++)s.insert(canon(g|(a<<((k-1)*(k-2)/2)),k));v.assign(s.begin(),s.end());sort(v.begin(),v.end());cerr<<"gauge graphs order "<<k<<": "<<v.size()<<"\n";}return v;}
int sign_edge(int a,int b){if(a==0||b==0)return 0;return U(1)<<edge(a-1,b-1);}
using Cycs=vector<vector<U>>;
Cycs cycles(int n){Cycs c(1<<n);for(U S=0;S<(U(1)<<n);S++){if(__builtin_popcount(S)<3)continue;int a=__builtin_ctz(S);vector<int> p;for(int i=a+1;i<n;i++)if(S>>i&1)p.push_back(i);do{if(p.front()>p.back())continue;U m=sign_edge(a,p.front())^sign_edge(p.back(),a);for(size_t i=1;i<p.size();i++)m^=sign_edge(p[i-1],p[i]);c[S].push_back(m);}while(next_permutation(p.begin(),p.end()));}return c;}
vector<vector<U>> collections(int n){auto c=cycles(n);vector<vector<U>> out(n+1);auto rec=[&](auto&&self,U S,int k,U m)->void{if(!S){out[k].push_back(m);return;}U b=S&-S,R=S^b;self(self,R,k,m);for(U sub=R;sub;sub=(sub-1)&R){U T=sub|b;int l=__builtin_popcount(T);for(U z:c[T])self(self,S^T,k+l,m^z);}};rec(rec,(U(1)<<n)-1,0,0);return out;}
vector<vector<I>> Bpoly(int n){vector<vector<I>> b(n+1);b[0]={1};I fact[12]={1};for(int i=1;i<=n;i++)fact[i]=i*fact[i-1];for(int i=1;i<=n;i++){b[i].assign(i+1,0);for(int k=1;k<=i;k++){I bin=fact[i-1]/fact[k-1]/fact[i-k];for(size_t j=0;j<b[i-k].size();j++){I a=bin*b[i-k][j];if(k==1)b[i][j]+=a;else if(k==2)b[i][j+1]+=2*a,b[i][j+2]+=a;else b[i][j+k-1]+=fact[k]*a,b[i][j+k]+=fact[k-1]/2*a;}}}return b;}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):9;assert(n<=9&&n>=3);auto gs=graphs(n-1);auto cs=collections(n);auto bp=Bpoly(n);cout<<"n "<<n<<" gauge_classes "<<gs.size()<<"\ncollections";for(auto&c:cs)cout<<" "<<c.size();cout<<"\n";vector<I> minima(n+1,INT64_MAX),nontrivial(n+1,INT64_MAX);size_t bad=0,balanced=0;vector<I> diff(n+1);for(U s:gs){fill(diff.begin(),diff.end(),0);for(int k=3;k<=n;k++){I neg=0;for(U m:cs[k])neg+=__builtin_parity(s&m);if(k%2==0)neg=-neg;for(size_t j=0;j<bp[n-k].size();j++)diff[k+j]+=neg*bp[n-k][j];}bool neg=false,zero=true;for(int j=0;j<=n;j++){minima[j]=min(minima[j],diff[j]);if(s)nontrivial[j]=min(nontrivial[j],diff[j]);neg|=diff[j]<0;zero&=diff[j]==0;}bad+=neg;balanced+=zero;if(neg){cout<<"BAD "<<s;for(I d:diff)cout<<" "<<d;cout<<"\n";}}cout<<"minima";for(I x:minima)cout<<" "<<x;cout<<"\nnontrivial minima";for(I x:nontrivial)cout<<" "<<x;cout<<"\nbad "<<bad<<" balanced "<<balanced<<"\n";}
