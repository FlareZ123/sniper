#define main enum_main
#include "multi_rank5_agent4.cpp"
#undef main
#include <random>
#include <numeric>
#include <set>
#include <climits>
int gg(int r,int s){if(s<0)return 0;int pow=1;for(int z=0;z<s;++z)pow*=3;if(!r)return pow;int v=pow,ans=0,bin=1;for(int k=0;k<=s;++k){ans+=bin*v;v/=3;bin=bin*(k+r)/(k+1);}return ans;}
int cc(int a,int j,int k){return a<j?gg(j-a,k):(1<<(a-j))*gg(0,k-a+j);}
using Part=vector<vector<int>>;
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);int m,j,s,rs,B,n,ne;while(cin>>m>>j>>s>>rs>>B>>n){vector<W>C(n),R,T;for(W &w:C)cin>>w;cin>>ne;set<W>ex;for(int i=0,w;i<ne;i++){cin>>w;ex.insert(w);}vector<W>fixed;int seen[6][16]={};bool valid=true;
 for(W w:C){if(ac(w)>0&&ac(w)<=rs&&seen[ac(w)][bc(w)]++)valid=false;if(!sp.add(fixed,R,w,&T))valid=false;R=T;fixed.push_back(w);}
 if(!valid){cout<<"COLLISION\n"<<flush;continue;}
 vector<W>V;vector<int>score;for(int l=3;l<=5+s;l++)for(W w=1<<l;w<1<<(l+1);w++){int a=ac(w),b=bc(w);if(a<1||a>5||b<2||b>s||!cc(a,j,s-b)||ex.count(w)||find(C.begin(),C.end(),w)!=C.end()||(a<=rs&&seen[a][b]))continue;if(sp.add(C,R,w)){V.push_back(w);score.push_back(cc(a,j,s-b));}}
 int N=V.size();if(N==0){cout<<"PASS 0 0\n"<<flush;continue;}vector<vector<unsigned char>>edge(N,vector<unsigned char>(N));vector<int>deg(N);for(int u=0;u<N;u++){assert(sp.add(C,R,V[u],&T));C.push_back(V[u]);for(int v=0;v<u;v++)if(!(ac(V[u])<=rs&&ac(V[u])==ac(V[v])&&bc(V[u])==bc(V[v]))&&sp.add(C,T,V[v])){edge[u][v]=edge[v][u]=1;deg[u]++;deg[v]++;}C.pop_back();}
 vector<int>ord(N);iota(ord.begin(),ord.end(),0);mt19937 rng(12345);vector<pair<int,Part>> parts;int ub=INT_MAX;
 for(int mode=0;mode<24;mode++){
   if(mode>=4)shuffle(ord.begin(),ord.end(),rng);
   stable_sort(ord.begin(),ord.end(),[&](int a,int b){if(mode%4==0)return score[a]>score[b];if(mode%4==1)return deg[a]<deg[b];if(mode%4==2)return (long long)score[a]*(N-deg[a])>(long long)score[b]*(N-deg[b]);return (long long)score[a]*(deg[b]+1)>(long long)score[b]*(deg[a]+1);});
   Part p;vector<int>maxw;
   for(int v:ord){int best=-1,inc=score[v];for(int c=0;c<(int)p.size();c++){int delta=max(0,score[v]-maxw[c]);if(delta>inc)continue;bool ok=true;for(int u:p[c])if(edge[v][u]){ok=false;break;}if(ok&&(best==-1||delta<inc||(delta==inc&&p[c].size()>p[best].size()))){best=c;inc=delta;if(!inc&&mode%2==0)break;}}
    if(best==-1){p.push_back({v});maxw.push_back(score[v]);}else{p[best].push_back(v);maxw[best]=max(maxw[best],score[v]);}}
   int bound=accumulate(maxw.begin(),maxw.end(),0);ub=min(ub,bound);if(bound<=B){cout<<"PASS "<<bound<<' '<<N<<'\n'<<flush;break;}parts.push_back({bound,move(p)});
 }
 if(ub<=B)continue;
 sort(parts.begin(),parts.end(),[](auto &a,auto &b){return a.first<b.first;});
 cout<<"GRAPH "<<N<<' '<<parts.size()<<' '<<ub<<'\n';for(W w:V)cout<<w<<' ';cout<<'\n';
 for(int u=0;u<N;u++){for(int k=0;k<N;k+=64){unsigned long long z=0;for(int v=k;v<min(N,k+64);v++)if(edge[u][v])z|=1ull<<(v-k);cout<<z<<' ';}cout<<'\n';}
 for(auto &[bound,p]:parts){cout<<p.size()<<'\n';for(auto &cl:p){for(int v:cl)cout<<v<<' ';cout<<'\n';}}cout<<flush;
 }return 0;}
