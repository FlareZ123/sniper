// Exhaustive up-to-automorphism rank-two-flat families for simple rank-five
// duals of rank-two matroids on seven slots. Covers all rank-two transversal
// matroids (indeed all rank-two matroids), after simplification and the
// corank-one test. Integral checked unit pivots, with a Euclidean fallback.
#include <algorithm>
#include <cassert>
#include <climits>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std; using ll=long long; using ull=unsigned long long;
ll max_entry=1;
ll calc(__int128 v){if(v>LLONG_MAX||v<-(__int128)LLONG_MAX){cerr<<"OVERFLOW\n";exit(3);}ll x=(ll)v;max_entry=max(max_entry,abs(x));return x;}
int pc(unsigned n){return __builtin_popcount(n);}
// Returns -1 iff nontrivial torsion, otherwise rank; all operations unimodular.
int saturated(vector<vector<ll>> A,int n){int m=A.size(),k=0;
 while(k<m&&k<n){int i0=-1,j0=-1;for(int i=k;i<m&&i0<0;i++)for(int j=k;j<n;j++)if(abs(A[i][j])==1){i0=i;j0=j;break;}
  if(i0<0){for(int i=k;i<m&&i0<0;i++)for(int j=k;j<n;j++)if(A[i][j]){i0=i;j0=j;break;}if(i0<0)return k;}
  swap(A[i0],A[k]);for(int i=k;i<m;i++)swap(A[i][j0],A[i][k]);
  while(abs(A[k][k])!=1){
   bool changed=false;for(int i=k+1;i<m;i++)if(A[i][k]){ll q=A[i][k]/A[k][k];for(int j=k;j<n;j++)A[i][j]=calc((__int128)A[i][j]-(__int128)q*A[k][j]);if(A[i][k]){swap(A[i],A[k]);changed=true;break;}}
   if(changed)continue;
   for(int j=k+1;j<n;j++)if(A[k][j]){ll q=A[k][j]/A[k][k];for(int i=k;i<m;i++)A[i][j]=calc((__int128)A[i][j]-(__int128)q*A[i][k]);if(A[k][j]){for(int i=k;i<m;i++)swap(A[i][j],A[i][k]);changed=true;break;}}
   if(changed)continue;
   // Pivot row/column isolated, hence a nonunit diagonal direct summand.
   return -1;
  }
  ll a=A[k][k];for(int i=k+1;i<m;i++){ll b=A[i][k];if(b)for(int j=k+1;j<n;j++)A[i][j]=calc((__int128)A[i][j]-(__int128)b*a*A[k][j]);A[i][k]=0;}
  for(int j=k+1;j<n;j++)A[k][j]=0;k++;
 }
 return k;
}
struct Action{vector<unsigned> low,high;unsigned operator()(unsigned x)const{return low[x&2047]|high[x>>11];}};
void check_type(int loops,const vector<int>& sizes){
 const int S=127;vector<int>classes;int off=loops;for(int s:sizes){classes.push_back(((1<<s)-1)<<off);off+=s;}assert(off==7);
 auto rankN=[&](int T){int n=0;for(int C:classes)if(C&T)n++;return min(n,2);};
 auto rank=[&](int T){return pc(T)+rankN(S^T)-2;};
 for(int i=0;i<7;i++)assert(rank(1<<i)==1);
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++)assert(rank((1<<i)|(1<<j))==2);
 vector<int>L;for(int T=0;T<=S;T++)if(rank(T)==2){bool f=true;for(int i=0;i<7;i++)if(!(T>>i&1)&&rank(T|(1<<i))==2)f=false;if(f)L.push_back(T);}
 int m=L.size();assert(m<=21);unsigned N=1u<<m;
 vector<vector<int>>gens;
 auto add_swap=[&](int i,int j){vector<int>p(7);iota(p.begin(),p.end(),0);swap(p[i],p[j]);gens.push_back(p);};
 for(int i=1;i<loops;i++)add_swap(i-1,i);
 off=loops;for(int s:sizes){for(int i=1;i<s;i++)add_swap(off+i-1,off+i);off+=s;}
 off=loops;for(int i=0;i+1<(int)sizes.size();i++){if(sizes[i]==sizes[i+1]){vector<int>p(7);iota(p.begin(),p.end(),0);for(int j=0;j<sizes[i];j++)swap(p[off+j],p[off+sizes[i]+j]);gens.push_back(p);}off+=sizes[i];}
 vector<Action>actions;for(auto&p:gens){vector<unsigned>q;for(int T:L){int U=0;for(int i=0;i<7;i++)if(T>>i&1)U|=1<<p[i];int j=lower_bound(L.begin(),L.end(),U)-L.begin();assert(j<m&&L[j]==U);q.push_back(1u<<j);}Action a;a.low.resize(2048);a.high.resize(1024);for(int x=1;x<2048;x++)a.low[x]=a.low[x&(x-1)]|(__builtin_ctz(x)<m?q[__builtin_ctz(x)]:0);for(int x=1;x<1024;x++)a.high[x]=a.high[x&(x-1)]|(__builtin_ctz(x)+11<m?q[__builtin_ctz(x)+11]:0);actions.push_back(move(a));}
 vector<uint8_t>seen(N);vector<unsigned>orbit;ull tested=0,covered=0;int maxrows=0,maxcols=0;
 for(unsigned mask=0;mask<N;mask++)if(!seen[mask]){
  orbit.clear();orbit.push_back(mask);seen[mask]=1;for(size_t z=0;z<orbit.size();z++)for(const auto&a:actions){unsigned y=a(orbit[z]);if(!seen[y]){seen[y]=1;orbit.push_back(y);}}
  covered+=orbit.size();tested++;
  vector<int>F;for(int i=0;i<m;i++)if(mask>>i&1)F.push_back(L[i]);int n=F.size();if(n<3)continue;
  int idx[22][22]={};int nr=0;for(int i=1;i<n;i++)for(int j=i+1;j<n;j++)idx[i][j]=nr++;
  vector<vector<ll>> A;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)if(rank(F[i]|F[j]|F[k])<=4){vector<ll>v(nr);v[idx[j][k]]=1;if(i){v[idx[i][k]]=-1;v[idx[i][j]]=1;}A.push_back(move(v));}
  maxrows=max(maxrows,(int)A.size());maxcols=max(maxcols,nr);
  if(saturated(move(A),nr)<0){cerr<<"TORSION loops="<<loops<<" sizes";for(int s:sizes)cerr<<' '<<s;cerr<<" mask="<<mask<<" F";for(int T:F)cerr<<' '<<T;cerr<<'\n';exit(2);}
 }
 assert(covered==N);cout<<"loops="<<loops<<" classes=";for(int s:sizes)cout<<s<<',';cout<<" lines="<<m<<" covered="<<covered<<" orbit reps="<<tested<<" max boundary="<<maxrows<<'x'<<maxcols<<" max entry="<<max_entry<<" PASS"<<endl;
}
void partitions(int loops,int left,int upper,vector<int>&v){if(!left){if(v.size()>=2&&v.front()<=7-loops-3)check_type(loops,v);return;}for(int s=min(left,upper);s>=1;s--){v.push_back(s);partitions(loops,left-s,s,v);v.pop_back();}}
int main(){for(int loops=0;loops<=3;loops++){vector<int>v;partitions(loops,7-loops,7-loops-3,v);}}
