#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int N,P;vector<vector<int>> out;vector<vector<bool>> edge;vector<pair<int,int>> path;vector<uint64_t> count_by_p;uint64_t nodes=0;
void visit(){++nodes;int k=path.size();auto [x,y]=path.back();if(edge[x][path[0].second]){count_by_p[k]++;return;}if(k==P)return;for(int a:out[x])if(a<path[0].second)for(int b:out[y]){bool good=!edge[a][b];for(int i=0;i<k&&good;i++){auto [u,v]=path[i];if(i>0&&edge[a][v])good=false;if(i+1<k&&edge[u][a]&&edge[v][b])good=false;}if(good){path.emplace_back(a,b);visit();path.pop_back();}}}
int main(int argc,char**argv){N=1<<stoi(argv[1]);P=stoi(argv[2]);out.resize(N+1);edge.assign(N+1,vector<bool>(N+1));count_by_p.resize(P+1);for(int s=1;s<=N;s*=2)for(int i=0;i+s<=N;i+=s){out[i].push_back(i+s);edge[i][i+s]=true;}for(int b=1;b<=N;b++)for(int a=0;a<b;a++){path={{a,b}};visit();}uint64_t sum=0;for(int k=1;k<=P;k++){cout<<k<<":"<<count_by_p[k]<<" ";sum+=count_by_p[k];}cout<<"total="<<sum<<" nodes="<<nodes<<"\n";if(N==128&&P==5)assert(sum==48219);if(N==256&&P==5)assert(sum==223781);}
