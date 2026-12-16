#include <array>
#include <algorithm>
#include <chrono>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
struct Solver {
 int h,n; vector<int>L,R,U,D,C,S,row; vector<array<int,3>> opts;vector<int> chosen,sol; mt19937 rng; long long nodes=0,limit=100000; bool aborted=false;
 Solver(int H,unsigned seed):h(H),n(2*H-1),rng(seed) {
  int m=3*n;L.resize(m+1);R.resize(m+1);U.resize(m+1);D.resize(m+1);C.resize(m+1);S.resize(m+1);row.resize(m+1,-1);
  for(int i=0;i<=m;i++){L[i]=(i+m)%(m+1);R[i]=(i+1)%(m+1);U[i]=D[i]=C[i]=i;}
  vector<array<int,3>> a;for(int x=0;x<n;x++)for(int y=max(0,x-h+1);y<=min(n-1,x+h-1);y++)a.push_back({x,y,y-x+h-1});shuffle(a.begin(),a.end(),rng);
  for(auto q:a){int id=opts.size();opts.push_back(q);int first=-1;for(int k=0;k<3;k++){int c=1+k*n+q[k],i=L.size();L.push_back(i);R.push_back(i);U.push_back(U[c]);D.push_back(c);C.push_back(c);S.push_back(0);row.push_back(id);D[U[c]]=i;U[c]=i;S[c]++;if(first==-1)first=i;else{R[L[first]]=i;L[i]=L[first];R[i]=first;L[first]=i;}}}
 }
 void cover(int c){R[L[c]]=R[c];L[R[c]]=L[c];for(int i=D[c];i!=c;i=D[i])for(int j=R[i];j!=i;j=R[j]){D[U[j]]=D[j];U[D[j]]=U[j];S[C[j]]--;}}
 void uncover(int c){for(int i=U[c];i!=c;i=U[i])for(int j=L[i];j!=i;j=L[j]){S[C[j]]++;D[U[j]]=j;U[D[j]]=j;}R[L[c]]=c;L[R[c]]=c;}
 bool check(){vector<int>p(n,-1),pi(h),inv(h);for(int i:chosen){auto a=opts[row[i]];p[a[0]]=a[1];}for(int s=0;s<h;s++){int z=s;while(z<n)z=h+p[z];pi[s]=z-n;inv[z-n]=s;}int k=0,x=0;do{x=h-1-inv[h-1-pi[x]];k++;}while(x!=0&&k<=h);if(k!=h/2)return false;sol=p;return true;}
 bool dfs(){if(++nodes>limit){aborted=true;return false;}if(R[0]==0)return check();int c=R[0];for(int j=R[c];j!=0;j=R[j])if(S[j]<S[c])c=j;if(S[c]==0)return false;cover(c);for(int i=D[c];i!=c;i=D[i]){chosen.push_back(i);for(int j=R[i];j!=i;j=R[j])cover(C[j]);if(dfs())return true;for(int j=L[i];j!=i;j=L[j])uncover(C[j]);chosen.pop_back();if(aborted)break;}uncover(c);return false;}
};
int main(int argc,char**argv){int H=argc>1?atoi(argv[1]):54;int tries=argc>2?atoi(argv[2]):20;long long limit=argc>3?atoll(argv[3]):100000;for(int i=0;i<tries;i++){Solver s(H,1234567+i);s.limit=limit;if(s.dfs()){cout<<H<<" "<<i<<" "<<s.nodes<<"\n";for(int x:s.sol)cout<<x<<",";cout<<"\n";return 0;}cerr<<"retry "<<i<<" nodes "<<s.nodes<<"\n";}return 1;}
