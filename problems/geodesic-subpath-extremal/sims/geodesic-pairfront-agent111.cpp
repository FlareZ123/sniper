// Exact four-coordinate suffix envelope. Read one integer instance from stdin.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
using I=__int128_t;
using V=array<I,4>; // C, E=C+D, F, H
bool dominates(V x,V y){for(int j=0;j<4;j++)if(x[j]<y[j])return false;return true;}
// Two-dimensional prefix Fenwick tree for a dominance search, with actual witnesses.
// A removed tuple must have a retained dominating tuple; this is asserted.
struct Fenwick2 {
 vector<I> ev; vector<vector<I>> fv;
 vector<vector<int>> witness;
 const vector<V>& a;
 Fenwick2(const vector<V>& a):a(a){
  for(auto x:a)ev.push_back(x[1]);
  sort(ev.begin(),ev.end(),greater<I>());ev.erase(unique(ev.begin(),ev.end()),ev.end());
  fv.resize(ev.size()+1);witness.resize(ev.size()+1);
  for(auto x:a){int i=rankE(x[1]);for(int j=i;j<(int)fv.size();j+=j&-j)fv[j].push_back(x[2]);}
  for(int j=1;j<(int)fv.size();j++){auto&f=fv[j];sort(f.begin(),f.end(),greater<I>());f.erase(unique(f.begin(),f.end()),f.end());witness[j].assign(f.size()+1,-1);}
 }
 int rankE(I e)const{return lower_bound(ev.begin(),ev.end(),e,greater<I>())-ev.begin()+1;}
 int find(V x)const{
  for(int i=rankE(x[1]);i>0;i-=i&-i){int j=upper_bound(fv[i].begin(),fv[i].end(),x[2],greater<I>())-fv[i].begin();
   for(;j>0;j-=j&-j){int k=witness[i][j];if(k>=0&&a[k][3]>=x[3])return k;}}
  return -1;
 }
 void add(int k){auto x=a[k];
  for(int i=rankE(x[1]);i<(int)fv.size();i+=i&-i){int j=lower_bound(fv[i].begin(),fv[i].end(),x[2],greater<I>())-fv[i].begin()+1;
   for(;j<(int)witness[i].size();j+=j&-j){int&v=witness[i][j];if(v<0||a[v][3]<x[3])v=k;}}
 }
};
vector<V> prune(vector<V>&a){
 sort(a.begin(),a.end(),greater<V>());a.erase(unique(a.begin(),a.end()),a.end());vector<V> out;
 if(a.size()<500){for(auto x:a){bool bad=false;for(auto y:out)if(dominates(y,x)){bad=true;break;}if(!bad)out.push_back(x);}return out;}
 Fenwick2 f(a);for(int k=0;k<(int)a.size();k++){int j=f.find(a[k]);if(j<0){out.push_back(a[k]);f.add(k);}else assert(j<k&&dominates(a[j],a[k]));}return out;
}
V advance(V x,int a,int b,int m,bool rows,bool cols){
 I c=x[0],d=x[1]-c,f=x[2],h=x[3];assert(c>0&&d>=0&&f>0&&h>0);
 int u=max(0,m-(a-1));
 I F=1+b*f,H=1+m*f+(m*m/4)*h;
 I C=1+(b-m)*c+(b-1-u)*d,D=m*c+u*d,C2=C,D2=D;
 if(rows&&cols){C2=1+c;D2=(b-2)*c+(b-1)*d;}
 else if(cols){C2=1+(b-1)*c+(b-2)*d;D2=d;}
 else if(rows){C2=1;D2=b*c+(b-1)*d;}
 if(C2<=C&&C2+D2<=C+D){C=C2;D=D2;}
 assert(C>0&&D>=0);return {C,C+D,F,H};
}
int main(){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 int N,na,nb;long long gap0,gap1;cin>>N>>na>>nb>>gap0>>gap1;assert(cin&&N>0);
 vector<vector<V>> dp(N);
 for(int idx=0;idx<N;idx++){
  int terminal,a,nt;cin>>terminal>>a>>nt;
  if(terminal){assert(!nt);dp[idx]={{1,1,1,1}};continue;}
  vector<V> cand;
  for(int j=0;j<nt;j++){
   int child,b,lo,hi,rows,cols;cin>>child>>b>>lo>>hi>>rows>>cols;assert(0<=child&&child<idx&&0<=lo&&lo<=hi&&hi<=b);
   for(auto x:dp[child])for(int m=lo;m<=hi;m++)cand.push_back(advance(x,a,b,m,rows,cols));
  }
  assert(!cand.empty());dp[idx]=prune(cand);
 }
 for(int side=0;side<2;side++){
  I best=0,gap=side?gap1:gap0;
  for(int z=0;z<(side?nb:na);z++){
   int a,b,idx,np;long long P;cin>>a>>b>>idx>>P>>np;assert(0<=idx&&idx<N&&a>0&&b>0);
   for(int j=0;j<np;j++){
    long long S,lo,Q,lq,W,icap;cin>>S>>lo>>Q>>lq>>W>>icap;
    for(auto x:dp[idx]){
     I c=x[0],d=x[1]-c,R=1+a+c*S+d*(S-lo);
     if(R<=best)continue;
     I J=1+a+I(a)*(a-1)/2+c*Q+d*(Q-lq)+W*min(I(P),x[3]);
     if(min(J,R+icap)>=gap)best=R;
    }
   }
  }
  assert(best<=numeric_limits<long long>::max());cout<<(long long)best<<'\n';
 }
 assert(cin);long long extra;assert(!(cin>>extra));
}
