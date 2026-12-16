#include <array>
#include <algorithm>
#include <iostream>
#include <vector>
using namespace std;
int n; vector<int>a,c; vector<vector<int>> best; vector<vector<vector<int>>> wit; vector<int> cnt;
void go(int i,int occ,int lucky){if(i==n){cnt[lucky]++;return;}int p=a[i];if(!(occ>>p&1)){go(i+1,occ|(1<<p),lucky|(1<<p));return;}for(int d:{-1,1}){int q=p+d;while(q>=0&&q<n&&(occ>>q&1))q+=d;if(q>=0&&q<n)go(i+1,occ|(1<<q),lucky);}}
void gen(int i,int nd,int dup){if(dup>2||nd>n-2||nd+n-i<n-2)return;if(i==n){if(nd!=n-2)return; int typ=*max_element(c.begin(),c.end())==3?0:1;fill(cnt.begin(),cnt.end(),0);go(0,0,0);for(int s=1;s<(1<<n);s++)if(cnt[s]>best[typ][__builtin_popcount(s)]){int k=__builtin_popcount(s);best[typ][k]=cnt[s];wit[typ][k]=a;wit[typ][k].push_back(s);}return;}
for(int p=0;p<n;p++){a[i]=p;bool seen=c[p]++;gen(i+1,nd+!seen,dup+seen);c[p]--;}}
int main(){for(n=3;n<=8;n++){a.assign(n,0);c.assign(n,0);cnt.resize(1<<n);best.assign(2,vector<int>(n+1));wit.assign(2,vector<vector<int>>(n+1));gen(0,0,0);for(int t=0;t<2;t++)for(int k=1;k<=n-2;k++)if(best[t][k]){cout<<n<<" type "<<t<<" k "<<k<<" max "<<best[t][k]<<" word";for(int x:wit[t][k])cout<<' '<<x;cout<<'\n';}}}
