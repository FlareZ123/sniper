#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using I=long long;
using Wide=__int128_t;
I checked(Wide x){assert(x>-Wide(LLONG_MAX)&&x<Wide(LLONG_MAX));return I(x);}
int n,m,b;
vector<vector<I>> forms;
set<vector<I>> rays;
vector<int> chosen;
I gcdrow(const vector<I>&v){I g=0;for(auto x:v)g=gcd(g,x);return g;}
void go(){
 vector<vector<I>> a;for(auto k:chosen)a.push_back(forms[k]);
 vector<int> piv;int r=0;
 for(int j=0;j<n && r<n-1;j++){
  int t=r;while(t<n-1&&a[t][j]==0)t++;
  if(t==n-1)continue;
  swap(a[r],a[t]);piv.push_back(j);
  for(int i=r+1;i<n-1;i++)if(a[i][j]){
   I p=a[r][j],q=a[i][j];for(int k=j;k<n;k++)a[i][k]=checked(Wide(p)*a[i][k]-Wide(q)*a[r][k]);I g=gcdrow(a[i]);if(g)for(auto &x:a[i])x/=g;
  }
  r++;
 }
 if(r!=n-1)return;
 int free=0;while(find(piv.begin(),piv.end(),free)!=piv.end())free++;
 vector<I> v(n,0);v[free]=1;
 for(int i=n-2;i>=0;i--){int j=piv[i];I q=0;for(int k=j+1;k<n;k++)q=checked(Wide(q)-Wide(a[i][k])*v[k]);I p=a[i][j];for(auto &x:v)x=checked(Wide(x)*p);v[j]=q;I g=gcdrow(v);for(auto &x:v)x/=g;}
 for(int s:{1,-1}){
  bool ok=true;for(int i=0;i<b;i++){I z=0;for(int j=0;j<n;j++)z=checked(Wide(z)+Wide(forms[i][j])*v[j]*s);if(z<0){ok=false;break;}}
  if(ok){for(auto x:v)assert(x>=-120&&x<=120);auto w=v;for(auto &x:w)x*=s;rays.insert(w);}
 }
}
void dfs(int i){if((int)chosen.size()==n-1){go();return;}for(int k=i;k<=m-(n-1-(int)chosen.size());k++){chosen.push_back(k);dfs(k+1);chosen.pop_back();}}
int main(){cin>>n>>m>>b;assert(n==6 && m>0 && b>0 && b<=m);forms.assign(m,vector<I>(n));for(auto &r:forms)for(auto &v:r){cin>>v;assert(v>=-1&&v<=1);}dfs(0);for(auto &v:rays){for(auto x:v)cout<<x<<' ';cout<<'\n';}}
