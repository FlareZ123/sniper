#define main oldmain
#include "rank5_t1_agent26.cpp"
#undef main
#include <cstdint>
long long nodes,checks;vector<W> V;vector<int> scores;vector<vector<unsigned char>> E;
bool search(vector<int> ids,vector<W>&C,const vector<W>&R,int B){++nodes;if(B<0){cerr<<"WITNESS ";for(W w:C)cerr<<w<<' ';cerr<<'\n';return false;}
 vector<int> keep;for(int v:ids){++checks;if(sp.add(C,R,V[v]))keep.push_back(v);}ids.swap(keep);if(ids.empty())return true;
 stable_sort(ids.begin(),ids.end(),[](int a,int b){return scores[a]>scores[b];});
 vector<vector<int>> colors;for(int v:ids){size_t i=0;for(;i<colors.size();++i){bool ok=true;for(int u:colors[i])if(E[v][u]){ok=false;break;}if(ok)break;}if(i==colors.size())colors.emplace_back();colors[i].push_back(v);}
 vector<int> order,ub;int bound=0;for(auto&c:colors){int mx=0;for(int v:c){mx=max(mx,scores[v]);order.push_back(v);ub.push_back(bound+mx);}bound+=mx;}
 for(int p=(int)order.size()-1;p>=0;--p){if(ub[p]<=B)return true;int v=order[p];vector<W>S;++checks;assert(sp.add(C,R,V[v],&S));vector<int> nxt;for(int h=0;h<p;++h)if(E[v][order[h]])nxt.push_back(order[h]);C.push_back(V[v]);if(!search(nxt,C,S,B-scores[v]))return false;C.pop_back();}
 return true;
}
int main(){int j,s,B,k;while(cin>>j>>s>>B>>k){vector<W>C,R;high.clear();V.clear();nodes=checks=0;for(int i=0;i<k;++i){W w;cin>>w;vector<W>S;assert(sp.add(C,R,w,&S));C.push_back(w);R=S;}pool(s);for(W w:high)if(cost(ac(w),j,s-bc(w))>0&&sp.add(C,R,w))V.push_back(w);
 int N=V.size();scores.resize(N);E.assign(N,vector<unsigned char>(N));for(int u=0;u<N;++u){scores[u]=cost(ac(V[u]),j,s-bc(V[u]));vector<W>S;assert(sp.add(C,R,V[u],&S));C.push_back(V[u]);for(int v=0;v<u;++v)if(sp.add(C,S,V[v]))E[u][v]=E[v][u]=1;C.pop_back();}
 vector<int> ids(N);iota(ids.begin(),ids.end(),0);bool ok=search(ids,C,R,B);cout<<(ok?"PASS":"FAIL")<<' '<<N<<' '<<nodes<<' '<<checks<<'\n';cout.flush();}
}
