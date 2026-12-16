#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <bitset>
#include <chrono>
using namespace std;constexpr int p=5,q=25,N=500;using BS=bitset<N>;
int m(int x){x%=p;if(x<0)x+=p;return x;}int add(int a,int b){return m(a%p+b%p)+p*m(a/p+b/p);}int neg(int a){return m(-(a%p))+p*m(-(a/p));}int sub(int a,int b){return add(a,neg(b));}int mul(int a,int b){return m(a%p*(b%p)+2*(a/p)*(b/p))+p*m(a%p*(b/p)+a/p*(b%p));}
struct C{int b,a,c0,c1,type;array<int,q>cs,ls;};vector<C>cs;vector<BS>adj;long long nodes=0;int best=0;vector<int>cur,bestset;
void color(BS P,vector<int>&order,vector<int>&bounds){int c=0;while(P.any()){c++;BS Q=P;for(int v=0;v<(int)cs.size();v++)if(Q[v]){order.push_back(v);bounds.push_back(c);P.reset(v);Q.reset(v);Q&=~adj[v];}}}
void dfs(BS P){nodes++;if(cur.size()+P.count()<=best)return;vector<int>ord,col;color(P,ord,col);for(int i=(int)ord.size()-1;i>=0;i--){if(cur.size()+col[i]<=best)return;int v=ord[i];if(!P[v])continue;cur.push_back(v);BS Q=P&adj[v];if(Q.any())dfs(Q);else if(cur.size()>best){best=cur.size();bestset=cur;cerr<<"best "<<best<<" nodes "<<nodes<<"\n";}cur.pop_back();P.reset(v);}}
int main(){for(int b=0;b<q;b+=p)for(int a=1;a<p;a++)for(int x=0;x<p;x++)for(int y=0;y<p;y++){C z{b,a,a+p*x,p-a+p*y,(b/p)*4+a-1};for(int t=0;t<q;t++){z.cs[t]=add(add(mul(sub(1,t),z.c0),mul(t,z.c1)),mul(mul(t,sub(1,t)),b));z.ls[t]=m(a+mul(b,t)%p);}cs.push_back(z);}adj.resize(cs.size());for(int i=0;i<cs.size();i++)for(int j=0;j<i;j++){auto a=cs[i],b=cs[j];if(a.type==b.type)continue;int n=0;bool ok=1;for(int t=0;t<q;t++)if(a.cs[t]==b.cs[t]){n++;if(a.ls[t]==b.ls[t])ok=0;}if(ok&&n==(a.b==b.b?1:2)){adj[i].set(j);adj[j].set(i);}}
 for(int type=0;type<20;type++){int v=type*25;cur={v};BS P=adj[v];for(int j=0;j<(type+1)*25;j++)P.reset(j);dfs(P);cerr<<"anchor "<<type<<" best "<<best<<" nodes "<<nodes<<"\n";}cerr<<"MAX "<<best<<" nodes "<<nodes<<"\n";for(int v:bestset){auto c=cs[v];cout<<c.b<<","<<c.a<<","<<c.c0<<","<<c.c1<<"\n";}}
