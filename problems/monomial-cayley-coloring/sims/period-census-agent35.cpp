#include <cassert>
#include <iostream>
#include <vector>
using namespace std;using ll=long long;
int m,anti,k;ll D,E;vector<ll> sizes,z,cur;vector<vector<ll>> a;ll tested;
bool valid(ll x){return 4*x>=E&&4*x<=3*E;}
bool dfs(int depth){
 if(depth==k){tested++;for(ll x:cur)if(!valid(x))return false;return true;}
 if(depth+1==k){const auto&v=a[depth];ll x=cur[0];for(ll t=0;t<sizes[depth];t++){tested++;if(valid(x)){int i=1;for(;i<m;i++)if(!valid((cur[i]+t*v[i])%E))break;if(i==m){z[depth]=t;for(int j=0;j<m;j++)cur[j]=(cur[j]+t*v[j])%E;return true;}}x+=v[0];if(x>=E)x-=E;}return false;}
 for(ll t=0;t<sizes[depth];t++){z[depth]=t;if(dfs(depth+1))return true;for(int i=0;i<m;i++){cur[i]+=a[depth][i];if(cur[i]>=E)cur[i]-=E;}}
 for(int i=0;i<m;i++)cur[i]=(cur[i]-(sizes[depth]*a[depth][i])%E+E)%E;return false;
}
int main(){ll cases=0,total=0;while(cin>>m>>anti>>D>>E>>k){assert(m>=1&&m<=150&&(anti==0||anti==1)&&D>=1&&D<=100000000&&E>=1&&D%E==0&&k>=0&&k<=20);sizes.resize(k);z.resize(k);cur.assign(m,0);a.assign(k,vector<ll>(m));ll prod=1;for(int i=0;i<k;i++){cin>>sizes[i];assert(sizes[i]>1&&sizes[i]<=D/prod);prod*=sizes[i];for(ll&v:a[i]){cin>>v;assert(0<=v&&v<E);}}assert(prod==D);
 tested=0;bool ok=dfs(0);cout<<m<<" "<<anti<<" "<<D<<" "<<tested<<" "<<ok<<endl;if(ok){cout<<"E="<<E<<" ";for(ll x:cur)cout<<x<<",";cout<<endl;return 1;}assert(tested==D);cases++;total+=D;}assert(cases==168&&total==967480464);cout<<"all "<<cases<<" cases, "<<total<<" characters rejected\n";}
