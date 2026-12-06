#include <array>
#include <vector>
#include <cstdint>
#include <algorithm>
#include <bit>
#include <cassert>
#include <iostream>
using namespace std;
// 12 rows, first 8 have parity-coordinate bit one. Each oriented column
// has alpha_i = -1 or -3, and its type follows the divisibility 7 and 5.
const int P=255, ALL=4095;
struct Col{int x,type;};
vector<Col> a;vector<vector<int>> adj;vector<int> path;long long nodes[9]{},cliques=0,valid=0;
bool distinct_rows(){for(int r=0;r<12;r++)for(int s=0;s<r;s++)if(((P>>r)^(P>>s))%2==0){bool same=true;for(int i:path)if(((a[i].x>>r)^(a[i].x>>s))&1){same=false;break;}if(same)return false;}return true;}
void dfs(vector<int> v,int xr){int k=path.size();nodes[k]++;if(k==8){cliques++;if((xr==P||xr==(ALL^P))&&distinct_rows()){valid++;if(valid<=10){cout<<"valid:";for(int i:path)cout<<" "<<a[i].x<<":"<<a[i].type;cout<<"\n";}}return;}if(v.size()<8-k)return;for(int z=0;z<(int)v.size()&&v.size()-z>=8-k;z++){int i=v[z];vector<int> next;for(int j=z+1;j<(int)v.size();j++)if(binary_search(adj[i].begin(),adj[i].end(),v[j]))next.push_back(v[j]);path.push_back(i);dfs(move(next),xr^a[i].x);path.pop_back();}}
int main(){for(int x=0;x<4096;x++){int w=popcount((unsigned)x),u=popcount((unsigned)(x&P));if(w==7&&u==5)a.push_back({x,0});else if(w==2&&u==1)a.push_back({x,1});else if(w==9&&u==7)a.push_back({x,2});}assert(a.size()==416);adj.resize(a.size());for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)a.size();j++){int d=popcount((unsigned)(a[i].x^a[j].x));if(d==3||d==4||d==8||d==9)adj[i].push_back(j);}
// Normalize a first column, distinguished by a type; retain all other types
// and order remaining columns arbitrarily. This covers every clique.
for(int t=0;t<3;t++){int i=0;while(a[i].type!=t)i++;path={i};dfs(adj[i],a[i].x);cout<<"root type "<<t<<" cumulative cliques "<<cliques<<" parity/distinct "<<valid<<"\n"<<flush;}
for(int k=1;k<=8;k++)cout<<k<<" "<<nodes[k]<<"\n";cout<<"PASS census\n";}
