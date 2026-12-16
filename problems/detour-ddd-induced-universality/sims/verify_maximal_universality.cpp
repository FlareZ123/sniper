// Independent exact diagnostic for maximal-induced-universality-agent12.md.
// g++ -O3 -std=c++17 verify_maximal_universality.cpp -o verify && ./verify 2
// Exhaustively enumerates simple paths; default order cap 2 is deliberate.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
struct Arm{int v,col,p;vector<int> a;};
struct Graph{int m,n;vector<U> e;vector<int> s,t,ports,col,L,cv;vector<Arm> arms;long long visits=0;
 int vertex(){e.push_back(0);return e.size()-1;}
 void edge(int x,int y){e[x]|=U(1)<<y;e[y]|=U(1)<<x;}
 Graph(int m_,int mask):m(m_){for(int i=0;i<m;i++){s.push_back(vertex());t.push_back(vertex());edge(s[i],t[i]);L.push_back(2*i+1);cv.push_back(2*i);}int k=0;for(int i=0;i<m;i++)for(int j=i+1;j<m;j++,k++)if(mask>>k&1){for(int a:{s[i],t[i]})for(int b:{s[j],t[j]})edge(a,b);cv[i]=min(cv[i],L[j]);cv[j]=min(cv[j],L[i]);}for(int i=0;i<m;i++)for(int c=0;c<2;c++)for(int j=0;j<2;j++){int p=vertex();ports.push_back(p);col.push_back(c);Arm a{i,c,p,{}};int prev=p;for(int r=0;r<L[i];r++){int x=vertex();edge(prev,x);prev=x;a.a.push_back(x);}edge(prev,s[i]);edge(prev,t[i]);arms.push_back(a);}for(int c=0;c<2;c++){ports.push_back(vertex());col.push_back(c);}n=e.size();assert(n<64);for(int i=0;i<(int)ports.size();i++)for(int j=0;j<i;j++)if(col[i]!=col[j])edge(ports[i],ports[j]);}
 void dfs(int x,U seen,int len,vector<int>&d){++visits;d[x]=max(d[x],len);U q=e[x]&~seen;while(q){int y=__builtin_ctzll(q);q&=q-1;dfs(y,seen|(U(1)<<y),len+1,d);}}
 void run(){vector<vector<int>> F(n,vector<int>(n));for(int i=0;i<n;i++){vector<int>d(n,-1);dfs(i,U(1)<<i,0,d);for(int j=0;j<n;j++)F[i][j]=n-1-d[j];}for(int k=0;k<(int)ports.size();k++){int p=ports[k];for(int i=0;i<m;i++)assert(F[p][s[i]]==L[i]);for(int j=0;j<k;j++)assert(F[p][ports[j]]==(col[k]==col[j]));}for(int v=0;v<m;v++){for(int i=0;i<m;i++)assert(F[t[v]][s[i]]==L[v]+L[i]);for(int p:ports)assert(F[t[v]][p]==L[v]);}int tests=0;for(auto &a:arms)for(int r=0;r<L[a.v];r++){int v=a.v,q=L[v]-1-r,x=a.a[r],h=min(r,q+cv[v]);for(int i=0;i<m;i++)assert(F[x][s[i]]==(i==v?q:L[i]+h));assert(F[x][ports[ports.size()-2]]==h||F[x][ports.back()]==h);for(auto &b:arms)if(b.v==v&&b.col!=a.col)for(int r2=0;r2<L[v];r2++){int q2=L[v]-1-r2,y=b.a[r2];assert(F[x][y]==min({r+r2,q+q2-(q+q2>0),r+q2+cv[v],q+r2+cv[v]}));tests++;}}
 U S=0;for(int v:s)S|=U(1)<<v;U all=(U(1)<<n)-1;for(int w=0;w<n;w++)if(!(S>>w&1)){U seen=0;for(int y:s){U bit=U(1)<<F[w][y];assert(!(seen&bit));seen|=bit;}}for(int x=0;x<n;x++)if(!(S>>x&1)){U A=S|(U(1)<<x);while(A!=all){U add=0;for(int w=0;w<n;w++)if(!(A>>w&1)){U seen=0;for(int y=0;y<n;y++)if(A>>y&1){U bit=U(1)<<F[w][y];if(seen&bit){add|=U(1)<<w;break;}seen|=bit;}}if(!add)break;A|=add;}assert(A==all);}cerr<<"m="<<m<<" n="<<n<<" paths="<<visits<<" opposite-arm tests="<<tests<<" all closure tests PASS\n";}
};
int main(int argc,char**argv){int maxm=argc>1?atoi(argv[1]):2;assert(maxm>=1&&maxm<=2);for(int m=1;m<=maxm;m++)for(int mask=0;mask<(1<<(m*(m-1)/2));mask++){cerr<<"start m="<<m<<" mask="<<mask<<"\n";Graph g(m,mask);g.run();}}
