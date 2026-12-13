// Exact Landau enumeration and restricted monotone-interval realization search.
// g++ -O3 -std=c++17 bpg-obstructions-agent130.cpp -o bpg && ./bpg 16
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
int n,d[32]; long long cnt,miss,steps;
struct Source{int q,first;bool operator<(const Source&b)const{return q<b.q||(q==b.q&&first<b.first);}};
struct Sink{int q,pos;};
bool solveCore(vector<int> delta){
 vector<Source>P;vector<Sink>N;int neg=0;
 for(int x:delta){if(x>0)P.push_back({x,neg});else if(x<0){N.push_back({-x,neg});neg++;}}
 if(P.empty())return true;
 if(P.size()>N.size()){reverse(delta.begin(),delta.end());for(auto& x:delta)x=-x;return solveCore(delta);}
 sort(P.begin(),P.end());int a=P.size(),b=N.size();
 do{
  vector<int> rem;for(auto u:P)rem.push_back(u.q);
  auto go=[&](auto&&self,unsigned mask,int last)->bool{
   ++steps;if(mask==0)return all_of(rem.begin(),rem.end(),[](int x){return x==0;});
   int l=0;while(l<a&&rem[l]==0)l++;if(l==a)return false;
   set<pair<int,int>>tried;
   for(int j=0;j<b;j++)if(mask>>j&1){int q=N[j].q,r=l+q-1;if(r>=a||r<last)continue;int eligible=0;for(int i=0;i<a;i++)if(P[i].first<=j)eligible|=1<<i;
    if(!tried.emplace(q,eligible).second)continue;
    bool ok=true;for(int i=l;i<=r;i++)if(!rem[i]||!(eligible>>i&1)){ok=false;break;}if(!ok)continue;
    for(int i=l;i<=r;i++)rem[i]--;if(self(self,mask^(1u<<j),r))return true;for(int i=l;i<=r;i++)rem[i]++;
   }return false;
  };
  if(go(go,(1u<<b)-1,0))return true;
 }while(next_permutation(P.begin(),P.end()));return false;
}
bool solve(){vector<int>delta;int s=0;for(int i=0;i<n;i++){delta.push_back(d[i]-i);s+=d[i]-i;if(!s){if(!solveCore(delta))return false;delta.clear();}}return true;}
void landau(int i,int sum,int lo){if(i==n){if(sum==n*(n-1)/2){++cnt;if(!solve()){++miss;cout<<"BAD "<<n<<" ";for(int k=0;k<n;k++)cout<<d[k]<<",";cout<<endl;}}return;}for(int x=lo;x<n;x++){int s=sum+x;if(s<i*(i+1)/2)continue;if(s+(n-i-1)*x>n*(n-1)/2)break;if(s+(n-i-1)*(n-1)<n*(n-1)/2)continue;d[i]=x;landau(i+1,s,x);}}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):16;if(N<1||N>24)return 2;for(n=1;n<=N;n++){cnt=miss=0;landau(0,0,0);cout<<n<<" "<<cnt<<" missing="<<miss<<" cumulative_steps="<<steps<<endl;}}
