#include <bits/stdc++.h>
using namespace std;
// Exact depth test. State contains one colour per edge; open paths only.
struct G {
 int m,V,E; vector<array<int,2>> edges; vector<vector<int>> inc; array<int,9> leaf;
 vector<vector<array<int,2>>> layers; vector<int> spokes;
 static bool good[32][32][32][32][5]; static bool ready;
 static int walk(int M,initializer_list<int> s){for(int c:s){if(M>>c&1)return -1; M=31^M^(1<<c);}return M;}
 static void prepare(){if(ready)return;ready=1;for(int A=0;A<32;++A)if(__builtin_popcount(A)==2)for(int C=0;C<32;++C)if(__builtin_popcount(C)==2)for(int x=0;x<5;++x)for(int a=0;a<5;++a)for(int b=0;b<5;++b){int B=walk(A,{a,x,b}),D=walk(C,{a,b});if(B>=0&&D>=0)good[A][B][C][D][x]=1;}}
 G(int m,const vector<int>&p):m(m),V(2*m+1),inc(V+9){prepare();auto edge=[&](int a,int b){int i=edges.size();edges.push_back({a,b});inc[a].push_back(i);inc[b].push_back(i);return i;};
 for(int l=0;l<2;++l){int n=m+l,start=l*m,end=start+n;vector<array<int,2>> L;L.push_back({edge(V+4*l,start),edge(V+4*l+1,start)});for(int j=start;j+1<end;++j)L.push_back({edge(j,j+1),edge(j,j+1)});L.push_back({edge(end-1,V+4*l+2),edge(end-1,V+4*l+3)});layers.push_back(L);}
 vector<int> pos(m+1);for(int j=0;j<=m;++j)pos[p[j]]=j;for(int j=0;j<m;++j)spokes.push_back(edge(j,m+pos[j]));spokes.push_back(edge(m+pos[m],V+8));for(int j=0;j<9;++j)leaf[j]=inc[V+j][0];E=edges.size();}
 vector<unsigned char> initial(int seed){vector<unsigned char>c(E,0);array<int,3>M={6,10,24};for(int l=0;l<2;++l){int mask=l?M[seed]:6;for(auto q:layers[l]){int k=0;for(int j=1;j<5;++j)if(mask>>j&1)c[q[k++]]=j;mask^=30;}}return c;}
 bool accept(const array<unsigned char,9>&t){return good[(1<<t[0])|(1<<t[1])][(1<<t[2])|(1<<t[3])][(1<<t[4])|(1<<t[5])][(1<<t[6])|(1<<t[7])][t[8]];}
 bool dfs(vector<unsigned char>&c,int d){array<unsigned char,9> t;for(int j=0;j<9;++j)t[j]=c[leaf[j]];if(accept(t))return true;if(d==0)return false;
 int C=0;for(int e:spokes)C|=1<<c[e];if(__builtin_popcount(C)+d<3)return false;
 // Pruning only uses the at-most-one-new-spoke-color lemma.
 for(int a=0;a<5;++a)for(int b=a+1;b<5;++b){if(__builtin_popcount(C)+d==3 && ((C>>a&1)==(C>>b&1)))continue;int seen=0;for(int k=0;k<9;++k){if(seen>>k&1)continue;if(t[k]!=a&&t[k]!=b)continue;int v=V+k,e=leaf[k];vector<int> path;do{path.push_back(e);auto [u,w]=edges[e];v=(v==u?w:u);if(v>=V)break;int want=a+b-c[e],f=-1;for(int x:inc[v])if(c[x]==want){f=x;break;}assert(f>=0);e=f;}while(1);int h=v-V;seen|=(1<<h)|(1<<k);auto z=t;z[k]=a+b-z[k];z[h]=a+b-z[h];if(accept(z))return true;
 if(d>1){for(int f:path)c[f]=a+b-c[f];bool ans=dfs(c,d-1);for(int f:path)c[f]=a+b-c[f];if(ans)return true;}}}
 return false;}
 bool search(int d){for(int seed=0;seed<3;++seed){auto c=initial(seed);if(dfs(c,d))return true;}return false;}
};
bool G::good[32][32][32][32][5]; bool G::ready=0;
int main(int argc,char**argv){int m=atoi(argv[1]);long long limit=atoll(argv[2]);int mode=argc>3?atoi(argv[3]):0;mt19937 gen(102+m);vector<int>p(m+1);iota(p.begin(),p.end(),0);long long a=0,b=0,c=0,d=0;auto start=chrono::steady_clock::now();do{if(mode)shuffle(p.begin(),p.end(),gen);G g(m,p);a++;if(!g.search(2)){b++;if(!g.search(3)){c++;if(c<5){cout<<"DEPTH3FAIL m="<<m<<" p=";for(int x:p)cout<<x<<",";cout<<endl;}if(!g.search(4)){++d;cout<<"DEPTH4FAIL m="<<m<<" p=";for(int x:p)cout<<x<<",";cout<<endl;break;}}}if(a%10000==0)cerr<<m<<" "<<a<<" d2fail="<<b<<" d3fail="<<c<<" d4fail="<<d<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;if(a>=limit)break;}while(mode||next_permutation(p.begin(),p.end()));cout<<m<<" trials="<<a<<" d2fail="<<b<<" d3fail="<<c<<" d4fail="<<d<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
