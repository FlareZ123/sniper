// Independent complete unlabeled graph / induced-clique-profile atlas (n<=8).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=uint32_t;using V=array<int,9>;
int bit(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
vector<int> adj(U code,int n){vector<int>a(n);for(int j=0;j<n;j++)for(int i=0;i<j;i++)if(code>>bit(i,j)&1)a[i]|=1<<j,a[j]|=1<<i;return a;}
U canon(U code,int n){auto a=adj(code,n);vector<int> c(n),p(n);iota(p.begin(),p.end(),0);
 for(;;){vector<vector<int>> sig(n);for(int i=0;i<n;i++){sig[i].push_back(c[i]);vector<int> cnt(n);for(int j=0;j<n;j++)if(a[i]>>j&1)cnt[c[j]]++;sig[i].insert(sig[i].end(),cnt.begin(),cnt.end());}
  sort(p.begin(),p.end(),[&](int i,int j){return sig[i]<sig[j];});vector<int>d(n);int col=0;for(int i=1;i<n;i++){if(sig[p[i]]!=sig[p[i-1]])++col;d[p[i]]=col;}if(d==c)break;c=d;
 }
 sort(p.begin(),p.end(),[&](int i,int j){return c[i]!=c[j]?c[i]<c[j]:i<j;});vector<pair<int,int>> blocks;for(int i=0,j;i<n;i=j){j=i+1;while(j<n&&c[p[j]]==c[p[i]])j++;blocks.push_back({i,j});}
 U ans=~U(0);auto visit=[&](auto&&self,int k)->void{if(k==(int)blocks.size()){U v=0;for(int j=0;j<n;j++)for(int i=0;i<j;i++)if(a[p[i]]>>p[j]&1)v|=U(1)<<bit(i,j);ans=min(ans,v);return;}auto [i,j]=blocks[k];do self(self,k+1);while(next_permutation(p.begin()+i,p.begin()+j));};visit(visit,0);return ans;
}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):8;assert(N<=8&&N>=0);set<U> graphs={0};int expect[9]={1,1,2,4,11,34,156,1044,12346};
 for(int n=0;n<=N;n++){
  assert((int)graphs.size()==expect[n]);cerr<<n<<" graphs "<<graphs.size()<<endl;
  if(n==N){map<V,set<V>> profiles;for(U code:graphs){auto a=adj(code,n);vector<V>P(1<<n);P[0][0]=1;for(int m=1;m<(1<<n);m++){int b=m&-m,i=__builtin_ctz((unsigned)b),rest=m^b;P[m]=P[rest];auto &q=P[rest&a[i]];for(int k=1;k<=n;k++)P[m][k]+=q[k-1];}auto&v=profiles[P.back()];for(auto&p:P)v.insert(p);}
   cerr<<"profiles "<<profiles.size()<<endl;
   for(auto &[p,v]:profiles){for(int i=0;i<=n;i++)cout<<p[i]<<" ";cout<<v.size()<<"\n";for(auto&q:v){for(int i=0;i<=n;i++)cout<<q[i]<<" ";cout<<"\n";}}
   break;
  }
  set<U> next;for(U g:graphs)for(int mask=0;mask<(1<<n);mask++)next.insert(canon(g|(U(mask)<<(n*(n-1)/2)),n+1));graphs=move(next);
 }
}
