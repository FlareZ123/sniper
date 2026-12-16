// Exhaustive classification with <=1 high (6 or 7 directions) star.
#include <array>
#include <vector>
#include <cassert>
#include <iostream>
#include <algorithm>
#include <cstdint>
using namespace std;
int m(int x){x%=17;return x<0?x+17:x;}
int inv[17];int dir[289][289],proj[18][289];
int direction(int a,int b){int x=a%17-b%17,y=a/17-b/17;return x?m(y*inv[m(x)]):17;}
using Mask=uint32_t;
struct Search{
 int k,goal,high_inf,high_aff;Mask K; vector<int> pts={0,1},cand,ds;vector<Mask> extras={0,0};vector<int> high={0,0};int count[18][17]{}; int occupied[18]{}; uint64_t nodes=0,sol=0;
 Search(int k_,Mask K_,int d0,int d1,int hi,int ha):k(k_),goal(12-k_),high_inf(hi),high_aff(ha),K(K_){for(int i=0;i<18;i++)if(K>>i&1)ds.push_back(i);for(int d:ds){for(int a:pts){int z=proj[d][a];if(!count[d][z]++)occupied[d]++;}}for(int a=2;a<289;a++){int u=dir[0][a],v=dir[1][a];if(!(K>>u&1)&&u!=d0)continue;if(!(K>>v&1)&&v!=d1)continue;cand.push_back(a);}}
 bool add(int a,bool h,Mask &ea){for(int d:ds){int z=proj[d][a];if(count[d][z]>=k-1||(!count[d][z]&&occupied[d]>=(d==high_inf?6:4)))return false;}ea=0;int n=pts.size(),cts[18]={};for(int i=0;i<n;i++){int d=dir[pts[i]][a];if(++cts[d]>k-1)return false;if(!(K>>d&1)){ea|=1u<<d;if(__builtin_popcount(ea)>5-k+2*h||__builtin_popcount(extras[i]|(1u<<d))>5-k+2*high[i])return false;}}return true;}
 void dfs(int start,bool used){nodes++;if((int)pts.size()==goal){if(high_aff&&!used)return;sol++;cout<<k<<" "<<K<<" "<<high_inf<<" ";int a=-1;for(int j=0;j<(int)pts.size();j++)if(high[j])a=pts[j];cout<<a;for(int a:pts)cout<<" "<<a;cout<<"\n";return;}if((int)cand.size()-start<goal-(int)pts.size())return;for(int j=start;j<(int)cand.size();j++){int a=cand[j];for(int h=0;h<=int(high_aff&&!used);h++){Mask ea;if(!add(a,h,ea))continue;auto old=extras;for(int i=0;i<(int)pts.size();i++){int d=dir[pts[i]][a];if(!(K>>d&1))extras[i]|=1u<<d;}extras.push_back(ea);high.push_back(h);pts.push_back(a);for(int d:ds)if(!count[d][proj[d][a]]++)occupied[d]++;dfs(j+1,used||h);for(int d:ds)if(!--count[d][proj[d][a]])occupied[d]--;pts.pop_back();high.pop_back();extras=move(old);}}}
};
int main(){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(m(i*j)==1)inv[i]=j;for(int a=0;a<289;a++){for(int b=0;b<289;b++)if(a!=b)dir[a][b]=direction(a,b);for(int d=0;d<18;d++)proj[d][a]=d==17?a%17:m(a/17-d*(a%17));}for(int k:{4,5}){uint64_t cases=0,nodes=0,sol=0;for(Mask K=0;K<(1<<18);K++)if(__builtin_popcount(K)==k&&(K&((1<<17)|3))==((1<<17)|3)){vector<int>D={-1},H={-1};for(int d=0;d<18;d++)if(K>>d&1)H.push_back(d);else if(k==4)D.push_back(d);for(int d0:D)for(int d1:D)for(int h:H)for(int a=0;a<=int(k==4&&h==-1);a++){Search q(k,K,d0,d1,h,a);q.dfs(0,false);cases++;nodes+=q.nodes;sol+=q.sol;}}cerr<<"k="<<k<<" cases="<<cases<<" nodes="<<nodes<<" solutions="<<sol<<"\n";}}
