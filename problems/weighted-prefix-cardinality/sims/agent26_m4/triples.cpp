#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std; using W=int;
int len(W w){return 31-__builtin_clz((unsigned)w);}
W cmp(W x,W y){int a=len(x),b=len(y);if(a>b){swap(a,b);swap(x,y);}int k=b-a;if((y>>k)!=x)return 0;return (1<<k)|(y&((1<<k)-1));}
struct SP {
 array<unsigned,1024> mark{}; unsigned epoch=0;vector<W> q;
 bool push(W x){if(x==1)return false;if(x&&mark[x]!=epoch){assert(x>0&&x<(int)mark.size());mark[x]=epoch;q.push_back(x);}return true;}
 bool add(const vector<W>& C,const vector<W>& R,W w,vector<W>* res=nullptr){++epoch;if(!epoch){mark.fill(0);++epoch;}q.clear();for(W r:R)assert(push(r));
 for(W v:C)if(!push(cmp(v,w)))return false;
 for(W r:R)if(!push(cmp(r,w)))return false;
 for(size_t p=R.size();p<q.size();++p){W r=q[p];if(!push(cmp(r,w)))return false;for(W v:C)if(!push(cmp(r,v)))return false;}
 if(res)*res=q;return true;
 }
} sp;
int main(){int n,m;cin>>n>>m;vector<W> F(n),V(m);for(auto& w:F)cin>>w;for(auto& w:V)cin>>w;vector<W>C,R,T;for(W w:F){assert(sp.add(C,R,w,&T));R.swap(T);C.push_back(w);}vector<vector<W>> r(m);vector<vector<unsigned char>> ok(m,vector<unsigned char>(m));for(int i=0;i<m;i++)assert(sp.add(F,R,V[i],&r[i]));
 for(int i=0;i<m;i++){C=F;C.push_back(V[i]);for(int j=i+1;j<m;j++)if(sp.add(C,r[i],V[j]))ok[i][j]=ok[j][i]=1;}
 long long pairs=0,triples=0;
 for(int i=0;i<m;i++){C=F;C.push_back(V[i]);for(int j=i+1;j<m;j++){if(!ok[i][j]){cout<<i<<' '<<j<<'\n';pairs++;continue;}assert(sp.add(C,r[i],V[j],&T));C.push_back(V[j]);for(int k=j+1;k<m;k++)if(ok[i][k]&&ok[j][k]&&!sp.add(C,T,V[k])){cout<<i<<' '<<j<<' '<<k<<'\n';triples++;}C.pop_back();}}
 cerr<<"pairs="<<pairs<<" triples="<<triples<<'\n';
}
