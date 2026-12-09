#include <algorithm>
#include <iostream>
#include <vector>
#include <numeric>
using namespace std;
int main(){for(int n=2;n<=9;n++){int bt=0,bm=0;
for(int f=0;f<n;f++){vector<int>b;for(int x=0;x<n;x++)if(x!=f)b.push_back(x);
do{for(int j=1;j<n;j++)for(int z=0;z<j;z++){
vector<int>w=b;w.insert(w.begin()+j,b[z]);vector<int>paths;
auto dfs=[&](auto&&self,int t,int used,int s)->void{
if(t==n){paths.push_back(s);return;}int p=w[t];
if(!(used>>p&1)){self(self,t+1,used|1<<p,s);return;}
for(int l=p-1;l>=0;l--)if(!(used>>l&1)){self(self,t+1,used|1<<l,s|1<<t);break;}
for(int r=p+1;r<n;r++)if(!(used>>r&1)){self(self,t+1,used|1<<r,s);break;}
};dfs(dfs,0,0,0);bt=max(bt,(int)paths.size());
int m=0;for(int s:paths){bool minimal=true;for(int q:paths)if(q!=s&&(q&s)==q){minimal=false;break;}m+=minimal;}bm=max(bm,m);
}}while(next_permutation(b.begin(),b.end()));}
cout<<n<<" traces "<<bt<<" minimal "<<bm<<endl;}}
