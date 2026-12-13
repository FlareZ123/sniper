#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <fstream>
#include <cstdint>
#include <cstdlib>
using namespace std;
constexpr int P=5, T=24;
struct V {int x,y;};
vector<V> vec;
int inv[P]={0,1,3,2,4};
int mod(int x){x%=P; return x<0?x+P:x;}
struct Rel{vector<pair<int,int>> items; array<uint8_t,T+2> row{}; bool pure; int count;};
vector<Rel> bymax[T];
struct Basis{array<array<uint8_t,T+2>,T> rows{}; uint32_t mask=0; bool add(array<uint8_t,T+2> a){for(int i=0;i<T;i++){if(!a[i])continue;if((mask>>i)&1){int c=a[i];for(int j=i;j<T+2;j++)a[j]=mod(a[j]-c*rows[i][j]);}else{int c=inv[a[i]];for(int j=i;j<T+2;j++)a[j]=mod(a[j]*c);rows[i]=a;mask|=1u<<i;return true;}}return a[T]==0&&a[T+1]==0;}};
int counts[T], limits[T], rem[T+1];
vector<int> sequence;
uint64_t nodes[T+1]{}, leaves=0;
int target=22; ofstream out;
void build(int start,int len,int x,int y){if(len>=2&&x%P==0&&y%P==0){Rel a; a.pure=sequence.front()==sequence.back(); for(int i:sequence){if(a.items.empty()||a.items.back().first!=i)a.items.push_back({i,1});else a.items.back().second++;a.row[i]=(a.row[i]+1)%P;}a.row[T]=mod(-x/P);a.row[T+1]=mod(-y/P);a.count=a.items.back().second;bymax[sequence.back()].push_back(a);}if(len==P)return;for(int i=start;i<T;i++){sequence.push_back(i);build(i,len+1,x+vec[i].x,y+vec[i].y);sequence.pop_back();}}
bool extend(int k,int c,Basis &b){for(auto &r:bymax[k]){if(r.count>c)continue;if(r.pure)continue;bool good=true,large=false;for(auto [i,m]:r.items){if(counts[i]<m){good=false;break;}if(counts[i]==P)large=true;}if(!good)continue;if(large||!b.add(r.row))return false;}return true;}
void dfs(int k,int sum,const Basis &b){nodes[k]++;if(k==T){if(sum==target){leaves++;for(int i=0;i<T;i++)out<<counts[i]<<(i==T-1?'\n':' ');}return;}int low=max(0,target-sum-rem[k+1]);int hi=min(limits[k],target-sum);for(int c=hi;c>=low;c--){counts[k]=c;Basis n=b;if(!extend(k,c,n))continue;dfs(k+1,sum+c,n);}counts[k]=0;}
int main(int argc,char**argv){if(argc>1)target=atoi(argv[1]);out.open(argc>2?argv[2]:"profiles.txt");if(!out)return 2;vec={{1,0},{0,1},{4,0},{0,4},{2,0},{3,0},{0,2},{0,3}};for(int x=1;x<P;x++)for(int y=1;y<P;y++)vec.push_back({x,y});build(0,0,0,0);int nrel=0;for(auto &v:bymax)nrel+=v.size();cerr<<"relations "<<nrel<<'\n';for(int a=5;a>=1;a--)for(int b=a;b>=1;b--){counts[0]=a;counts[1]=b;for(int i=2;i<T;i++)limits[i]=vec[i].y==0?a:b;rem[T]=0;for(int i=T-1;i>=2;i--)rem[i]=rem[i+1]+limits[i];Basis q;uint64_t old=leaves;dfs(2,a+b,q);cerr<<"a b "<<a<<' '<<b<<" leaves "<<leaves-old<<" total "<<leaves<<'\n';}for(int i=0;i<=T;i++)cerr<<i<<' '<<nodes[i]<<'\n';if(nrel!=4754||(target==22&&leaves!=28)||(target==25&&leaves!=0))return 1;}
