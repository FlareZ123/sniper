#include <array>
#include <iostream>
#include <map>
#include <tuple>
#include <vector>
using namespace std;
using Key=tuple<int,int,int,int>;
map<Key,long long> H;
int k,n; vector<int>w; long long full;
void leaf(){
 vector<vector<int>> p(k); for(int i=0;i<n;++i)p[w[i]].push_back(i);
 for(auto &v:p)if(v.empty())return;
 for(int a=0;a<k;++a)for(int b=a+1;b<k;++b){int q=0;for(int x:p[b])q+=(p[a].front()<x&&x<p[a].back());if(q>1)return;}
 ++full;
 for(int b=0;b<k;++b)for(int j=1;j+1<(int)p[b].size();++j){bool ok=false;for(int a=0;a<b;++a)ok|=p[a].front()<p[b][j]&&p[b][j]<p[a].back();if(!ok)return;}
 int s=0,r=0,g=0;for(int a=0;a<k;++a){if(p[a].size()==1){++s;continue;}bool maximal=true;for(int b=0;b<k;++b)if(p[b].front()<p[a].front()&&p[a].back()<p[b].back())maximal=false;r+=maximal;}
 for(int i=0;i+1<n;++i){bool ok=false;for(int a=0;a<k;++a)ok|=p[a].front()<=i&&i<p[a].back();g+=ok;}
 H[{n,g,s,r}]++;
}
void rec(int i){if(i==n){leaf();return;}for(w[i]=0;w[i]<k;++w[i])rec(i+1);}
int main(){for(k=1;k<=4;++k){H.clear();for(n=k;n<3*k;++n){w.assign(n,0);full=0;rec(0);cout<<"full "<<k<<" "<<n<<" "<<full<<"\n";}for(auto [key,v]:H){auto [n,g,s,r]=key;cout<<"event "<<k<<" "<<n<<" "<<g<<" "<<s<<" "<<r<<" "<<v<<"\n";}}}
