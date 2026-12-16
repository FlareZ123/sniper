// Exact finite certificate: all additive mod6 8x8 patterns, and ternary tagged ladder.
// C++17; assertions must be enabled. No cutoff on repetitive path length.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <set>
using namespace std; using U=uint64_t;
struct Checker {
 int W,N,V,cur=0,stamp=0,cs=0,ds=0;
 vector<vector<int>>adj;vector<int>C,seen,comp,dseen,dist;vector<U>am;
 long long checks=0,dfsCalls=0,middle=0;
 Checker(int w,int n):W(w),N(n),V(w*n),adj(V),C(V,-1),seen(V*V),comp(V*V),dseen(V*V),dist(V*V),am(V){assert(V<=64);for(int i=0;i<V;i++)for(int j=0;j<V;j++)if((abs(i-j)==1&&i/W==j/W)||abs(i-j)==W){adj[i].push_back(j);am[i]|=U(1)<<j;}}
 template<class F> void moves(int z,F fn){int a=z/V,b=z%V;for(int x:adj[a])if(x<=cur)for(int y:adj[b])if(y<=cur&&x!=y&&C[x]==C[y])fn(x*V+y);}
 U mask(int z){return (U(1)<<(z/V))|(U(1)<<(z%V));}
 bool dfs(int z,U used,int a){++dfsCalls;if(z/V==a)return true;array<int,16>t;int k=0;moves(z,[&](int w){if(dseen[w]==ds&&!(used&mask(w)))t[k++]=w;});sort(t.begin(),t.begin()+k,[&](int x,int y){return dist[x]<dist[y];});for(int j=0;j<k;j++)if(dfs(t[j],used|mask(t[j]),a))return true;return false;}
 bool middleTest(vector<int>const&Q,int a,int b){++middle;++ds;vector<int>q;for(int z:Q)if(z/V==a){dseen[z]=ds;dist[z]=0;q.push_back(z);}for(size_t i=0;i<q.size();i++)moves(q[i],[&](int w){if(dseen[w]!=ds&&comp[w]==cs&&w/V!=b&&w%V!=a){dseen[w]=ds;dist[w]=dist[q[i]]+1;q.push_back(w);}});vector<int>S;for(int z:Q)if(z%V==b&&dseen[z]==ds)S.push_back(z);sort(S.begin(),S.end(),[&](int x,int y){return dist[x]<dist[y];});for(int z:S)if(dfs(z,mask(z),a))return true;return false;}
 bool badcol(int c){++checks;cur=(c+1)*W-1;++stamp;for(int v=c*W;v<=cur;v++)for(int u=0;u<=cur;u++)if(u!=v&&C[v]==C[u]&&seen[v*V+u]!=stamp){++cs;vector<int>Q{v*V+u};seen[Q[0]]=stamp;comp[Q[0]]=cs;U A=0,B=0;for(size_t i=0;i<Q.size();i++){int z=Q[i];A|=U(1)<<(z/V);B|=U(1)<<(z%V);moves(z,[&](int w){if(seen[w]!=stamp){seen[w]=stamp;comp[w]=cs;Q.push_back(w);}});}for(U q=A;q;q&=q-1){int a=__builtin_ctzll(q);for(U t=am[a]&B;t;t&=t-1){int b=__builtin_ctzll(t);if(middleTest(Q,a,b))return true;}}}return false;}
};
bool suffixfree(vector<int>const&w){int n=w.size();for(int d=1;2*d<=n;d++){bool eq=true;for(int i=0;i<d;i++)if(w[n-1-i]!=w[n-1-i-d]){eq=false;break;}if(eq)return false;}return true;}
bool ternaryParity(vector<int>const&w){return all_of(w.begin(),w.end(),[&](int a){return a%2==w[0]%2;})&&set<int>(w.begin(),w.end()).size()==3;}
bool periodSix(vector<int>const&w){return w.size()==8&&w[0]==w[6]&&w[1]==w[7]&&set<int>(w.begin(),w.end()).size()==6;}
struct Additive {
 Checker X{8,8};vector<int>f{0},s;long long rowCount=0,passRow=0,typed[2]={0,0};vector<long long>counts=vector<long long>(9);
 void cols(vector<int>const&D){int n=s.size();++counts[n];if(n==8){bool a=periodSix(f)&&ternaryParity(s),b=ternaryParity(f)&&periodSix(s);assert(a!=b);++typed[b];return;}for(int d:D){int x=(s.back()+d)%6;s.push_back(x);if(suffixfree(s)){for(int r=0;r<8;r++)X.C[n*8+r]=(f[r]+x)%6;if(!X.badcol(n))cols(D);}s.pop_back();}}
 void rows(){int n=f.size();if(n==8){++rowCount;for(int r=0;r<8;r++)X.C[r]=f[r];vector<int>D;for(int d=1;d<6;d++){for(int r=0;r<8;r++)X.C[8+r]=(f[r]+d)%6;if(!X.badcol(1))D.push_back(d);}if(D.empty())return;++passRow;s={0};cols(D);return;}
 for(int x=0;x<6;x++){if(n==1&&x>3)continue;f.push_back(x);if(suffixfree(f))rows();f.pop_back();}}
 void run(){rows();assert(rowCount==38352&&passRow==25135);assert((counts==vector<long long>{0,25135,52410,9472,2732,602,190,172,154}));assert(typed[0]==88&&typed[1]==66);assert(X.checks==409344);cout<<"PASS additive rows "<<rowCount<<" survivors "<<counts.back()<<" types "<<typed[0]<<" "<<typed[1]<<" checks "<<X.checks<<" middle "<<X.middle<<" dfs "<<X.dfsCalls<<endl;}
};
struct Ladder {
 Checker X{2,22};vector<int>g;vector<long long>counts=vector<long long>(23);
 void rec(){int n=g.size();++counts[n];if(n==22)return;for(int x=0;x<3;x++){if(n==0&&x>0)continue;if(n==1&&x>1)continue;g.push_back(x);if(suffixfree(g)){for(int r=0;r<2;r++)X.C[n*2+r]=3*r+x;if(!X.badcol(n))rec();}g.pop_back();}}
 void run(){rec();assert((counts==vector<long long>{1,1,1,2,3,5,7,9,11,13,15,16,16,15,14,13,10,8,6,3,2,1,0}));assert(X.checks==234);cout<<"PASS tagged ternary ladder max 21, checks "<<X.checks<<" middle "<<X.middle<<" dfs "<<X.dfsCalls<<endl;}
};
int main(){Additive{}.run();Ladder{}.run();}
