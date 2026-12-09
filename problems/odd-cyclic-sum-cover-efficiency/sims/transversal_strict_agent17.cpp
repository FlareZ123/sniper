#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
int p,c,k,slack,f[256],cnt[256][256],dups[256];uint64_t nodes=0;
int mod(int x,int n){x%=n;return x<0?x+n:x;}
pair<int,int> target(int x,int v){x=mod(x,p);v=mod(v,c);if(x>k){x=p-x;v=mod(-v,c);}return {x,v};}
bool add(int x,int v){if(cnt[x][v]++)dups[x]++;return dups[x]<=slack;}
void rem(int x,int v){if(--cnt[x][v])dups[x]--;}
bool dfs(int i){nodes++;if(i>k)return true;int lo=i==1?1:0,hi=i==1?2:c;for(int z=lo;z<hi;z++){f[i]=z;bool ok=true;vector<pair<int,int>> changes;for(int j=1;j<i&&ok;j++){auto a=target(i+j,z+f[j]),b=target(i-j,z-f[j]);changes.push_back(a);ok=add(a.first,a.second);if(!ok)break;changes.push_back(b);ok=add(b.first,b.second);}if(ok&&dfs(i+1))return true;for(auto a:changes)rem(a.first,a.second);}return false;}
int main(int argc,char**argv){if(argc<3)return 2;p=atoi(argv[1]);c=atoi(argv[2]);k=(p-1)/2;slack=(p-3)/2-c;if(slack<0||p%2==0||c%2==0||p>255||c>255)return 2;bool yes=dfs(1);cout<<"p="<<p<<" c="<<c<<" found="<<yes<<" nodes="<<nodes<<" f=";if(yes)for(int i=1;i<=k;i++)cout<<f[i]<<",";cout<<"\n";}
