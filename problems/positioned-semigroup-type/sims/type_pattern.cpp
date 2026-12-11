#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <iostream>
#include <map>
#include <numeric>
#include <queue>
#include <random>
#include <vector>
using namespace std;using ll=long long;
long long tested=0,positioned=0,positioned4=0;map<vector<int>,long long>hist;
void test(array<int,4> a){
 int m=a[0];if(gcd(gcd(m,a[1]),gcd(a[2],a[3]))!=1)return;
 vector<ll>w(m,1LL<<60);w[0]=0;using P=pair<ll,int>;priority_queue<P,vector<P>,greater<P>>q;q.emplace(0,0);
 while(!q.empty()){auto [v,r]=q.top();q.pop();if(v!=w[r])continue;for(int i=1;i<4;i++){ll n=v+a[i];int nr=(r+a[i])%m;if(n<w[nr])w[nr]=n,q.emplace(n,nr);}}
 for(int i=1;i<4;i++)for(int j=0;j<4;j++)if(i!=j&&a[i]>=a[j]&&a[i]-a[j]>=w[(a[i]-a[j])%m])return;
 tested++;ll W=*max_element(w.begin(),w.end());vector<ll>pf;
 for(int r=0;r<m;r++){bool maximal=true;for(int i=1;i<4;i++)if(w[r]+a[i]==w[(r+a[i])%m]){maximal=false;break;}if(!maximal)continue;ll d=m+W-w[r];if(d<w[d%m])return;if(w[r]!=W)pf.push_back(w[r]-m);}
 positioned++;if(pf.size()==3)positioned4++;if(pf.size()>3){cout<<"COUNTEREXAMPLE ";for(int v:a)cout<<v<<",";cout<<" W="<<W<<" pf=";for(ll v:pf)cout<<v<<",";cout<<endl;exit(0);}vector<int> masks;
 for(ll p:pf){ll v=W-p;int mask=0;for(int i=1;i<4;i++)if(v>=a[i]&&v-a[i]>=w[(v-a[i])%m])mask|=1<<(i-1);masks.push_back(mask);}sort(masks.begin(),masks.end());hist[masks]++;
 if(pf.size()==3&&hist[masks]==1){cout<<"new type4 pattern ";for(int v:masks)cout<<v<<",";cout<<" g=";for(int v:a)cout<<v<<",";cout<<" W="<<W<<" min=";for(ll p:pf)cout<<W-p<<",";cout<<endl;}
}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):100;mt19937 rng(37);for(int m=4;m<=N;m++)for(int a=m+1;a<=N;a++)for(int b=a+1;b<=N;b++)for(int c=b+1;c<=N;c++)test({m,a,b,c});int reps=argc>2?atoi(argv[2]):100000;for(int i=0;i<reps;i++){int m=5+rng()%300;array<int,4>a={m,m+1+(int)(rng()%(m*10)),m+1+(int)(rng()%(m*10)),m+1+(int)(rng()%(m*10))};sort(a.begin(),a.end());if(adjacent_find(a.begin(),a.end())!=a.end())continue;test(a);}cout<<"tested "<<tested<<" positioned "<<positioned<<" type4 "<<positioned4<<"\n";for(auto [k,v]:hist){for(int i:k)cout<<i<<",";cout<<": "<<v<<"\n";}}
