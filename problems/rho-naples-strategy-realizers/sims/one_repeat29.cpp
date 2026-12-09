#include <algorithm>
#include <iostream>
#include <vector>
#include <numeric>
#include <set>
using namespace std;
int main(){for(int n=2;n<=9;n++){int bt=0,bm=0;long long words=0;
for(int f=0;f<n;f++){vector<int>b;for(int x=0;x<n;x++)if(x!=f)b.push_back(x);
do{for(int j=1;j<n;j++)for(int z=0;z<j;z++){
vector<int>w=b;w.insert(w.begin()+j,b[z]);vector<int>paths;int p=w[j];
auto dfs=[&](auto&&self,int t,int used,int s)->void{
if(t==n){paths.push_back(s);return;}int p=w[t];
if(!(used>>p&1)){self(self,t+1,used|1<<p,s);return;}
for(int l=p-1;l>=0;l--)if(!(used>>l&1)){self(self,t+1,used|1<<l,s|1<<t);break;}
for(int r=p+1;r<n;r++)if(!(used>>r&1)){self(self,t+1,used|1<<r,s);break;}
};dfs(dfs,0,0,0);bt=max(bt,(int)paths.size());
set<int> minimal;for(int s:paths){bool ok=true;for(int q:paths)if(q!=s&&(q&s)==q){ok=false;break;}if(ok)minimal.insert(s);}bm=max(bm,(int)minimal.size());
// Independently construct each predicted cut-parent chain and compare actual masks.
set<int> pred; if(p<f)pred.insert(0);else{int active=1<<f;vector<int> chain(n,0);for(int t=n-1;t>=j;t--){int x=w[t];if(x<f)continue;int l=x-1;while(l>=0&&!(active>>l&1))--l;if(l<0)return 2;chain[x]=chain[l]|(1<<t);if(l<p&&p<=x)pred.insert(chain[x]);active|=1<<x;}}
if(pred!=minimal){cerr<<"mismatch n="<<n<<" f="<<f+1<<" word=";for(int x:w)cerr<<x+1<<",";cerr<<endl;return 3;}
++words;
}}while(next_permutation(b.begin(),b.end()));}
cout<<n<<" words "<<words<<" traces "<<bt<<" minimal "<<bm<<" exact masks PASS"<<endl;}}
