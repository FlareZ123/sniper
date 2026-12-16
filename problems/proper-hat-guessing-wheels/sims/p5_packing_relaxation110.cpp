// Check the local profile tests on the explicit four-class partition.
#define main previous_main
#include "p5_pair_graph110.cpp"
#undef main
int main() {
 const vector<vector<pair<int,int>>> E={
 {{0,1},{0,2},{0,3},{1,7},{2,6},{4,6},{4,7},{4,8},{5,7},{5,8},{6,9},{8,9}},
 {{0,4},{0,5},{0,6},{1,2},{2,8},{3,4},{3,6},{4,9},{5,9},{6,8},{7,8},{7,9}},
 {{0,7},{0,8},{0,9},{1,3},{1,4},{1,6},{2,3},{2,4},{3,9},{4,5},{5,6},{6,7}},
 {{1,5},{1,8},{1,9},{2,5},{2,7},{2,9},{3,5},{3,7},{3,8}}};
 int cnt[10][10]={};
 for(auto& es:E) {
   Graph g{};
   for(auto [u,v]:es){add(g,u,v);cnt[u][v]++;}
   for(int h=0;h<10;h++)assert(local(g,h));
 }
 for(int u=0;u<10;u++)for(int v=u+1;v<10;v++)assert(cnt[u][v]==1);
 cout<<"PASS all 40 local profiles and exact partition\n";
}
