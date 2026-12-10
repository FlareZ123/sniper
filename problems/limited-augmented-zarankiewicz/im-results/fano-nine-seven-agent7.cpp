#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std; using U=uint64_t;
struct Edge{int u,v;U s;vector<U> f;};
vector<Edge> E; vector<vector<int>> adj; vector<int> chosen,sol; long long nodes[64]; int goal=9;
U bit(int r,int c){return 1ULL<<(7*r+c);}
bool allowed(int a,U X){for(U f:E[a].f)if((f&X)==f)return false;return true;}
bool check(int a,U X){if(!allowed(a,X))return false;for(int e:chosen)if(!allowed(e,X))return false;return true;}
void color(const vector<int>& P,vector<int>& Q,vector<int>& col){vector<int> R=P; int c=0;while(!R.empty()){++c;vector<int> next,cl;for(int x:R){bool ok=true;for(int y:cl)if(adj[x][y]){ok=false;break;}if(ok){cl.push_back(x);Q.push_back(x);col.push_back(c);}else next.push_back(x);}R.swap(next);}}
bool dfs(vector<int> P,U X){int k=chosen.size();nodes[k]++;if(k==goal){sol=chosen;return true;}if((int)P.size()+k<goal)return false;U poss=0;for(int p:P)poss|=E[p].s;if(popcount(poss)/2+k<goal)return false; vector<int> Q,col;color(P,Q,col);for(int i=(int)Q.size()-1;i>=0;--i){if(col[i]+k<goal)return false;int a=Q[i];U Y=X|E[a].s;if(!check(a,Y))continue;vector<int> P2;chosen.push_back(a);for(int j=0;j<i;++j){int b=Q[j];if(adj[a][b]&&check(b,Y|E[b].s))P2.push_back(b);}if(dfs(move(P2),Y))return true;chosen.pop_back();}return false;}
int main(int argc,char** argv){if(argc>1)goal=atoi(argv[1]);vector<int> rows={3,5,6}; // removed Fano line {0,1,2}; Fano lines each other = point of removed line + pair from 3..6.
for(auto r:{25,97,42,82,76,52})rows.push_back(r); // 0:{3,4},{5,6}; 1:{3,5},{4,6}; 2:{3,6},{4,5}
U B=0;for(int i=0;i<9;++i)B|=(U)rows[i]<<(7*i);vector<int> H;for(int u=0;u<63;++u)if(!(B>>u&1))H.push_back(u);
for(int u:H)for(int v:H)if(u<v){int i=u/7,j=u%7,p=v/7,q=v%7;U s=(1ULL<<u)|(1ULL<<v);vector<U> F;if(i!=p&&j!=q)F.push_back(bit(i,q)|bit(p,j));for(int k=0;k<9;++k)if(k!=i&&k!=p)for(int l=0;l<7;++l)if(l!=j&&l!=q)F.push_back(bit(k,l)|bit(k,j)|bit(k,q)|bit(i,l)|bit(p,l));for(U &f:F)f&=~(B|s);sort(F.begin(),F.end());F.erase(unique(F.begin(),F.end()),F.end());if(F[0]==0)continue;vector<U> G;for(U f:F){bool ok=true;for(U g:G)if((g&f)==g){ok=false;break;}if(ok)G.push_back(f);}E.push_back({u,v,s,G});}
int N=E.size();adj.assign(N,vector<int>(N));int num=0;for(int a=0;a<N;++a)for(int b=a+1;b<N;++b)if(!(E[a].s&E[b].s)&&allowed(a,E[b].s)&&allowed(b,E[a].s)){adj[a][b]=adj[b][a]=1;num++;}
cerr<<"N="<<N<<" adjacency="<<num<<" target="<<goal<<endl;vector<int> P;for(int a=0;a<N;++a)P.push_back(a);sort(P.begin(),P.end(),[&](int a,int b){return count(adj[a].begin(),adj[a].end(),1)>count(adj[b].begin(),adj[b].end(),1);});bool yes=dfs(P,0);cout<<"result "<<yes<<endl;for(int i:sol)cout<<E[i].u<<","<<E[i].v<<" ";cout<<endl;for(int i=0;i<=goal;++i)cout<<nodes[i]<<" ";cout<<endl;}
